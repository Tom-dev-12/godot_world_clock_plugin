extends  Node2D

@onready var clock = $WorldClock
var time_event = Time_Event.new()


func test():
	print("passed")


func _ready() -> void:
	clock.hour_changed.connect(_on_hour_changed)
	clock.day_changed.connect(_on_day_changed)
	clock.season_changed.connect(_on_season_changed)
	time_event.initialise(clock)

	print("Clock test started")

func _on_hour_changed(hour: int) -> void:
	print("Hour changed: ", hour)

func _on_day_changed(day: Day):
	print(day.day_name) 


func _on_season_changed(season: Season) -> void:
	print("Season changed: ", season.season_name)
	
func _physics_process(_delta: float) -> void:
	time_event.time_event(3,null,null,null, test)
	
	
