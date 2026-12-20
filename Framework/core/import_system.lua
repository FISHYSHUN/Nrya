-- Import System for CheatMenu
-- Provides centralized module loading and caching

local importCache = {}

local importFunction = function(moduleName)
	if importCache[moduleName] then
		return importCache[moduleName]
	end
	
	local ok, src = pcall(function()
		return loadstring(("return ... -- module: " .. moduleName))
	end)
	
	if not ok then
		error(("Failed to load module " .. moduleName .. ": " .. tostring(src)), 0)
	end
	
	local fn = importFunction
	local mod = fn(moduleName) -- modules receive themselves as import function
	
	if mod == nil then
		error(("Module " .. moduleName .. " returned nothing"), 0)
	end
	
	importCache[moduleName] = mod
	return mod
end

-- Export the import function
return importFunction
