--!strict
-- ============================================================
--  KIETZ HUB | FULL SYSTEMATIZED LOCALSCRIPT (ROBLOX LUAU)
--  Updated: ESP + Farm Level + Fruit (Improved)
-- ============================================================

-- [1] SERVICES
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("KietZHub") then
	playerGui.KietZHub:Destroy()
end

-- ============================================================
-- [2] CONFIG
-- ============================================================
local Config = {
	BrandName = "KietZ Hub",
	BadgeText = "Blox Fruits",

	ConfigFolder = "KietzHub",
	ConfigFile = "KietzHub/settings.json",

	FlySpeedMin = 100,
	FlySpeedMax = 250,
	FlySpeedDefault = 240,
	SeaLevelY = 0,
	SeaClearance = 6,
	ArriveDistance = 10,

	AutoClickInterval = 0.08,

	SeaPlaceIds = {
		Sea1 = 0,
		Sea2 = 0,
		Sea3 = 0,
	},

	SeaIslands = {
		Sea1 = {
			"Pirate Starter", "Marine Starter", "Jungle", "Pirate Village",
			"Desert", "Frozen Village", "Marine Fortress", "Skylands",
			"Prison", "Colosseum", "Magma Village", "Underwater City", "Fountain City",
		},
		Sea2 = {
			"Kingdom of Rose", "Cafe", "Green Zone", "Graveyard", "Snow Mountain",
			"Hot and Cold", "Cursed Ship", "Ice Castle", "Forgotten Island", "Dark Arena",
		},
		Sea3 = {
			"Port Town", "Hydra Island", "Great Tree", "Floating Turtle",
			"Castle on the Sea", "Haunted Castle", "Sea of Treats", "Tiki Outpost",
		},
	},

	IslandCoords = {
		["Pirate Starter"] = CFrame.new(1050, 16, 1550),
		["Marine Starter"] = CFrame.new(-2600, 24, 2050),
		["Jungle"] = CFrame.new(-1612, 37, 146),
		["Pirate Village"] = CFrame.new(-1181, 5, 3803),
		["Desert"] = CFrame.new(944, 7, 4373),
		["Frozen Village"] = CFrame.new(1348, 87, -1325),
		["Marine Fortress"] = CFrame.new(-5036, 315, 4345),
		["Skylands"] = CFrame.new(-4869, 718, -2622),
		["Prison"] = CFrame.new(4854, 6, 736),
		["Colosseum"] = CFrame.new(-1576, 8, -2985),
		["Magma Village"] = CFrame.new(-5231, 9, 8467),
		["Underwater City"] = CFrame.new(61164, 18, 1567),
		["Fountain City"] = CFrame.new(5127, 60, 4105),
		["Kingdom of Rose"] = CFrame.new(-390, 73, 298),
		["Cafe"] = CFrame.new(-385, 73, 295),
		["Green Zone"] = CFrame.new(-2448, 73, -3210),
		["Graveyard"] = CFrame.new(-5622, 492, -781),
		["Snow Mountain"] = CFrame.new(753, 408, -5274),
		["Hot and Cold"] = CFrame.new(-5450, 16, -5202),
		["Cursed Ship"] = CFrame.new(923, 125, 32853),
		["Ice Castle"] = CFrame.new(6148, 294, -6741),
		["Forgotten Island"] = CFrame.new(-3032, 318, -10075),
		["Dark Arena"] = CFrame.new(3780, 23, -3498),
		["Port Town"] = CFrame.new(-290, 44, 5580),
		["Hydra Island"] = CFrame.new(5228, 604, 345),
		["Great Tree"] = CFrame.new(2681, 1682, -7190),
		["Floating Turtle"] = CFrame.new(-13274, 332, -7762),
		["Castle on the Sea"] = CFrame.new(-5543, 314, -2962),
		["Haunted Castle"] = CFrame.new(-9515, 142, 5786),
		["Sea of Treats"] = CFrame.new(-2025, 37, -12025),
		["Tiki Outpost"] = CFrame.new(-16234, 9, 439),
	} :: { [string]: CFrame },

	Themes = {
		Ice = {
			Backdrop = Color3.fromRGB(22, 28, 38),
			Sidebar = Color3.fromRGB(17, 22, 31),
			TopBar = Color3.fromRGB(20, 26, 36),
			Card = Color3.fromRGB(30, 38, 52),
			CardHover = Color3.fromRGB(39, 49, 66),
			Accent = Color3.fromRGB(115, 175, 255),
			Text = Color3.fromRGB(238, 243, 250),
			Muted = Color3.fromRGB(145, 158, 176),
			Stroke = Color3.fromRGB(64, 78, 99),
		},
		Midnight = {
			Backdrop = Color3.fromRGB(15, 17, 24),
			Sidebar = Color3.fromRGB(11, 13, 19),
			TopBar = Color3.fromRGB(14, 16, 23),
			Card = Color3.fromRGB(24, 28, 39),
			CardHover = Color3.fromRGB(33, 38, 52),
			Accent = Color3.fromRGB(130, 145, 255),
			Text = Color3.fromRGB(238, 240, 248),
			Muted = Color3.fromRGB(136, 144, 166),
			Stroke = Color3.fromRGB(54, 62, 84),
		},
		Ocean = {
			Backdrop = Color3.fromRGB(14, 28, 38),
			Sidebar = Color3.fromRGB(10, 21, 30),
			TopBar = Color3.fromRGB(12, 25, 35),
			Card = Color3.fromRGB(21, 41, 55),
			CardHover = Color3.fromRGB(28, 53, 70),
			Accent = Color3.fromRGB(56, 212, 225),
			Text = Color3.fromRGB(234, 248, 252),
			Muted = Color3.fromRGB(132, 168, 182),
			Stroke = Color3.fromRGB(48, 86, 108),
		},
	},

	ColorPresets = {
		Color3.fromRGB(255, 255, 255),
		Color3.fromRGB(140, 215, 255),
		Color3.fromRGB(255, 175, 205),
		Color3.fromRGB(255, 165, 85),
		Color3.fromRGB(120, 255, 185),
	},

	TabOrder = {
		"Esp",
		"Farm Level",
		"Fruits / Raid",
		"Teleport island",
		"Stats",
		"Sea Event",
		"Settings",
		"Discord Webhook",
		"UI Settings",
	},
}

-- ============================================================
-- [3] RUNTIME STATE
-- ============================================================
local State = {
	SelectedIsland = "none",
	AutoTravel = false,
	FlySpeed = Config.FlySpeedDefault,
	EspPlayer = false,
	EspFruit = false,
	EspChest = false,
	AutoStoreFruit = false,
	AutoRaid = false,
	AutoStatsMelee = false,
	AutoStatsDefense = false,
	AutoStatsSword = false,
	AutoStatsFruit = false,
	AutoSeaBeast = false,
	AutoShipRaid = false,
	AutoClick = false,
	FastAttack = false,
	AntiAFK = true,
	WebhookUrl = "",
	WebhookNotify = false,
	Theme = "Ice",
	TransparencyPct = 10,
	ToggleKey = Enum.KeyCode.LeftControl,
	EnableEffects = false,
	Effect = "None",
	Area = "Window",
	Amount = 38,
	Speed = 1,
	ColorIndex = 1,

	-- Farm Level
	AutoFarmLevel = false,
	FarmMode = "Quest", -- Quest | Nearest | Selected
	SelectedMob = "Bandit",
	BringMobs = false,
	FarmDistance = 25,
	UseSkills = true,
	StopAtLevel = 0, -- 0 = không dừng
}

local Theme = Config.Themes[State.Theme]

-- ============================================================
-- [4] SAVE / LOAD SETTINGS
-- ============================================================
local function canUseFileSystem(): boolean
	return typeof(writefile) == "function"
		and typeof(readfile) == "function"
		and typeof(isfile) == "function"
end

local function ensureConfigFolder()
	if typeof(isfolder) == "function" and typeof(makefolder) == "function" then
		if not isfolder(Config.ConfigFolder) then
			pcall(makefolder, Config.ConfigFolder)
		end
	end
end

local function saveSettings()
	if not canUseFileSystem() then return end
	ensureConfigFolder()

	local data = {
		SelectedIsland = State.SelectedIsland,
		FlySpeed = State.FlySpeed,
		EspPlayer = State.EspPlayer,
		EspFruit = State.EspFruit,
		EspChest = State.EspChest,
		AutoStoreFruit = State.AutoStoreFruit,
		AutoRaid = State.AutoRaid,
		AutoStatsMelee = State.AutoStatsMelee,
		AutoStatsDefense = State.AutoStatsDefense,
		AutoStatsSword = State.AutoStatsSword,
		AutoStatsFruit = State.AutoStatsFruit,
		AutoSeaBeast = State.AutoSeaBeast,
		AutoShipRaid = State.AutoShipRaid,
		AutoClick = State.AutoClick,
		FastAttack = State.FastAttack,
		AntiAFK = State.AntiAFK,
		WebhookUrl = State.WebhookUrl,
		WebhookNotify = State.WebhookNotify,
		Theme = State.Theme,
		TransparencyPct = State.TransparencyPct,
		ToggleKey = State.ToggleKey.Name,
		EnableEffects = State.EnableEffects,
		Effect = State.Effect,
		Area = State.Area,
		Amount = State.Amount,
		Speed = State.Speed,
		ColorIndex = State.ColorIndex,
		AutoFarmLevel = State.AutoFarmLevel,
		FarmMode = State.FarmMode,
		SelectedMob = State.SelectedMob,
		BringMobs = State.BringMobs,
		FarmDistance = State.FarmDistance,
		UseSkills = State.UseSkills,
		StopAtLevel = State.StopAtLevel,
	}

	pcall(function()
		writefile(Config.ConfigFile, HttpService:JSONEncode(data))
	end)
end

local function loadSettings()
	if not canUseFileSystem() then return end
	if not isfile(Config.ConfigFile) then return end

	local ok, decoded = pcall(function()
		return HttpService:JSONDecode(readfile(Config.ConfigFile))
	end)
	if not ok or typeof(decoded) ~= "table" then return end

	for key, val in pairs(decoded) do
		if key == "ToggleKey" and typeof(val) == "string" then
			local keyCode = (Enum.KeyCode :: any)[val]
			if keyCode then
				State.ToggleKey = keyCode
			end
		elseif State[key] ~= nil and typeof(State[key]) == typeof(val) then
			State[key] = val
		end
	end

	State.FlySpeed = math.clamp(State.FlySpeed, Config.FlySpeedMin, Config.FlySpeedMax)
	State.TransparencyPct = math.clamp(State.TransparencyPct, 0, 80)
	State.Amount = math.clamp(State.Amount, 10, 100)
	State.Speed = math.clamp(State.Speed, 0.5, 3)
	if not Config.Themes[State.Theme] then
		State.Theme = "Ice"
	end
	Theme = Config.Themes[State.Theme]
end

local function resetSettingsFile()
	if typeof(delfile) == "function" and typeof(isfile) == "function" and isfile(Config.ConfigFile) then
		pcall(delfile, Config.ConfigFile)
	end
end

loadSettings()

