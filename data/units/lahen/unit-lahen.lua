DefineIcon({
	Name = "icon-lahen",
	Size = {46, 38},
	Frame = 0,
	File = GetCurrentLuaPath().."/ico_lahen.png"})

DefineUnitType("unit-lahen", {
	Name = _("Lahen"), NameSource = "Lahen",
	Image = {"file", GetCurrentLuaPath().."/unit_lahen.png", "size", {56, 56}},
	Shadow = {"file", GetCurrentLuaPath().."/unit_lahen_s.png", "size", {56, 56}},
	Animations = "animations-engineer",
	Icon = "icon-lahen",
	Flip = true,
	EnergyValue = 1600,
	MagmaValue = 800,
	MaxEnergyUtilizationRate = 40,
	MaxMagmaUtilizationRate = 20,
	HitPoints = 30,
	DrawLevel = 25,
	TileSize = {1, 1},
	BoxSize = {17, 28},
	SightRange = 6,
	ComputerReactionRange = 6,
	PersonReactionRange = 4,
	Armor = 3,
	BasicDamage = 0,
	PiercingDamage = 0,
	Missile = "missile-none",
	MaxAttackRange = 1,
	Priority = 50,
	Points = 30,
	Corpse = "unit-dead-lahen",
	Type = "land",
	RightMouseAction = "harvest",
	RepairRange = 1,
	AutoRepairRange = 5,
	CanTargetLand = true,
	Coward = true,
	Harvester = true,
	Organic = true,
	SelectableByRectangle = true,
	Sounds = {
		"selected", "engineer-selected",
		"acknowledge", "engineer-acknowledge",
		"ready", "engineer-ready",
		"help", "engineer-help",
		"dead", "engineer-die"}
})

DefineHumanCorpse("lahen", {56, 56}, true)
DefineAllow("unit-lahen", AllowAll)
