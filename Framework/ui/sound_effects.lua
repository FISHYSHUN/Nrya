-- Sound Effects
-- Play sounds for widget interactions

local SoundEffects = {
    _sounds = {},
    _volume = 0.3,
    _enabled = true
}

-- Sound definitions
local Sounds = {
    HOVER_ENTER = {
        name = "hover_enter",
        type = "effect",
        volume = 0.1,
        pitch = 1.0,
        -- Roblox sound IDs or paths
        id = 270968, -- Placeholder - actual sound IDs can be set
        description = "Play when mouse enters widget"
    },
    HOVER_EXIT = {
        name = "hover_exit",
        type = "effect",
        volume = 0.1,
        pitch = 1.0,
        id = 270969, -- Placeholder
        description = "Play when mouse leaves widget"
    },
    CLICK = {
        name = "click",
        type = "effect",
        volume = 0.2,
        pitch = 1.0,
        id = 270970, -- Placeholder
        description = "Play on widget click"
    },
    TOGGLE = {
        name = "toggle",
        type = "effect",
        volume = 0.25,
        pitch = 1.0,
        id = 270971, -- Placeholder
        description = "Play when widget is toggled"
    },
    ERROR = {
        name = "error",
        type = "effect",
        volume = 0.3,
        pitch = 0.8,
        id = 270972, -- Placeholder
        description = "Play on error/invalid action"
    }
}

-- Sound playback state
local PlaybackState = {
    _activeSounds = {},
    _playbackQueue = {},
    _currentSound = nil
}

-- Play a sound
local function playSound(soundName, widget, volume)
    if not _sounds[soundName] then
        print("[Sound] Unknown sound: " .. soundName)
        return false
    end
    
    local sound = Sounds[soundName]
    if not sound then
        print("[Sound] Sound definition missing: " .. soundName)
        return false
    end
    
    -- Create playback instance
    local playback = {
        sound = sound,
        volume = sound.volume * (volume or _volume),
        pitch = sound.pitch,
        startTime = time(),
        duration = 0.1, -- Short duration for UI sounds
        widget = widget
    }
    
    PlaybackState._activeSounds[widget] = playback
    
    -- If sound is already playing, stop it first
    if PlaybackState._currentSound then
        PlaybackState._currentSound.playback = nil
    end
    
    PlaybackState._currentSound = playback
    
    -- Return true if sound played
    return true
end

-- Stop current sound
local function stopSound()
    if PlaybackState._currentSound then
        PlaybackState._currentSound.playback = nil
        PlaybackState._currentSound = nil
    end
end

-- Update active sounds (called during render cycle)
local function updateSounds(deltaTime)
    for widget, playback in pairs(PlaybackState._activeSounds) do
        if not playback.playback then
            PlaybackState._activeSounds[widget] = nil
            continue
        end
        
        local elapsed = time() - playback.startTime
        local remaining = playback.duration - elapsed
        
        if remaining <= 0 then
            -- Sound finished
            playback.playback = nil
        else
            -- Continue playing
            PlaybackState._currentSound = playback
        end
    end
end

-- Set global volume
local function setVolume(volume)
    _volume = math.clamp(volume or 0, 0, 1)
end

-- Enable/disable sound effects
local function setEnabled(enabled)
    _enabled = enabled
end

-- Initialize sound effects
local function init()
    _sounds = Sounds
    
    return {
        playSound = playSound,
        stopSound = stopSound,
        updateSounds = updateSounds,
        setVolume = setVolume,
        setEnabled = setEnabled,
        _sounds = Sounds,
        _volume = _volume,
        _enabled = _enabled
    }
end

return init()
