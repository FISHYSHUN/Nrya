-- Browser Menu: Google-like search interface
-- Resizable, toggleable, medium-sized GUI

local BrowserMenu = {}
BrowserMenu.__index = BrowserMenu

-- Configuration
local CONFIG = {
    width = 600,
    height = 450,
    minSize = { width = 300, height = 200 },
    maxSize = { width = 1000, height = 800 },
    bgColor = Color3.fromRGB(25, 25, 25),
    headerColor = Color3.fromRGB(40, 40, 40),
    searchBgColor = Color3.fromRGB(30, 30, 30),
    textColor = Color3.fromRGB(255, 255, 255),
    accentColor = Color3.fromRGB(66, 133, 244), -- Google blue
    borderRadius = 12,
    padding = 20
}

-- Create browser menu instance
function BrowserMenu.new()
    local self = setmetatable({}, BrowserMenu)
    
    self.ui = Instance.new("ScreenGui")
    self.ui.Name = "BrowserMenu"
    self.ui.ResetOnSpawn = false
    self.ui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    
    self:CreateContainer()
    self:CreateHeader()
    self:CreateSearchBar()
    self:CreateResults()
    self:CreateToolbar()
    self:CreateControls()
    
    return self
end

-- Create main container frame
function BrowserMenu:CreateContainer()
    local container = Instance.new("Frame")
    container.Name = "Container"
    container.Parent = self.ui
    
    container.BackgroundColor3 = CONFIG.bgColor
    container.BorderSizePixel = 0
    container.Size = UDim2.new(0, CONFIG.width, 0, CONFIG.height)
    
    -- Store original size for resize calculations
    self.container = container
    
    -- Create resize handles
    self:CreateResizeHandle("TopLeft")
    self:CreateResizeHandle("TopRight")
    self:CreateResizeHandle("BottomLeft")
    self:CreateResizeHandle("BottomRight")
end

-- Create top-left resize handle
function BrowserMenu:CreateResizeHandle(position)
    local handle = Instance.new("Frame")
    handle.Name = position .. "Handle"
    handle.Size = UDim2.new(0, 10, 0, 10)
    
    if position == "TopLeft" or position == "BottomLeft" then
        handle.Position = UDim2.new(0, 0, 0, 0)
    elseif position == "TopRight" or position == "BottomRight" then
        handle.Position = UDim2.new(1, -10, 0, 0)
    elseif position == "BottomLeft" or position == "BottomRight" then
        handle.Position = UDim2.new(0, 0, 1, -10)
    end
    
    handle.BackgroundColor3 = CONFIG.headerColor
    handle.BackgroundTransparency = 0.5
    handle.BorderSizePixel = 0
    handle.ZIndex = 10
    
    handle.Activated:Connect(function()
        self:OnResizeStart(position)
    end)
    
    handle.Parent = self.container
    self.resizeHandles[position] = handle
end

-- Create header bar
function BrowserMenu:CreateHeader()
    local header = Instance.new("Frame")
    header.Name = "Header"
    header.Size = UDim2.new(1, 0, 0, 50)
    header.BackgroundColor3 = CONFIG.headerColor
    header.BorderSizePixel = 0
    header.Parent = self.container
    
    -- Title label
    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.Size = UDim2.new(1, -40, 0, 30)
    title.Position = UDim2.new(0, 10, 0, 10)
    title.BackgroundColor3 = 0
    title.Text = "🌐 CheatMenu Browser"
    title.TextColor3 = CONFIG.textColor
    title.TextSize = 16
    title.Font = Enum.Font.GothamBold
    title.Parent = header
    
    -- Back/Forward buttons
    self:CreateNavButton("Back", "⬅️")
    self:CreateNavButton("Forward", "➡️")
    self:CreateNavButton("Home", "🏠")
end

-- Create navigation button
function BrowserMenu:CreateNavButton(name, icon)
    local btn = Instance.new("TextButton")
    btn.Name = name
    btn.Size = UDim2.new(0, 40, 0, 40)
    btn.BackgroundColor3 = 0
    btn.Text = icon
    btn.TextColor3 = CONFIG.textColor
    btn.TextSize = 20
    btn.Font = Enum.Font.Gotham
    btn.Parent = self.container
    
    btn.Activated:Connect(function()
        if name == "Home" then
            self:GoHome()
        elseif name == "Back" then
            self:GoBack()
        elseif name == "Forward" then
            self:GoForward()
        end
    end)
    
    self.navButtons[name] = btn
