if image_alpha > 0 && image_alpha < 1{
	image_alpha -= incrementor / framescale
}
if image_alpha <= 0 {
	instance_destroy()
}