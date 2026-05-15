const net = require("net");

const client = net.createConnection({ host: "127.0.0.1", port: 5000 });

console.log("meu cleint é", client)

function send(data) {

    data = JSON.stringify(data) + '\n';

    const buffer = Buffer.from(data);
    client.write(buffer);

}

function recv(eventToFunc) {

    let buffer = "";

    client.on("data", data => {
        buffer += data.toString();

        let lines = buffer.split("\n");

        buffer = lines.pop();

        for (const line of lines) {
        
            if (!line || !line.trim()) continue;

            let msg;
            try {
                msg = JSON.parse(line);
            } catch (e) {
                console.error("JSON inválido:", line);
                continue;
            }

            const eventName = msg.EventName;
            const data = msg.Data;
            
            if (!eventToFunc[eventName]) {
                continue;
            }
            
            eventToFunc[eventName](data);
        }
    });
}


module.exports = {
    send, 
    recv,
}

setInterval(() => {}, 1000)