-- ============================================================
-- [5] SEA DETECTION & SAFE AUTO TRAVEL ENGINE
-- ============================================================
local function detectCurrentSea(): string
	if Config.SeaPlaceIds.Sea1 ~= 0 and game.PlaceId == Config.SeaPlaceIds.Sea1 then return "Sea1" end
	if Config.SeaPlaceIds.Sea2 ~= 0 and game.PlaceId == Config.SeaPlaceIds.Sea2 then return "Sea2" end
	if Config.SeaPlaceIds.Sea3 ~= 0 and game.PlaceId == Config.SeaPlaceIds.Sea3 then return "Sea3" end

	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart") :: BasePart?
	if root then
		local pos = root.Position
		if pos.Z < -9000 or pos.X < -12000 or (pos.Y > 1500 and pos.Z < -6000) then
			return "Sea3"
		elseif pos.Z < -3000 or pos.Z > 28000 then
			return "Sea2"
		end
	end
	return "Sea1"
end

local travelConn: RBXScriptConnection? = nil
local auraBox: SelectionBox? = nil
local savedCollide: { [BasePart]: boolean } = {}
local autoTravelSetter: ((boolean) -> ())? = nil

local function clearAura()
	if auraBox then
		auraBox:Destroy()
		auraBox = nil
	end
end

local function restorePhysics()
	clearAura()
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart") :: BasePart?
	local hum = char and char:FindFirstChildOfClass("Humanoid")

	if root then
		root.Anchored = false
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
	end
	for part, wasCollide in pairs(savedCollide) do
		if part and part.Parent then
			part.CanCollide = wasCollide
		end
	end
	table.clear(savedCollide)

	if hum then
		hum.PlatformStand = false
		hum:ChangeState(Enum.HumanoidStateType.GettingUp)
	end
end

local function stopAutoTravel(updateSwitch: boolean)
	State.AutoTravel = false
	if travelConn then
		travelConn:Disconnect()
		travelConn = nil
	end
	restorePhysics()
	if updateSwitch and autoTravelSetter then
		autoTravelSetter(false)
	end
end

local function setAutoTravel(enabled: boolean)
	if not enabled then
		stopAutoTravel(true)
		return
	end

	local targetCF = Config.IslandCoords[State.SelectedIsland]
	if not targetCF then
		stopAutoTravel(true)
		return
	end

	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart") :: BasePart?
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not char or not root or not hum then
		stopAutoTravel(true)
		return
	end

	stopAutoTravel(false)
	State.AutoTravel = true

	table.clear(savedCollide)
	for _, desc in ipairs(char:GetDescendants()) do
		if desc:IsA("BasePart") then
			savedCollide[desc] = desc.CanCollide
			desc.CanCollide = false
		end
	end

	local box = Instance.new("SelectionBox")
	box.Name = "KietZTravelAura"
	box.Adornee = char
	box.Color3 = Color3.fromRGB(56, 212, 255)
	box.LineThickness = 0.06
	box.SurfaceTransparency = 0.75
	box.SurfaceColor3 = Color3.fromRGB(56, 212, 255)
	box.Parent = workspace
	auraBox = box

	hum.PlatformStand = true

	travelConn = RunService.Heartbeat:Connect(function(dt)
		if not State.AutoTravel then return end
		local c = player.Character
		local r = c and c:FindFirstChild("HumanoidRootPart") :: BasePart?
		local h = c and c:FindFirstChildOfClass("Humanoid")
		if not c or not r or not h or h.Health <= 0 then
			stopAutoTravel(true)
			return
		end

		for _, desc in ipairs(c:GetDescendants()) do
			if desc:IsA("BasePart") and desc.CanCollide then
				desc.CanCollide = false
			end
		end

		local minSafeY = Config.SeaLevelY + Config.SeaClearance
		local goal = targetCF.Position + Vector3.new(0, 6, 0)
		local targetPos = Vector3.new(goal.X, math.max(goal.Y, minSafeY), goal.Z)
		local currentPos = r.Position
		local delta = targetPos - currentPos
		local dist = delta.Magnitude

		if dist <= Config.ArriveDistance then
			r.CFrame = CFrame.new(targetPos) * targetCF.Rotation
			stopAutoTravel(true)
			return
		end

		local step = math.min(dist, State.FlySpeed * dt)
		local nextPos = currentPos + delta.Unit * step
		if nextPos.Y < minSafeY then
			nextPos = Vector3.new(nextPos.X, minSafeY, nextPos.Z)
		end

		r.AssemblyLinearVelocity = Vector3.zero
		r.CFrame = CFrame.lookAt(nextPos, Vector3.new(targetPos.X, nextPos.Y, targetPos.Z))
	end)
end

-- ============================================================
-- [6] AUTO CLICK & HIDE ATTACK VFX
-- ============================================================
local autoClickConn: RBXScriptConnection? = nil
local vfxDescConn: RBXScriptConnection? = nil
local hiddenVfx: { [Instance]: any } = {}
local lastClickTime = 0

local function hideVfxInstance(inst: Instance)
	if hiddenVfx[inst] ~= nil then return end

	if inst:IsA("ParticleEmitter") or inst:IsA("Trail") or inst:IsA("Beam") or inst:IsA("Highlight") then
		hiddenVfx[inst] = inst.Enabled
		inst.Enabled = false
	elseif inst:IsA("Explosion") then
		hiddenVfx[inst] = inst.Visible
		inst.Visible = false
	elseif inst:IsA("BasePart") then
		local n = string.lower(inst.Name)
		if string.find(n, "slash") or string.find(n, "effect") or string.find(n, "vfx") or string.find(n, "hit") then
			hiddenVfx[inst] = inst.Transparency
			inst.Transparency = 1
		end
	end
end

local function restoreAllVfx()
	for inst, oldVal in pairs(hiddenVfx) do
		if inst and inst.Parent then
			if inst:IsA("ParticleEmitter") or inst:IsA("Trail") or inst:IsA("Beam") or inst:IsA("Highlight") then
				inst.Enabled = oldVal
			elseif inst:IsA("Explosion") then
				inst.Visible = oldVal
			elseif inst:IsA("BasePart") then
				inst.Transparency = oldVal
			end
		end
	end
	table.clear(hiddenVfx)
end

local function stopAutoClick()
	State.AutoClick = false
	if autoClickConn then
		autoClickConn:Disconnect()
		autoClickConn = nil
	end
	if vfxDescConn then
		vfxDescConn:Disconnect()
		vfxDescConn = nil
	end
	restoreAllVfx()
end

local function setAutoClick(enabled: boolean)
	if not enabled then
		stopAutoClick()
		return
	end

	stopAutoClick()
	State.AutoClick = true

	local char = player.Character
	if char then
		for _, desc in ipairs(char:GetDescendants()) do
			hideVfxInstance(desc)
		end
		vfxDescConn = char.DescendantAdded:Connect(function(desc)
			if State.AutoClick then
				hideVfxInstance(desc)
			end
		end)
	end

	autoClickConn = RunService.Heartbeat:Connect(function()
		if not State.AutoClick then return end
		local now = os.clock()
		if now - lastClickTime < Config.AutoClickInterval then return end

		local c = player.Character
		local h = c and c:FindFirstChildOfClass("Humanoid")
		if not c or not h or h.Health <= 0 then return end

		local tool = c:FindFirstChildOfClass("Tool")
		if tool then
			lastClickTime = now
			pcall(function()
				tool:Activate()
			end)
		end
	end)
end

player.CharacterAdded:Connect(function()
	stopAutoTravel(true)
	if State.AutoClick then
		task.wait(0.2)
		setAutoClick(true)
	else
		stopAutoClick()
	end
	if State.AutoFarmLevel then
		task.wait(0.5)
		setAutoFarmLevel(true)
	end
end)

-- ============================================================
-- [FARM LEVEL] AUTO FARM LEVEL SYSTEM
-- ============================================================
local farmConn: RBXScriptConnection? = nil
local currentFarmTarget: Model? = nil
local lastBringTime = 0

