class_name Status extends Node

signal status_changed(changed_buff:bool)
signal status_full(stts)
signal status_zero(stts)

@export var hungry_timer : Timer

const MAX : int = 1
const MIN : int = 0
const STARVING_DAMAGE : float = 0.1
const VIDA : String = 'vida'
const ENERGIA_FISICA : String = 'energia_fisica'
const ATRIBUTOS : String = 'atributos'
const DANO_FISICO : String = 'dano_fisico'
const FOME : String = 'fome'
const REGEN_VIDA : String = 'regen_vida'
const HUNGRY_TIME_DECAY : float = 1#60.0
const HUNGRY_TIME_DAMAGE : float = 1#600.0

var status : Dictionary = {
	Status.ATRIBUTOS: [0,0,0,0,0,0,0,0],
	Status.VIDA:[10,10],
	Status.ENERGIA_FISICA:[10,10],
	Status.DANO_FISICO:[1,2],
	Status.FOME:[10,10],
	Status.REGEN_VIDA : [1,1]
}

var hungry_time_sec
var flags : Dictionary = {
	Status.FOME : "starving"
}

func get_status_current(stts):
	return status[stts][MIN]

func get_status_max(stts):
	return status[stts][MAX]

func set_status(stts,value):
	status[stts][MIN] = value

func recover_status_full(stts):
	status[stts][MIN] = status[stts][MAX]

func change_status(stts,value):
	if stts == Status.ATRIBUTOS:
		return
	status[stts][MIN] = clamp(get_status_current(stts) + value,0,get_status_max(stts))
	status_changed.emit(value >= 0)
	if get_status_current(stts) == 0:
		status_zero.emit(stts)
	if get_status_current(stts) == get_status_max(stts):
		status_full.emit(stts)

#TODO : Implementar sistema de fome
func hungry_timer_start():
	if ! hungry_timer.is_stopped():
		hungry_timer.stop()
	hungry_timer.start(hungry_time_sec)
	hungry_timer.timeout.connect(hungry_action)

func hungry_action():
	if get_status_current(Status.FOME) > 0:
		if flags[Status.FOME] == "starving_damage":
			flags[Status.FOME] = "starving"
			hungry_time_sec = HUNGRY_TIME_DECAY
			hungry_timer_start()
		change_status(Status.FOME,-1)
	else:
		if flags[Status.FOME] == "starving":
			flags[Status.FOME] = "starving_damage"
			hungry_time_sec = HUNGRY_TIME_DAMAGE
			hungry_timer_start()
		else:
			change_status(Status.VIDA,-1*get_status_max(Status.VIDA)*Status.STARVING_DAMAGE)
	print(status)

func reset_hungry_system():
	hungry_time_sec = HUNGRY_TIME_DECAY
	hungry_timer_start()
	flags[Status.FOME] == "starving"
	change_status(Status.FOME,get_status_max(Status.FOME))

func _on_hungry_timer_ready() -> void:
	hungry_time_sec = HUNGRY_TIME_DECAY
	hungry_timer_start()
	print("started")

#TODO : Reformular classe de status pois está sendo usada para npc, player e placeables,
#e não faz sentido ter sistema de fome para objetos, ou talvez sim, é preciso pensar melhor na idéia
