active = false
rooms = []
var rmfirst = room_first
index = 0
while room_exists(rmfirst) {
	array_push(rooms,rmfirst)
	if rmfirst == room_last {
		break
	}
	rmfirst = room_next(rmfirst)
}