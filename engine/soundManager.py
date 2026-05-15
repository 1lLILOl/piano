# import signal;
# import sys;

# from audioSession import AudioSession;

# audio = AudioSession();

# audio.start();

# def audioStop(signum, frame):
#     audio.stop();
#     sys.exit(0);

# signal.signal(signal.SIGINT, audioStop);



import fluidsynth;


fs = fluidsynth.Synth(gain=2.0);
fs.start(driver="pulseaudio");

sfid = fs.sfload("/usr/share/sounds/sf2/FluidR3_GM.sf2");
fs.program_select(0, sfid, 0, 0);
fs.cc(0, 7, 127);



def keyDown(data):

    value = data["Value"];

    note = 40 + value;
    fs.noteon(0, note, 100);

def keyUp(data):

    value = data["Value"];

    note = 40 + value;
    fs.noteoff(0, note);