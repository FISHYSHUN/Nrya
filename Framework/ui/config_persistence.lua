-- Configuration Persistence
-- Save/load module states and settings

local ConfigPersistence = {
    _configPath = "CheatMenu/Config/",
    _lastSaveTime = 0,
    _autoSaveInterval = 10,
    _savedData = {},
    
    function ConfigPersistence.init()
        -- Ensure config directory exists
        self._configPath = self._configPath:gsub("%W+", "")
    end,
    
    function ConfigPersistence.save(data)
        local json = require("json")
        local configData = {
            timestamp = tick(),
            data = data
        }
        
        local configPath = self._configPath .. "config_" .. tick() .. ".json"
        local success, err = pcall(json.encode, configData)
        if success then
            local file = io.open(configPath, "w")
            if file then
                file:write(success)
                file:close()
                self._savedData[configPath] = configData
                return true
            end
        end
        return false
    end,
    
    function ConfigPersistence.load()
        local json = require("json")
        
        -- Look for latest config file
        local configFiles = self._findConfigFiles()
        if #configFiles == 0 then
            return nil
        end
        
        local latestFile = configFiles[1]
        local success, data = pcall(function()
            local file = io.open(latestFile, "r")
            if file then
                local content = file:read("a")
                file:close()
                return json.decode(content)
            end
            return nil
        end)
        
        if success and data and data.data then
            self._savedData[latestFile] = data
            return data.data
        end
        return nil
    end,
    
    function ConfigPersistence.loadModule(moduleName)
        local data = self.load()
        if data then
            return data[moduleName] or nil
        end
        return nil
    end,
    
    function ConfigPersistence.saveModule(moduleName, data)
        local saveData = self.load() or {}
        saveData[moduleName] = data
        self.save(saveData)
    end,
    
    function ConfigPersistence.saveAll(modules)
        local saveData = {}
        for name, module in pairs(modules) do
            saveData[name] = module
        end
        self.save(saveData)
    end,
    
    function ConfigPersistence.backup()
        local json = require("json")
        
        for file, data in pairs(self._savedData) do
            local backupPath = file:gsub("%.json$", "_backup_%.json")
            local success, err = pcall(function()
                local file = io.open(backupPath, "r")
                if file then
                    local content = file:read("a")
                    file:close()
                    local newFile = io.open(backupPath, "w")
                    if newFile then
                        newFile:write(content)
                        newFile:close()
                    end
                end
            end)
        end
    end,
    
    function ConfigPersistence.restore(data)
        local saveData = self.load() or {}
        if data then
            for key, value in pairs(data) do
                saveData[key] = value
            end
            self.save(saveData)
        end
    end,
    
    -- Find all config files in directory
    function ConfigPersistence._findConfigFiles()
        local json = require("json")
        local files = {}
        
        -- Scan for .json files
        local function scan(path)
            local entries, err = self._listDirectory(path)
            if not entries then return end
            
            for _, entry in ipairs(entries) do
                local fullPath = path .. "/" .. entry
                if self._isDirectory(fullPath) then
                    scan(fullPath)
                elseif entry:find("%.json$", 1, true) then
                    files[#files + 1] = fullPath
                end
            end
        end
        
        scan(self._configPath)
        return files
    end,
    
    -- Helper functions
    function ConfigPersistence._listDirectory(path)
        -- Placeholder - would use OS-specific methods
        return nil
    end,
    
    function ConfigPersistence._isDirectory(path)
        -- Placeholder
        return false
    end,
    
    -- Auto-save on changes
    function ConfigPersistence.autoSaveInterval(interval)
        self._autoSaveInterval = interval
    end,
    
    function ConfigPersistence.getAutoSaveInterval()
        return self._autoSaveInterval
    end,
    
    function ConfigPersistence.getSavedData()
        return self._savedData
    end,
    
    function ConfigPersistence.clearSavedData()
        self._savedData = {}
    end
}

return ConfigPersistence