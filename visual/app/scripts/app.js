

function getKey(value) {

    keysEl = document.querySelectorAll(".pianoKey");

    for (keyEl of keysEl) {
        
        if (keyEl.dataset.value != value) continue;

        return keyEl;
    }
}

const blackKeys = [1, 3, 6, 8, 10];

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

    const pianoRect = piano.getBoundingClientRect();

    let whiteIndex = 0;
    let whiteAmount = 0;

    for (const key of keys) {

        const note = key % 12;

        if (blackKeys.includes(note)) continue;

        whiteAmount ++;
    }
    
    for (const key of keys) {
        
        let keyEl = keyPreset.cloneNode();
        keyEl.dataset.value = key;
        keyEl.classList.add("pianoKey");
        piano.appendChild(keyEl);

        const note = key % 12;

        if (blackKeys.includes(note)) {

            keyEl.classList.add("black");

            const whiteWidthPercent = 100 / whiteAmount;
            const blackWidthPercent = whiteWidthPercent * 0.66;

            keyEl.style.width = blackWidthPercent + "%";

            keyEl.style.left =
                (
                    whiteIndex * whiteWidthPercent
                    - blackWidthPercent / 2
                ) + "%";


        } else {
            keyEl.classList.add("white");
            whiteIndex ++;
        }
    }

}


const { ipcRenderer } = require('electron');

ipcRenderer.on('keys', (event, keys) => {
    createPiano(document.body, keys);

});

function pressKey(data) {

    let value = data.Value;
   
    const key = getKey(value);
    key.style.animation = data.AnimationName + " 0.2s ease forwards";

}


ipcRenderer.on('keyDown', (event, data) => {

    data.AnimationName = "keyDown";
    pressKey(data);
});
ipcRenderer.on('keyUp', (event, data) => {
    
    data.AnimationName = "keyUp";
    pressKey(data);
});


