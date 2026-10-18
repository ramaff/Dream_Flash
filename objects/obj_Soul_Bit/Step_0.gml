image_alpha -= 0.075;

if moveUp = 1 {
    if direction < 90 {
        direction += direction / 90;
    }
    if direction > 90 {
        direction -= direction / 90;
    }
}

