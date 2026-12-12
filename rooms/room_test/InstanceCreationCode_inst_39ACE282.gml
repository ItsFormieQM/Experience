wwawards = [
	new Item(
		"Random Substance",
		[
			[
				"#t000^002#fnt001^W* You drank the substance...^/^360^002* You don't feel so good.",
			],
			[
				"#t000^002#fnt001^W* No description and label.^/^010^002* It's probably best to DROP it."
			],
			[
				"#t000^002#fnt001^W* It's probably for the best that^/  you dropped this potential hazard."
			]
		],
		scr_item_function_stringify(item_drug_urself),
		[
			"range:40-60"
		]
	),
	new Item("Test Item",[
			[ // Use description
				"#t000^002#fnt001^W* You ate ^YTest Item^W.",
				"#t000^002#fnt001^W* It healed 60 HP."
			],
			[ // Info
				"#t000^002#fnt001^W* Test Item.^/^005^002* Only the developer can wield^/  this item."
			],
			[ // Drop
				"#t000^002#fnt001^W* You threw the item like a^/  piece of goon slime it is."
			]
		],
		scr_item_function_stringify(item_heal),
		[
			60
		]
	) 
]