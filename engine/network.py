import socket;
import json;

client = socket.socket();
client.connect(("127.0.0.1", 5000));


def send(payload: dict):
    data = (json.dumps(payload) + "\n").encode();
    client.sendall(data);


def receiveLoop(eventToFunc):
    buffer = "";
    
    while True:

        try:
            chunk = client.recv(1024).decode();

            if not chunk:
                break;

            buffer += chunk;

            while "\n" in buffer:
                line, buffer = buffer.split("\n", 1);

                payload = json.loads(line);

                eventName = payload["EventName"];
                data = payload["Data"];

                try:
                    print(eventName)
                    eventToFunc[eventName](data);
                except Exception as e:
                    print("Erro no handler:", e);
        except:
            break;