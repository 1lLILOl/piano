const { app, BrowserWindow } = require('electron');

const { send } = require('./network');

let win;

function createWindow(data) {
    
    const win = new BrowserWindow({
        width: data.width,
        height: data.height,

        webPreferences: {
            nodeIntegration: true,
            contextIsolation: false
        }
    });

    win.loadFile('visual/app/index.html');

    return win;
}

function startGui(data) {
    
    app.whenReady().then(() => {
        
        win = createWindow({
            width: 800,
            height: 600
        });

        win.webContents.on('did-finish-load', () => {

            win.webContents.send('keys', data.Keys);

        });

        win.on('close', (event) => {

            event.preventDefault();

            send({
                EventName: "AppClosed",
                Data: {},
            });

            setTimeout(() => {

                win.destroy();
                app.quit();

            }, 100);
        });

    }) 

    

    app.on('window-all-closed', () => {
        
        if (process.platform !== 'darwin') app.quit();
        
    })

}


function sendToWin(eventName, data) {

    if (!win) return;
    win.webContents.send(eventName, data);
}

module.exports = { 
    startGui,
    sendToWin
};