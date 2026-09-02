class_name Status extends Node

signal status_changed(changed_buff:bool)
signal status_full(stts)
signal status_zero(stts)

const VIDA : String = 'vida'
const ENERGIA_FISICA : String = 'energia_fisica'
const ATRIBUTOS : String = 'atributos'
const DANO_FISICO : String = 'dano_fisico'

var status : Dictionary = {
	Status.ATRIBUTOS: [0,0,0,0,0,0,0,0],
	Status.VIDA:[10,10],
	Status.ENERGIA_FISICA:[10,10],
	Status.DANO_FISICO:[1,2]
}

func get_status_current(stts):
	return status[stts][0]

func get_status_max(stts):
	return status[stts][1]

func set_status(stts,value):
	status[stts][0] = value

func recover_status_full(stts):
	status[stts][0] = status[stts][1]

func change_status(stts,value):
	if stts == Status.ATRIBUTOS:
		return
	status[stts][0] = clamp(status[stts][0] + value,0,status[stts][1])
	status_changed.emit(value >= 0)
	if status[stts][0] == 0:
		status_zero.emit(stts)
	if status[stts][0] == status[stts][0]:
		status_full.emit(stts)
