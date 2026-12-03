extends Node


class_name _clock_ticker


var _timer: Timer




signal hour_changed(hour: int )
signal season_changed(season: Season)
signal day_changed(day :Day)
signal month_changed(month: Month)





@export var hour: int = 0
@export var hour_duration : float  = 1.0
@export var current_day: Day
@export_range(1,365,1) var days_in_a_season: int = 1
@export var season: Season
@export var days: Array[Day] = []



@export var hours_in_a_day: int = 0
@export var day_index: int = 0
@export var season_index: int = 0
@export var months: Array[Month] = []
@export var current_month: Month
@export var current_season: Season
@export var seasons: Array[Season] = []
@export var month_index: int = 0

var days_into_season: int = 0
var days_into_months: int = 0




func _ready() -> void:
	_timer = Timer.new()
	
	_timer.wait_time = hour_duration
	_timer.timeout.connect(on_timer_timeout)
	add_child(_timer)
	_timer.start()
	
	
		
	if not months.is_empty():
		current_month = months[0]
	else:
		current_month = null
		
	
		
	if not days.is_empty():
		current_day = days[0]
	else:
		current_day = null
		
	if not seasons.is_empty():
		current_season = seasons[0]
	else:
		current_season= null
		
		
	
	
	
	
func on_timer_timeout():
	
	_advance_hour()
	_advance_season()
	_advance_month()
	
	
		
	
func set_hour(hour_set: int):
	if hour_set >=0 and hour_set <=23:
		hour = hour_set
	else: 
		push_error("Invalid hour must be between 0 and 23")
	
	
	
func change_day(day_changed_to: int) -> void:
	if day_changed_to < 0 or day_changed_to >= days.size():
		push_error("Invalid day value: %s" % day_changed_to)
		return

	current_day = days[day_changed_to]
	day_changed.emit(days[day_index])
			
			
func change_season(season_changed_to: int) -> void:
	if season_changed_to < 0 or season_changed_to >= seasons.size():
		push_error("Invalid season value: %s" % season_changed_to)
		return

	current_season = seasons[season_changed_to]
	season_changed.emit(season)
	
	
func change_month(month_index: int) -> void:
	current_month = months[month_index]
	
	month_changed.emit(current_month)
	
	



func set_hour_duration(duration: float) -> void:
	if duration <= 0.0:
		push_error("Hour duration must be greater than zero.")
		return
		
		
	hour_duration = duration
	_timer.wait_time = duration
	



func start_timer():
	_timer.start()
	
		
func stop_timer():
	_timer.stop()
		



func pause_time():
	_timer.paused = true

func time_resume():
	_timer.paused =false
	
func skip_hours(amount : int):
	hour = (hour + amount) % hours_in_a_day
	


func _advance_hour():
	
	if hour == hours_in_a_day -1:
			days_into_months +=1 
			days_into_season +=1 
			hour = 0
			if days != null:
				day_index = (day_index + 1) % days.size()
				current_day = days[day_index]
				
				
				day_changed.emit(days[day_index])
			else:
				pass
				
	else:
		hour +=1
			
	hour_changed.emit(hour)
	
func _advance_season():
	if seasons == null:
		pass
	if days_into_season >= days_in_a_season:
		season_index = (season_index + 1) % seasons.size()
		season_changed.emit(seasons[season_index])
		days_into_season= 0 
			
	
			
			
func _advance_month():
	if months == null:
		pass
	if days_into_months >= current_month.days_in_month:
		month_index = (month_index + 1) % months.size()
		month_changed.emit(months[month_index])
	
		
		
func is_clock_running():
	return not _timer.is_stopped() and not _timer.paused
