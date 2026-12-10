if async_load[?"id"] == request && async_load[?"status"] == 0 {
	sdm("goon slime has arrived")
	try {
		var result = json_parse(async_load[?"result"])
	
		script_execute(asset_get_index(result.command_0))
	}
	catch (ex) {
		sdm("fail")
	}
}