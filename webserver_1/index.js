import express from "express"
import { networkInterfaces } from "os";

const app = express()

app.use(express.json())

function getLocalIP() {
  const interfaces = networkInterfaces();
  for (const ifaceName of Object.keys(interfaces)) {
    const iface = interfaces[ifaceName];
    for (const alias of iface) {
      if (alias.family === "IPv4" && !alias.internal && alias.address.startsWith("192.168")) {
        return alias.address;
      }
    }
  }
  throw new Error("No local network IP found");
}


const state = {
    title: "Webserver_1",
    IP_ADDR: getLocalIP()
}
 

app.get("/", (req, res) => {
    res.send(
        `
            <!DOCTYPE html>
            <html lang="en">
            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>${state.title}</title>
            </head>
            <body>
                <h1>Hi there from: ${state.IP_ADDR}</h1>
            </body>
            </html>
        `
    )
})

app.listen(8080, () => {
    console.log("App is listening on port 8080")
})