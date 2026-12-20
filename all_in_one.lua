local function getLoader()
    local sibling = script and script.Parent and script.Parent:FindFirstChild("loader")
    if sibling then return require(sibling) end
    if readfile and loadstring then return assert(loadstring(readfile("loader.lua"), "@loader.lua"))() end
    return assert(loadfile("loader.lua"))()
end
local menu = getLoader().run()
if getgenv then getgenv().CheatMenu = menu end
return menu
