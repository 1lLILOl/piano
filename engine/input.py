from pynput import keyboard;

keysPressed = {};

def stringify(key):

    k = None;
    try:
        k = key.char;
    except:
        k = str(key);
    
    k = k.lower();

    return k;


def start(keys, pressKey):
    
    def on_press(key: str):
        
        k = stringify(key);
        if k not in keys:
            return;
    
        if keysPressed.get(k):
            return;
        
        keysPressed[k] = True;
        pressKey(k, "keyDown");
    
    def on_release(key: str):

        k = stringify(key);
        if k not in keys:
            return;

        if not keysPressed.get(k):
            return;
    
        keysPressed[k] = False;
        pressKey(k, "keyUp");

    listener = keyboard.Listener(
        on_press=on_press,
        on_release=on_release,
    );

    listener.start();
    listener.join();

