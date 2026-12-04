# godot_world_clock_plugin
A world clock system for the Godot game engine which manages in game time
Please do let me know if you have any feedback, issues or questions about this plugin

Made in Godot 4.7.1

it is recommended that you download this tool from the Godot asset library 

set up:
-Install plugin from the godot asset libary via this link https://store.godotengine.org/asset/tom-moore/world-clock-manager/ or in the asset store in the godot game engine
-Once installed got to project -> project settings -> plugins
-Then find World Clock Manager and enable it 

Once installed:
-add the World Clock node into the scene
-adjust the time settings as you wish
-run the scene and then use the plugins signals and properties to integrate into your game

Here is some example code of a very basic setup of what the plugin offers:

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
        	time_event.time_event(3,null,null,null, test)
        	
        
        func _on_day_changed(day: Day):
        	print(day.day_name) 
        	
        
        
        func _on_season_changed(season: Season) -> void:
        	print("Season changed: ", season.season_name)
        	
        func _on_month_changed(month: Month) -> void:
        	print("Month changed: ", month.month_name)
        	print("Month index: " , month.month_index)
        	print("Days in Month: ", month.days_in_month)
	

This plugin is currently in early development and has more features and improvements planned
And feel welcome to contribute to this plugin