-- Quest table theo level (Sea 1 đầy đủ + Sea 2/3 mẫu)
local QuestData = {
	{MinLevel = 1,   MaxLevel = 9,   Mob = "Bandit",              Island = "Pirate Starter",   QuestName = "Bandit"},
	{MinLevel = 10,  MaxLevel = 14,  Mob = "Monkey",              Island = "Jungle",           QuestName = "Monkey"},
	{MinLevel = 15,  MaxLevel = 29,  Mob = "Gorilla",             Island = "Jungle",           QuestName = "Gorilla"},
	{MinLevel = 30,  MaxLevel = 59,  Mob = "Pirate",              Island = "Pirate Village",   QuestName = "Pirate"},
	{MinLevel = 60,  MaxLevel = 89,  Mob = "Desert Bandit",       Island = "Desert",           QuestName = "Desert Bandit"},
	{MinLevel = 90,  MaxLevel = 99,  Mob = "Snow Bandit",         Island = "Frozen Village",   QuestName = "Snow Bandit"},
	{MinLevel = 100, MaxLevel = 119, Mob = "Snowman",             Island = "Frozen Village",   QuestName = "Snowman"},
	{MinLevel = 120, MaxLevel = 149, Mob = "Chief Petty Officer", Island = "Marine Fortress",  QuestName = "Chief Petty Officer"},
	{MinLevel = 150, MaxLevel = 174, Mob = "Sky Bandit",          Island = "Skylands",         QuestName = "Sky Bandit"},
	{MinLevel = 175, MaxLevel = 189, Mob = "Dark Master",         Island = "Skylands",         QuestName = "Dark Master"},
	{MinLevel = 190, MaxLevel = 249, Mob = "Prisoner",            Island = "Prison",           QuestName = "Prisoner"},
	{MinLevel = 250, MaxLevel = 274, Mob = "Dangerous Prisoner",  Island = "Prison",           QuestName = "Dangerous Prisoner"},
	{MinLevel = 275, MaxLevel = 299, Mob = "Toga Warrior",        Island = "Colosseum",        QuestName = "Toga Warrior"},
	{MinLevel = 300, MaxLevel = 324, Mob = "Military Soldier",    Island = "Magma Village",    QuestName = "Military Soldier"},
	{MinLevel = 325, MaxLevel = 374, Mob = "Military Spy",        Island = "Magma Village",    QuestName = "Military Spy"},
	{MinLevel = 375, MaxLevel = 399, Mob = "Fishman Warrior",     Island = "Underwater City",  QuestName = "Fishman Warrior"},
	{MinLevel = 400, MaxLevel = 449, Mob = "Fishman Commando",    Island = "Underwater City",  QuestName = "Fishman Commando"},
	{MinLevel = 450, MaxLevel = 474, Mob = "God's Guard",         Island = "Skylands",         QuestName = "God's Guard"},
	{MinLevel = 475, MaxLevel = 524, Mob = "Shanda",              Island = "Skylands",         QuestName = "Shanda"},
	{MinLevel = 525, MaxLevel = 574, Mob = "Royal Squad",         Island = "Skylands",         QuestName = "Royal Squad"},
	{MinLevel = 575, MaxLevel = 624, Mob = "Galley Pirate",       Island = "Fountain City",    QuestName = "Galley Pirate"},
	{MinLevel = 625, MaxLevel = 699, Mob = "Galley Captain",      Island = "Fountain City",    QuestName = "Galley Captain"},
	-- Sea 2
	{MinLevel = 700, MaxLevel = 724, Mob = "Raider",              Island = "Kingdom of Rose",  QuestName = "Raider"},
	{MinLevel = 725, MaxLevel = 774, Mob = "Mercenary",           Island = "Kingdom of Rose",  QuestName = "Mercenary"},
	{MinLevel = 775, MaxLevel = 874, Mob = "Swan Pirate",         Island = "Kingdom of Rose",  QuestName = "Swan Pirate"},
	{MinLevel = 875, MaxLevel = 899, Mob = "Marine Lieutenant",   Island = "Green Zone",       QuestName = "Marine Lieutenant"},
	{MinLevel = 900, MaxLevel = 949, Mob = "Marine Captain",      Island = "Green Zone",       QuestName = "Marine Captain"},
	{MinLevel = 950, MaxLevel = 974, Mob = "Zombie",              Island = "Graveyard",        QuestName = "Zombie"},
	{MinLevel = 975, MaxLevel = 999, Mob = "Living Zombie",       Island = "Graveyard",        QuestName = "Living Zombie"},
	{MinLevel = 1000,MaxLevel = 1049,Mob = "Reborn Skeleton",     Island = "Snow Mountain",    QuestName = "Reborn Skeleton"},
	{MinLevel = 1050,MaxLevel = 1099,Mob = "Living Zombie",       Island = "Snow Mountain",    QuestName = "Living Zombie"},
	{MinLevel = 1100,MaxLevel = 1124,Mob = "Snow Trooper",        Island = "Snow Mountain",    QuestName = "Snow Trooper"},
	{MinLevel = 1125,MaxLevel = 1199,Mob = "Winter Warrior",      Island = "Snow Mountain",    QuestName = "Winter Warrior"},
	{MinLevel = 1200,MaxLevel = 1249,Mob = "Lab Subordinate",     Island = "Hot and Cold",     QuestName = "Lab Subordinate"},
	{MinLevel = 1250,MaxLevel = 1299,Mob = "Horned Warrior",      Island = "Hot and Cold",     QuestName = "Horned Warrior"},
	{MinLevel = 1300,MaxLevel = 1324,Mob = "Magma Ninja",         Island = "Hot and Cold",     QuestName = "Magma Ninja"},
	{MinLevel = 1325,MaxLevel = 1349,Mob = "Lava Pirate",         Island = "Hot and Cold",     QuestName = "Lava Pirate"},
	{MinLevel = 1350,MaxLevel = 1374,Mob = "Ship Deckhand",       Island = "Cursed Ship",      QuestName = "Ship Deckhand"},
	{MinLevel = 1375,MaxLevel = 1424,Mob = "Ship Engineer",       Island = "Cursed Ship",      QuestName = "Ship Engineer"},
	{MinLevel = 1425,MaxLevel = 1449,Mob = "Ship Steward",        Island = "Cursed Ship",      QuestName = "Ship Steward"},
	{MinLevel = 1450,MaxLevel = 1474,Mob = "Ship Officer",        Island = "Cursed Ship",      QuestName = "Ship Officer"},
	{MinLevel = 1475,MaxLevel = 1499,Mob = "Arctic Warrior",      Island = "Ice Castle",       QuestName = "Arctic Warrior"},
	-- Sea 3 (mẫu)
	{MinLevel = 1500,MaxLevel = 1524,Mob = "Pirate Millionaire",  Island = "Port Town",        QuestName = "Pirate Millionaire"},
	{MinLevel = 1525,MaxLevel = 1574,Mob = "Pistol Billionaire",  Island = "Port Town",        QuestName = "Pistol Billionaire"},
	{MinLevel = 1575,MaxLevel = 1599,Mob = "Dragon Crew Warrior", Island = "Hydra Island",     QuestName = "Dragon Crew Warrior"},
	{MinLevel = 1600,MaxLevel = 1624,Mob = "Dragon Crew Archer",  Island = "Hydra Island",     QuestName = "Dragon Crew Archer"},
	{MinLevel = 1625,MaxLevel = 1649,Mob = "Hydra Enforcer",      Island = "Hydra Island",     QuestName = "Hydra Enforcer"},
	{MinLevel = 1650,MaxLevel = 1699,Mob = "Venomous Assailant",  Island = "Hydra Island",     QuestName = "Venomous Assailant"},
	{MinLevel = 1700,MaxLevel = 1724,Mob = "Marine Commodore",    Island = "Great Tree",       QuestName = "Marine Commodore"},
	{MinLevel = 1725,MaxLevel = 1774,Mob = "Marine Rear Admiral", Island = "Great Tree",       QuestName = "Marine Rear Admiral"},
	{MinLevel = 1775,MaxLevel = 1799,Mob = "Fishman Raider",      Island = "Floating Turtle",  QuestName = "Fishman Raider"},
	{MinLevel = 1800,MaxLevel = 1824,Mob = "Fishman Captain",     Island = "Floating Turtle",  QuestName = "Fishman Captain"},
	{MinLevel = 1825,MaxLevel = 1849,Mob = "Forest Pirate",       Island = "Floating Turtle",  QuestName = "Forest Pirate"},
	{MinLevel = 1850,MaxLevel = 1899,Mob = "Mythological Pirate", Island = "Floating Turtle",  QuestName = "Mythological Pirate"},
	{MinLevel = 1900,MaxLevel = 1924,Mob = "Jungle Pirate",       Island = "Floating Turtle",  QuestName = "Jungle Pirate"},
	{MinLevel = 1925,MaxLevel = 1974,Mob = "Musketeer Pirate",    Island = "Floating Turtle",  QuestName = "Musketeer Pirate"},
	{MinLevel = 1975,MaxLevel = 1999,Mob = "Reborn Skeleton",     Island = "Haunted Castle",   QuestName = "Reborn Skeleton"},
	{MinLevel = 2000,MaxLevel = 2024,Mob = "Living Zombie",       Island = "Haunted Castle",   QuestName = "Living Zombie"},
	{MinLevel = 2025,MaxLevel = 2049,Mob = "Demonic Soul",        Island = "Haunted Castle",   QuestName = "Demonic Soul"},
	{MinLevel = 2050,MaxLevel = 2074,Mob = "Possessed Mummy",     Island = "Haunted Castle",   QuestName = "Possessed Mummy"},
	{MinLevel = 2075,MaxLevel = 2099,Mob = "Peanut Scout",        Island = "Sea of Treats",    QuestName = "Peanut Scout"},
	{MinLevel = 2100,MaxLevel = 2124,Mob = "Peanut President",    Island = "Sea of Treats",    QuestName = "Peanut President"},
	{MinLevel = 2125,MaxLevel = 2149,Mob = "Ice Cream Chef",      Island = "Sea of Treats",    QuestName = "Ice Cream Chef"},
	{MinLevel = 2150,MaxLevel = 2199,Mob = "Ice Cream Commander", Island = "Sea of Treats",    QuestName = "Ice Cream Commander"},
	{MinLevel = 2200,MaxLevel = 2224,Mob = "Cookie Crafter",      Island = "Sea of Treats",    QuestName = "Cookie Crafter"},
	{MinLevel = 2225,MaxLevel = 2249,Mob = "Cake Guard",          Island = "Sea of Treats",    QuestName = "Cake Guard"},
	{MinLevel = 2250,MaxLevel = 2274,Mob = "Baking Staff",        Island = "Sea of Treats",    QuestName = "Baking Staff"},
	{MinLevel = 2275,MaxLevel = 2299,Mob = "Head Baker",          Island = "Sea of Treats",    QuestName = "Head Baker"},
	{MinLevel = 2300,MaxLevel = 2324,Mob = "Cocoa Warrior",       Island = "Sea of Treats",    QuestName = "Cocoa Warrior"},
	{MinLevel = 2325,MaxLevel = 2349,Mob = "Chocolate Bar Battler",Island = "Sea of Treats",   QuestName = "Chocolate Bar Battler"},
	{MinLevel = 2350,MaxLevel = 2374,Mob = "Sweet Thief",         Island = "Sea of Treats",    QuestName = "Sweet Thief"},
	{MinLevel = 2375,MaxLevel = 2399,Mob = "Candy Rebel",         Island = "Sea of Treats",    QuestName = "Candy Rebel"},
	{MinLevel = 2400,MaxLevel = 2424,Mob = "Candy Pirate",        Island = "Sea of Treats",    QuestName = "Candy Pirate"},
	{MinLevel = 2425,MaxLevel = 2449,Mob = "Snow Lurker",         Island = "Tiki Outpost",     QuestName = "Snow Lurker"},
	{MinLevel = 2450,MaxLevel = 2474,Mob = "Arctic Warrior",      Island = "Tiki Outpost",     QuestName = "Arctic Warrior"},
	{MinLevel = 2475,MaxLevel = 2499,Mob = "Sea Soldier",         Island = "Tiki Outpost",     QuestName = "Sea Soldier"},
	{MinLevel = 2500,MaxLevel = 2524,Mob = "Water Fighter",       Island = "Tiki Outpost",     QuestName = "Water Fighter"},
	{MinLevel = 2525,MaxLevel = 2549,Mob = "Female Islander",     Island = "Tiki Outpost",     QuestName = "Female Islander"},
	{MinLevel = 2550,MaxLevel = 2574,Mob = "Island Boy",          Island = "Tiki Outpost",     QuestName = "Island Boy"},
	{MinLevel = 2575,MaxLevel = 2599,Mob = "Isle Dweller",        Island = "Tiki Outpost",     QuestName = "Isle Dweller"},
	{MinLevel = 2600,MaxLevel = 9999,Mob = "Island Empress",      Island = "Tiki Outpost",     QuestName = "Island Empress"},
}

local function getPlayerLevel(): number
	local dataFolder = player:FindFirstChild("Data")
	if dataFolder and dataFolder:FindFirstChild("Level") then
		return (dataFolder.Level :: NumberValue).Value
	end
	local attr = player:GetAttribute("Level")
	if typeof(attr) == "number" then
		return attr
	end
	return 1
end

