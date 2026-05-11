const { startGui, sendToWin } = require('./gui');
const { recv } = require('./network');

function keyDown(data) {

    sendToWin("keyDown", data);
}

function keyUp(data) {

    sendToWin("keyUp", data);
}

let eventToFunc = {
    "init": startGui,
    "keyDown": keyDown,
    "keyUp": keyUp
}

recv(eventToFunc);