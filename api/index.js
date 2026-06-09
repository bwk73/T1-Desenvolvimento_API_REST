const express = require("express")
const knex = require("knex")
const http_errors = require("http-errors")
const jwt = require("jsonwebtoken")
const bcrypt = require("bcryptjs")

const PORT = 8001
const HOSTNAME = "localhost"
const SECRET_KEY = "minha-chave-secreta"

const api = express()

api.use(express.json())
api.use(express.urlencoded({extended : true}))

const conn = knex({
    client : "mysql",
    connection : {
        host : HOSTNAME,
        user : "root",
        password : "",
        database : "bd_dsapi"
    }
}) 

// autenticação:
const verificarToken = (req, res, next) => {
    const token = req.headers.authorization?.split(" ")[1]
    
    if (!token) {
        return next(http_errors(401, "Não autenticado."))
    }
    
    // Decodifica o token usando JWT:
    try {
        const usuario = jwt.verify(token, SECRET_KEY)
        req.usuario = usuario
        next()
    } catch (err) {
        return next(http_errors(401, "Token inválido ou expirado."))
    }
}

// autorização:
const verificarAdmin = (req, res, next) => {
    if (req.usuario.papel !== "admin") {
        return next(http_errors(403, "Acesso negado!"))
    }
    next()
}

// boas vindas ao usuário:
api.get("/", (req, res, next) => {
    res.json({resposta : 'Olá, caro(a) cliente, aproveite as nossas promoções de hoje!!!'})
})

// login:
api.post("/login", (req, res, next) => {
    const { email, senha } = req.body

    if (!email || !senha) {
        return next(http_errors(400, "Email e senha são obrigatórios."))
    }

    conn("clientes")
        .where("email", email)
        .first()
        .then(usuario => {

            if (!usuario) {
                return next(http_errors(401, "Email ou senha incorretos."))
            }

            bcrypt.compare(senha, usuario.senha, (err, senhaValida) => {
                if (err) {
                    return next(http_errors(500, "Erro ao verificar senha."))
                }

                if (!senhaValida) {
                    return next(http_errors(401, "Email ou senha incorretos."))
                }

                const token = jwt.sign(
                    {
                        id: usuario.id,
                        email: usuario.email,
                        papel: usuario.papel
                    },
                    SECRET_KEY,
                    { expiresIn: "24h" }  // Token válido por 24 horas
                )

                res.status(200).json({
                    resposta: "Login realizado com sucesso.",
                    token: token,
                    usuario: {
                        id: usuario.id,
                        email: usuario.email,
                        papel: usuario.papel
                    }
                })
            })
        })
        .catch(err => {
            next(http_errors(500, "Erro ao fazer login: " + err.message))
        })
})

// cadastro de clientes com hash de senha:
api.post("/client", (req, res, next) => {
    const { nome, altura, nascimento, cidade_id, email, senha } = req.body

    if (!nome || !altura || !nascimento || !cidade_id) {
        return next(http_errors(400, "Nome, altura, nascimento e cidade_id são obrigatórios."))
    }

    if ((email && !senha) || (!email && senha)) {
        return next(http_errors(400, "Se cadastrar email, deve fornecer senha também."))
    }

    if (email && senha) {
        bcrypt.hash(senha, 10, (err, senhaHasheada) => {
            if (err) {
                return next(http_errors(500, "Erro ao criptografar senha."))
            }
            
            conn("clientes")
                .insert({
                    nome, altura, nascimento, cidade_id,
                    email, 
                    senha: senhaHasheada,
                    papel: "cliente"
                })
                .then(dados => {
                    res.status(201).json({
                        resposta : "Cliente cadastrado.",
                        id : dados[0]
                    })
                })
                .catch(next)
        })
    } else {
        conn("clientes")
            .insert({
                nome, altura, nascimento, cidade_id,
                email: null, 
                senha: null,
                papel: "cliente"
            })
            .then(dados => {
                res.status(201).json({
                    resposta : "Cliente cadastrado.",
                    id : dados[0]
                })
            })
            .catch(next)
    }
})

