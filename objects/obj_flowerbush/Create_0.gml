var waller = instance_create(
	x,
	y,
	obj_wall,
	{},
	true
)
with waller {
	visible = true
	image_xscale = 1.8*(other.image_xscale)
	image_yscale = 1.5*other.image_yscale
	x -= sprite_width/2
	y -= sprite_height/2
}