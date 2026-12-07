# Installation & Setup

## Step 1: NixOS

Go to [nixos.org](https://nixos.org/download/#nixos), download the NixOS Graphical ISO Image for Intel/AMD, and optionally verify the integrity of the file.

### Windows

Download any tool that allows you to flash the ISO to a USB. Exambles: [balenaEtcher](https://etcher.balena.io/) and [Rufus](https://rufus.ie)

Then use the program of your choosing to flash the ISO on to a USB drive (ideally 8mb+).

Go to step 1.1

### Linux

Plug in a USB (ideally 8mb+).

Then, figure out the path to your USB:

```sh
lsblk
```

Could be `/dev/sda`, `/dev/sdb`, `/dev/sdc` etc.

Ensure it is unmounted:

```sh
sudo unmount /dev/sdX1 # repeat for any other mounted USB partitions
```

WARNING: The following will overwrite the selected drive, use with care.

```sh
sudo dd if=~/Downloads/NIXOS_ISO of=/dev/sdX status=progress conv=fdatasync
```

Replace NIXOS_ISO with the actual name of the ISO you downloaded and replace X with the letter corresponding to your USB.

### Step 1.1

Reboot and enter BIOS. Ensure the USB is placed at the top of the boot order. Then save and exit.

If everything was done correctly, your computer should now launch the graphical installation media. Just follow the installation steps.

## Step 2: Prepare the system

After booting into NixOS, open your configuration file with nano `sudo nano /etc/nixos/configuration.nix`

To save and exit: (ctrl+x, y, enter)

Run `sudo nixos-rebuild switch` to enable the changes.

### Step 2.1: Wifi (optional)

_If you use LAN, you can skip to step 2.2_

If you use wifi, ensure the network manager is enabled `networking.networkmanager.enable = true;` in your NixOS configuration file. (should be by default if you used the graphical installer)

Use either `nmtui` (User Interface) or `nmcli` to connect to your wifi.

```sh
nmcli radio wifi on
nmcli device status
nmcli device wifi rescan
nmcli device wifi list
```

Copy your wifi SSID and connect with: `nmcli --ask device wifi connect "YOUR_WIFI_SSID"`, unless you don't have one set up, you will be prompted for a password.

### Step 2.2: Initial configurations

Enable flakes and hyprland by putting the following in your configuration.nix

```nix
{ config, pkgs, ... }:

{
    imports = [
        ./hardware-configuration.nix
    ];
    # add the following lines here like so:
    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    programs.hyprland = {
        enable = true;
        xwayland.enable = true;
    };
    # keep the remaining lines...
}
```

Then enable the changes `sudo nixos-rebuild switch`.

## Step 3: System setup

### Step 3.1: Environment variables

In order to setup a host with your specific configurations, go to flake.nix and start by setting `laptop = true;` if you are using a laptop.

Then replace the following:

#### HOST_NAME

```sh
hostname
```

#### MONITOR_NAME

OBS:

```sh
hyprctl monitors
```

Select your primary monitor. Expected output:

```
Monitor MONITOR_NAME (ID ?):
    ?x?@?
```

Example: `DP-1`

#### MONITOR_MODE

This is the resolution and refresh rate of your primary monitor.

```sh
hyprctl monitors
```

Expected output:

```
Monitor MONITOR_NAME (ID ?):
    WIDTHxHEIGHT@HZ
```

Format like so `1920x1080@144` for instance, depending on the modes supported. Can be seen under `availableModes`.

#### NETWORK_INTERFACE

Can be found with the following:

```sh
ip -o route get 1.1.1.1 | awk '{for(i=1;i<=NF;i++) if($i=="dev"){print $(i+1); exit}}'
```

or with:

```sh
ip addr
```

### Step 3.2: Build it!
