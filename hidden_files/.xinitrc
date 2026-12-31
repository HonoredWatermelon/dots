# Visual
picom --config ~/.config/picom/picom.conf &

# Wallpaper
xwallpaper --zoom .wallpaper &

# Remove display
xrandr --output eDP-1 --off

# Keyboard
xset r rate 200 35 &

# Start i3
exec i3;
