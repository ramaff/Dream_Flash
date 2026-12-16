
if image_xscale < bullet_stats.bullet_size {
	image_xscale = lerp(image_xscale, bullet_stats.bullet_size, 0.3)
	image_yscale = image_xscale
	alarm[1] = 1
}