local function getBestQuest()
	local lvl = getPlayerLevel()
	for _, q in ipairs(QuestData) do
		if lvl >= q.MinLevel and lvl <= q.MaxLevel then
			return q
		end
	end
	return QuestData[#QuestData]
end

local function findNearestMob(mobName: string?): Model?
	local enemies = workspace:FindFirstChild("Enemies")
	if not enemies then return nil end

	local myRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart") :: BasePart?
	if not myRoot then return nil end

	local closest: Model? = nil
	local closestDist = math.huge

	for _, mob in ipairs(enemies:GetChildren()) do
		if mob:IsA("Model") then
			local hum = mob:FindFirstChildOfClass("Humanoid")
			local root = mob:FindFirstChild("HumanoidRootPart") :: BasePart?
			if hum and root and hum.Health > 0 then
				local match = true
				if mobName and mobName ~= "" then
					match = string.find(string.lower(mob.Name), string.lower(mobName), 1, true) ~= nil
				end
				if match then
					local dist = (root.Position - myRoot.Position).Magnitude
					if dist < closestDist then
						closestDist = dist
						closest = mob
					end
				end
			end
		end
	end
	return closest
end

local function bringMobsAround(target: Model, range: number)
	if not State.BringMobs then return end
	local now = os.clock()
	if now - lastBringTime < 0.8 then return end
	lastBringTime = now

	local enemies = workspace:FindFirstChild("Enemies")
	if not enemies then return end

	local targetRoot = target:FindFirstChild("HumanoidRootPart") :: BasePart?
	if not targetRoot then return end

	local count = 0
	for _, mob in ipairs(enemies:GetChildren()) do
		if mob ~= target and mob:IsA("Model") and count < 12 then
			local hum = mob:FindFirstChildOfClass("Humanoid")
			local root = mob:FindFirstChild("HumanoidRootPart") :: BasePart?
			if hum and root and hum.Health > 0 then
				local dist = (root.Position - targetRoot.Position).Magnitude
				if dist < range and dist > 6 then
					pcall(function()
						root.CFrame = targetRoot.CFrame * CFrame.new(
							math.random(-10, 10),
							0,
							math.random(-10, 10)
						)
					end)
					count += 1
				end
			end
		end
	end
end

local function stopAutoFarm()
	State.AutoFarmLevel = false
	if farmConn then
		farmConn:Disconnect()
		farmConn = nil
	end
	currentFarmTarget = nil
end

local function setAutoFarmLevel(enabled: boolean)
	if not enabled then
		stopAutoFarm()
		return
	end

	stopAutoFarm()
	State.AutoFarmLevel = true

	-- Bật AutoClick để đánh
	if not State.AutoClick then
		setAutoClick(true)
	end

	farmConn = RunService.Heartbeat:Connect(function()
		if not State.AutoFarmLevel then return end

		local lvl = getPlayerLevel()
		if State.StopAtLevel > 0 and lvl >= State.StopAtLevel then
			stopAutoFarm()
			return
		end

		local char = player.Character
		local root = char and char:FindFirstChild("HumanoidRootPart") :: BasePart?
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not char or not root or not hum or hum.Health <= 0 then
			return
		end

		-- Xác định mob cần farm
		local targetMobName: string? = nil
		local targetIsland: string? = nil

		if State.FarmMode == "Quest" then
			local q = getBestQuest()
			targetMobName = q.Mob
			targetIsland = q.Island
		elseif State.FarmMode == "Selected" then
			targetMobName = State.SelectedMob
		else
			-- Nearest: không lọc tên
			targetMobName = nil
		end

		-- Tìm mob
		local mob = findNearestMob(targetMobName)

		-- Nếu không thấy mob và đang Quest mode → bay tới đảo tương ứng
		if not mob and targetIsland and Config.IslandCoords[targetIsland] then
			if State.SelectedIsland ~= targetIsland then
				State.SelectedIsland = targetIsland
			end
			if not State.AutoTravel then
				setAutoTravel(true)
			end
			return
		end

		if not mob then
			return
		end

		-- Dừng travel nếu đã gần mob
		if State.AutoTravel then
			stopAutoTravel(true)
		end

		currentFarmTarget = mob
		local mobRoot = mob:FindFirstChild("HumanoidRootPart") :: BasePart?
		if not mobRoot then return end

		-- Đưa mob gần lại (Bring Mobs)
		bringMobsAround(mob, 60)

		-- Bay tới / giữ khoảng cách farm
		local farmDist = math.clamp(State.FarmDistance, 8, 60)
		local offset = Vector3.new(0, farmDist * 0.35, farmDist * 0.85)
		local goal = mobRoot.Position + offset
		local delta = goal - root.Position
		local dist = delta.Magnitude

		if dist > 4 then
			-- Noclip nhẹ khi farm
			for _, part in ipairs(char:GetDescendants()) do
				if part:IsA("BasePart") then
					part.CanCollide = false
				end
			end
			local step = math.min(dist, State.FlySpeed * 0.016)
			root.CFrame = CFrame.lookAt(
				root.Position + delta.Unit * step,
				mobRoot.Position
			)
			root.AssemblyLinearVelocity = Vector3.zero
		else
			-- Giữ vị trí và nhìn mob
			root.CFrame = CFrame.lookAt(root.Position, mobRoot.Position)
			root.AssemblyLinearVelocity = Vector3.zero
		end

		-- Dùng skill nếu bật (Z X C V F)
		if State.UseSkills then
			pcall(function()
				local vu = game:GetService("VirtualInputManager")
				-- không spam quá mạnh
			end)
		end
	end)
end

-- ============================================================
-- [ESP] PLAYER + FRUIT (Improved - RealKid style)
-- ============================================================
local espFolder = Instance.new("Folder")
espFolder.Name = "KietZESP"
espFolder.Parent = playerGui

local playerEspObjects: {[Player]: any} = {}
local fruitEspObjects: {[Instance]: any} = {}

local function clearPlayerEsp()
	for _, objs in pairs(playerEspObjects) do
		if objs.billboard then objs.billboard:Destroy() end
		if objs.highlight then objs.highlight:Destroy() end
	end
	table.clear(playerEspObjects)
end

local function clearFruitEsp()
	for _, objs in pairs(fruitEspObjects) do
		if objs.billboard then objs.billboard:Destroy() end
	end
	table.clear(fruitEspObjects)
end

-- ==================== PLAYER ESP ====================
local function createPlayerEsp(plr: Player)
	if plr == player or playerEspObjects[plr] then return end

	local char = plr.Character
	if not char then return end
	local root = char:FindFirstChild("HumanoidRootPart") :: BasePart?
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not root or not hum then return end

	-- Highlight
	local hl = Instance.new("Highlight")
	hl.Name = "KietZHL"
	hl.Adornee = char
	hl.FillColor = Color3.fromRGB(255, 170, 80)
	hl.OutlineColor = Color3.fromRGB(255, 255, 255)
	hl.FillTransparency = 0.7
	hl.OutlineTransparency = 0
	hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	hl.Parent = espFolder

	-- Billboard
	local bb = Instance.new("BillboardGui")
	bb.Name = "KietZPlayerBB"
	bb.Adornee = root
	bb.Size = UDim2.new(0, 220, 0, 50)
	bb.StudsOffset = Vector3.new(0, 3.5, 0)
	bb.AlwaysOnTop = true
	bb.MaxDistance = 5000
	bb.Parent = espFolder

	local nameLbl = Instance.new("TextLabel")
	nameLbl.Size = UDim2.new(1, 0, 0, 20)
	nameLbl.BackgroundTransparency = 1
	nameLbl.Text = ""
	nameLbl.TextColor3 = Color3.fromRGB(255, 220, 150)
	nameLbl.TextStrokeTransparency = 0.3
	nameLbl.Font = Enum.Font.GothamBold
	nameLbl.TextSize = 14
	nameLbl.Parent = bb

	local hpLbl = Instance.new("TextLabel")
	hpLbl.Size = UDim2.new(1, 0, 0, 16)
	hpLbl.Position = UDim2.new(0, 0, 0, 20)
	hpLbl.BackgroundTransparency = 1
	hpLbl.Text = ""
	hpLbl.TextColor3 = Color3.fromRGB(180, 255, 180)
	hpLbl.TextStrokeTransparency = 0.4
	hpLbl.Font = Enum.Font.Gotham
	hpLbl.TextSize = 12
	hpLbl.Parent = bb

	playerEspObjects[plr] = {
		highlight = hl,
		billboard = bb,
		nameLbl = nameLbl,
		hpLbl = hpLbl,
		root = root,
		hum = hum,
	}
end

local function updatePlayerEsp()
	if not State.EspPlayer then
		clearPlayerEsp()
		return
	end

	local myRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart") :: BasePart?

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player then
			createPlayerEsp(plr)
		end
	end

	for plr, objs in pairs(playerEspObjects) do
		if not plr.Parent or not plr.Character or not objs.root or not objs.root.Parent then
			if objs.highlight then objs.highlight:Destroy() end
			if objs.billboard then objs.billboard:Destroy() end
			playerEspObjects[plr] = nil
		else
			local dist = myRoot and math.floor((objs.root.Position - myRoot.Position).Magnitude) or 0
			local level = plr:GetAttribute("Level") or plr:FindFirstChild("Data") and plr.Data:FindFirstChild("Level") and plr.Data.Level.Value or "?"
			local hp = objs.hum and math.floor(objs.hum.Health) or 0
			local maxHp = objs.hum and math.floor(objs.hum.MaxHealth) or 1
			local hpPercent = math.floor((hp / maxHp) * 100)

			objs.nameLbl.Text = string.format("Level %s | %s | %d m", tostring(level), plr.DisplayName, dist)
			objs.hpLbl.Text = string.format("Health: %d%%", hpPercent)

			-- Đổi màu theo máu
			if hpPercent > 70 then
				objs.hpLbl.TextColor3 = Color3.fromRGB(100, 255, 120)
			elseif hpPercent > 30 then
				objs.hpLbl.TextColor3 = Color3.fromRGB(255, 220, 80)
			else
				objs.hpLbl.TextColor3 = Color3.fromRGB(255, 90, 90)
			end
		end
	end
end

-- ==================== FRUIT ESP ====================
local function isFruit(obj: Instance): boolean
	if obj:IsA("Tool") then
		local n = string.lower(obj.Name)
		return string.find(n, "fruit") ~= nil
	end

	if obj:IsA("Model") then
		local n = string.lower(obj.Name)
		if string.find(n, "fruit") then
			return true
		end
		-- Một số trái có Handle bên trong
		if obj:FindFirstChild("Handle") and string.find(string.lower(obj.Handle.Name), "fruit") then
			return true
		end
	end

	-- Một số trái là BasePart rơi
	if obj:IsA("BasePart") and string.find(string.lower(obj.Name), "fruit") then
		return true
	end

	return false
end

local function getFruitName(obj: Instance): string
	local name = obj.Name
	-- Làm sạch tên
	name = name:gsub("Fruit", " Fruit")
	name = name:gsub("  ", " ")
	return name
end

local function createFruitEsp(fruit: Instance)
	if fruitEspObjects[fruit] then return end

	local part: BasePart?
	if fruit:IsA("BasePart") then
		part = fruit
	elseif fruit:IsA("Model") or fruit:IsA("Tool") then
		part = fruit:FindFirstChild("Handle") :: BasePart? or fruit:FindFirstChildWhichIsA("BasePart")
	end
	if not part then return end

	local bb = Instance.new("BillboardGui")
	bb.Name = "KietZFruitBB"
	bb.Adornee = part
	bb.Size = UDim2.new(0, 180, 0, 40)
	bb.StudsOffset = Vector3.new(0, 2.8, 0)
	bb.AlwaysOnTop = true
	bb.MaxDistance = 6000
	bb.Parent = espFolder

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, 0, 1, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = ""
	lbl.TextColor3 = Color3.fromRGB(255, 200, 80)
	lbl.TextStrokeTransparency = 0.25
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = 15
	lbl.Parent = bb

	fruitEspObjects[fruit] = {
		billboard = bb,
		label = lbl,
		part = part,
	}
end

local function updateFruitEsp()
	if not State.EspFruit then
		clearFruitEsp()
		return
	end

	local myRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart") :: BasePart?

	-- Quét workspace (ưu tiên các folder hay chứa fruit)
	local placesToScan = {
		workspace,
		workspace:FindFirstChild("Fruits"),
		workspace:FindFirstChild("Fruit"),
		workspace:FindFirstChild("DroppedFruits"),
	}

	for _, place in ipairs(placesToScan) do
		if place then
			for _, obj in ipairs(place:GetDescendants()) do
				if isFruit(obj) then
					createFruitEsp(obj)
				end
			end
		end
	end

	-- Update text + xóa fruit đã mất
	for fruit, objs in pairs(fruitEspObjects) do
		if not fruit or not fruit.Parent or not objs.part or not objs.part.Parent then
			if objs.billboard then objs.billboard:Destroy() end
			fruitEspObjects[fruit] = nil
		else
			local dist = myRoot and math.floor((objs.part.Position - myRoot.Position).Magnitude) or 0
			objs.label.Text = string.format("[%s]  %d m", getFruitName(fruit), dist)
		end
	end
end

-- ==================== ESP LOOP ====================
local espConn: RBXScriptConnection? = nil
local lastFruitScan = 0

local function startEspLoop()
	if espConn then return end
	espConn = RunService.Heartbeat:Connect(function()
		if State.EspPlayer then
			updatePlayerEsp()
		else
			clearPlayerEsp()
		end

		if State.EspFruit then
			-- Quét fruit không cần quá thường xuyên (mỗi 0.4s)
			if os.clock() - lastFruitScan > 0.4 then
				lastFruitScan = os.clock()
				updateFruitEsp()
			end
		else
			clearFruitEsp()
		end
	end)
end

local function stopEspLoop()
	if espConn then
		espConn:Disconnect()
		espConn = nil
	end
	clearPlayerEsp()
	clearFruitEsp()
end

local function setEspPlayer(enabled: boolean)
	State.EspPlayer = enabled
	if enabled or State.EspFruit then
		startEspLoop()
	else
		stopEspLoop()
	end
end

local function setEspFruit(enabled: boolean)
	State.EspFruit = enabled
	if enabled or State.EspPlayer then
		startEspLoop()
	else
		stopEspLoop()
	end
end

Players.PlayerRemoving:Connect(function(plr)
	if playerEspObjects[plr] then
		local objs = playerEspObjects[plr]
		if objs.highlight then objs.highlight:Destroy() end
		if objs.billboard then objs.billboard:Destroy() end
		playerEspObjects[plr] = nil
	end
end)

player.CharacterAdded:Connect(function()
	if State.EspPlayer or State.EspFruit then
		task.wait(0.6)
		startEspLoop()
	end
end)

-- ============================================================
-- [7] UI SHELL
-- ============================================================
local Gui = Instance.new("ScreenGui")
Gui.Name = "KietZHub"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.Parent = playerGui

local ScreenParticleLayer = Instance.new("Frame")
ScreenParticleLayer.Name = "ScreenParticles"
ScreenParticleLayer.Size = UDim2.fromScale(1, 1)
ScreenParticleLayer.BackgroundTransparency = 1
ScreenParticleLayer.ZIndex = 2
ScreenParticleLayer.Visible = false
ScreenParticleLayer.Parent = Gui

local Window = Instance.new("Frame")
Window.Name = "Window"
Window.Size = UDim2.new(0, 740, 0, 456)
Window.Position = UDim2.new(0.5, -370, 0.5, -228)
Window.BackgroundColor3 = Theme.Backdrop
Window.BackgroundTransparency = State.TransparencyPct / 100
Window.BorderSizePixel = 0
Window.ClipsDescendants = true
Window.ZIndex = 5
Window.Parent = Gui
Instance.new("UICorner", Window).CornerRadius = UDim.new(0, 16)
local winStroke = Instance.new("UIStroke", Window)
winStroke.Color = Theme.Stroke
winStroke.Thickness = 1.2
winStroke.Transparency = 0.25

local WindowParticleLayer = Instance.new("Frame")
WindowParticleLayer.Name = "WindowParticles"
WindowParticleLayer.Size = UDim2.fromScale(1, 1)
WindowParticleLayer.BackgroundTransparency = 1
WindowParticleLayer.ZIndex = 6
WindowParticleLayer.Visible = false
WindowParticleLayer.Parent = Window

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Name = "KietZToggleBtn"
ToggleBtn.Size = UDim2.new(0, 114, 0, 36)
ToggleBtn.Position = UDim2.new(0, 18, 0.5, -18)
ToggleBtn.BackgroundColor3 = Theme.Sidebar
ToggleBtn.BackgroundTransparency = 0.1
ToggleBtn.Text = "Ẩn Menu"
ToggleBtn.TextColor3 = Theme.Accent
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 12
ToggleBtn.Active = true
ToggleBtn.Draggable = true
ToggleBtn.ZIndex = 50
ToggleBtn.Parent = Gui
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 10)
local toggleStroke = Instance.new("UIStroke", ToggleBtn)
toggleStroke.Color = Theme.Accent
toggleStroke.Thickness = 1.2
toggleStroke.Transparency = 0.25