end

-- Create search bar
function BrowserMenu:CreateSearchBar()
    local searchBar = Instance.new("Frame")
    searchBar.Name = "SearchBar"
    searchBar.Size = UDim2.new(1, -40, 0, 70)
    searchBar.Position = UDim2.new(0, 20, 0, 60)
    searchBar.BackgroundColor3 = CONFIG.searchBgColor
    searchBar.BorderSizePixel = 0
    searchBar.Parent = self.container
    
    -- Search input
    local input = Instance.new("TextBox")
    input.Name = "SearchInput"
    input.Size = UDim2.new(1, -20, 0, 50)
    input.Position = UDim2.new(0, 10, 0, 10)
    input.BackgroundColor3 = 0
    input.PlaceholderText = "Search the web... (e.g., 'roblox cheats', 'lua frameworks')"
    input.TextColor3 = CONFIG.textColor
    input.Font = Enum.Font.Gotham
    input.FontSize = Enum.FontSize.Size_18
    input.Parent = searchBar
    
    -- Search icon
    local icon = Instance.new("TextLabel")
    icon.Name = "SearchIcon"
    icon.Size = UDim2.new(0, 30, 0, 30)
    icon.Position = UDim2.new(0, 10, 0, 10)
    icon.BackgroundColor3 = 0
    icon.Text = "🔍"
    icon.TextColor3 = Color3.fromRGB(150, 150, 150)
    icon.TextSize = 24
    icon.Font = Enum.Font.GothamBold
    icon.Parent = searchBar
    
    -- Submit button
    local submitBtn = Instance.new("TextButton")
    submitBtn.Name = "SearchBtn"
    submitBtn.Size = UDim2.new(0, 40, 0, 40)
    submitBtn.Position = UDim2.new(1, -25, 0, 15)
    submitBtn.BackgroundColor3 = CONFIG.accentColor
    submitBtn.Text = "🔎"
    submitBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    submitBtn.TextSize = 24
    submitBtn.Font = Enum.Font.GothamBold
    submitBtn.Parent = searchBar
    
    -- Create text connections
    input.TextConnection = input:GetPropertyChangedSignal("Text"):Connect(function()
        local text = input.Text:Trim()
        if text == "" then
            icon.TextColor3 = Color3.fromRGB(150, 150, 150)
        else
            icon.TextColor3 = Color3.fromRGB(66, 133, 244)
        end
    end)
    
    submitBtn.Activated:Connect(function()
        self:OnSearchSubmit(input.Text:Trim())
    end)
    
    searchBar.SearchBar = searchBar
    searchBar.SearchInput = input
    searchBar.SearchIcon = icon
    searchBar.SubmitBtn = submitBtn
end

-- Create results display area
function BrowserMenu:CreateResults()
    local results = Instance.new("Frame")
    results.Name = "Results"
    results.Size = UDim2.new(1, -40, 0, 300)
    results.Position = UDim2.new(0, 20, 0, 140)
    results.BackgroundColor3 = 0
    results.BorderSizePixel = 0
    results.Parent = self.container
    
    results.Visible = false
    results.Name = "Results"
    
    local resultsTitle = Instance.new("TextLabel")
    resultsTitle.Name = "ResultsTitle"
    resultsTitle.Size = UDim2.new(1, -20, 0, 40)
    resultsTitle.Position = UDim2.new(0, 10, 0, 0)
    resultsTitle.Text = "Search Results"
    resultsTitle.TextColor3 = CONFIG.textColor
    resultsTitle.TextSize = 18
    resultsTitle.Font = Enum.Font.GothamBold
    resultsTitle.Parent = results
    
    local resultsCount = Instance.new("TextLabel")
    resultsCount.Name = "ResultsCount"
    resultsCount.Size = UDim2.new(1, -20, 0, 30)
    resultsCount.Position = UDim2.new(0, 10, 0, 45)
    resultsCount.Text = "About 2,340,000 results (0.42 seconds)"
    resultsCount.TextColor3 = Color3.fromRGB(150, 150, 150)
    resultsCount.TextSize = 14
    resultsCount.Font = Enum.Font.Gotham
    resultsCount.Parent = results
    
    self.results = results
