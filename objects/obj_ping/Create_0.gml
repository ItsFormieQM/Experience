test = ds_map_create()
ds_map_add(
	test,
	"test1",
	"HELLO WORLD FROM GAMEMAKER"
)
url = "http://127.0.0.1:3000"
request = -1
send = function() {
	var header = ds_map_create()
	header[?"Content-Type"] = "application/json"
	
	request = http_request(url,"POST",header,json_encode(test))
	ds_map_destroy(header)
}