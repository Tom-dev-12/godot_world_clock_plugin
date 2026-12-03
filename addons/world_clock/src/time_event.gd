extends RefCounted

class_name Time_Event

var clock_ticker = _clock_ticker.new()

var _hour: int = 0
var _day: int = 0
var _month: int = 0
var _season: int = 0

func initialise(source) -> void:
	source.hour_changed.connect(change_hour)
	source.day_changed.connect(check_day)
	source.season_changed.connect(check_month)

func time_event(event_hour, event_day, event_month, event_season, function: Callable):
	if check_hour(event_hour) && check_day(event_day) && check_month(event_month) && check_season(event_season):
		function.call()
	


func check_hour(hour):
	
	if hour -1  == _hour:
		return true
		
func check_day(day):
	
	if day is not int:
		return true
	
	if day -1  == _day: 
		return true
		
func check_month(month):
	
	if month is not int:
		return true 
		
	if month == _month:
		return true
func check_season(season):
	
	if season is not int:
		return true
	
	if season == _season:
		return true
		
func change_hour(local_hour) -> void:
	_hour = local_hour
	
	