end

-- Create toolbar (tabs, address bar, etc.)
function BrowserMenu:CreateToolbar()
    local toolbar = Instance.new("Frame")
    toolbar.Name = "Toolbar"
    toolbar.Size = UDim2.new(1, -40, 0, 40)
    toolbar.Position = UDim2.new(0, 20, 0, 10)
    toolbar.BackgroundColor3 = CONFIG.headerColor
    toolbar.BorderSizePixel = 0
    toolbar.Parent = self.container
    
    -- URL input (address bar)
    local urlInput = Instance.new("TextBox")
    urlInput.Name = "UrlInput"
    urlInput.Size = UDim2.new(1, -50, 0, 30)
    urlInput.Position = UDim2.new(0, 10, 0, 5)
    urlInput.BackgroundColor3 = 0
    urlInput.PlaceholderText = "Search the web..."
    urlInput.TextColor3 = CONFIG.textColor
    urlInput.Font = Enum.Font.Gotham
    urlInput.FontSize = Enum.FontSize.Size_14
    urlInput.Parent = toolbar
    
    urlInput.Activated:Connect(function()
        -- Simulate navigating to URL
        self:OnUrlChanged(urlInput.Text:Trim())
    end)
    
    toolbar.UrlInput = urlInput
end

-- Create toggle/visibility controls
function BrowserMenu:CreateControls()
    -- Visibility toggle button (could be added to header)
    self.visibilityToggled = false
end

-- ============ Core Functions ============

function BrowserMenu:GoHome()
    self.urlInput.Text = "https://cheatmenu.search"
    self:OnUrlChanged(self.urlInput.Text)
end

function BrowserMenu:GoBack()
    -- Could implement history stack
    print("[BrowserMenu] Going back")
end

function BrowserMenu:GoForward()
    -- Could implement history stack
    print("[BrowserMenu] Going forward")
end

function BrowserMenu:OnUrlChanged(url)
    -- Simulate URL navigation
    local isSearch = url:lower():find("search") or url:lower():find("cheat") or url:lower():find("lua")
    
    if isSearch then
        self:PerformSearch(url)
    else
        self:ShowResults("Navigating to: " .. url)
    end
end

function BrowserMenu:OnSearchSubmit(query)
    self:PerformSearch(query)
end

function BrowserMenu:PerformSearch(query)
    if query == "" then
        return
    end
    
    -- Simulate search results
    self:ShowResults(query)
end

function BrowserMenu:ShowResults(query)
    self.results.Visible = true
    
    local resultsCount = self.results.ResultsCount
    resultsCount.Text = "About 1,234,000 results (0.31 seconds)"
    
    -- Create simulated search results
    local resultsTitle = self.results.ResultsTitle
    resultsTitle.Text = "Results for: " .. query
    
    -- Add sample results
    local sampleResults = {
        { title = "CheatMenu Framework - GitHub", url = "github.com/FISHYSHUN/Nrya", desc = "The official CheatMenu framework repository with all modules and configurations." },
        { title = "Roblox Lua Cheat Frameworks", url = "roblox.com", desc = "Popular cheat frameworks for Roblox games including Nrya, Plumbob, and others." },
        { title = "Luau Scripting Guide", url = "roblox.com/docs", desc = "Official Luau documentation for Roblox scripting and framework development." },
        { title = "Browser Menu Implementation", url = "docs.roblox.com", desc = "How to create browser-style UI in Roblox using ScreenGui and Frames." },
        { title = "Search API Reference", url = "api.roblox.com", desc = "Roblox API reference for web services and data." },
    }
    
    for i, result in ipairs(sampleResults) do
        local resultFrame = Instance.new("Frame")
        resultFrame.Name = "Result" .. i
        resultFrame.Size = UDim2.new(1, -20, 0, 60)
        resultFrame.Position = UDim2.new(0, 10, 0, (i - 1) * 65)
        resultFrame.BackgroundColor3 = 0
        resultFrame.BorderSizePixel = 0
        resultFrame.Parent = self.results
        
        local resultTitle = Instance.new("TextLabel")
        resultTitle.Name = "ResultTitle"
        resultTitle.Size = UDim2.new(1, -20, 0, 20)
        resultTitle.Position = UDim2.new(0, 10, 0, 5)
        resultTitle.Text = result.title
        resultTitle.TextColor3 = CONFIG.textColor
        resultTitle.TextSize = 14
        resultTitle.Font = Enum.Font.GothamBold
        resultTitle.Parent = resultFrame
        
        local resultUrl = Instance.new("TextLabel")
        resultUrl.Name = "ResultUrl"
        resultUrl.Size = UDim2.new(1, -20, 0, 15)
        resultUrl.Position = UDim2.new(0, 10, 0, 28)
        resultUrl.Text = result.url
        resultUrl.TextColor3 = CONFIG.accentColor
        resultUrl.TextSize = 12
        resultUrl.Font = Enum.Font.Gotham
        resultUrl.Parent = resultFrame
        
        local resultDesc = Instance.new("TextLabel")
        resultDesc.Name = "ResultDesc"
        resultDesc.Size = UDim2.new(1, -20, 0, 20)
        resultDesc.Position = UDim2.new(0, 10, 0, 45)
        resultDesc.Text = result.desc
        resultDesc.TextColor3 = Color3.fromRGB(150, 150, 150)
        resultDesc.TextSize = 12
        resultDesc.Font = Enum.Font.Gotham
        resultDesc.Parent = resultFrame
    end
