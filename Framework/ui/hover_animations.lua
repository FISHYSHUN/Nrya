-- Hover Animations
-- Widgets respond to hover state with smooth transitions

local HoverAnimations = {
    _hoverState = {},
    _hoverTimeout = nil,
    _enabled = true
}

-- Hover state for each widget
local function getHoverState(widget)
    return _hoverState[widget] or {
        isHovered = false,
        hoverStartTime = 0,
        hoverTimeout = 0
    }
end

-- Hover state for each widget
local function setHoverState(widget, isHovered)
    if not _hoverState[widget] then
        _hoverState[widget] = {
            isHovered = false,
            hoverStartTime = 0,
            hoverTimeout = 0
        }
    end
    _hoverState[widget].isHovered = isHovered
end

-- Update hover state with timeout
local function updateHoverState(widget, isHovered, timeout)
    if not _hoverState[widget] then
        _hoverState[widget] = {
            isHovered = false,
            hoverStartTime = 0,
            hoverTimeout = 0
        }
    end
    
    local state = _hoverState[widget]
    
    if isHovered then
        state.hoverStartTime = time()
        state.hoverTimeout = timeout or 200 -- milliseconds
    else
        -- If not hovered, clear the state after timeout
        if state.isHovered and time() - state.hoverStartTime > state.hoverTimeout then
            state.isHovered = false
        end
    end
    
    state.isHovered = isHovered
    return state.isHovered
end

-- Simulate hover (useful for testing)
local function simulateHover(widget, isHovered)
    setHoverState(widget, isHovered)
    return getHoverState(widget).isHovered
end

-- Check if widget is currently being hovered
local function isWidgetHovered(widget)
    return getHoverState(widget).isHovered
end

-- Get hover state
local function getHoverState(widget)
    return _hoverState[widget] or { isHovered = false }
end

-- Initialize hover animations
local function init()
    -- Default hover timeout (milliseconds)
    _hoverTimeout = 300
    
    return {
        _hoverState = _hoverState,
        getHoverState = getHoverState,
        setHoverState = setHoverState,
        updateHoverState = updateHoverState,
        simulateHover = simulateHover,
        isWidgetHovered = isWidgetHovered,
        getHoverTimeout = function() return _hoverTimeout end,
        setHoverTimeout = function(timeout) _hoverTimeout = timeout end
    }
end

return init()
