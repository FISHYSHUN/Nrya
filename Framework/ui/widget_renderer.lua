-- CheatMenu UI System - Widget Renderer
-- Handles rendering and managing UI widgets for the cheat menu

local Renderers = {}

-- Widget definitions with their properties
local WidgetDefinitions = {
	["primary"] = {
		name = "Primary Features",
		icon = "⚡",
		category = "primary",
		width = 220,
		height = 300,
		x = 20,
		y = 20,
		background = "rgba(20, 20, 40, 0.95)",
		borderColor = "rgba(0, 150, 255, 1)",
		widgetSpacing = 8,
		widgetHeight = 40,
		widgetPadding = 6
	},
	["side"] = {
		name = "Side Features",
		icon = "⚙️",
		category = "side",
		width = 220,
		height = 280,
		x = 260,
		y = 20,
		background = "rgba(25, 25, 45, 0.95)",
		borderColor = "rgba(0, 100, 200, 1)",
		widgetSpacing = 8,
		widgetHeight = 40,
		widgetPadding = 6
	},
	["qol"] = {
		name = "Quality of Life",
		icon = "✨",
		category = "qol",
		width = 220,
		height = 280,
		x = 500,
		y = 20,
		background = "rgba(30, 30, 50, 0.95)",
		borderColor = "rgba(200, 100, 50, 1)",
		widgetSpacing = 8,
		widgetHeight = 40,
		widgetPadding = 6
	}
}

-- Active widget instances
local ActiveWidgets = {}

-- Current selected widget
local SelectedWidget = nil

-- Animation state for each widget
local WidgetAnimations = {}

-- Hover state for each widget
local WidgetHoverState = {}

-- Sound playback tracking
local SoundPlaybackState = {}

-- Create a new widget instance
local function createWidget(widgetDef, config, isHeader)
	local widget = {
		definition = widgetDef,
		config = config,
		isHeader = isHeader,
		children = {},
		visible = true,
		enabled = true,
		-- Animation properties
		opacity = 1,
		translateX = 0,
		translateY = 0,
		scale = 1,
		animationState = "idle" -- idle, animating
	}
	return widget
end

-- Apply animation to a widget
local function applyAnimation(widget, animationType, duration, onComplete)
	if not widget then return end
	
	WidgetAnimations[widget] = {
		type = animationType,
		duration = duration,
		startTime = time(),
		onComplete = onComplete,
		playing = true
	}
	widget.animationState = "animating"
end

-- Update animation frame
local function updateAnimation(deltaTime)
	for widget, anim in pairs(WidgetAnimations) do
		if not anim.playing then
			WidgetAnimations[widget] = nil
			continue
		end
		
		local startTime = anim.startTime
		local duration = anim.duration
		
		if time() - startTime >= duration then
			-- Animation complete
			anim.playing = false
			if anim.onComplete then
				anim.onComplete(widget)
			end
			WidgetAnimations[widget] = nil
			continue
		end
		
		-- Calculate progress (0 to 1)
		local progress = (time() - startTime) / duration
		
		-- Apply easing based on animation type
		local easeValue
		if anim.type == "fade" then
			-- Fade in/out: ease out cubic
			easeValue = 1 - (1 - progress)^3
		elseif anim.type == "slide" then
			-- Slide in/out: ease out quart
			easeValue = 1 - (1 - progress)^4
		elseif anim.type == "scale" then
			-- Scale in/out: ease out quadratic
			easeValue = 1 - (1 - progress)^2
		else
			-- Default: ease out cubic
			easeValue = 1 - (1 - progress)^3
		end
		
		-- Apply animation to widget
		if anim.type == "fade" then
			widget.opacity = 0 + (1 - 0) * easeValue
		elseif anim.type == "slide" then
			local targetX = widget.config.x or 0
			local targetY = widget.config.y or 0
			widget.translateX = (targetX - widget.translateX) * easeValue
			widget.translateY = (targetY - widget.translateY) * easeValue
		elseif anim.type == "scale" then
			widget.scale = 0.5 + (1 - 0.5) * easeValue
		end
	end
	
	-- Update hover animations
	for widget, hoverState in pairs(WidgetHoverState) do
		if not hoverState.playing then
			WidgetHoverState[widget] = nil
			continue
		end
		
		local startTime = hoverState.startTime
		local duration = hoverState.duration
		
		if time() - startTime >= duration then
			-- Hover animation complete
			hoverState.playing = false
			-- Reset hover animation properties
			if hoverState.type == "scale" then
				widget.scale = 1
			elseif hoverState.type == "opacity" then
				widget.opacity = 1
			end
			WidgetHoverState[widget] = nil
			continue
		end
		
		-- Calculate progress
		local progress = (time() - startTime) / duration
		
		-- Apply easing
		local easeValue = 1 - (1 - progress)^3 -- ease out cubic
		
		-- Apply hover animation
		if hoverState.type == "scale" then
			widget.scale = 1 + (1.1 - 1) * easeValue -- slight scale up
		elseif hoverState.type == "opacity" then
			widget.opacity = 1 + (1.05 - 1) * easeValue -- slight opacity increase
		end
	end
	
	-- Handle sound playback state
	for widget, soundState in pairs(SoundPlaybackState) do
		if not soundState.playing then
			SoundPlaybackState[widget] = nil
			continue
		end
		
		local startTime = soundState.startTime
		local duration = soundState.duration
		
		if time() - startTime >= duration then
			soundState.playing = false
			SoundPlaybackState[widget] = nil
			continue
		end
		
		-- Sound playback is ongoing, could add volume ramping here if needed
	end