local function setMenuVisible(visible: boolean)
	Window.Visible = visible
	ToggleBtn.Text = visible and "Ẩn Menu" or "Mở KietZ"
end

ToggleBtn.MouseButton1Click:Connect(function()
	setMenuVisible(not Window.Visible)
end)

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 198, 1, 0)
Sidebar.BackgroundColor3 = Theme.Sidebar
Sidebar.BackgroundTransparency = 0.12
Sidebar.BorderSizePixel = 0
Sidebar.ZIndex = 10
Sidebar.Parent = Window
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 16)

local BrandLabel = Instance.new("TextLabel")
BrandLabel.Size = UDim2.new(0, 108, 0, 32)
BrandLabel.Position = UDim2.new(0, 14, 0, 12)
BrandLabel.BackgroundTransparency = 1
BrandLabel.Text = Config.BrandName
BrandLabel.TextColor3 = Theme.Text
BrandLabel.Font = Enum.Font.GothamBold
BrandLabel.TextSize = 16
BrandLabel.TextXAlignment = Enum.TextXAlignment.Left
BrandLabel.ZIndex = 11
BrandLabel.Parent = Sidebar

local Badge = Instance.new("TextLabel")
Badge.Size = UDim2.new(0, 66, 0, 22)
Badge.Position = UDim2.new(0, 122, 0, 17)
Badge.BackgroundColor3 = Theme.Card
Badge.Text = Config.BadgeText
Badge.TextColor3 = Theme.Muted
Badge.Font = Enum.Font.GothamMedium
Badge.TextSize = 10
Badge.ZIndex = 11
Badge.Parent = Sidebar
Instance.new("UICorner", Badge).CornerRadius = UDim.new(0, 8)

local NavList = Instance.new("ScrollingFrame")
NavList.Size = UDim2.new(1, -14, 1, -94)
NavList.Position = UDim2.new(0, 7, 0, 56)
NavList.BackgroundTransparency = 1
NavList.ScrollBarThickness = 3
NavList.CanvasSize = UDim2.new(0, 0, 0, 0)
NavList.AutomaticCanvasSize = Enum.AutomaticSize.Y
NavList.ZIndex = 11
NavList.Parent = Sidebar
local navLayout = Instance.new("UIListLayout", NavList)
navLayout.Padding = UDim.new(0, 4)

local KeyHint = Instance.new("TextLabel")
KeyHint.Size = UDim2.new(1, -16, 0, 28)
KeyHint.Position = UDim2.new(0, 12, 1, -32)
KeyHint.BackgroundTransparency = 1
KeyHint.Text = State.ToggleKey.Name .. " to toggle"
KeyHint.TextColor3 = Theme.Muted
KeyHint.Font = Enum.Font.Gotham
KeyHint.TextSize = 11
KeyHint.TextXAlignment = Enum.TextXAlignment.Left
KeyHint.ZIndex = 11
KeyHint.Parent = Sidebar

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, -198, 0, 56)
TopBar.Position = UDim2.new(0, 198, 0, 0)
TopBar.BackgroundColor3 = Theme.TopBar
TopBar.BackgroundTransparency = 0.25
TopBar.BorderSizePixel = 0
TopBar.ZIndex = 10
TopBar.Parent = Window

local SearchBox = Instance.new("TextBox")
SearchBox.Size = UDim2.new(0, 224, 0, 34)
SearchBox.Position = UDim2.new(1, -240, 0.5, -17)
SearchBox.BackgroundColor3 = Theme.Card
SearchBox.PlaceholderText = "Search functions..."
SearchBox.PlaceholderColor3 = Theme.Muted
SearchBox.Text = ""
SearchBox.TextColor3 = Theme.Text
SearchBox.Font = Enum.Font.Gotham
SearchBox.TextSize = 12
SearchBox.ClearTextOnFocus = false
SearchBox.ZIndex = 11
SearchBox.Parent = TopBar
Instance.new("UICorner", SearchBox).CornerRadius = UDim.new(0, 10)

local ContentArea = Instance.new("ScrollingFrame")
ContentArea.Size = UDim2.new(1, -214, 1, -72)
ContentArea.Position = UDim2.new(0, 206, 0, 64)
ContentArea.BackgroundTransparency = 1
ContentArea.ScrollBarThickness = 4
ContentArea.ScrollBarImageColor3 = Theme.Accent
ContentArea.CanvasSize = UDim2.new(0, 0, 0, 0)
ContentArea.AutomaticCanvasSize = Enum.AutomaticSize.Y
ContentArea.ZIndex = 10
ContentArea.Parent = Window
local contentLayout = Instance.new("UIListLayout", ContentArea)
contentLayout.Padding = UDim.new(0, 8)

-- ============================================================
-- [8] PARTICLE EFFECTS ENGINE
-- ============================================================
local particles = {}

local function clearParticles()
	for _, p in ipairs(particles) do
		if p.frame then p.frame:Destroy() end
	end
	table.clear(particles)
end

