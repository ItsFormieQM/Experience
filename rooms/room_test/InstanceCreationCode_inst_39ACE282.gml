awards = [
	none,
	new Item("Test Item",[
			[ // Use description
				"#t000^002#fnt001^W* You ate ^YTest Item^W.",
				"#t000^002#fnt001^W* It healed 60 HP."
			],
			[ // Info
				"#t000^002#fnt001^W* Test Item.^/^005^002* Only the developer can wield^/  this item."
			],
			[ // Drop
				
			]
		],
		scr_item_function_stringify(item_heal),
		[
			60
		]
	) 
]