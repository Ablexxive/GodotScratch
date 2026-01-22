@tool
extends Node

# Video:
# https://www.youtube.com/watch?v=PrCza2z0Log

var teamName: String
var teamColor: Color

# Tells what to populate in the inspector
func _get_property_list() -> Array:
	var properties: Array = []

	properties.append({
		"name": "Team Category",
		"type": TYPE_NIL,
		"usage": PROPERTY_USAGE_CATEGORY,
		"hit_string": "team"
	})

# Just shows the properties, still need a var here to store - so the var teamName above
	properties.append({
		"name": "teamName",
		"type": TYPE_STRING,
		"usage": PROPERTY_USAGE_DEFAULT,
	})

	properties.append({
		"name": "teamColor",
		"type": TYPE_COLOR,
		"usage": PROPERTY_USAGE_DEFAULT,

	})

	return properties