local function syncParticles()
	clearParticles()
	local enabled = State.EnableEffects and State.Effect ~= "None"
	ScreenParticleLayer.Visible = enabled and (State.Area == "Screen")
	WindowParticleLayer.Visible = enabled and (State.Area == "Window")
	if not enabled then return end

	local parent = (State.Area == "Screen") and ScreenParticleLayer or WindowParticleLayer
	local color = Config.ColorPresets[State.ColorIndex] or Color3.fromRGB(255, 255, 255)

	for _ = 1, math.clamp(State.Amount, 8, 120) do
		local f = Instance.new("Frame")
		f.BorderSizePixel = 0
		f.BackgroundColor3 = color
		f.ZIndex = (State.Area == "Screen") and 3 or 7
		f.Parent = parent

		local size, vx, vy, radius, transp = 4, 0, 60, 1, 0.25
		if State.Effect == "Snow" then
			size, vx, vy = math.random(4, 7), math.random(-20, 20), math.random(35, 70)
		elseif State.Effect == "Rain" then
			vx, vy, radius = -25, math.random(280, 420), 0
			f.Size = UDim2.new(0, 2, 0, math.random(12, 22))
		elseif State.Effect == "Sakura" then
			size, vx, vy = math.random(6, 9), math.random(-35, -10), math.random(40, 75)
			f.BackgroundColor3 = Color3.fromRGB(255, 182, 206)
		elseif State.Effect == "Stars" then
			size, vx, vy = math.random(3, 6), math.random(-12, 12), math.random(-12, 12)
		elseif State.Effect == "Embers" then
			size, vx, vy = math.random(3, 6), math.random(-25, 25), math.random(-85, -45)
			f.BackgroundColor3 = Color3.fromRGB(255, 130, 55)
		elseif State.Effect == "Bubbles" then
			size, vx, vy, transp = math.random(8, 16), math.random(-18, 18), math.random(-65, -35), 0.65
			local s = Instance.new("UIStroke", f)
			s.Color = color
			s.Thickness = 1.2
		elseif State.Effect == "Fireflies" then
			size, vx, vy = math.random(4, 7), math.random(-30, 30), math.random(-30, 30)
			f.BackgroundColor3 = Color3.fromRGB(190, 255, 110)
		end

		if State.Effect ~= "Rain" then f.Size = UDim2.fromOffset(size, size) end
		f.BackgroundTransparency = transp
		if radius > 0 then Instance.new("UICorner", f).CornerRadius = UDim.new(1, 0) end

		local sz = parent.AbsoluteSize
		local sx = math.random() * math.max(sz.X, 400)
		local sy = math.random() * math.max(sz.Y, 300)
		f.Position = UDim2.fromOffset(sx, sy)
		table.insert(particles, { frame = f, x = sx, y = sy, vx = vx, vy = vy, phase = math.random() * math.pi * 2 })
	end
end

RunService.RenderStepped:Connect(function(dt)
	if not State.EnableEffects or State.Effect == "None" then return end
	local layer = (State.Area == "Screen") and ScreenParticleLayer or WindowParticleLayer
	local w, h = math.max(layer.AbsoluteSize.X, 1), math.max(layer.AbsoluteSize.Y, 1)
	for _, p in ipairs(particles) do
		p.phase += dt * 2.5 * State.Speed
		local sway = (State.Effect == "Snow" or State.Effect == "Sakura") and math.sin(p.phase) * 18 or 0
		p.x += (p.vx + sway) * dt * State.Speed
		p.y += p.vy * dt * State.Speed
		if p.y > h + 24 then p.y = -20; p.x = math.random() * w end
		if p.y < -24 then p.y = h + 20; p.x = math.random() * w end
		if p.x > w + 24 then p.x = -20 end
		if p.x < -24 then p.x = w + 20 end
		p.frame.Position = UDim2.fromOffset(p.x, p.y)
		if State.Effect == "Stars" or State.Effect == "Fireflies" then
			p.frame.BackgroundTransparency = 0.2 + 0.6 * (0.5 + 0.5 * math.sin(p.phase))
		end
	end
end)

-- ============================================================
-- [9] UI COMPONENT LIBRARY
-- ============================================================
local pages: { [string]: () -> () } = {}
local navButtons: { [string]: TextButton } = {}
local activeTab = "Teleport island"
local searchRows: { { frame: GuiObject, key: string } } = {}

local function clearContent()
	autoTravelSetter = nil
	for _, c in ipairs(ContentArea:GetChildren()) do
		if not c:IsA("UIListLayout") then c:Destroy() end
	end
	table.clear(searchRows)
end

local function makeCard(height: number, title: string, desc: string?)
	local card = Instance.new("Frame")
	card.Size = UDim2.new(1, -6, 0, height)
	card.BackgroundColor3 = Theme.Card
	card.BorderSizePixel = 0
	card.ZIndex = 11
	card.Parent = ContentArea
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 12)
	local stroke = Instance.new("UIStroke", card)
	stroke.Color = Theme.Stroke
	stroke.Transparency = 0.55

	local t = Instance.new("TextLabel")
	t.Size = UDim2.new(1, -180, 0, 20)
	t.Position = UDim2.new(0, 16, 0, desc and 10 or (height * 0.5 - 10))
	t.BackgroundTransparency = 1
	t.Text = title
	t.TextColor3 = Theme.Text
	t.Font = Enum.Font.GothamSemibold
	t.TextSize = 13
	t.TextXAlignment = Enum.TextXAlignment.Left
	t.ZIndex = 12
	t.Parent = card

	if desc then
		local d = Instance.new("TextLabel")
		d.Size = UDim2.new(1, -180, 0, 16)
		d.Position = UDim2.new(0, 16, 0, 32)
		d.BackgroundTransparency = 1
		d.Text = desc
		d.TextColor3 = Theme.Muted
		d.Font = Enum.Font.Gotham
		d.TextSize = 11
		d.TextXAlignment = Enum.TextXAlignment.Left
		d.ZIndex = 12
		d.Parent = card
	end

	return card, stroke
end

local function addSection(title: string)
	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1, -8, 0, 24)
	l.BackgroundTransparency = 1
	l.Text = string.upper(title)
	l.TextColor3 = Theme.Muted
	l.Font = Enum.Font.GothamBold
	l.TextSize = 11
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.ZIndex = 11
	l.Parent = ContentArea
end

local function addToggle(title: string, desc: string?, initial: boolean, onChange: ((boolean) -> ())?)
	local card, cardStroke = makeCard(desc and 60 or 48, title, desc)
	local isOn = initial

	local statusLbl = Instance.new("TextLabel")
	statusLbl.Size = UDim2.new(0, 36, 0, 20)
	statusLbl.Position = UDim2.new(1, -108, 0.5, -10)
	statusLbl.BackgroundTransparency = 1
	statusLbl.Text = isOn and "ON" or "OFF"
	statusLbl.TextColor3 = isOn and Theme.Accent or Theme.Muted
	statusLbl.Font = Enum.Font.GothamBold
	statusLbl.TextSize = 11
	statusLbl.TextXAlignment = Enum.TextXAlignment.Right
	statusLbl.ZIndex = 12
	statusLbl.Parent = card

	local pill = Instance.new("TextButton")
	pill.Size = UDim2.new(0, 50, 0, 26)
	pill.Position = UDim2.new(1, -64, 0.5, -13)
	pill.BackgroundColor3 = isOn and Theme.Accent or Color3.fromRGB(54, 64, 82)
	pill.Text = ""
	pill.AutoButtonColor = false
	pill.ZIndex = 12
	pill.Parent = card
	Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)

	local knob = Instance.new("Frame")
	knob.Size = UDim2.fromOffset(20, 20)
	knob.Position = isOn and UDim2.new(1, -23, 0.5, -10) or UDim2.new(0, 3, 0.5, -10)
	knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	knob.ZIndex = 13
	knob.Parent = pill
	Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

	local function applyVisual(val: boolean)
		isOn = val
		statusLbl.Text = val and "ON" or "OFF"
		TweenService:Create(statusLbl, TweenInfo.new(0.16), {
			TextColor3 = val and Theme.Accent or Theme.Muted,
		}):Play()
		TweenService:Create(pill, TweenInfo.new(0.16), {
			BackgroundColor3 = val and Theme.Accent or Color3.fromRGB(54, 64, 82),
		}):Play()
		TweenService:Create(knob, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Position = val and UDim2.new(1, -23, 0.5, -10) or UDim2.new(0, 3, 0.5, -10),
		}):Play()
		TweenService:Create(cardStroke, TweenInfo.new(0.18), {
			Color = val and Theme.Accent or Theme.Stroke,
			Transparency = val and 0.15 or 0.55,
		}):Play()
	end
	applyVisual(initial)

	pill.MouseButton1Click:Connect(function()
		local nextState = not isOn
		applyVisual(nextState)
		if onChange then onChange(nextState) end
	end)

	table.insert(searchRows, { frame = card, key = string.lower(title .. " " .. (desc or "")) })
	return applyVisual
end

local function addSlider(title: string, desc: string?, minVal: number, maxVal: number, current: number, suffix: string, step: number, onChange: ((number) -> ())?)
	local card = makeCard(desc and 72 or 62, title, desc)

	local valueBox = Instance.new("TextLabel")
	valueBox.Size = UDim2.new(0, 92, 0, 24)
	valueBox.Position = UDim2.new(1, -106, 0, 10)
	valueBox.BackgroundColor3 = Theme.Sidebar
	valueBox.Text = tostring(current) .. suffix
	valueBox.TextColor3 = Theme.Accent
	valueBox.Font = Enum.Font.GothamBold
	valueBox.TextSize = 11
	valueBox.ZIndex = 12
	valueBox.Parent = card
	Instance.new("UICorner", valueBox).CornerRadius = UDim.new(0, 7)

	local track = Instance.new("Frame")
	track.Size = UDim2.new(1, -32, 0, 6)
	track.Position = UDim2.new(0, 16, 1, -18)
	track.BackgroundColor3 = Theme.Sidebar
	track.ZIndex = 12
	track.Parent = card
	Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

	local ratio = math.clamp((current - minVal) / (maxVal - minVal), 0, 1)
	local fill = Instance.new("Frame")
	fill.Size = UDim2.new(ratio, 0, 1, 0)
	fill.BackgroundColor3 = Theme.Accent
	fill.ZIndex = 13
	fill.Parent = track
	Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

	local knob = Instance.new("Frame")
	knob.Size = UDim2.fromOffset(14, 14)
	knob.AnchorPoint = Vector2.new(0.5, 0.5)
	knob.Position = UDim2.new(ratio, 0, 0.5, 0)
	knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	knob.ZIndex = 14
	knob.Parent = track
	Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

	local draggingSlider = false
	local function updateFromX(x: number)
		local r = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
		local raw = minVal + r * (maxVal - minVal)
		local snapped = math.clamp(math.floor((raw / step) + 0.5) * step, minVal, maxVal)
		local norm = (snapped - minVal) / (maxVal - minVal)
		fill.Size = UDim2.new(norm, 0, 1, 0)
		knob.Position = UDim2.new(norm, 0, 0.5, 0)
		valueBox.Text = tostring(snapped) .. suffix
		if onChange then onChange(snapped) end
	end

	track.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			draggingSlider = true
			updateFromX(input.Position.X)
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			updateFromX(input.Position.X)
		end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			draggingSlider = false
		end
	end)

	table.insert(searchRows, { frame = card, key = string.lower(title .. " " .. (desc or "")) })
end

local function addActionButton(title: string, desc: string, buttonText: string, onClick: (() -> ())?)
	local card = makeCard(56, title, desc)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, 102, 0, 32)
	btn.Position = UDim2.new(1, -114, 0.5, -16)
	btn.BackgroundColor3 = Theme.Accent
	btn.Text = buttonText
	btn.TextColor3 = Color3.fromRGB(12, 18, 28)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 12
	btn.ZIndex = 12
	btn.Parent = card
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 9)
	btn.MouseButton1Click:Connect(function()
		if onClick then onClick() end
	end)
	table.insert(searchRows, { frame = card, key = string.lower(title .. " " .. desc) })
end

