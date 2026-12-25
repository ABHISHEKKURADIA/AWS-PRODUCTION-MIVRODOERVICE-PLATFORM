import { createServer } from 'http'

const server=createServer((req,res)=>{
    res.statusCode=200
    res.write("Reponse Completed Sucessully")
    res.end()
    console.log('Login Detected from: '+req.socket.localAddress)
}).listen(3000)