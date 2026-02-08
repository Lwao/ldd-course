# Docker

Build a container from Dockerfile
--tag/-t: Container tag in format name:taget
Finally path to Dockerfile
```sh
$ docker build \
    -t <name>:<tag> \
    <path/to/dockerfile>
```

Run a container from Dockerfile
--detach/-d: Run container in background
--interactive/-i: Keep stdin open
--tty/-t: Allocate a pseudo-TTY
--name: Container name
--volume/-v: Mount host directory into container folder in format `/host/dir:/container/dir`
--publish/-p: Map a container port to host port in format `container_port:host_port`
Finally image name
```sh
$ docker run \
    -d -it \
    --name <container_name>
    -v </host/dir>:</container/dir> \
    -p <container_port>:<host_port> \
    <name>:<tag>
```

Access the terminal of a running container
```sh
$ docker exec \
    -it <container_id> \
    bash
```

```sh
docker run -it --volume /home/levy/Dev/courses/ldd1:/root --device=/dev/ttyUSB0 --name ldd ubuntu:22.04
```

# Compile Linux kernel

```sh
git clone --branch 5.10.168-ti-rt-r76 --depth=1 https://github.com/beagleboard/linux.git
make ARCH=arm distclean
make ARCH=arm bb.org_defconfig
make ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- menuconfig
make ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- uImage dtbs LOADADDR=0x80008000 -j12
make ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- zImage dtbs LOADADDR=0x80008000 -j12
make ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- INSTALL_MOD_PATH=/home/levy/Dev/courses/ldd1/ldd/source modules -j12
make ARCH=arm INSTALL_MOD_PATH=/home/levy/Dev/courses/ldd1/ldd/source modules_install
```

# Unsecure
```sh
$ docker run -it --volume /dev:/dev --privileged sandbox
```

# Unreliable
```sh
$ docker run -it --device=/dev/ttyACM0 sandbox
docker: Error response from daemon: error gathering device information while adding custom device "/dev/ttyACM0": no such file or directory.file or directory.
```

others.....

Secure and reliable
```sh
$ sudo mkdir /dev/develop
$ sudo nano /etc/udev/rules.d/99-custom.rules
SUBSYSTEM=="tty", KERNEL=="ttyUSB*", SYMLINK+="develop/tty/ttyUSB%n"
SUBSYSTEM=="tty", KERNEL=="ttyACM*", SYMLINK+="develop/tty/ttyACM%n"

$ sudo systemctl restart udev

$ ls -l /dev/ttyACM* /dev/develop/tty
crw-rw---- 1 root dialout 166, 0 jul 28 17:00 /dev/ttyACM0
crw-rw---- 1 root dialout 166, 1 jul 28 17:00 /dev/ttyACM1

/dev/develop/tty:
total 0
lrwxrwxrwx 1 root root 13 jul 28 17:00 ttyACM0 -> ../../ttyACM0
lrwxrwxrwx 1 root root 13 jul 28 17:00 ttyACM1 -> ../../ttyACM1

$ docker run -it --volume /dev/develop:/dev/develop sandbox
```

$ sudo ln -s /dev/ttyACM0 /dev/ttyACM0-dev
$ sudo ln -s /dev/ttyACM1 /dev/ttyACM1-dev
$ docker run -it --device=/dev/ttyACM0-dev sandbox


$ sudo nano /etc/udev/rules.d/99-persistent-storage.rules
SUBSYSTEM=="tty", KERNEL=="ttyACM0", SYMLINK+="ttyACM0-dev"

$ sudo nano /etc/udev/rules.d/99-custom-udev.rules
ACTION=="add|change", SUBSYSTEM=="tty", KERNEL=="ttyUSB*", SYMLINK+="ttyUSB-dev"
ACTION=="add|change", SUBSYSTEM=="tty", KERNEL=="ttyACM*", SYMLINK+="ttyACM-dev"

sudo /etc/init.d/udev restart
sudo systemctl restart udev

sudo nano /etc/udev/rules.d/99-custom.rules
SUBSYSTEM=="tty", KERNEL=="ttyUSB*", SYMLINK+="/home/levy/Desktop/ttyUSB-dev"
SUBSYSTEM=="tty", KERNEL=="ttyACM*", SYMLINK+="/home/levy/Desktop/ttyACM-dev"

$ docker run -it --device=/dev/ttyACM0:/dev/ttyACM1:/dev/ttyUSB0 sandbox
--device=/dev/snd:/dev/snd

--volume /dev:/dev \
--privileged --group-add dialout \
--name ${CONTAINER} \

https://forums.raspberrypi.com/viewtopic.php?t=227488
https://askubuntu.com/questions/783357/create-a-symlink-in-dev-using-etc-udev-rules
https://askubuntu.com/questions/297412/how-do-i-make-udev-rules-work
http://www.reactivated.net/writing_udev_rules.html
https://unix.stackexchange.com/questions/131722/creating-removing-a-symbolic-link-when-a-usb-device-connects-disconnects
https://forums.raspberrypi.com/viewtopic.php?t=139283
https://stackoverflow.com/questions/24225647/docker-a-way-to-give-access-to-a-host-usb-or-serial-device