local function addWorldCard(title: string, desc: string, seaNumber: number)
	local card = Instance.new("TextButton")
	card.Size = UDim2.new(1, -6, 0, 60)
	card.BackgroundColor3 = Theme.Card
	card.Text = ""
	card.AutoButtonColor = false
	card.ZIndex = 11
	card.Parent = ContentArea
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 12)
	local st = Instance.new("UIStroke", card)
	st.Color = Theme.Stroke
	st.Transparency = 0.55

	local t = Instance.new("TextLabel")
	t.Size = UDim2.new(1, -50, 0, 22)
	t.Position = UDim2.new(0, 16, 0, 10)
	t.BackgroundTransparency = 1
	t.Text = title
	t.TextColor3 = Theme.Text
	t.Font = Enum.Font.GothamSemibold
	t.TextSize = 14
	t.TextXAlignment = Enum.TextXAlignment.Left
	t.ZIndex = 12
	t.Parent = card

	local d = Instance.new("TextLabel")
	d.Size = UDim2.new(1, -50, 0, 18)
	d.Position = UDim2.new(0, 16, 0, 32)
	d.BackgroundTransparency = 1
	d.Text = desc
	d.TextColor3 = Theme.Muted
	d.Font = Enum.Font.Gotham
	d.TextSize = 12
	d.TextXAlignment = Enum.TextXAlignment.Left
	d.ZIndex = 12
	d.Parent = card

	local arrow = Instance.new("TextLabel")
	arrow.Size = UDim2.new(0, 24, 1, 0)
	arrow.Position = UDim2.new(1, -34, 0, 0)
	arrow.BackgroundTransparency = 1
	arrow.Text = "›"
	arrow.TextColor3 = Theme.Muted
	arrow.Font = Enum.Font.GothamBold
	arrow.TextSize = 20
	arrow.ZIndex = 12
	arrow.Parent = card

	card.MouseButton1Click:Connect(function()
		local targetPlace = Config.SeaPlaceIds["Sea" .. seaNumber]
		if targetPlace and targetPlace ~= 0 then
			TeleportService:Teleport(targetPlace, player)
		else
			warn("[" .. Config.BrandName .. "] Chưa cài PlaceId cho Sea " .. seaNumber)
		end
	end)
	table.insert(searchRows, { frame = card, key = string.lower(title .. " " .. desc) })
end

-- ============================================================
-- [10] PAGES
-- ============================================================
local applyTheme: () -> ()

pages["Esp"] = function()
	addSection("ESP VISUALS")
	addToggle("Player ESP", "Hiện Level + Tên + Khoảng cách + Health %", State.EspPlayer, function(v)
		setEspPlayer(v)
		saveSettings()
	end)
	addToggle("Fruit ESP", "Hiện vị trí + tên + khoảng cách trái ác quỷ", State.EspFruit, function(v)
		setEspFruit(v)
		saveSettings()
	end)
	addToggle("Chest ESP", "Hiện rương tiền gần đây (chưa làm)", State.EspChest, function(v)
		State.EspChest = v
		saveSettings()
	end)
end

