## Installation

### Environment variables

In order to setup a host with your specific configurations, go to flake.nix and replace the following:

#### HOST_NAME

```sh
hostname
```

#### MONITOR_NAME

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

Format like so ´1920x1080@144´ for instance, depending on the modes supported. Can be seen under ´availableModes´.

#### NETWORK_INTERFACE

Can be found with the following:

```sh
ip -o route get 1.1.1.1 | awk '{for(i=1;i<=NF;i++) if($i=="dev"){print $(i+1); exit}}'
```

or with:

```sh
ip addr
```
