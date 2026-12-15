
    image_xscale = bulletsize;
    image_yscale = bulletsize;

	speed += (bulletspeed * 3) / bulletlife;
	
	direction += diradd;

	diradd += diraddadd;

	if abs(diradd) > 5 {
		diraddadd = diraddadd * -1;
	}