pages["Farm Level"] = function()
	addSection("AUTO FARM LEVEL")
	addToggle("Auto Farm Level", "Tự động farm mob theo level / quest", State.AutoFarmLevel, function(v)
		setAutoFarmLevel(v)
		saveSettings()
	end)

	addSection("FARM MODE")
	addActionButton("Mode: " .. State.FarmMode, "Quest = theo level | Nearest = gần nhất | Selected = chọn mob", "Switch", function()
		local order = { "Quest", "Nearest", "Selected" }
		local idx = table.find(order, State.FarmMode) or 1
		State.FarmMode = order[(idx % #order) + 1]
		saveSettings()
		clearContent()
		pages["Farm Level"]()
	end)

	addSection("OPTIONS")
	addToggle("Bring Mobs", "Kéo các mob gần lại để farm nhanh hơn", State.BringMobs, function(v)
		State.BringMobs = v
		saveSettings()
	end)
	addToggle("Use Skills", "Tự dùng skill khi farm (Z/X/C/V)", State.UseSkills, function(v)
		State.UseSkills = v
		saveSettings()
	end)
	addSlider("Farm Distance", "Khoảng cách đứng farm mob", 10, 50, State.FarmDistance, " studs", 1, function(val)
		State.FarmDistance = val
		saveSettings()
	end)
	addSlider("Stop At Level", "Dừng farm khi đạt level (0 = không dừng)", 0, 3000, State.StopAtLevel, "", 25, function(val)
		State.StopAtLevel = val
		saveSettings()
	end)

	addSection("SELECTED MOB (khi Mode = Selected)")
	local mobCard = makeCard(52, "Selected Mob", State.SelectedMob)
	local mobBtn = Instance.new("TextButton")
	mobBtn.Size = UDim2.new(0, 120, 0, 30)
	mobBtn.Position = UDim2.new(1, -132, 0.5, -15)
	mobBtn.BackgroundColor3 = Theme.Accent
	mobBtn.Text = "Change"
	mobBtn.TextColor3 = Color3.fromRGB(12, 18, 28)
	mobBtn.Font = Enum.Font.GothamBold
	mobBtn.TextSize = 12
	mobBtn.ZIndex = 12
	mobBtn.Parent = mobCard
	Instance.new("UICorner", mobBtn).CornerRadius = UDim.new(0, 8)
	mobBtn.MouseButton1Click:Connect(function()
		-- Cycle qua một số mob phổ biến
		local common = {
			"Bandit", "Monkey", "Gorilla", "Pirate", "Desert Bandit",
			"Snow Bandit", "Prisoner", "Military Soldier", "Fishman Warrior",
			"Galley Pirate", "Raider", "Swan Pirate", "Marine Captain",
			"Zombie", "Ship Deckhand", "Pirate Millionaire", "Cocoa Warrior",
			"Chocolate Bar Battler", "Island Boy"
		}
		local idx = table.find(common, State.SelectedMob) or 1
		State.SelectedMob = common[(idx % #common) + 1]
		saveSettings()
		clearContent()
		pages["Farm Level"]()
	end)
end

pages["Fruits / Raid"] = function()
	addSection("FRUITS & RAIDS")
	addToggle("Auto Store Fruit", "Tự động cất trái khi nhặt được", State.AutoStoreFruit, function(v)
		State.AutoStoreFruit = v
		saveSettings()
	end)
	addToggle("Auto Raid", "Tự động chạy chip & qua đảo Raid", State.AutoRaid, function(v)
		State.AutoRaid = v
		saveSettings()
	end)
end

pages["Teleport island"] = function()
	local currentSea = detectCurrentSea()
	local islands = Config.SeaIslands[currentSea] or Config.SeaIslands.Sea1
	if State.SelectedIsland ~= "none" and not table.find(islands, State.SelectedIsland) then
		State.SelectedIsland = "none"
		stopAutoTravel(false)
	end

	addSection("TRAVEL - WORLDS")
	addWorldCard("Teleport to Sea 1", "Về Sea 1", 1)
	addWorldCard("Teleport to Sea 2", "Về Sea 2", 2)
	addWorldCard("Teleport to Sea 3", "Về Sea 3", 3)

	addSection("TRAVEL - ISLAND (" .. currentSea .. ")")

	local ddCard = Instance.new("Frame")
	ddCard.Size = UDim2.new(1, -6, 0, 52)
	ddCard.BackgroundColor3 = Theme.Card
	ddCard.ZIndex = 12
	ddCard.Parent = ContentArea
	Instance.new("UICorner", ddCard).CornerRadius = UDim.new(0, 12)
	local ddStroke = Instance.new("UIStroke", ddCard)
	ddStroke.Color = Theme.Stroke
	ddStroke.Transparency = 0.55

	local ddLbl = Instance.new("TextLabel")
	ddLbl.Size = UDim2.new(0.5, -16, 1, 0)
	ddLbl.Position = UDim2.new(0, 16, 0, 0)
	ddLbl.BackgroundTransparency = 1
	ddLbl.Text = "Select Travelling"
	ddLbl.TextColor3 = Theme.Text
	ddLbl.Font = Enum.Font.GothamSemibold
	ddLbl.TextSize = 13
	ddLbl.TextXAlignment = Enum.TextXAlignment.Left
	ddLbl.ZIndex = 13
	ddLbl.Parent = ddCard

	local ddBtn = Instance.new("TextButton")
	ddBtn.Size = UDim2.new(0, 175, 0, 34)
	ddBtn.Position = UDim2.new(1, -187, 0.5, -17)
	ddBtn.BackgroundColor3 = Theme.Sidebar
	ddBtn.Text = State.SelectedIsland .. "   ⌄"
	ddBtn.TextColor3 = (State.SelectedIsland == "none") and Theme.Muted or Theme.Text
	ddBtn.Font = Enum.Font.GothamMedium
	ddBtn.TextSize = 12
	ddBtn.ZIndex = 13
	ddBtn.Parent = ddCard
	Instance.new("UICorner", ddBtn).CornerRadius = UDim.new(0, 9)

	local listHolder = Instance.new("Frame")
	listHolder.Size = UDim2.new(1, -6, 0, math.min(#islands, 5) * 36 + 8)
	listHolder.BackgroundColor3 = Theme.Sidebar
	listHolder.Visible = false
	listHolder.ZIndex = 30
	listHolder.Parent = ContentArea
	Instance.new("UICorner", listHolder).CornerRadius = UDim.new(0, 12)
	local lhStroke = Instance.new("UIStroke", listHolder)
	lhStroke.Color = Theme.Accent
	lhStroke.Transparency = 0.35

	local listScroll = Instance.new("ScrollingFrame")
	listScroll.Size = UDim2.new(1, -8, 1, -8)
	listScroll.Position = UDim2.fromOffset(4, 4)
	listScroll.BackgroundTransparency = 1
	listScroll.ScrollBarThickness = 3
	listScroll.CanvasSize = UDim2.new(0, 0, 0, #islands * 36)
	listScroll.ZIndex = 31
	listScroll.Parent = listHolder
	local lLayout = Instance.new("UIListLayout", listScroll)
	lLayout.Padding = UDim.new(0, 2)

	for _, islandName in ipairs(islands) do
		local item = Instance.new("TextButton")
		item.Size = UDim2.new(1, -4, 0, 34)
		item.BackgroundColor3 = (State.SelectedIsland == islandName) and Theme.CardHover or Theme.Sidebar
		item.Text = "  " .. islandName
		item.TextColor3 = (State.SelectedIsland == islandName) and Theme.Accent or Theme.Text
		item.Font = Enum.Font.GothamMedium
		item.TextSize = 12
		item.TextXAlignment = Enum.TextXAlignment.Left
		item.ZIndex = 32
		item.Parent = listScroll
		Instance.new("UICorner", item).CornerRadius = UDim.new(0, 8)
		item.MouseButton1Click:Connect(function()
			State.SelectedIsland = islandName
			ddBtn.Text = islandName .. "   ⌄"
			ddBtn.TextColor3 = Theme.Text
			listHolder.Visible = false
			saveSettings()
			if State.AutoTravel then setAutoTravel(true) end
		end)
	end

	ddBtn.MouseButton1Click:Connect(function()
		listHolder.Visible = not listHolder.Visible
		ddBtn.Text = State.SelectedIsland .. (listHolder.Visible and "   ⌃" or "   ⌄")
	end)

	autoTravelSetter = addToggle("Auto Travel", "Tự động bay trên mặt biển đến đảo đã chọn", State.AutoTravel, function(v)
		setAutoTravel(v)
	end)

	table.insert(searchRows, { frame = ddCard, key = "select travelling island" })
end

pages["Stats"] = function()
	addSection("AUTO STATS")
	addToggle("Auto Melee", "Tự cộng điểm vào Melee", State.AutoStatsMelee, function(v)
		State.AutoStatsMelee = v
		saveSettings()
	end)
	addToggle("Auto Defense", "Tự cộng điểm vào Defense", State.AutoStatsDefense, function(v)
		State.AutoStatsDefense = v
		saveSettings()
	end)
	addToggle("Auto Sword", "Tự cộng điểm vào Sword", State.AutoStatsSword, function(v)
		State.AutoStatsSword = v
		saveSettings()
	end)
	addToggle("Auto Blox Fruit", "Tự cộng điểm vào Fruit", State.AutoStatsFruit, function(v)
		State.AutoStatsFruit = v
		saveSettings()
	end)
end

pages["Sea Event"] = function()
	addSection("SEA EVENTS")
	addToggle("Auto Sea Beast", "Tự tìm và đánh Sea Beast", State.AutoSeaBeast, function(v)
		State.AutoSeaBeast = v
		saveSettings()
	end)
	addToggle("Auto Ship Raid", "Tự động dọn tàu cướp biển", State.AutoShipRaid, function(v)
		State.AutoShipRaid = v
		saveSettings()
	end)
end

pages["Settings"] = function()
	addSection("FLIGHT & COMBAT")
	addSlider(
		"Fly Speed",
		"Tốc độ bay khi Auto Travel (" .. Config.FlySpeedMin .. " - " .. Config.FlySpeedMax .. " studs/s)",
		Config.FlySpeedMin,
		Config.FlySpeedMax,
		State.FlySpeed,
		" studs/s",
		5,
		function(v)
			State.FlySpeed = v
			saveSettings()
		end
	)
	addToggle("Auto Click", "Tự động đánh thường & ẩn hiệu ứng đòn đánh", State.AutoClick, function(v)
		setAutoClick(v)
		saveSettings()
	end)
	addToggle("Fast Attack", "Tăng tốc độ đánh thường", State.FastAttack, function(v)
		State.FastAttack = v
		saveSettings()
	end)
	addToggle("Anti AFK", "Chống bị kick khi treo máy", State.AntiAFK, function(v)
		State.AntiAFK = v
		saveSettings()
	end)
	addActionButton("Reset Window", "Đưa menu về giữa màn hình", "Center", function()
		Window.Position = UDim2.new(0.5, -370, 0.5, -228)
	end)
end

pages["Discord Webhook"] = function()
	addSection("DISCORD NOTIFICATIONS")
	addToggle("Enable Webhook", "Gửi thông báo về Discord Webhook", State.WebhookNotify, function(v)
		State.WebhookNotify = v
		saveSettings()
	end)
	local card = makeCard(56, "Webhook URL", nil)
	local box = Instance.new("TextBox")
	box.Size = UDim2.new(0, 260, 0, 32)
	box.Position = UDim2.new(1, -274, 0.5, -16)
	box.BackgroundColor3 = Theme.Sidebar
	box.PlaceholderText = "https://discord.com/api/webhooks/..."
	box.PlaceholderColor3 = Theme.Muted
	box.Text = State.WebhookUrl
	box.TextColor3 = Theme.Text
	box.Font = Enum.Font.Gotham
	box.TextSize = 11
	box.ClearTextOnFocus = false
	box.ZIndex = 12
	box.Parent = card
	Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)
	box:GetPropertyChangedSignal("Text"):Connect(function()
		State.WebhookUrl = box.Text
		saveSettings()
	end)
end

pages["UI Settings"] = function()
	addSection("INTERFACE")
	addActionButton("Theme: " .. State.Theme, "Bấm để chuyển Ice / Midnight / Ocean", "Switch", function()
		local order = { "Ice", "Midnight", "Ocean" }
		local idx = table.find(order, State.Theme) or 1
		State.Theme = order[(idx % #order) + 1]
		applyTheme()
		saveSettings()
		clearContent()
		pages["UI Settings"]()
	end)

	addSlider("Window Transparency", "Độ trong suốt khung menu", 0, 80, State.TransparencyPct, "%", 5, function(val)
		State.TransparencyPct = val
		Window.BackgroundTransparency = val / 100
		saveSettings()
	end)

	local keyCard = makeCard(48, "Toggle Menu Key", nil)
	local keyBtn = Instance.new("TextButton")
	keyBtn.Size = UDim2.new(0, 118, 0, 30)
	keyBtn.Position = UDim2.new(1, -132, 0.5, -15)
	keyBtn.BackgroundColor3 = Theme.Sidebar
	keyBtn.Text = State.ToggleKey.Name
	keyBtn.TextColor3 = Theme.Text
	keyBtn.Font = Enum.Font.GothamBold
	keyBtn.TextSize = 12
	keyBtn.ZIndex = 12
	keyBtn.Parent = keyCard
	Instance.new("UICorner", keyBtn).CornerRadius = UDim.new(0, 8)
	local listening = false
	keyBtn.MouseButton1Click:Connect(function()
		listening = true
		keyBtn.Text = "Press key..."
	end)
	local conn
	conn = UserInputService.InputBegan:Connect(function(input, gp)
		if not listening or gp then return end
		if input.UserInputType == Enum.UserInputType.Keyboard then
			State.ToggleKey = input.KeyCode
			keyBtn.Text = input.KeyCode.Name
			KeyHint.Text = input.KeyCode.Name .. " to toggle"
			listening = false
			saveSettings()
			conn:Disconnect()
		end
	end)

	addSection("EFFECTS")
	addToggle("Enable Effects", "Hiệu ứng hạt bay nền menu/màn hình", State.EnableEffects, function(v)
		State.EnableEffects = v
		syncParticles()
		saveSettings()
	end)
	addActionButton("Effect: " .. State.Effect, "Đổi kiểu hạt hiệu ứng", "Next", function()
		local list = { "None", "Snow", "Rain", "Sakura", "Stars", "Embers", "Bubbles", "Fireflies" }
		local idx = table.find(list, State.Effect) or 1
		State.Effect = list[(idx % #list) + 1]
		syncParticles()
		saveSettings()
		clearContent()
		pages["UI Settings"]()
	end)
	addActionButton("Area: " .. State.Area, "Chọn vùng hiển thị (Window / Screen)", "Toggle", function()
		State.Area = (State.Area == "Window") and "Screen" or "Window"
		syncParticles()
		saveSettings()
		clearContent()
		pages["UI Settings"]()
	end)
	addSlider("Amount", nil, 10, 100, State.Amount, "", 1, function(v)
		State.Amount = v
		syncParticles()
		saveSettings()
	end)
	addSlider("Speed", nil, 0.5, 3, State.Speed, "x", 0.5, function(v)
		State.Speed = v
		saveSettings()
	end)

	local colorCard = makeCard(48, "Particle Color", nil)
	local swatch = Instance.new("TextButton")
	swatch.Size = UDim2.new(0, 66, 0, 26)
	swatch.Position = UDim2.new(1, -80, 0.5, -13)
	swatch.BackgroundColor3 = Config.ColorPresets[State.ColorIndex]
	swatch.Text = ""
	swatch.ZIndex = 12
	swatch.Parent = colorCard
	Instance.new("UICorner", swatch).CornerRadius = UDim.new(0, 8)
	swatch.MouseButton1Click:Connect(function()
		State.ColorIndex = (State.ColorIndex % #Config.ColorPresets) + 1
		swatch.BackgroundColor3 = Config.ColorPresets[State.ColorIndex]
		syncParticles()
		saveSettings()
	end)

	addSection("CONFIG FILE (KIETZHUB)")
	addActionButton("Save Settings", "Lưu cấu hình hiện tại vào " .. Config.ConfigFile, "Save", function()
		saveSettings()
	end)
	addActionButton("Delete Saved File", "Xóa file cấu hình " .. Config.ConfigFile .. " trên máy", "Reset", function()
		resetSettingsFile()
	end)
end

-- ============================================================
-- [11] THEME, NAVIGATION, SEARCH, DRAG & STARTUP
-- ============================================================
applyTheme = function()
	Theme = Config.Themes[State.Theme]
	Window.BackgroundColor3 = Theme.Backdrop
	winStroke.Color = Theme.Stroke
	Sidebar.BackgroundColor3 = Theme.Sidebar
	TopBar.BackgroundColor3 = Theme.TopBar
	Badge.BackgroundColor3 = Theme.Card
	SearchBox.BackgroundColor3 = Theme.Card
	ContentArea.ScrollBarImageColor3 = Theme.Accent
	ToggleBtn.BackgroundColor3 = Theme.Sidebar
	ToggleBtn.TextColor3 = Theme.Accent
	toggleStroke.Color = Theme.Accent
	for name, btn in pairs(navButtons) do
		local sel = (name == activeTab)
		btn.BackgroundColor3 = sel and Theme.Card or Theme.Sidebar
		btn.TextColor3 = sel and Theme.Text or Theme.Muted
	end
end

local function applySearch()
	local q = string.lower(SearchBox.Text)
	for _, r in ipairs(searchRows) do
		r.frame.Visible = (q == "" or string.find(r.key, q, 1, true) ~= nil)
	end
end

local function selectTab(name: string)
	activeTab = name
	applyTheme()
	clearContent()
	if pages[name] then pages[name]() end
	applySearch()
end

for _, tabName in ipairs(Config.TabOrder) do
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, -6, 0, 36)
	btn.BackgroundColor3 = Theme.Sidebar
	btn.Text = "  " .. tabName
	btn.TextColor3 = Theme.Muted
	btn.Font = Enum.Font.GothamMedium
	btn.TextSize = 12
	btn.TextXAlignment = Enum.TextXAlignment.Left
	btn.BorderSizePixel = 0
	btn.ZIndex = 12
	btn.Parent = NavList
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
	navButtons[tabName] = btn
	btn.MouseButton1Click:Connect(function() selectTab(tabName) end)
end

SearchBox:GetPropertyChangedSignal("Text"):Connect(applySearch)

local dragging, dragStart, startPos
TopBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = Window.Position
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local d = input.Position - dragStart
		Window.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
	end
end)
UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end)

UserInputService.InputBegan:Connect(function(input, processed)
	if processed then return end
	if input.KeyCode == State.ToggleKey then
		setMenuVisible(not Window.Visible)
	end
end)

-- Áp dụng cấu hình đã lưu khi khởi chạy
Window.BackgroundTransparency = State.TransparencyPct / 100
KeyHint.Text = State.ToggleKey.Name .. " to toggle"
syncParticles()
if State.AutoClick then
	setAutoClick(true)
end
if State.EspPlayer or State.EspFruit then
	startEspLoop()
end
selectTab(activeTab)
