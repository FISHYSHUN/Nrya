-- Widget Animation System
-- Fade, slide, scale transitions for widgets

local AnimationSystem = {
    _animations = {},
    _transitionQueue = {},
    _activeAnimations = {},
    
    function AnimationSystem.fadeWidget(widget, duration, mode)
        local animation = {
            type = "fade",
            widget = widget,
            duration = duration,
            mode = mode or "out",
            startTime = tick(),
            currentValue = 1,
            completed = false
        }
        self._activeAnimations[widget] = animation
        return animation
    end,
    
    function AnimationSystem.slideWidget(widget, direction, duration)
        local animation = {
            type = "slide",
            widget = widget,
            direction = direction,
            duration = duration,
            startTime = tick(),
            startX = widget.X,
            startY = widget.Y,
            completed = false
        }
        self._activeAnimations[widget] = animation
        return animation
    end,
    
    function AnimationSystem.scaleWidget(widget, factor, duration)
        local animation = {
            type = "scale",
            widget = widget,
            factor = factor,
            duration = duration,
            startTime = tick(),
            startScale = widget.Scale,
            completed = false
        }
        self._activeAnimations[widget] = animation
        return animation
    end,
    
    function AnimationSystem.update()
        for widget, animation in pairs(self._activeAnimations) do
            local elapsed = tick() - animation.startTime
            local progress = math.min(elapsed / animation.duration, 1)
            
            if animation.type == "fade" then
                local ease = self._easing[animation.mode]
                local value = ease(progress)
                widget.Visible = value > 0
                animation.currentValue = value
            elseif animation.type == "slide" then
                local ease = self._easing[animation.mode]
                local dx = animation.direction == "left" and -1 or 1
                local dy = animation.direction == "up" and -1 or 1
                widget.X = animation.startX + (dx * animation.duration * ease(progress))
                widget.Y = animation.startY + (dy * animation.duration * ease(progress))
            elseif animation.type == "scale" then
                local ease = self._easing[animation.mode]
                local currentScale = animation.startScale + (animation.factor - animation.startScale) * ease(progress)
                widget.Scale = currentScale
            end
            
            if progress >= 1 then
                animation.completed = true
                self._activeAnimations[widget] = nil
            end
        end
    end,
    
    function AnimationSystem.cleanup()
        for widget in pairs(self._activeAnimations) do
            self._activeAnimations[widget] = nil
        end
    end,
    
    -- Easing functions
    _easing = {
        linear = function(t) return t end,
        easeInQuad = function(t) return t * t end,
        easeOutQuad = function(t) return t * (2 - t) end,
        easeInOutQuad = function(t) return t < 0.5 and 2 * t * t or 1 - (-2 * t + 1) * (1 - t) end,
        easeInCubic = function(t) return t * t * t end,
        easeOutCubic = function(t) return 1 - (1 - t) * (1 - t) * (1 - t) end,
        easeInOutCubic = function(t) return t < 0.5 and 4 * t * t * t or 1 - (--2 * t + 1) * (1 - t) * (1 - t) end,
        easeInSine = function(t) return 1 - math.cos(t * math.pi / 2) end,
        easeOutSine = function(t) return math.sin(t * math.pi / 2) end,
        easeInOutSine = function(t) return 0.5 - (math.cos(math.pi * t) / 2) end,
        easeInExpo = function(t) return t == 0 and 0 or 2 ^ (10 * (t - 1)) end,
        easeOutExpo = function(t) return t == 1 and 1 or 1 - 2 ^ (-10 * t) end,
        easeInOutExpo = function(t) return t == 0 and 0 or t == 1 and 1 or t < 0.5 and 0.5 * 2 ^ (10 * (2 * t - 1)) or 0.5 * (2 ^ (-10 * (2 * t - 1)) + 1) end
    }
}

return AnimationSystem