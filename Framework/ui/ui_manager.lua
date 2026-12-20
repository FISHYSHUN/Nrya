-- CheatMenu UI Manager
-- Coordinates UI rendering, widget management, and user input

local UIManager = {}

-- Configuration
local Config = {
	-- Global settings
	fullscreen = false,
	opacity = 0.9,
	shadowEnabled = true,
	animationEnabled = true,

	-- Per-widget settings
	widgets = {
		["primary"] = {
			position = Vector2.new(20, 20),
			size = Vector2.new(220, 300),
			borderRadius = 12,
			background = Color3.fromRGB(20, 20, 40),
			highlight = Color3.fromRGB(0, 150, 255)
		},
		["side"] = {
			position = Vector2.new(260, 20),
			size = Vector2.new(220, 280),
			borderRadius = 12,
			background = Color3.fromRGB(25, 25, 45),
			highlight = Color3.fromRGB(0, 100, 200)
		},
		["qol"] = {
			position = Vector2.new(500, 20),
			size = Vector2.new(220, 280),
			borderRadius = 12,
			background = Color3.fromRGB(30, 30, 50),
			highlight = Color3.fromRGB(200, 100, 50)
		}
	}

	-- Keybindings
	keybindings = {
		TOGGLE = Enum.KeyCode.Space,
		SWITCH_WIDGET = Enum.KeyCode.Tab,
		TOGGLE_PRIMARY = Enum.KeyCode.F1,
		TOGGLE_SIDE = Enum.KeyCode.F2,
		TOGGLE_QOL = Enum.KeyCode.F3,
		HIDE_ENTITIES = Enum.KeyCode.Numpad0,
		ENABLE_ESP = Enum.KeyCode.Numpad1,
		ENABLE_AIM = Enum.KeyCode.Numpad2,
		ENABLE_COMBAT = Enum.KeyCode.Numpad3,
		ENABLE_MOVEMENT = Enum.KeyCode.Numpad4,
		ENABLE_WORLD = Enum.KeyCode.Numpad5,
		ENABLE_POSITIONING = Enum.KeyCode.Numpad6,
		ENABLE_INVENTORY = Enum.KeyCode.Numpad7,
		ENABLE_CHAT = Enum.KeyCode.Numpad8,
		ENABLE_MAP = Enum.KeyCode.Numpad9
	}

	-- State
	selectedWidget = nil
	isVisible = false
	animations = {
		duration = 0.15,
		enabled = true
	}
}

-- Animation state
local AnimationState = {
	opacity = 0,
	xOffset = 0,
	yOffset = 0,
	scaling = Vector2.new(0, 0)
}

-- Build widget hierarchy
local function buildWidgetTree(modules)
	local root = {
		widgets = {},
		children = {},
		enabled = true
	}

	for _, module in ipairs(modules) do
		local widget = {
			name = module.name,
			icon = module.icon,
			enabled = true,
			children = {}
		}

		for _, feature in ipairs(module.features) do
			local child = {
				name = feature.name,
				enabled = feature.enabled,
				description = feature.description
			}
			widget.children[#widget.children + 1] = child
		end

		root.children[#root.children + 1] = widget
	end

	return root
end

-- Toggle widget visibility
local function toggleWidget(widgetName)
	if widgetName then
		local widget = findWidgetByName(widgetName)
		if widget then
			widget.enabled = not widget.enabled
			print("[UI] Toggled widget: " .. widget.name .. " to " .. tostring(widget.enabled))
		end
	end
end

-- Switch between widgets
local function switchWidget(widgetName)
	local oldWidget = Config.selectedWidget
	Config.selectedWidget = widgetName
	print("[UI] Switched to widget: " .. widgetName)
end

-- Update widget configuration
local function updateWidgetConfig(widgetName, config)
	if widgetName then
		local widget = findWidgetByName(widgetName)
		if widget then
			-- Update widget properties
			for key, value in pairs(config) do
				widget[key] = value
			end
			print("[UI] Updated widget config for: " .. widgetName)
		end
	end
end

-- Set global configuration
local function setGlobalConfig(config)
	for key, value in pairs(config) do
		Config[key] = value
	end
end

-- Find widget by name (recursively)
local function findWidgetByName(name, root, depth)
	if not root then return nil end

	if type(root) == "table" then
		if root.name == name then
			return root
		end

		for _, child in ipairs(root.children or {}) do
			local found = findWidgetByName(name, child, depth + 1)
			if found then return found end
		end
	end
end

-- Update animation state
local function updateAnimationState(targetX, targetY, targetOpacity)
	if not Config.animations.enabled then return end

	AnimationState.targetX = targetX
	AnimationState.targetY = targetY
	AnimationState.targetOpacity = targetOpacity
end

-- Handle key input
local function handleInput(key)
	if not Config.keybindings[key] then return end

	local action = Config.keybindings[key]

	if action == Config.keybindings.TOGGLE then
		Config.isVisible = not Config.isVisible
		print("[UI] UI toggled: " .. tostring(Config.isVisible))
	elseif action == Config.keybindings.SWITCH_WIDGET then
		local nextWidget = Config.selectedWidget and Config.selectedWidget + 1 or 1
		switchWidget("widget_" .. nextWidget)
	elseif action == Config.keybindings.TOGGLE_PRIMARY then
		toggleWidget("primary")
	elseif action == Config.keybindings.TOGGLE_SIDE then
		toggleWidget("side")
	elseif action == Config.keybindings.TOGGLE_QOL then
		toggleWidget("qol")
	end
end

-- Initialize the UI manager
local function init()
	print("[UI] Initializing UI Manager")
	return {
		config = Config,
		toggleWidget = toggleWidget,
		switchWidget = switchWidget,
		updateWidgetConfig = updateWidgetConfig,
		setGlobalConfig = setGlobalConfig,
		findWidgetByName = findWidgetByName,
		updateAnimationState = updateAnimationState,
		handleInput = handleInput,
		isVisible = Config.isVisible,
		selectedWidget = Config.selectedWidget
	}
end

-- Export the manager
return init()
