# Sandboxed Hacker

Ubuntu 26.04 Dockerfile to run Claude in a sandboxed environment for bug bounty and allowed hacking purposes.

## Welcome

Docker was tested within WSL2 Ubuntu 24.04.4 LTS on Windows 11 Pro 25H2, any other setup is at your own risk (or even this one).

- [Installation](#installation)
- [WSL2 Mirrored Network](#WSL2%20Mirrored%20Network)

## Installation

1. Install Docker on WSL2 Ubuntu: https://docs.docker.com/engine/install/ubuntu/#install-using-the-repository
2. Copy the Dockerfile in this repository to your WSL.
3. Move to the folder where the Dockerfile is located and build it:
```bash
docker build -t hackbot .
```

### WSL2 Mirrored Network

In case of same setup, it is recommended to change WSL2 network mode to mirrored in order to connect to tools running on Windows, such as Caido/Burp skills.

Create the file `C:\Users\<user>\.wslconfig` if it does not exist and add the following line:
```ini
[wsl2]
networkingMode=mirrored
```

## Usage


