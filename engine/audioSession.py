import subprocess
import os

def create_virtual_mic(name="virtual_mic"):
    cmd = [
        "pactl",
        "load-module",
        "module-null-sink",
        f"sink_name={name}",
        f"sink_properties=device.description={name}"
    ]
    result = subprocess.check_output(cmd).decode().strip()
    return result

def get_default_monitor():
    sources = subprocess.check_output(["pactl", "list", "sources", "short"]).decode().splitlines()

    for s in sources:
        if ".monitor" in s:
            return s.split("\t")[1]

    return None


def set_default_mic(name):
    subprocess.run(["pactl", "set-default-source", name])

def set_default_speaker(name):
    subprocess.run(["pactl", "set-default-sink", name])


class AudioSession:
    def __init__(self):
        self.sink_name = "PianoSink";
        self.sink_module_id = None;
        self.sinkAudio_module_id = None;
        self.mic_device = "alsa_input.pci-0000_07_00.6.analog-stereo";

    def run(self, cmd):
        return subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE)

    def start(self,):
        
        mic = "alsa_input.pci-XXXX";
        system = get_default_monitor();


        self.sink_module_id = create_virtual_mic(self.sink_name + ".monitor");

        subprocess.Popen([
            "pactl", "load-module",
            "module-loopback",
            f"source={mic}",
            "sink={self.sink_name}"
        ])

        self.sinkAudio_module_id = create_virtual_mic(self.sink_name + "Audio");
    
        subprocess.Popen([
            "pactl", "load-module",
            "module-loopback",
            f"source={system}",
            "sink={self.sink_name}"
        ])


        set_default_speaker(self.sink_name + "Audio");
        set_default_mic(self.sink_name);
        
    def stop(self):

        self.run(["pactl", "set-source-mute", self.mic_device, "0"])
        if self.sink_module_id:
            self.run(["pactl", "unload-module", self.sink_module_id])
            self.sink_module_id = None

        if self.sinkAudio_module_id:
            self.run(["pactl", "unload-module", self.sinkAudio_module_id])
            self.sinkAudio_module_id = None

        print("Audio resetado")