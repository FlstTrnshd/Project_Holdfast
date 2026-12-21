extends Node3D

@onready var anim_player = $AnimationPlayer
func _ready() -> void:
	$Armature/Skeleton3D/Head_Attachment/Face_Plate.reparent($Armature/Skeleton3D/Head_Attachment, true)

func start_anim():
	anim_player.play("Idle")
	await anim_player.animation_finished
	anim_player.play("Ult_Windup")
	await anim_player.animation_finished
	anim_player.play("Ult")
	await anim_player.animation_finished
	anim_player.play("Ult")
	await anim_player.animation_finished
	anim_player.play("Ult")
	await anim_player.animation_finished
	anim_player.play("Ult_Winddown")
	await anim_player.animation_finished
	
func detach_mask():
	print("This is called")
	var mask = $Armature/Skeleton3D/Head_Attachment/Face_Plate
	mask.reparent($Armature/Skeleton3D/Hand_L_Attachment, true)

func attach_mask():
	print("This is also called")
	var mask = $Armature/Skeleton3D/Bone_004/Face_Plate
	mask.reparent($Armature/Skeleton3D/Head_Attachment, true)