end

-- ============ Resize Handling ============

function BrowserMenu:OnResizeStart(position)
    -- Determine which axis to resize based on position
    local deltaX = 0
    local deltaY = 0
    
    if position == "TopLeft" or position == "TopRight" then
        deltaX = 0
        deltaY = -10
    elseif position == "BottomLeft" or position == "BottomRight" then
        deltaX = 0
        deltaY = 10
    elseif position == "TopLeft" or position == "BottomLeft" then
        deltaX = -10
        deltaY = 0
    elseif position == "TopRight" or position == "BottomRight" then
        deltaX = 10
        deltaY = 0
    end
    
    local oldWidth = self.container.Size.X.Offset
    local oldHeight = self.container.Size.Y.Offset
    
    -- Store starting offset
    self.resizeStartX = position == "Left" and 20 or 0
    self.resizeStartY = position == "Top" and 10 or 0
    
    -- Connect to mouse movement
    self.resizeMouse = self.container.MouseMove:Connect(function()
        local newWidth = oldWidth + deltaX
        local newHeight = oldHeight + deltaY
        
        -- Clamp to min/max
        newWidth = math.max(CONFIG.minSize.width, math.min(CONFIG.maxSize.width, newWidth))
        newHeight = math.max(CONFIG.minSize.height, math.min(CONFIG.maxSize.height, newHeight))
        
        self.container.Size = UDim2.new(0, newWidth, 0, newHeight)
    end)
    
    -- Connect to mouse release
    self.resizeReleased = self.container.MouseButton1Released:Connect(function()
        if self.resizeMouse then
            self.resizeMouse:Disconnect()
        end
        if self.resizeReleased then
            self.resizeReleased:Disconnect()
        end
    end)
end

-- ============ Toggle/Visibility ============

function BrowserMenu:Toggle()
    self.visibilityToggled = not self.visibilityToggled
    self.container.Visible = self.visibilityToggled
    return self.visibilityToggled
end

function BrowserMenu:IsVisible()
    return self.visibilityToggled
end

-- ============ Get/Set Size ============

function BrowserMenu:SetSize(width, height)
    local newWidth = math.max(CONFIG.minSize.width, math.min(CONFIG.maxSize.width, width))
    local newHeight = math.max(CONFIG.minSize.height, math.min(CONFIG.maxSize.height, height)) 
    self.container.Size = UDim2.new(0, newWidth, 0, newHeight)
end

function BrowserMenu:GetSize()
    return self.container.Size.X.Offset, self.container.Size.Y.Offset
end

-- ============ Destroy ============

function BrowserMenu:Destroy()
    if self.resizeMouse then
        self.resizeMouse:Disconnect()
    end
    if self.resizeReleased then
        self.resizeReleased:Disconnect()
    end
    self.ui:Destroy()
end

return BrowserMenu