// consulta de todos os produtos disponíveis:
api.get("/product", verificarToken, (req, res, next) => {
    conn("produtos")
        .leftJoin("categorias", "produtos.categoria_id", "=", "categorias.id")
        .select("produtos.*", "categorias.nome AS cat")
        .then(dados => res.json(dados))
        .catch(next)
})

// consulta de um produto específico por id:
api.get("/product/:idProd", verificarToken, (req, res, next) => {
    const idProduto = req.params.idProd

    conn("produtos")
        .leftJoin("categorias", "produtos.categoria_id", "=", "categorias.id")
        .select("produtos.*" , "categorias.nome AS cat")
        .where("produtos.id", idProduto)
        .first()
        .then(dados => res.json(dados))
        .catch(next)
})

// realização de pedido:
api.post("/order", verificarToken, (req, res, next) => {
    conn("pedidos")
        .insert({
            cliente_id: req.body.cliente_id,
            horario: req.body.horario,
            endereco: req.body.endereco
        })
        .then(dados => {
            res.status(201).json({
                resposta : "Pedido realizado.",
                id : dados[0]
            })
        })
        .catch(err => {
            next(http_errors(400, "Erro ao realizar pedido: " + err.message))
        })
})

// consulta de pedidos realizados:
api.get("/order", verificarToken, (req, res, next) => {
    conn("pedidos")
        .leftJoin("clientes", "pedidos.cliente_id", "=", "clientes.id")
        .select("pedidos.*" , "clientes.nome AS cli")
        .then(dados => res.json(dados))
        .catch(next)
})

// inserção de produto (administrador):
api.post("/product", verificarToken, verificarAdmin, (req, res, next) => {
    conn("produtos")
        .insert(req.body)
        .then(dados => {
            res.status(201).json({
                resposta : "Produto inserido.",
                id : dados[0]
            })
        })
        .catch(err => {
            next(http_errors(400, "Erro ao inserir produto: " + err.message))
        })
})

// atualização de produto (administrador):
api.put("/admin/product/:idProd", verificarToken, verificarAdmin, (req, res, next) => {
    const idProduto = req.params.idProd

    conn("produtos")
        .where("produtos.id", idProduto)
        .update(req.body)
        .then(dados => {
            if(!dados){
                return next(http_errors(404, "Erro ao atualizar produto!"))
            }
            res.status(200).json({
                resposta : "Produto atualizado."
            })
        })
        .catch(next)
})

// exclusão de produto (administrador):
api.delete("/admin/product/:idProd", verificarToken, verificarAdmin, (req, res, next) => {
    const idProduto = req.params.idProd

    conn("produtos")
        .where("produtos.id", idProduto)
        .delete()
        .then(dados => {
            if(!dados){
                return next(http_errors(404, "Erro ao excluir produto!"))
            }
            res.status(200).json({
                resposta : "Produto excluído."
            })
        })
        .catch(next)
})

// atualização de pedido (administrador):
api.put("/admin/order/:idOrd", verificarToken, verificarAdmin, (req, res, next) => {
    const idPedido = req.params.idOrd
    conn("pedidos")
        .where("pedidos.id", idPedido)
        .update({
            cliente_id: req.body.cliente_id,
            horario: req.body.horario,
            endereco: req.body.endereco
        })
        .then(dados => {
            if(!dados){
                return next(http_errors(404, "Erro ao atualizar pedido!"))
            }
            res.status(200).json({
                resposta : "Pedido atualizado."
            })
        })
        .catch(next)
})

// exclusão de pedido (administrador):
api.delete("/admin/order/:idOrd", verificarToken, verificarAdmin, (req, res, next) => {
    const idPedido = req.params.idOrd

    conn("pedidos")
        .where("pedidos.id", idPedido)
        .delete()
        .then(dados => {
            if(!dados){
                return next(http_errors(404, "Erro ao excluir pedido!"))
            }
            res.status(200).json({
                resposta : "Pedido excluído."
            })
        })
        .catch( next )
})

api.listen(PORT, () => {
    console.log(`Servidor rodando em: http://${HOSTNAME}:${PORT}`)
})