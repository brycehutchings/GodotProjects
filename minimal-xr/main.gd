extends Node3D

var xr_interface: XRInterface
var msaa_timer: float = 0.0
const MSAA_TOGGLE_INTERVAL: float = 5.0

func _ready():
	xr_interface = XRServer.find_interface("OpenXR")
	if xr_interface and xr_interface.is_initialized():
		print("OpenXR initialized successfully")

		# Turn off v-sync!
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
		
		# Meta default resolution is potato level.
		xr_interface.render_target_size_multiplier = 1.5;

		# Change our main viewport to output to the HMD
		get_viewport().use_xr = true
	else:
		print("OpenXR not initialized, please check if your headset is connected")

func _process(delta: float) -> void:
	msaa_timer += delta
	if msaa_timer >= MSAA_TOGGLE_INTERVAL:
		msaa_timer = 0.0
		var vp := get_viewport()
		if vp.msaa_3d == Viewport.MSAA_DISABLED:
			vp.msaa_3d = Viewport.MSAA_2X
			print("MSAA 3D enabled (2x)")
		else:
			vp.msaa_3d = Viewport.MSAA_DISABLED
			print("MSAA 3D disabled")
