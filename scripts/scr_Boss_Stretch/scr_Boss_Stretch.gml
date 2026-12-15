enum STRETCH_SIDE {
    HORIZONTAL,
    VERTICAL
}

function scr_Boss_Stretch(ori, amt) {
	if ori = STRETCH_SIDE.HORIZONTAL {
		bossSizeX += amt * bossSize;
		bossSizeY -= 1 - (1 / (1 + (amt * bossSize)));
	}
	else{
		bossSizeX -= amt * bossSize;
		bossSizeY += 1 - (1 / (1 + (amt * bossSize)));
	}
}