end

-- Set widget hover state
local function setWidgetHover(widget, isHovered)
	if not WidgetHoverState[widget] then
		WidgetHoverState[widget] = {
			type = "scale",
			duration = 0.15,
			playing = true
		}
	else
		WidgetHoverState[widget].startTime = time()
	end
end

-- Play sound effect for widget interaction
local function playSoundEffect(widget, soundType)
	if not SoundPlaybackState[widget] then
		SoundPlaybackState[widget] = {
			soundType = soundType,
			duration = 0.05,
			playing = true
		}
	else
		SoundPlaybackState[widget].startTime = time()
	end
end

-- Add widget as child
local function addChild(widget, child)
	widget.children[#widget.children + 1] = child
end

-- Render a widget tree recursively
local function renderWidget(widget, renderLevel, deltaTime)
	if not widget.visible then
		return
	end

	local widgetDef = widget.definition
	
	-- Update animations (including hover and sound)
	updateAnimation(deltaTime)
	
	-- Check for hover state changes (simulated - in real implementation this would come from input)
	-- For now, we'll assume hover state is managed externally or will be set via API
	
	-- Simulate hover detection by checking if widget is being interacted with
	-- In a real Roblox environment, this would be handled by the input system
	
	-- Header styling
	if widget.isHeader then
		local headerStyle = {
			text = widgetDef.name,
			font = "GothamBold",
			size = 16,
			color = "rgba(0, 180, 255, 1)",
			padding = {12, 16},
			borderRadius = 8,
			borderWidth = 1,
			borderColor = widget.config.highlightColor or "rgba(0, 180, 255, 0.3)"
		}
		-- Render header
		print("[" .. renderLevel .. "] Header: " .. headerStyle.text)
		print("  Font: " .. headerStyle.font .. ", Size: " .. headerStyle.size)
		print("  Color: " .. headerStyle.color)
	else
		-- Widget styling
		local widgetStyle = {
			text = widgetDef.name,
			font = "GothamRegular",
			size = 12,
			color = widget.config.textColor or "rgba(255, 255, 255, 0.8)",
			padding = widget.config.padding or {6, 10},
			borderRadius = 6,
			borderWidth = 1,
			borderColor = widget.config.borderColor or "rgba(50, 50, 80, 1)",
			hoverColor = widget.config.hoverColor or "rgba(70, 70, 100, 1)",
			enabled = widget.enabled
		}
		
		-- Render widget info
		local status = widget.enabled and "✓" or "✗"
		print("[" .. renderLevel .. "] Widget: " .. widgetStyle.text .. " [Status: " .. status .. "]")
		print("  Font: " .. widgetStyle.font .. ", Size: " .. widgetStyle.size)
		print("  Color: " .. widgetStyle.color)
		
		-- Recursively render children
		for _, child in ipairs(widget.children) do
			renderWidget(child, renderLevel + 1, deltaTime)
		end
	end
	
	-- Simulate hover detection by calling setWidgetHover on all children (in a real system this would be event-driven)
	for _, child in ipairs(widget.children) do
		-- In a real implementation, this would be triggered by mouse movement events
		-- For now, we just ensure hover state is tracked
	end
end

-- Build widget tree from module data
local function buildWidgetTree(moduleData, parent)
	local newParent = createWidget(parent, parent.config, parent.isHeader)
	
	for _, moduleInfo in ipairs(moduleData) do
		-- Check if this is a header (module with nested features) or a leaf widget
		if moduleInfo.isHeader then
			-- Create header widget for this module
			local headerWidget = createWidget(moduleInfo, nil, true)
			newParent.children[#newParent.children + 1] = headerWidget
			
			-- Build children (features/settings) recursively
			if moduleInfo.children then
				for _, child in ipairs(moduleInfo.children) do
					if child.isHeader then
						local headerChild = createWidget(child, nil, true)
						headerWidget.children[#headerWidget.children + 1] = headerChild
						if child.children then
							for _, grandchild in ipairs(child.children) do
								local leafWidget = createWidget(grandchild, nil, false)
								headerChild.children[#headerChild.children + 1] = leafWidget
							end
						end
					else
						-- Leaf widget (feature setting)
						local leafWidget = createWidget(child, nil, false)
						headerWidget.children[#headerWidget.children + 1] = leafWidget
					end
				end
			end
		else
			-- Leaf widget
			local widget = createWidget(moduleInfo, nil, false)
			newParent.children[#newParent.children + 1] = widget
		end
	end
	
	return newParent
end

-- Get widget by name
local function getWidget(name)
	for _, widget in ipairs(ActiveWidgets) do
		if widget.definition.name == name then
			return widget
		end
	end
	return nil
end

-- Set widget visibility
local function setWidgetVisible(widget, visible)
	widget.visible = visible
end

-- Set widget enabled state
local function setWidgetEnabled(widget, enabled)
	widget.enabled = enabled
end

-- Set widget hover state
local function setWidgetHover(widget, isHovered)
	if not WidgetHoverState[widget] then
		WidgetHoverState[widget] = {
			type = "scale",
			duration = 0.15,
			startTime = time(),
			playing = true
		}
	else
		WidgetHoverState[widget].startTime = time()
	end
end

-- Play sound effect for widget interaction
local function playSoundEffect(widget, soundType)
	if not SoundPlaybackState[widget] then
		SoundPlaybackState[widget] = {
			soundType = soundType,
			duration = 0.05,
			startTime = time(),
			playing = true
		}
	else
		SoundPlaybackState[widget].startTime = time()
	end
end

-- Add widget as child
local function addChild(widget, child)
	widget.children[#widget.children + 1] = child
end

-- Remove widget
local function removeWidget(widget)
	for i, w in ipairs(ActiveWidgets) do
		if w == widget then
			table.remove(ActiveWidgets, i)
			return true
		end
	end
	return false
end

-- Initialize widget renderer
local function initWidgetRenderer()
	-- Create root widgets for each category
	ActiveWidgets[1] = createWidget(WidgetDefinitions["primary"], nil, true)
	ActiveWidgets[2] = createWidget(WidgetDefinitions["side"], nil, true)
	ActiveWidgets[3] = createWidget(WidgetDefinitions["qol"], nil, true)
	
	return {
		_activeWidgets = ActiveWidgets,
		_widgetDefinitions = WidgetDefinitions,
		_selectedWidget = SelectedWidget,
		
		-- Public API
		getWidget = getWidget,
		setWidgetVisible = setWidgetVisible,
		setWidgetEnabled = setWidgetEnabled,
		addChild = addChild,
		removeWidget = removeWidget,
		buildWidgetTree = buildWidgetTree,
		render = renderWidget,
		getSelectedWidget = function() return SelectedWidget end,
		selectWidget = function(widget) SelectedWidget = widget end,
		
		-- Animation API
		applyAnimation = applyAnimation,
		updateAnimation = updateAnimation
		
		-- Widget tree building API
		buildWidgetTree = buildWidgetTree
	}
end

-- Export the renderer
return initWidgetRenderer()
