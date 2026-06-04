extends Node

const SCREEN_WIDTH: int = 640
const SCREEN_HEIGHT: int = 360
var minimum_speed: float = 200.0
var maximum_speed: float = 450.0
var volume_level: float = 0.5
var score_limit: String = "5"

var rng: RandomNumberGenerator = RandomNumberGenerator.new()
