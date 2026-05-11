import network;
from network import receiveLoop;
import input;
import soundManager;
from soundManager import keyDown, keyUp;

def init(data: dict):

    keys = data["Keys"];
    input.start(keys, pressKey);

eventToFunc = {

    "init": init,
    "keyDown": keyDown,
    "keyUp": keyUp,

}


# keys = client.send(b'{"type":"getKeys"}\n');


def pressKey(key: str, subEnv: str):

    payload = {
        "EventName": "keyPressed",
        "Data": {
            "subEvn": subEnv,
            "Key": key
        }
    }

    network.send(payload);


import threading;

threading.Thread(
    target=receiveLoop,
    args=(eventToFunc,),
    daemon=True
).start()

receiveLoop(eventToFunc);
    


