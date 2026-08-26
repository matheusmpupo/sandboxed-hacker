# Sandboxed Hacker

Ubuntu 26.04 Dockerfile to run Claude in a sandboxed environment for bug bounty and allowed hacking purposes.

## Welcome

Docker was tested within WSL2 Ubuntu 24.04.4 LTS on Windows 11 Pro 25H2, any other setup is at your own risk (or even this one).

- [Installation](#installation)
  - [WSL2 Mirrored Network](#wsl2-mirrored-network)
- [Usage](#usage)
- [Remove](#remove)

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

Run the docker by setting up required directories that the Claude instance must have access to, e.g.:
```bash
docker run -it \
  --name hackbot \
  --network host \
  -v /home/<ubuntu_user>/jxscout:/home/hackbot/jxscout \
  -v /mnt/e/Users/<windows_user>/Desktop/Bug\ Bounty:/home/hackbot/bb \
  hackbot
```
Breaking down the example above:
- hackbot will be the docker name for easy maintenance
- network must be host when running mirrored mode, so Claude will have access to any tool serving on Windows
- `-v <source>:<destination>` are the directories that will be mounted inside the Docker, in this case:
  - Jxscout pull directory in Ubuntu WSL2
  - Directory called `Bug Bounty` in Windows Desktop

Check if it was created successfully:
```bash
docker ps -a
```

Start the hackbot shell:
```bash
docker start -ai hackbot
```

Withint hackbot docker, run Claude with no regrets in home folder:
```bash
claude --dangerously-skip-permissions
```

## Remove

To remove (completely delete) the docker image:
```bash
docker rm hackbot
```
