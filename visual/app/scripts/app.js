function createPiano(parent, keys) {

    // keys = Object.values(keys);
    // keys.sort((a, b) => a.Key - b.Key);

    keys = Object.values(keys).sort((a, b) => a - b);

    if (!keys || keys.length < 1) return;

    const pianoPreset = document.querySelector(".piano");
    const keyPreset = document.querySelector(".keyPreset");

    const piano = pianoPreset.cloneNode();
    piano.classList.add("enable");

    parent.appendChild(piano);

    const blackKeys = [1, 3, 6, 8, 10];
    
    for (const key of keys) {
        
        let keyEl = keyPreset.cloneNode();
        keyEl.dataset.value = key;
        keyEl.classList.add("pianoKey");
        piano.appendChild(keyEl);

        if (blackKeys.includes(key)) {
            keyEl.classList.add("black");
        } else {
            keyEl.classList.add("white");
        }
    }

}


const { ipcRenderer } = require('electron');

ipcRenderer.on('keys', (event, keys) => {
    createPiano(document.body, keys);

});

function pressKey(data) {

    let value = data.Value;
    keysEl = document.querySelectorAll(".pianoKey");

    for (keyEl of keysEl) {
        console.log(keyEl, keyEl.dataset.value)
        if (keyEl.dataset.value != value) continue;

        keyEl.style.animation = data.AnimationName + " 0.2s ease forwards";
    }

}


ipcRenderer.on('keyDown', (event, data) => {

    data.AnimationName = "keyDown";
    pressKey(data);
});
ipcRenderer.on('keyUp', (event, data) => {
    
    data.AnimationName = "keyUp";
    pressKey(data);
});


