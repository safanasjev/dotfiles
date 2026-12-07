--- @diagnostic disable: undefined-global

hl.config({
	general = {
		border_size = 0,
		gaps_in = 0,
		gaps_out = 0,
		resize_on_border = false,

		snap = {
			enabled = true,
			window_gap = 10,
			border_overlap = false,
			respect_gaps = false,
		},
	},
	animations = {
		enabled = false,
	},
	decoration = {
		blur = {
			enabled = false,
		},
	},
	input = {
		accel_profile = "flat",
		sensitivity = 0,
	},
})
