
extends Node2D

func _ready():
	randomize()

func _process(delta):
	cloud_control($Cloud)
	cloud_control($Cloud2)
	cloud_control($Cloud3)
	cloud_control($Cloud4)
	cloud_control($Cloud5)
	cloud_control($Cloud6)
	cloud_control($Cloud7)
	cloud_control($Cloud8)
func cloud_control(cloud):
	if cloud.position.y < -500:
		reset_cloud(cloud)
	if cloud.linear_velocity.y < -100:
		cloud.linear_velocity.y = -100
	if cloud.linear_velocity.x < -10:
		cloud.linear_velocity.x = -10
	if cloud.linear_velocity.x > 10:
		cloud.linear_velocity.x = 10
func reset_cloud(cloud):
	cloud.rotation = 0
	cloud.position = Vector2(randf_range(0, 950), 400)
	cloud.linear_velocity = Vector2(0, -randf_range(30, 100))
	cloud.angular_velocity = 0
func restart():
	reset_cloud($Cloud)
	$Cloud.position = Vector2(24, 1)
	reset_cloud($Cloud2)
	$Cloud2.position = Vector2(721, 1)
	reset_cloud($Cloud3)
	reset_cloud($Cloud4)
	reset_cloud($Cloud5)
	reset_cloud($Cloud6)
	reset_cloud($Cloud7)
	reset_cloud($Cloud8)
