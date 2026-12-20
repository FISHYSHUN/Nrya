-- Sample the client frame rate over a short window.
local performance = {
    name = "Performance Monitor",
    description = "Track client frame rate and memory use",
    enabled = false,
    features = {
        {name = "FPS Monitor", description = "Average frame rate", enabled = false, category = "metrics"},
        {name = "Memory Usage", description = "Total client memory", enabled = false, category = "metrics"},
    },
    settings = {
        updateInterval = 0.5,
        showFPS = true,
    },
}

function performance.new(interval)
    interval = interval or performance.settings.updateInterval
    assert(type(interval) == "number" and interval > 0 and interval < math.huge, "Invalid sample interval")
    local frames, elapsed = 0, 0
    local sampler = {}

    function sampler:reset()
        frames, elapsed = 0, 0
    end

    function sampler:sample(deltaSeconds)
        if type(deltaSeconds) ~= "number" or not (deltaSeconds > 0 and deltaSeconds < math.huge) then return end
        frames, elapsed = frames + 1, elapsed + deltaSeconds
        if elapsed < interval then return end
        local result = {fps = frames / elapsed, frameMs = 1000 * elapsed / frames}
        self:reset()
        return result
    end

    return sampler
end

function performance.getMemoryMb(stats)
    local ok, memory = pcall(function() return stats:GetTotalMemoryUsageMb() end)
    if ok and type(memory) == "number" and memory >= 0 and memory < math.huge then return memory end
end

return performance
