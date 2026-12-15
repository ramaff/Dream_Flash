if moveUp = 1 {
    if direction < 90 {
        direction += direction / 90;
    }
    if direction > 90 {
        direction -= direction / 90;
    }
}

