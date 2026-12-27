extends "res://tests/play.gd"
## Pictures of the real game for the owner to choose from, and for you to look at. Not a test. scripts/pictures.sh runs it.
## Same view and light in every picture that is meant to be compared.


func case_pictures() -> void:
	for phone: String in PHONES:
		await start(phone)
		for i in 9:
			main.rules.plant(Vector2(70 + (i % 3) * 110, 200 + (i / 3) * 110), Clock.now() - (30.0 if i % 2 else 8.0))
		await frames(60)
		root.get_texture().get_image().save_png(OS.get_environment("TO") + "/%s.png" % phone)
