
cleanupResources = function(thread, result77)
        if typeof(thread) == "RBXScriptConnection" then
                thread:Disconnect()
        elseif type(thread) == "thread" and coroutine.status(thread) ~= "dead" then
                task.cancel(thread)
        else
                if type(thread) == "table" then
                        result77 = result77 or {}
                        if result77[thread] then
                                return
                        end
                        result77[thread] = true

                        for _, encodedString in pairs(thread) do
                                cleanupResources(encodedString, result77)
                        end
                end
        end
end

callWithRestoredThreadIdentity = function(line, ...)
        if type(line) == "function" then
                local knob = getthreadidentity()
                local packed = table.pack(...)
                pcall(line, table.unpack(packed, 1, packed.n))
                setthreadidentity(knob)
        end
end

do
        local globalTable = getgenv()

        if not globalTable.InfinityNetCheatBlocked then
                globalTable.InfinityNetCheatBlocked = true

                pcall(function()
                        if typeof(hookfunction) ~= "function" or typeof(newcclosure) ~= "function" then
                                return
                        end

                        local fireServerMethod = Instance.new("RemoteEvent").FireServer
                        local originalFireServer

                        originalFireServer = hookfunction(fireServerMethod, newcclosure(function(self, ...)
                                if select(1, ...) == "X-23" then
                                        return
                                end

                                return originalFireServer(self, ...)
                        end))
                end)
        end
end

do
        local function mergeTables(line)
                local sourceTable = line or {}

                for vertex, innerValue in pairs(sourceTable) do
                        pcall(function()
                                        for neighbor, encodedString in pairs(innerValue) do
                                                vertex[neighbor] = encodedString
                                        end
                                end)
                end
        end

        globalEnvironment = getgenv()
        scriptKey = script_key or globalEnvironment.script_key
        local result4 = globalEnvironment.InfinityState
        local effect = globalEnvironment.InfinityUI

        if type(result4) == "table" then
                callWithRestoredThreadIdentity(result4.Unload)
        end

        if type(effect) == "table" then
                callWithRestoredThreadIdentity(effect.Destroy, effect)
        end

        if type(result4) == "table" and not result4.Unloaded then
                do
                        result4.Unloading = true
                        result4.Loaded = false
                        callWithRestoredThreadIdentity(result4.StreakRestore or result4.Streak_Restore)
                        callWithRestoredThreadIdentity(result4.AntiLagRestore)
                        callWithRestoredThreadIdentity(result4.NoRenderRestore)
                        mergeTables(result4.AntiLagCache)
                        mergeTables(result4.RenderCache)
                        result4.AntiLagCache = nil
                        result4.RenderCache = nil
                        callWithRestoredThreadIdentity(cleanupResources, result4)

                        do
                                local iteratorFunction = result4.ESPLabels or result4.ESP_Labels or result4.Esp_Labels or {}

                                for _, innerValue in pairs(iteratorFunction) do
                                        if innerValue.Billboard then
                                                pcall(function()
                                                                innerValue.Billboard:Destroy()
                                                        end)
                                        end
                                end
                        end
                end

                for _, innerValue in pairs({
                        "KeybindPanel",
                        "StatsPanel",
                        nil,
                        "TriggerPanel",
                        nil,
                        "Spam_Panel",
                        "Trigger_Panel",
                }) do
                        do
                                local currentDate = result4[innerValue]

                                if type(currentDate) == "table" and typeof(currentDate.Gui) == "Instance" then
                                        pcall(function()
                                                        currentDate.Gui:Destroy()
                                                end)
                                end
                        end
                end

                do
                        local lineIterator = result4.ExtraStats or {}

                        for _, innerValue in pairs(lineIterator) do
                                local top = type(innerValue) == "table"
                                local cell

                                if top then
                                        cell = typeof(innerValue.Gui) == "Instance"
                                else
                                        cell = top
                                end

                                if cell then
                                        pcall(function()
                                                        innerValue.Gui:Destroy()
                                                end)
                                end
                        end
                end

                result4.Unloaded = true
        end

        if type(effect) == "table" and typeof(effect.screenGuiYay) == "Instance" then
                pcall(function()
                                effect.screenGuiYay:Destroy()
                        end)
        end

        if globalEnvironment.InfinityUI == effect then
                globalEnvironment.InfinityUI = nil
        end

        if globalEnvironment.InfinityState == result4 then
                globalEnvironment.InfinityState = nil
        end
end

do
        local result52

        do
                local wrapper = cloneref or function(line)
                        return line
                end

                tweenService = wrapper(game:GetService("TweenService"))
                userInputService = wrapper(game:GetService("UserInputService"))
                runService = wrapper(game:GetService("RunService"))
                playersService = wrapper(game:GetService("Players"))
                textService = wrapper(game:GetService("TextService"))
                guiService = wrapper(game:GetService("GuiService"))
                httpService = wrapper(game:GetService("HttpService"))
                contentProvider = wrapper(game:GetService("ContentProvider"))
                replicatedStorage = wrapper(game:GetService("ReplicatedStorage"))
                coreGui = wrapper(game:GetService("CoreGui"))
                result52 = wrapper(game:GetService("Stats"))
                teleportService = wrapper(game:GetService("TeleportService"))
        end

        do
                local function mainLoop(line)
                        for _, encodedString in line:GetChildren() do
                                if encodedString.Name == "v0rtexdBestUIEver" and encodedString:IsA("ScreenGui") then
                                        encodedString:Destroy()
                                end
                        end
                end

                if gethui then
                        local decoded, loadError = pcall(gethui)

                        if decoded then
                                callWithRestoredThreadIdentity(mainLoop, loadError)
                        end
                end

                callWithRestoredThreadIdentity(mainLoop, coreGui)
        end

        local functionReference = nil
        latestPingMs = nil
        refreshDataPing = function()if not  functionReference or not  functionReference .Parent then local i= result52 :FindFirstChild("Network");local y=i and(i:FindFirstChild("ServerStatsItem")); functionReference =y and(y:FindFirstChild("Data Ping"));end;if  functionReference then local i,y=pcall( functionReference .GetValue, functionReference );local currentLength=i and type(y)=="number"and y>0 and y==y and y<math.huge;if currentLength then  latestPingMs =y;end;end;end
end

do
        do
                do
                        local knob = assert
                        local top = type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function" and type(makefolder) == "function" and type(isfolder) == "function"

                        if top then
                                top = type(listfiles) == "function"
                        end

                        if top then
                                top = type(delfile) == "function"
                        end

                        knob(top, "filesystem is not supported")
                end

                qState = nil
                configManager = nil
                unloadScript = nil
                configData = {}
                flags = nil

                configSections = {
                        "Toggles",
                        "Sliders",
                        "DoubleSliders",
                        "Dropdowns",
                        "Textboxes",
                        "Keybinds",
                        "UnlockAll",
                        "Colors",
                }

                do
                        local sourceTable = {
                                nil,
                                nil,
                                "Cooldown_Protection",
                                "Parry_On_Dribble",
                                nil,
                                "Anti_Blindness",
                                "Anti_Phantom",
                                "Anti_Curve",
                                "Dynamic_Spam",
                                "Manual_Spam",
                                "Auto_Preclick",
                                nil,
                                "Auto_Parry",
                                "Auto_Spam",
                                nil,
                                "Auto_Rejoin",
                                "Auto_Vote",
                                "Death_Slash",
                                "Time_Hole",
                                "No_Render",
                                "Anti_Lag",
                                "Ability_ESP",
                                "Device_Spoof",
                                "Mobile_Button",
                                nil,
                                "Ball_Stats",
                                "Unlock_All",
                                "Custom_Streak",
                                "Hit_Freeze",
                                nil,
                                "Anti_AFK",
                                "Anim_Fix",
                                "Config_List",
                                nil,
                        }

                        normalizeConfigKey = function(line)
                                if type(line) ~= "string" then
                                        return line
                                end

                                for _, encodedString in pairs(sourceTable) do
                                        line = line:gsub(encodedString, encodedString == "Anti_Curve" and "Anticurve" or encodedString:gsub("_", ""))
                                end

                                return line
                        end
                end
        end

        do
                migrateConfigData = function(line)
                        for _, innerValue in pairs(configSections) do
                                local currentDate = line[innerValue]

                                if type(currentDate) == "table" then
                                        local sourceTable = {}

                                        for vertex in pairs(currentDate) do
                                                local packed = normalizeConfigKey(vertex)

                                                if packed ~= vertex then
                                                        sourceTable[vertex] = packed
                                                end
                                        end

                                        for vertex, id in pairs(sourceTable) do
                                                if currentDate[id] == nil then
                                                        currentDate[id] = currentDate[vertex]
                                                end

                                                currentDate[vertex] = nil
                                        end
                                end
                        end

                        local result60 = line.Toggles

                        if type(result60) == "table" then
                                for vertex, innerValue in pairs({
                                        Claim_Daily_Gifts = "Claim_Daily_Rewards",
                                        Claim_Welcome_Rewards = "Claim_Daily_Rewards",
                                        Claim_Playtime_Gifts = "Claim_Playtime_Rewards",
                                }) do
                                        for _, encodedString in pairs({ "", ":notify" }) do
                                                if result60[vertex .. encodedString] ~= nil then
                                                        result60[innerValue .. encodedString] = result60[innerValue .. encodedString] == true or result60[vertex .. encodedString] == true
                                                        result60[vertex .. encodedString] = nil
                                                end
                                        end
                                end
                        end

                        return line
                end

                do
                        local sourceTable = {
                                AutoParry_Type = true,
                        }

                        configFileStore = {
                                Writing = {},
                                Pending = {},
                                Read = function(line)
                                        if not isfile(line) then
                                                return
                                        end
                                        local knob = readfile(line)
                                        local decoded, loadError = pcall(httpService.JSONDecode, httpService, knob)
                                        if decoded and type(loadError) == "table" then
                                                return loadError
                                        end
                                end,
                                Write = function(line, object)
                                        configFileStore.Pending[line] = httpService:JSONEncode(object)
                                        if configFileStore.Writing[line] then
                                                return
                                        end
                                        configFileStore.Writing[line] = true

                                        while true do
                                                local knob = configFileStore.Pending[line]
                                                configFileStore.Pending[line] = nil
                                                local decoded, loadError = pcall(writefile, line, knob)

                                                if not decoded then
                                                        configFileStore.Writing[line] = nil
                                                        error(loadError)
                                                end

                                                if configFileStore.Pending[line] ~= nil then
                                                        continue
                                                end
                                                break
                                        end

                                        configFileStore.Writing[line] = nil
                                end,
                        }

                        deepCopy = nil

                        deepCopy = function(line)
                                if type(line) ~= "table" then
                                        return line
                                end
                                local players = {}

                                for vertex, innerValue in pairs(line) do
                                        players[vertex] = deepCopy(innerValue)
                                end

                                return players
                        end

                        saveConfig = function()
                                if not qState or not qState.Loaded or qState.Unloading or configManager and configManager.Applying then
                                        return
                                end

                                if not isfolder("Infinity") then
                                        makefolder("Infinity")
                                end

                                configFileStore.Write("Infinity/Infinity.json", configData)

                                if configManager and configManager.Active and configManager.Save then
                                        configManager:Save(configManager.Active, false)
                                end
                        end

                                                if isfile("Flyte/Flyte.json") and not isfile("Infinity/Infinity.json") then
                                local legacyConfig = configFileStore.Read("Flyte/Flyte.json")
                                if type(legacyConfig) == "table" then
                                        if not isfolder("Infinity") then
                                                makefolder("Infinity")
                                        end
                                        configFileStore.Write("Infinity/Infinity.json", legacyConfig)
                                end
                        end
                        if isfile("Infinity/Infinity.json.backup") then
                                pcall(delfile, "Infinity/Infinity.json.backup")
                        end

                        configData = configFileStore.Read("Infinity/Infinity.json") or configData

                        for _, innerValue in pairs(configSections) do
                                configData[innerValue] = type(configData[innerValue]) == "table" and configData[innerValue] or {}
                        end

                        migrateConfigData(configData)

                        for _, innerValue in pairs({ "ManualSpam", "manual_spam_enabled" }) do
                                configData.Toggles[innerValue] = nil
                        end

                        normalizeKeyInputTypes = function(line)
                                for vertex, innerValue in pairs(line) do
                                        local top = innerValue == "Keypress"

                                        if not top then
                                                top = sourceTable[vertex] and innerValue ~= "Remote" and innerValue ~= nil and innerValue ~= nil
                                        end

                                        if top then
                                                line[vertex] = "VIM"
                                        end
                                end
                        end
                end
        end

        normalizeKeyInputTypes(configData.Dropdowns)

        if next(configData.Keybinds) == nil and isfile("FlyteBB_Keybinds.json") then
                local jsonString = configFileStore.Read("FlyteBB_Keybinds.json")

                if type(jsonString) == "table" then
                        configData.Keybinds = jsonString
                end
        end

        do
                local sourceTable = {}

                fontCache = { new = function(line, object, descendant)
                                local knob = "_"
                                local query = tostring(line) .. knob .. tostring(object) .. "_" .. tostring(descendant)
                                local currentDate = sourceTable[query]

                                if not currentDate then
                                        local decoded, loadError = pcall(function()
                                                return Font.new(line, object, descendant)
                                        end)

                                        if not decoded or not loadError then
                                                decoded, loadError = pcall(function()
                                                        return Font.fromEnum(Enum.Font.GothamSemibold)
                                                end)
                                        end

                                        if not decoded or not loadError then
                                                error(loadError or "Font constructors are unavailable in this runtime", 2)
                                        end
                                        currentDate = loadError
                                        sourceTable[query] = currentDate
                                end

                                return currentDate
                        end }
        end
end

do
        local result18, sourceTable, players, result9, knob, currentDate, packed, index25

        do
                result18 = configData.Keybinds
                sourceTable = {}
                players = {}
                result9 = {}

                do
                        local index43 = 0
                        knob = nil
                        currentDate = nil
                        packed = nil

                        local function binarySearch(line)
                                if line == "MouseButton3" then
                                        return Enum.UserInputType.MouseButton3
                                end
                                return type(line) == "string" and Enum.KeyCode[line] or Enum.KeyCode.Unknown
                        end

                        index25 = function(line)
                                if line.UserInputType == Enum.UserInputType.Keyboard then
                                        return line.KeyCode
                                end

                                if line.UserInputType == Enum.UserInputType.MouseButton3 then
                                        return line.UserInputType
                                end
                        end

                        keybindRegistry = {
                                Resolve = function(line)
                                        return binarySearch(line)
                                end,
                                Display = function(line)
                                        return line == Enum.UserInputType.MouseButton3 and "M3" or line.Name
                                end,
                                Get = function(line)
                                        local radians = result18[line]
                                        return binarySearch(type(radians) == "table" and radians.Key or radians)
                                end,
                                Set = function(line, object)
                                        if not object or object == Enum.KeyCode.Unknown then
                                                result18[line] = nil
                                        else
                                                result18[line] = { Key = object.Name, Mode = keybindRegistry.GetMode(line) }
                                        end

                                        saveConfig()

                                        if result9[line] then
                                                result9[line](keybindRegistry.Get(line))
                                        end

                                        local deferredFunction = qState and qState.RefreshKeybinds
                                        if type(deferredFunction) == "function" then
                                                task.defer(deferredFunction)
                                        end
                                end,
                                GetMode = function(line)
                                        local radians = result18[line]
                                        if type(radians) == "table" and (radians.Mode == "Toggle" or radians.Mode == "Hold") then
                                                return radians.Mode
                                        end
                                        return "Toggle"
                                end,
                                SetMode = function(line, object)
                                        local radians = keybindRegistry.Get(line)

                                        if radians == Enum.KeyCode.Unknown then
                                                result18[line] = { Mode = object }
                                        else
                                                result18[line] = { Key = radians.Name, Mode = object }
                                        end

                                        saveConfig()

                                        local deferredFunction = qState and qState.RefreshKeybinds
                                        if type(deferredFunction) == "function" then
                                                task.defer(deferredFunction)
                                        end
                                end,
                                SetMeta = function(line, object)
                                        local radians = players[line]

                                        if radians and radians.Order then
                                                object.Order = radians.Order
                                        else
                                                index43 += 1
                                                object.Order = index43
                                        end

                                        players[line] = object

                                        local deferredFunction = qState and qState.RefreshKeybinds
                                        if type(deferredFunction) == "function" then
                                                task.defer(deferredFunction)
                                        end
                                end,
                                RegisterDisplay = function(line, object)
                                        result9[line] = object
                                end,
                                GetAll = function()
                                        local sorted = {}
                                        local neighbors = {}

                                        for _, particle in pairs(players) do
                                                if not particle.Parent then
                                                        neighbors[string.lower(particle.Name or "")] = particle.Order or 9999
                                                end
                                        end

                                        for vertex, particle in pairs(players) do
                                                local angleRadians = keybindRegistry.Get(vertex)

                                                if angleRadians ~= Enum.KeyCode.Unknown then
                                                        local track = nil

                                                        if particle.GetState then
                                                                track = particle.GetState()
                                                        end

                                                        table.insert(sorted, {
                                                        Id = vertex,
                                                        Name = particle.Name or vertex,
                                                        Key = keybindRegistry.Display(angleRadians),
                                                        Mode = particle.DisplayMode or keybindRegistry.GetMode(vertex),
                                                        Group = particle.Group,
                                                        Parent = particle.Parent,
                                                        Order = particle.Order or 9999,
                                                        ParentOrder = particle.Parent and neighbors[string.lower(particle.Parent)] or particle.Order or 9999,
                                                        Active = track,
                                                })
                                                end
                                        end

                                        table.sort(sorted, function(line, object)
                                                if line.ParentOrder ~= object.ParentOrder then
                                                        return line.ParentOrder < object.ParentOrder
                                                end

                                                if line.Parent ~= nil ~= object.Parent ~= nil then
                                                        return line.Parent == nil
                                                end

                                                if line.Parent and object.Parent and line.Active ~= object.Active then
                                                        return line.Active == true
                                                end
                                                return line.Order < object.Order
                                        end)

                                        return sorted
                                end,
                                FindDuplicate = function(line, object, descendant)
                                        if not line or not descendant or descendant == Enum.KeyCode.Unknown then
                                                return nil
                                        end
                                        local targetPlayerName = descendant.Name

                                        for vertex, particle in pairs(players) do
                                                if vertex ~= object and particle.Group == line then
                                                        local angleRadians = result18[vertex]
                                                        if (type(angleRadians) == "table" and angleRadians.Key or angleRadians) == targetPlayerName then
                                                                return particle.Name
                                                        end
                                                end
                                        end

                                        return nil
                                end,
                                Register = function(line, object)
                                        sourceTable[line] = object
                                end,
                                BeginListen = function(line, object, descendant)
                                        knob = line
                                        currentDate = object
                                        packed = descendant
                                end,
                                IsListening = function()
                                        return knob ~= nil
                                end,
                        }
                end
        end

        local connection = userInputService.InputBegan:Connect(function(inputObject, vectorB)
                        local adjustLightingBasedOnSpin = index25(inputObject)
                        if not adjustLightingBasedOnSpin then
                                return
                        end

                        if knob then
                                local radians = knob
                                local angleRadians = currentDate
                                local track = packed
                                knob = nil
                                currentDate = nil
                                packed = nil
                                if adjustLightingBasedOnSpin == Enum.KeyCode.Unknown then
                                        return
                                end

                                if adjustLightingBasedOnSpin == Enum.KeyCode.Escape then
                                        if angleRadians then
                                                angleRadians(keybindRegistry.Get(radians))
                                        end

                                        return
                                end

                                if adjustLightingBasedOnSpin == Enum.KeyCode.Backspace then
                                        adjustLightingBasedOnSpin = Enum.KeyCode.Unknown
                                end

                                if track and adjustLightingBasedOnSpin ~= Enum.KeyCode.Unknown and track(adjustLightingBasedOnSpin) == false then
                                        if angleRadians then
                                                angleRadians(keybindRegistry.Get(radians))
                                        end

                                        return
                                end

                                keybindRegistry.Set(radians, adjustLightingBasedOnSpin)

                                if angleRadians then
                                        angleRadians(adjustLightingBasedOnSpin)
                                end

                                return
                        end

                        if vectorB then
                                return
                        end
                        local targetPlayerName = adjustLightingBasedOnSpin.Name

                        for vertex, particle in pairs(sourceTable) do
                                local angleRadians = result18[vertex]

                                if (type(angleRadians) == "table" and angleRadians.Key or angleRadians) == targetPlayerName then
                                        task.spawn(particle, true, keybindRegistry.GetMode(vertex), adjustLightingBasedOnSpin)
                                end
                        end
                end)

        local heartbeatConnection = userInputService.InputEnded:Connect(function(inputObject, vectorB)
                        if vectorB then
                                return
                        end
                        local radians = index25(inputObject)
                        if not radians then
                                return
                        end
                        local targetPlayerName = radians.Name

                        for vertex, existingPlayer in pairs(sourceTable) do
                                local track = result18[vertex]

                                if (type(track) == "table" and track.Key or track) == targetPlayerName and keybindRegistry.GetMode(vertex) == "Hold" then
                                        task.spawn(existingPlayer, false, "Hold", radians)
                                end
                        end
                end)

        keybindRegistry.Destroy = function()
                if connection then
                        connection:Disconnect()
                        connection = nil
                end

                if heartbeatConnection then
                        heartbeatConnection:Disconnect()
                        heartbeatConnection = nil
                end

                sourceTable = {}
                players = {}
                result9 = {}
                knob = nil
                currentDate = nil
                packed = nil
        end
end

do
        do
                setfpscap(9999)
                uiLibrary = {}
                uiLibrary.__index = uiLibrary

                                colors = {
                        Primary = Color3.fromRGB(10, 10, 10),
                        Secondary = Color3.fromRGB(16, 16, 16),
                        Tertiary = Color3.fromRGB(23, 23, 23),
                        Surface = Color3.fromRGB(23, 23, 23),
                        Element = Color3.fromRGB(28, 28, 28),
                        ElementHover = Color3.fromRGB(36, 36, 36),
                        Border = Color3.fromRGB(40, 40, 40),
                        BorderSoft = Color3.fromRGB(40, 40, 40),
                        Accent = Color3.fromRGB(255, 255, 255),
                        AccentDark = Color3.fromRGB(170, 170, 170),
                        AccentLight = Color3.fromRGB(235, 235, 235),
                        Text = Color3.fromRGB(255, 255, 255),
                        SubText = Color3.fromRGB(152, 152, 152),
                        TextHover = Color3.fromRGB(235, 235, 235),
                        Muted = Color3.fromRGB(138, 138, 138),
                        White = Color3.new(1, 1, 1),
                        Black = Color3.new(),
                        Success = Color3.fromRGB(255, 255, 255),
                        Warning = Color3.fromRGB(210, 210, 210),
                        Error = Color3.fromRGB(190, 190, 190),
                }

                uiLibrary.Colors = colors

                if not game:IsLoaded() then
                        game.Loaded:Wait()
                end

                while not playersService.LocalPlayer do
                        task.wait()
                end

                localPlayer = playersService.LocalPlayer
                touchEnabled = userInputService.TouchEnabled

                createInstance = function(payload, originalTable)
                        local container = Instance.new(payload)

                        for vertex, innerValue in pairs(originalTable) do
                                if vertex ~= "Parent" then
                                        container[vertex] = innerValue
                                end
                        end

                        if originalTable.Parent then
                                container.Parent = originalTable.Parent
                        end

                        return container
                end

                parentGui = function(action)
                        if gethui then
                                local decoded, checkpointFolder = pcall(gethui)

                                if decoded and typeof(checkpointFolder) == "Instance" then
                                        if pcall(function()
                                                        action.Parent = checkpointFolder
                                                end) then
                                                return action
                                        end
                                end
                        end

                        local callable = syn and syn.protect_gui

                        if callable then
                                pcall(callable, action)
                        end

                        if protectgui and protectgui ~= callable then
                                pcall(protectgui, action)
                        end

                                                                        if pcall(function()
                                action.Parent = coreGui
                        end) then
                                return action
                        end

                        action.Parent = playersService.LocalPlayer and playersService.LocalPlayer:FindFirstChildOfClass("PlayerGui")
                        return action
                end

                safeIndex = function(line, object, descendant)
                        if descendant then
                                return nil
                        end
                        return line[object]
                end

                do
                        local sourceTable = {}

                        tweenInstance = function(delaySeconds, goal, deferrals, newValue, blue)
                                deferrals = deferrals or 0.5
                                newValue = newValue or Enum.EasingStyle.Exponential
                                local currency = blue or Enum.EasingDirection.Out
                                local query = string.format("%f_%d_%d", deferrals, newValue.Value, currency.Value)
                                local propertyTable = sourceTable[query]

                                if not propertyTable then
                                        propertyTable = TweenInfo.new(deferrals, newValue, currency)
                                        sourceTable[query] = propertyTable
                                end

                                local topTween = tweenService:Create(delaySeconds, propertyTable, goal)
                                topTween:Play()
                                return topTween
                        end
                end
        end

        do
                local index32

                do
                        local propertyTable = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                        trackedConnections = {}

                        trackConnection = function(target)
                                trackedConnections[target] = true
                                return target
                        end

                        disconnectTrackedConnection = function(line)
                                if line then
                                        line:Disconnect()
                                        trackedConnections[line] = nil
                                end
                        end

                        playerAddedHook = nil

                        trackConnection(userInputService.InputChanged:Connect(function(inputObject)
                                        if playerAddedHook then
                                                playerAddedHook(inputObject)
                                        end
                                end))

                        index32 = function(intervalSeconds, entityIdentifier)
                                local top = false
                                local knob = nil
                                local currentPosition = nil
                                local rayOrigin = nil
                                local topTween = nil
                                local currentDate = entityIdentifier or intervalSeconds

                                local function onInputBegan(descendant)
                                        if not descendant or not descendant.Position or not currentPosition or not rayOrigin then
                                                return
                                        end

                                        local elapsedTime = descendant.Position - currentPosition
                                        local targetSize = UDim2.new(rayOrigin.X.Scale, rayOrigin.X.Offset + elapsedTime.X, rayOrigin.Y.Scale, rayOrigin.Y.Offset + elapsedTime.Y)

                                        if topTween then
                                                topTween:Cancel()
                                        end

                                        topTween = tweenService:Create(intervalSeconds, propertyTable, { Position = targetSize })
                                        topTween:Play()
                                end

                                local function handlePlayerAdded(descendant)
                                        if descendant == knob and top then
                                                onInputBegan(descendant)
                                        end
                                end

                                currentDate.InputBegan:Connect(function(inputObject)
                                                if inputObject.UserInputType == Enum.UserInputType.MouseButton1 or inputObject.UserInputType == Enum.UserInputType.Touch then
                                                        top = true
                                                        currentPosition = inputObject.Position
                                                        rayOrigin = intervalSeconds.Position

                                                        inputObject.Changed:Connect(function()
                                                                if inputObject.UserInputState == Enum.UserInputState.End then
                                                                        top = false

                                                                        if playerAddedHook == handlePlayerAdded then
                                                                                playerAddedHook = nil
                                                                        end
                                                                end
                                                        end)

                                                        playerAddedHook = handlePlayerAdded
                                                end
                                        end)

                                currentDate.InputChanged:Connect(function(inputObject)
                                                if inputObject.UserInputType == Enum.UserInputType.MouseMovement or inputObject.UserInputType == Enum.UserInputType.Touch then
                                                        knob = inputObject
                                                end
                                        end)
                        end
                end

                makeDraggable = index32

                do
                        local function generateRandomArray(line)
                                local decoded, loadError = pcall(playersService.GetUserThumbnailAsync, playersService, line, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
                                if decoded then
                                        return loadError
                                end
                                return "rbxassetid://135756197673563"
                        end

                        measureTextWidth = function(line, object, descendant)
                                local cacheKey = tostring(line or "")
                                local ammunitionText = tonumber(object) or 14
                                local TOOLTIP_FONT = descendant or Enum.Font.GothamSemibold
                                return textService:GetTextSize(cacheKey, ammunitionText, TOOLTIP_FONT, Vector2.new(math.huge, math.huge)).X
                        end

                        truncateTextToWidth = function(line, object, descendant, radius)
                                if measureTextWidth(line, descendant, radius) <= object then
                                        return line
                                end
                                local elapsedTime = 1
                                local difference = #line
                                local query = ""

                                while elapsedTime <= difference do
                                        local openError = math.floor((elapsedTime + difference) / 2)
                                        local concatenated = line:sub(1, openError) .. "..."

                                        if measureTextWidth(concatenated, descendant, radius) <= object then
                                                elapsedTime = openError + 1
                                                query = concatenated
                                        else
                                                difference = openError - 1
                                        end
                                end

                                return query ~= "" and query or "..."
                        end

                        uiLibrary.new = function(comparator)
                                local managerObject = setmetatable({}, uiLibrary)
                                managerObject.config = comparator or {}
                                managerObject.config.Name = managerObject.config.Name or "Speechless.cc"
                                managerObject.config.Colors = managerObject.config.Colors or colors
                                managerObject.config.AccentColor = managerObject.config.AccentColor or managerObject.config.Colors.Accent
                                managerObject.config.BackgroundColor = managerObject.config.BackgroundColor or managerObject.config.Colors.Primary
                                managerObject.config.SecondaryColor = managerObject.config.SecondaryColor or managerObject.config.Colors.Secondary
                                managerObject.config.TextColor = managerObject.config.TextColor or managerObject.config.Colors.Text
                                managerObject.config.SubTextColor = managerObject.config.SubTextColor or managerObject.config.Colors.SubText
                                managerObject.sectionsAreAwesome = {}
                                managerObject.tabsGoWoosh = {}
                                managerObject.currentTabYay = nil
                                managerObject.notificationsAreCool = {}
                                managerObject.isToggledOn = true
                                managerObject.dropdownHolderRef = nil
                                managerObject.dropdownHolderScale = nil
                                managerObject.sectionRefreshers = {}
                                managerObject.openDropdowns = {}
                                managerObject.dropdownFrames = {}
                                managerObject.detachedDropdowns = {}
                                managerObject:CreateUIBecauseWeNeedIt()
                                return managerObject
                        end

                        uiLibrary.CreateUIBecauseWeNeedIt = function(line)
                                line.screenGuiYay = createInstance("ScreenGui", { Name = "v0rtexdBestUIEver", ZIndexBehavior = Enum.ZIndexBehavior.Sibling, ResetOnSpawn = false })
                                parentGui(line.screenGuiYay)

                                line.dropdownHolderRef = createInstance("Frame", {
                                        Name = "DropdownHolderBecauseDropdownsNeedHomes",
                                        BackgroundTransparency = 1,
                                        Size = UDim2.new(1, 0, 1, 0),
                                        ZIndex = 100,
                                        Parent = line.screenGuiYay,
                                })

                                line.dropdownHolderScale = createInstance("UIScale", { Name = "DropdownHolderScale", Scale = 1, Parent = line.dropdownHolderRef })
                                line:CreateWatermarkBecauseWeCool()
                                line:CreateMainFrameYay()
                                line:UpdateLayoutScale()

                                line.screenGuiYay:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
                                                line:UpdateLayoutScale()
                                        end)

                                line:CreateNotificationHolderForCoolNotifs()

                                task.delay(0.1, function()
                                                line:SetVisible(true)
                                        end)

                                local result44 = configData.Keybinds and configData.Keybinds["settings:menu settings:toggle keybind"]
                                local result59 = result44 and type(result44) == "string" and Enum.KeyCode[result44] or Enum.KeyCode.RightAlt
                                if result59 == nil or result59 == Enum.KeyCode.Unknown then
                                        result59 = Enum.KeyCode.RightAlt
                                end
                                line.toggleVisibilityKey = result59
                                line.toggleVisibilityKeyName = result59 and result59 ~= Enum.KeyCode.Unknown and result59.Name or "None"

                                trackConnection(userInputService.InputBegan:Connect(function(inputObject, vectorB)
                                                if vectorB then
                                                        return
                                                end
                                                local isUnderwater = line.lastKeybindChanged

                                                if isUnderwater then
                                                        local index29 = line.lastKeybindChanged
                                                        isUnderwater = tick() - index29 < 0.1
                                                end

                                                if isUnderwater then
                                                        return
                                                end

                                                if keybindRegistry.IsListening and keybindRegistry.IsListening() then
                                                        return
                                                end

                                                if inputObject.KeyCode == line.toggleVisibilityKey then
                                                        line:SetVisible(not line.isToggledOn)
                                                end
                                        end))

                                if touchEnabled then
                                        local knob = createInstance("TextButton", {
                                                Name = "MobileToggle",
                                                Size = UDim2.new(0, 46, 0, 46),
                                                Position = UDim2.new(0, 38, 1, -80),
                                                AnchorPoint = Vector2.new(0.5, 0.5),
                                                BackgroundColor3 = Color3.fromRGB(24, 24, 28),
                                                BackgroundTransparency = 0.2,
                                                Text = "",
                                                AutoButtonColor = false,
                                                ClipsDescendants = false,
                                                Visible = true,
                                                ZIndex = 99999,
                                                Parent = line.screenGuiYay,
                                        })

                                        line.mobileToggleScale = createInstance("UIScale", { Scale = (flags.MobileButtonScale or 100) / 100, Parent = knob })
                                        createInstance("UICorner", { CornerRadius = UDim.new(1, 0), Parent = knob })

                                        local j = createInstance("UIStroke", {
                                                Thickness = 1.5,
                                                Color = colors.Accent,
                                                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                                                Transparency = 1,
                                                Parent = knob,
                                        })

                                        local playerId = createInstance("ImageLabel", {
                                                Name = "OpenIcon",
                                                Size = UDim2.new(0, 20, 0, 20),
                                                Position = UDim2.new(0.5, 0, 0.5, 0),
                                                AnchorPoint = Vector2.new(0.5, 0.5),
                                                BackgroundTransparency = 1,
                                                Image = "rbxassetid://136585806825349",
                                                ImageColor3 = colors.Accent,
                                                ZIndex = 100000,
                                                Parent = knob,
                                        })

                                        local name = createInstance("UIScale", { Scale = 1, Parent = playerId })

                                        local frame = createInstance("ImageLabel", {
                                                Name = "ClosedIcon",
                                                Size = UDim2.new(0, 20, 0, 20),
                                                Position = UDim2.new(0.5, 0, 0.5, 0),
                                                AnchorPoint = Vector2.new(0.5, 0.5),
                                                BackgroundTransparency = 1,
                                                Image = "rbxassetid://127131703650472",
                                                ImageColor3 = colors.Accent,
                                                ImageTransparency = 1,
                                                Rotation = 180,
                                                Visible = false,
                                                ZIndex = 15,
                                                Parent = knob,
                                        })

                                        local input = createInstance("UIScale", { Scale = 0, Parent = frame })

                                        local function handlePlayerAdded(object)
                                                if line.isToggledOn then
                                                        playerId.Visible = true

                                                        if object then
                                                                tweenInstance(j, { Color = colors.Accent }, 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                                                tweenInstance(playerId, { ImageTransparency = 0, Rotation = 0 }, 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                                                tweenInstance(name, { Scale = 1 }, 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                                                tweenInstance(frame, { ImageTransparency = 1, Rotation = 180 }, 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                                                tweenInstance(input, { Scale = 0 }, 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                                        else
                                                                j.Color = colors.Accent
                                                                playerId.ImageTransparency = 0
                                                                playerId.Rotation = 0
                                                                name.Scale = 1
                                                                frame.ImageTransparency = 1
                                                                frame.Rotation = 180
                                                                input.Scale = 0
                                                                frame.Visible = false
                                                        end
                                                else
                                                        frame.Visible = true

                                                        if object then
                                                                tweenInstance(j, { Color = Color3.fromRGB(45, 47, 55) }, 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                                                tweenInstance(playerId, { ImageTransparency = 1, Rotation = 180 }, 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

                                                                tweenInstance(name, { Scale = 0 }, 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out).Completed:Connect(function()
                                                                                if not line.isToggledOn then
                                                                                        playerId.Visible = false
                                                                                end
                                                                        end)

                                                                tweenInstance(frame, { ImageTransparency = 0, Rotation = 0 }, 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                                                tweenInstance(input, { Scale = 1 }, 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                                        else
                                                                j.Color = Color3.fromRGB(45, 47, 55)
                                                                playerId.ImageTransparency = 1
                                                                playerId.Rotation = 180
                                                                name.Scale = 0
                                                                playerId.Visible = false
                                                                frame.ImageTransparency = 0
                                                                frame.Rotation = 0
                                                                input.Scale = 1
                                                        end
                                                end
                                        end

                                        knob.MouseEnter:Connect(function()
                                                        tweenInstance(knob, { BackgroundColor3 = Color3.fromRGB(30, 30, 35) }, 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                                        tweenInstance(j, { Transparency = 0.001 }, 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                                end)

                                        knob.MouseLeave:Connect(function()
                                                        tweenInstance(knob, { BackgroundColor3 = Color3.fromRGB(24, 24, 28) }, 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                                        tweenInstance(j, { Transparency = 0.3 }, 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                                end)

                                        local top = false
                                        local currentPosition = nil
                                        local rayOrigin = nil
                                        local cell = false
                                        local currentDate = nil

                                        knob.InputBegan:Connect(function(inputObject)
                                                        if inputObject.UserInputType == Enum.UserInputType.MouseButton1 or inputObject.UserInputType == Enum.UserInputType.Touch then
                                                                top = true
                                                                cell = false
                                                                currentPosition = inputObject.Position
                                                                rayOrigin = knob.Position

                                                                inputObject.Changed:Connect(function()
                                                                        if inputObject.UserInputState == Enum.UserInputState.End then
                                                                                top = false
                                                                        end
                                                                end)
                                                        end
                                                end)

                                        knob.InputChanged:Connect(function(inputObject)
                                                        if inputObject.UserInputType == Enum.UserInputType.MouseMovement or inputObject.UserInputType == Enum.UserInputType.Touch then
                                                                currentDate = inputObject
                                                        end
                                                end)

                                        trackConnection(userInputService.InputChanged:Connect(function(inputObject)
                                                        if inputObject == currentDate and top then
                                                                local elapsedTime = inputObject.Position - currentPosition

                                                                if elapsedTime.Magnitude > 12 then
                                                                        cell = true
                                                                end

                                                                local screenSize = line.screenGuiYay.AbsoluteSize

                                                                if screenSize.X > 0 and screenSize.Y > 0 then
                                                                        local delta = knob.AbsoluteSize
                                                                        local difference = delta.X > 0 and delta.X / 2 or 23
                                                                        local openError = delta.Y > 0 and delta.Y / 2 or 23
                                                                        local step = math.clamp(rayOrigin.X.Scale * screenSize.X + rayOrigin.X.Offset + elapsedTime.X, difference, screenSize.X - difference)
                                                                        local mathMax = math.clamp(rayOrigin.Y.Scale * screenSize.Y + rayOrigin.Y.Offset + elapsedTime.Y, openError, screenSize.Y - openError)
                                                                        knob.Position = UDim2.new(0, step, 0, mathMax)
                                                                end
                                                        end
                                                end))

                                        knob.InputEnded:Connect(function(inputObject)
                                                        if inputObject.UserInputType == Enum.UserInputType.MouseButton1 or inputObject.UserInputType == Enum.UserInputType.Touch then
                                                                if top then
                                                                        top = false
                                                                end

                                                                if not cell then
                                                                        tweenInstance(knob, { Size = UDim2.new(0, 42, 0, 42) }, 0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

                                                                        task.delay(0.1, function()
                                                                                tweenInstance(knob, { Size = UDim2.new(0, 46, 0, 42) }, 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                                                        end)

                                                                        line:SetVisible(not line.isToggledOn)
                                                                        handlePlayerAdded(true)
                                                                end
                                                        end
                                                end)

                                        local success8 = line.SetVisible

                                        line.SetVisible = function(object, descendant)
                                                success8(object, descendant)
                                                handlePlayerAdded(true)
                                        end

                                        handlePlayerAdded(false)
                                end
                        end

                        uiLibrary.GetScreenScale = function(line)
                                if not line.screenGuiYay then
                                        return 1
                                end
                                local Camera = workspace.CurrentCamera
                                local mouseLocation = line.screenGuiYay.AbsoluteSize
                                local viewportSize = Camera and Camera.ViewportSize or mouseLocation
                                local maxLength = math.max(mouseLocation.X, viewportSize.X)
                                local cellScore = math.max(mouseLocation.Y, viewportSize.Y)
                                if maxLength <= 0 or cellScore <= 0 then
                                        return 1
                                end
                                local intensity = touchEnabled and 0.1 or 1
                                local clamped = math.clamp(math.min((maxLength - 40) / 753, (cellScore - 40) / 493), intensity, 1)
                                return math.clamp(clamped, intensity, 1.5)
                        end

                        uiLibrary.UpdateLayoutScale = function(line)
                                if not line.mainFrameYay then
                                        return
                                end
                                local mesh = line.mainFrameYay:FindFirstChild("MainFrameUIScale") or line.mainFrameYay:FindFirstChildOfClass("UIScale")
                                if not mesh then
                                        return
                                end
                                local xString = line:GetScreenScale()

                                if line.mobileToggleScale then
                                        tweenInstance(line.mobileToggleScale, { Scale = (flags.MobileButtonScale or 100) / 100 }, 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                end

                                if line.dropdownHolderScale then
                                        local currentScale = line.dropdownHolderScale.Scale

                                        if line.detachedDropdowns and currentScale > 0 and currentScale ~= xString then
                                                local sourceTable = {}

                                                for vertex in pairs(line.detachedDropdowns) do
                                                        if vertex.detached and vertex.buttonFrame then
                                                                sourceTable[vertex] = vertex.buttonFrame.AbsolutePosition
                                                        end
                                                end

                                                line.dropdownHolderScale.Scale = xString

                                                for vertex, innerValue in pairs(sourceTable) do
                                                        if vertex.buttonFrame then
                                                                local index48 = tonumber(xString) or 1
                                                                if index48 <= 0 then
                                                                        index48 = 1
                                                                end
                                                                vertex.buttonFrame.Position = UDim2.fromOffset(innerValue.X / index48, innerValue.Y / index48)
                                                        end
                                                end
                                        else
                                                line.dropdownHolderScale.Scale = xString
                                        end
                                end

                                if line.isToggledOn then
                                        tweenInstance(mesh, { Scale = xString }, 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                else
                                        mesh.Scale = 0.8 * xString
                                end
                        end

                        uiLibrary.SetVisible = function(line, pointA)
                                line.isToggledOn = pointA
                                local xString = line:GetScreenScale()

                                if pointA then
                                        line.mainFrameYay.GroupTransparency = 1

                                        if line.dropdownHolderRef then
                                                line.dropdownHolderRef.Visible = true
                                        end

                                        line.watermarkFrame.GroupTransparency = 1
                                        line.mainFrameYay.Visible = true
                                        line.watermarkFrame.Visible = true
                                        local knob = line.mainFrameYay:FindFirstChildOfClass("UIScale")

                                        if knob then
                                                knob.Scale = 0.92 * xString
                                        end

                                        tweenInstance(line.mainFrameYay, { GroupTransparency = 0 }, 0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

                                        if knob then
                                                tweenInstance(knob, { Scale = xString }, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                                        end

                                        tweenInstance(line.watermarkFrame, { GroupTransparency = 0 }, 0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

                                        task.delay(0.5, function()
                                                        if line.isToggledOn and line.sectionRefreshers then
                                                                for _, zone in ipairs(line.sectionRefreshers) do
                                                                        zone()
                                                                end
                                                        end
                                                end)
                                else
                                        for vertex in pairs(line.openDropdowns) do
                                                if vertex.Close then
                                                        vertex:Close()
                                                end
                                        end

                                        tweenInstance(line.mainFrameYay, { GroupTransparency = 1 }, 0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                                        local panel = line.mainFrameYay:FindFirstChildOfClass("UIScale")

                                        if panel then
                                                tweenInstance(panel, { Scale = 0.8 * xString }, 0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                                        end

                                        tweenInstance(line.watermarkFrame, { GroupTransparency = 1 }, 0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

                                        if not configData.First_Execution_Done then
                                                configData.First_Execution_Done = true
                                                saveConfig()
                                                local query

                                                if touchEnabled then
                                                        query = "Tap the button in the bottom left to Hide/Unhide the UI."
                                                else
                                                        query = (line.toggleVisibilityKeyName or "RightAlt") .. " to Hide/Unhide the UI."
                                                end

                                                line:Notify({ Title = query, Duration = 4 })
                                        end

                                        task.delay(0.35, function()
                                                        if not line.isToggledOn then
                                                                line.mainFrameYay.Visible = false
                                                                line.watermarkFrame.Visible = false
                                                        end
                                                end)
                                end
                        end

                        uiLibrary.CreateWatermarkBecauseWeCool = function(line)
                                local query = line.config.Name .. " | 00:00:00 | 60 FPS | 0 MS"
                                local elapsedTime = measureTextWidth(query, 14, Enum.Font.GothamSemibold) + 45
                                local difference = 0

                                line.watermarkFrame = createInstance("CanvasGroup", {
                                        Name = "WatermarkCuzWeNeedFlexing",
                                        BackgroundColor3 = line.config.Colors.Secondary,
                                        Position = UDim2.new(0.01, 0, 0.02, 0),
                                        BorderColor3 = line.config.Colors.Black,
                                        BorderSizePixel = 0,
                                        GroupTransparency = 1,
                                        Size = UDim2.new(0, elapsedTime, 0, 36),
                                        Parent = line.screenGuiYay,
                                })

                                createInstance("UICorner", {
                                        Name = "RoundedCornersAreSexy",
                                        CornerRadius = UDim.new(0, 7),
                                        Parent = line.watermarkFrame,
                                })

                                createInstance("UIAspectRatioConstraint", {
                                        Name = "KeepItSquare",
                                        Parent = createInstance("ImageLabel", {
                                        Name = "IconGoesHere",
                                        BorderColor3 = Color3.new(),
                                        BackgroundColor3 = Color3.new(1, 1, 1),
                                        Image = "rbxassetid://10723375250",
                                        BackgroundTransparency = 1,
                                        Position = UDim2.new(0, 10, 0.5, -7.5),
                                        BorderSizePixel = 0,
                                        Size = UDim2.new(0, 15, 0, 15),
                                        Parent = line.watermarkFrame,
                                }),
                                })

                                line.watermarkTextLabel = createInstance("TextLabel", {
                                        Name = "WatermarkText",
                                        FontFace = fontCache.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
                                        TextColor3 = Color3.new(1, 1, 1),
                                        Text = query,
                                        BackgroundColor3 = Color3.new(1, 1, 1),
                                        BackgroundTransparency = 1,
                                        Position = UDim2.new(0, 35, 0, 0),
                                        BorderSizePixel = 0,
                                        BorderColor3 = Color3.new(),
                                        TextSize = 14,
                                        Size = UDim2.new(1, -40, 1, 0),
                                        TextXAlignment = Enum.TextXAlignment.Left,
                                        Parent = line.watermarkFrame,
                                })

                                createInstance("UIPadding", { Name = "PaddingForDays", PaddingTop = UDim.new(0, 2), Parent = line.watermarkTextLabel })
                                index32(line.watermarkFrame)
                                local openError = 60
                                local step = 0
                                local osClock = os.clock()
                                local knob = nil

                                knob = trackConnection(runService.RenderStepped:Connect(function()
                                                if not line.watermarkFrame or not line.watermarkFrame.Parent then
                                                        disconnectTrackedConnection(knob)
                                                        return
                                                end
                                                step += 1
                                                local finish = os.clock()

                                                if finish - osClock >= 1 then
                                                        openError = math.floor(step / (finish - osClock) + 0.5)
                                                        step = 0
                                                        osClock = finish
                                                end
                                        end))

                                task.spawn(function()
                                                while task.wait(1) do
                                                        local player31 = line.watermarkFrame
                                                        local toggleButton = line.watermarkTextLabel

                                                        if not (not player31 or not player31.Parent or not toggleButton or not toggleButton.Parent) then
                                                                local currentDate = os.date("%H:%M:%S")
                                                                local index46 = tonumber(latestPingMs) or tonumber(difference) or 0
                                                                difference = math.floor(index46 + 0.5)
                                                                local cacheKey = tostring(line.config.Name or "Speechless.cc") .. " | " .. tostring(currentDate) .. " | " .. tostring(openError) .. " FPS | " .. tostring(difference) .. tostring(" MS")
                                                                toggleButton.Text = cacheKey
                                                                local mathMax = measureTextWidth(cacheKey, 14, Enum.Font.GothamSemibold) + 45

                                                                if 2 < math.abs(player31.Size.X.Offset - mathMax) then
                                                                        tweenInstance(player31, { Size = UDim2.new(0, mathMax, 0, 36) }, 0.2)
                                                                end

                                                                continue
                                                        end

                                                        break
                                                end
                                        end)
                        end

                        uiLibrary.CreateMainFrameYay = function(line)
                                line.mainFrameYay = createInstance("CanvasGroup", {
                                        Name = "MainFrame",
                                        Active = true,
                                        AnchorPoint = Vector2.new(0.5, 0.5),
                                        BackgroundColor3 = line.config.Colors.Primary,
                                        Position = UDim2.new(0.5, 0, 0.5, 0),
                                        BorderColor3 = line.config.Colors.Black,
                                        BorderSizePixel = 0,
                                        GroupTransparency = 1,
                                        Size = UDim2.new(0, 753, 0, 493),
                                        Parent = line.screenGuiYay,
                                })

                                createInstance("UICorner", { Name = "UICorner", CornerRadius = UDim.new(0, 10), Parent = line.mainFrameYay })
                                createInstance("UIScale", { Name = "MainFrameUIScale", Scale = 1, Parent = line.mainFrameYay })

                                line.dragBarThing = createInstance("Frame", {
                                        Name = "DragBarForDragging",
                                        BackgroundTransparency = 1,
                                        Position = UDim2.new(0, 0, 0, 0),
                                        Size = UDim2.new(1, 0, 0, 65),
                                        Parent = line.mainFrameYay,
                                })

                                index32(line.mainFrameYay, line.dragBarThing)

                                local function handlePlayerAdded(object, descendant, radius)
                                        local manager = createInstance("ImageButton", {
                                                Name = object,
                                                BackgroundTransparency = 1,
                                                Image = "rbxassetid://" .. descendant,
                                                ImageColor3 = line.config.Colors.SubText,
                                                Position = UDim2.new(1, -radius, 0, 17),
                                                Size = UDim2.new(0, 16, 0, 16),
                                                BorderSizePixel = 0,
                                                AutoButtonColor = false,
                                                Parent = line.mainFrameYay,
                                        })

                                        manager.MouseEnter:Connect(function()
                                                        tweenInstance(manager, { ImageColor3 = line.config.Colors.Text }, 0.2, Enum.EasingStyle.Quint)
                                                end)

                                        manager.MouseLeave:Connect(function()
                                                        tweenInstance(manager, { ImageColor3 = line.config.Colors.SubText }, 0.2, Enum.EasingStyle.Quint)
                                                end)

                                        return manager
                                end

                                line.minimizeButton = handlePlayerAdded("MinimizeButton", "120931250449806", 50)
                                line.closeButton = handlePlayerAdded("CloseButton", "73070135088117", 24)

                                line.minimizeButton.MouseButton1Click:Connect(function()
                                                line:SetVisible(false)
                                        end)

                                line.closeButton.MouseButton1Click:Connect(function()
                                                line:Destroy()
                                        end)

                                local knob = measureTextWidth(line.config.Name, 17, Enum.Font.GothamSemibold)

                                line.hubNameLabel = createInstance("TextLabel", {
                                        Name = "HubNameGoesHere",
                                        FontFace = fontCache.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
                                        TextColor3 = Color3.new(1, 1, 1),
                                        Text = line.config.Name,
                                        BackgroundColor3 = Color3.new(1, 1, 1),
                                        BackgroundTransparency = 1,
                                        Position = UDim2.new(0, 10, 0, 14),
                                        BorderSizePixel = 0,
                                        BorderColor3 = Color3.new(),
                                        TextSize = 17,
                                        Size = UDim2.new(0, knob + 10, 0, 20),
                                        TextXAlignment = Enum.TextXAlignment.Left,
                                        Parent = line.mainFrameYay,
                                })

                                local elapsedTime = 156 - knob + 20 - 50
                                local currentDate = truncateTextToWidth("@" .. localPlayer.Name, elapsedTime, 14, Enum.Font.GothamSemibold)

                                line.userNameLabel = createInstance("TextLabel", {
                                        Name = "UserNameOfTheCoolPlayer",
                                        FontFace = fontCache.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
                                        TextColor3 = line.config.Colors.Muted,
                                        Text = currentDate,
                                        BackgroundColor3 = line.config.Colors.White,
                                        BackgroundTransparency = 1,
                                        Position = UDim2.new(0, 10, 0, 34),
                                        BorderSizePixel = 0,
                                        BorderColor3 = line.config.Colors.Black,
                                        TextSize = 14,
                                        Size = UDim2.new(0, elapsedTime + 10, 0, 18),
                                        TextXAlignment = Enum.TextXAlignment.Left,
                                        TextTruncate = Enum.TextTruncate.AtEnd,
                                        Parent = line.mainFrameYay,
                                })

                                line.playerAvatarImg = createInstance("ImageLabel", {
                                        Name = "PlayerAvatarIs4K",
                                        BorderColor3 = line.config.Colors.Black,
                                        BackgroundColor3 = line.config.Colors.White,
                                        Image = "rbxassetid://135756197673563",
                                        BackgroundTransparency = 1,
                                        Position = UDim2.new(0, 145, 0, 17),
                                        BorderSizePixel = 0,
                                        Size = UDim2.new(0, 30, 0, 30),
                                        Parent = line.mainFrameYay,
                                })

                                task.spawn(function()
                                                local packed = generateRandomArray(localPlayer.UserId)

                                                if line.playerAvatarImg and line.playerAvatarImg.Parent then
                                                        line.playerAvatarImg.Image = packed
                                                end
                                        end)

                                createInstance("UICorner", { Name = "UICorner", CornerRadius = UDim.new(1, 0), Parent = line.playerAvatarImg })

                                line.lineSeperator = createInstance("Frame", {
                                        Name = "LineThatSeperates",
                                        BackgroundColor3 = line.config.Colors.BorderSoft,
                                        Position = UDim2.new(0, 19, 0, 64),
                                        BorderColor3 = line.config.Colors.Black,
                                        BorderSizePixel = 0,
                                        Size = UDim2.new(0, 156, 0, 1),
                                        Parent = line.mainFrameYay,
                                })

                                local packed = createInstance
                                local sourceTable = { Name = "UIGradient" }
                                local controller = ColorSequence.new
                                local players = {}
                                local angleRadians = ColorSequenceKeypoint.new(0, line.config.Colors.BorderSoft)
                                local track = ColorSequenceKeypoint.new(0.5, line.config.Colors.AccentLight)
                                local instance4 = ColorSequenceKeypoint.new
                                local vertexCount = 1
                                local response = line.config.Colors.BorderSoft
                                players[1] = angleRadians
                                players[2] = track

                                do
                                        local argumentPack = table.pack(instance4(vertexCount, response))
                                        table.move(argumentPack, 1, argumentPack.n, 3, players)
                                end

                                sourceTable.Color = controller(players)
                                sourceTable.Parent = line.lineSeperator
                                packed("UIGradient", sourceTable)

                                line.tabNameLabel = createInstance("TextLabel", {
                                        Name = "TabNameGoesHere",
                                        FontFace = fontCache.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
                                        TextColor3 = line.config.Colors.Text,
                                        Text = "tab name",
                                        BackgroundColor3 = line.config.Colors.White,
                                        BackgroundTransparency = 1,
                                        Position = UDim2.new(0, 201, 0, 14),
                                        BorderSizePixel = 0,
                                        BorderColor3 = Color3.new(),
                                        TextSize = 17,
                                        Size = UDim2.new(0, 78, 0, 20),
                                        TextXAlignment = Enum.TextXAlignment.Left,
                                        Parent = line.mainFrameYay,
                                })

                                line.tabDescriptionLabel = createInstance("TextLabel", {
                                        Name = "TabDescriptionGoesHere",
                                        FontFace = fontCache.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
                                        TextColor3 = line.config.Colors.Muted,
                                        Text = "tab description",
                                        BackgroundColor3 = line.config.Colors.White,
                                        BackgroundTransparency = 1,
                                        Position = UDim2.new(0, 201, 0, 34),
                                        BorderSizePixel = 0,
                                        BorderColor3 = Color3.new(),
                                        TextSize = 14,
                                        Size = UDim2.new(0, 200, 0, 18),
                                        TextXAlignment = Enum.TextXAlignment.Left,
                                        Parent = line.mainFrameYay,
                                })

                                line.sectionHolderScroll = createInstance("ScrollingFrame", {
                                        Name = "SectionHolderForSections",
                                        Active = true,
                                        BackgroundTransparency = 1,
                                        Position = UDim2.new(0, 17, 0, 75),
                                        Size = UDim2.new(0, 162, 0, 400),
                                        ScrollBarThickness = 0,
                                        ScrollBarImageTransparency = 1,
                                        CanvasSize = UDim2.new(0, 0, 0, 0),
                                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                                        ClipsDescendants = false,
                                        Parent = line.mainFrameYay,
                                })

                                createInstance("UIPadding", {
                                        Name = "UIPadding",
                                        PaddingLeft = UDim.new(0, 2),
                                        PaddingRight = UDim.new(0, 2),
                                        PaddingTop = UDim.new(0, 2),
                                        PaddingBottom = UDim.new(0, 2),
                                        Parent = line.sectionHolderScroll,
                                })

                                line.sectionLayoutThing = createInstance("UIListLayout", {
                                        Name = "UIListLayout",
                                        Padding = UDim.new(0, 10),
                                        SortOrder = Enum.SortOrder.LayoutOrder,
                                        Parent = line.sectionHolderScroll,
                                })

                                line.contentHolderFrame = createInstance("Frame", {
                                        Name = "ContentHolderFrame",
                                        Active = true,
                                        BackgroundTransparency = 1,
                                        Position = UDim2.new(0, 198, 0, 62),
                                        Size = UDim2.new(0, 548, 0, 424),
                                        ClipsDescendants = true,
                                        Parent = line.mainFrameYay,
                                })
                        end
                end
        end
end

do
        local knob, currentDate, wrapper

        do
                uiLibrary.CreateNotificationHolderForCoolNotifs = function(line)
                        line.notificationHolderFrame = createInstance("Frame", {
                                Name = "NotificationHolderForNotifs",
                                BackgroundTransparency = 1,
                                Position = UDim2.new(1, -20, 0, 20),
                                AnchorPoint = Vector2.new(1, 0),
                                Size = UDim2.new(0, 300, 0, 400),
                                Parent = line.screenGuiYay,
                        })

                        createInstance("UIListLayout", {
                                Name = "UIListLayout",
                                Padding = UDim.new(0, 10),
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                                VerticalAlignment = Enum.VerticalAlignment.Top,
                                Parent = line.notificationHolderFrame,
                        })
                end

                uiLibrary.Notify = function(line, object)
                        local sourceTable = object or {}
                        sourceTable.Title = tostring(sourceTable.Title or "Notification" or "Notification")
                        sourceTable.Duration = sourceTable.Duration or 3
                        sourceTable.Icon = sourceTable.Icon or "rbxassetid://10747361219"
                        local cosine = textService:GetTextSize(sourceTable.Title, 15, Enum.Font.GothamSemibold, Vector2.new(math.huge, 50))
                        local index54 = cosine and tonumber(cosine.X) or 0
                        local elapsedTime = math.max(127, index54 + 80)

                        local data = createInstance("Frame", {
                                Name = "NotificationYay",
                                BackgroundColor3 = line.config.Colors.Secondary,
                                Position = UDim2.new(1.5, 0, 0, 0),
                                BorderColor3 = line.config.Colors.Black,
                                BorderSizePixel = 0,
                                Size = UDim2.new(0, elapsedTime, 0, 50),
                                BackgroundTransparency = 1,
                                Parent = line.notificationHolderFrame,
                        })

                        createInstance("UICorner", { Name = "UICorner", CornerRadius = UDim.new(0, 10), Parent = data })
                        createInstance("UIScale", { Name = "UIScale", Scale = 0.8, Parent = data })

                        local packed = createInstance("Frame", {
                                Name = "PillIndicator",
                                BackgroundColor3 = line.config.AccentColor,
                                Position = UDim2.new(0, 0, 0.22, 0),
                                BorderColor3 = line.config.Colors.Black,
                                BorderSizePixel = 0,
                                Size = UDim2.new(0, 6, 0, 30),
                                Parent = data,
                        })

                        createInstance("UICorner", { Name = "UICorner", CornerRadius = UDim.new(1, 0), Parent = packed })

                        createInstance("Frame", {
                                Name = "PillExtension",
                                BackgroundColor3 = line.config.AccentColor,
                                BorderColor3 = line.config.Colors.Black,
                                BorderSizePixel = 0,
                                Size = UDim2.new(0, 4, 0, 28),
                                Parent = packed,
                        })

                        local playerId = createInstance("ImageLabel", {
                                Name = "NotificationIcon",
                                BorderColor3 = line.config.Colors.Black,
                                BackgroundColor3 = line.config.Colors.White,
                                Image = sourceTable.Icon,
                                BackgroundTransparency = 1,
                                Position = UDim2.new(0, 15, 0.5, -10),
                                BorderSizePixel = 0,
                                Size = UDim2.new(0, 20, 0, 20),
                                ImageTransparency = 1,
                                Parent = data,
                        })

                        createInstance("UIAspectRatioConstraint", { Name = "UIAspectRatioConstraint", Parent = playerId })

                        local radians = createInstance("TextLabel", {
                                Name = "NotificationText",
                                FontFace = fontCache.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
                                TextColor3 = line.config.Colors.Text,
                                Text = sourceTable.Title,
                                BackgroundColor3 = line.config.Colors.White,
                                BackgroundTransparency = 1,
                                Position = UDim2.new(0, 45, 0.5, -8.5),
                                BorderSizePixel = 0,
                                BorderColor3 = line.config.Colors.Black,
                                TextSize = 15,
                                Size = UDim2.new(0, index54 + 20, 0, 17),
                                TextXAlignment = Enum.TextXAlignment.Left,
                                TextTransparency = 1,
                                Parent = data,
                        })

                        local panel = data:FindFirstChild("UIScale")

                        task.defer(function()
                                        tweenInstance(data, { Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 0 }, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                                        tweenInstance(panel, { Scale = 1 }, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                                        tweenInstance(playerId, { ImageTransparency = 0 }, 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                        tweenInstance(radians, { TextTransparency = 0 }, 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                end)

                        task.delay(sourceTable.Duration, function()
                                        if data and data.Parent then
                                                tweenInstance(data, { Position = UDim2.new(1.5, 0, 0, 0), BackgroundTransparency = 1 }, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In)
                                                tweenInstance(panel, { Scale = 0.8 }, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In)
                                                tweenInstance(playerId, { ImageTransparency = 1 }, 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                                                tweenInstance(radians, { TextTransparency = 1 }, 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                                                task.wait(0.5)

                                                if data and data.Parent then
                                                        data:Destroy()
                                                end
                                        end
                                end)

                        return data
                end

                obj = setmetatable({}, { __mode = "k" })
                knob = nil
                currentDate = nil

                do
                        local top = false

                        local function onInputBegan()
                                if top then
                                        if not flag3 then
                                                return
                                        end
                                        return
                                end

                                top = true

                                qState.Connections["UISliderInputChanged"] = userInputService.InputChanged:Connect(function(inputObject)
                                                if knob then
                                                        knob(inputObject)
                                                end
                                        end)

                                qState.Connections["UI Slider Input Ended"] = userInputService.InputEnded:Connect(function(inputObject)
                                                if currentDate then
                                                        currentDate(inputObject)
                                                end
                                        end)
                        end

                        wrapper = function(line, object)
                                onInputBegan()
                                knob = line
                                currentDate = object
                        end
                end
        end

        do
                local function onInputBegan(line)
                        if knob == line then
                                knob = nil
                                currentDate = nil
                        end
                end

                local function handlePlayerAdded(line)
                        if 1 <= line then
                                return 0
                        end
                        local query = string.format("%.10f", line):gsub("0+$", ""):gsub("%.$", "")
                        local rootFirst = query:find("%.")
                        return rootFirst and math.min(10, #query - rootFirst) or 0
                end

                addToggle = function(line, object)
                        local packed = obj[line]
                        local player23 = packed.TabConfig
                        local player4 = packed.GroupConfig
                        local success10 = packed.UpdateSize
                        local playerPosition = packed.CreateKeybindPill
                        object = object or {}
                        object.Name = object.Name or "Toggle"
                        object.Default = object.Default or false

                        object.Callback = object.Callback or function()
                        end

                        object.Notify = object.Notify == true
                        object.SaveName = object.SaveName or object.Name
                        object.Keybind = object.Keybind ~= false
                        local sourceTable = {}
                        local config = line.elementYPos
                        local index55 = normalizeConfigKey(object.SaveId or player23.Name .. ":" .. player4.Name .. ":" .. object.SaveName)
                        local query = "toggle:" .. index55
                        local concatenated = index55 .. ":notify"
                        local radians = safeIndex(configData.Toggles, index55, object.NoSave)
                        local result29 = object.Notify and safeIndex(configData.Toggles, concatenated)
                        sourceTable.value = type(radians) == "boolean" and radians or object.Default
                        sourceTable.notify = type(result29) == "boolean" and result29 or false
                        sourceTable.NotifySaveId = object.Notify and concatenated or nil
                        sourceTable.DefaultNotify = false

                        sourceTable.labelText = createInstance("TextLabel", {
                                Name = "ToggleLabel",
                                FontFace = fontCache.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
                                TextColor3 = sourceTable.value and line.Library.config.Colors.Text or line.Library.config.Colors.SubText,
                                Text = object.Name,
                                BackgroundColor3 = line.Library.config.Colors.White,
                                BackgroundTransparency = 1,
                                Position = UDim2.new(0, 10, 0, config),
                                BorderSizePixel = 0,
                                BorderColor3 = Color3.new(),
                                TextSize = 14,
                                Size = UDim2.new(0, 150, 0, 20),
                                TextXAlignment = Enum.TextXAlignment.Left,
                                Parent = line.mainFrame,
                        })

                        sourceTable.switchFrame = createInstance("Frame", {
                                Name = "ToggleSwitch",
                                BackgroundColor3 = sourceTable.value and line.Library.config.AccentColor or line.Library.config.Colors.Element,
                                Position = UDim2.new(1, -44, 0, config),
                                BorderColor3 = line.Library.config.Colors.Black,
                                BorderSizePixel = 0,
                                Size = UDim2.new(0, 34, 0, 21),
                                Parent = line.mainFrame,
                        })

                        local function initialize(descendant)
                                return UDim2.new(1, object.Keybind and -77 - descendant or -44, 0, config)
                        end

                        if object.Keybind then
                                sourceTable.keybindPill = playerPosition(line.mainFrame, query, function(descendant)
                                                if sourceTable.notifyButton then
                                                        sourceTable.notifyButton.Position = initialize(descendant)
                                                end

                                                return UDim2.new(1, -44 - descendant - 7, 0, config + 2)
                                        end, 17, 8, function(descendant, radius)
                                                if radius == "Hold" then
                                                        sourceTable:Set(descendant)
                                                        return
                                                end

                                                if descendant then
                                                        sourceTable:Set(not sourceTable.value)
                                                end
                                        end, {
                                        Group = "toggles",
                                        Name = object.Name,
                                        GetState = function()
                                                return sourceTable.value
                                        end,
                                })
                        end

                        sourceTable.SaveId = index55
                        sourceTable.DefaultValue = object.Default
                        createInstance("UICorner", { Name = "UICorner", CornerRadius = UDim.new(1, 0), Parent = sourceTable.switchFrame })
                        local targetSize = UDim2.new(0, 3, 0, 3)
                        local bottomGoal = UDim2.new(0, 16, 0, 3)

                        sourceTable.circleFrame = createInstance("Frame", {
                                Name = "ToggleCircle",
                                BackgroundColor3 = sourceTable.value and line.Library.config.Colors.White or line.Library.config.Colors.Muted,
                                Position = sourceTable.value and bottomGoal or targetSize,
                                BorderColor3 = line.Library.config.Colors.Black,
                                BorderSizePixel = 0,
                                Size = UDim2.new(0, 15, 0, 15),
                                Parent = sourceTable.switchFrame,
                        })

                        createInstance("UICorner", { Name = "UICorner", CornerRadius = UDim.new(1, 0), Parent = sourceTable.circleFrame })

                        local button = createInstance("TextButton", {
                                Name = "ToggleClickButton",
                                Text = "",
                                BackgroundTransparency = 1,
                                Position = UDim2.new(0, 0, 0, config),
                                Size = UDim2.new(1, 0, 0, 26),
                                Parent = line.mainFrame,
                        })

                        if object.Notify then
                                sourceTable.notifyButton = createInstance("ImageButton", {
                                        Name = "NotifyBell",
                                        AutoButtonColor = false,
                                        BackgroundTransparency = 1,
                                        BorderSizePixel = 0,
                                        Image = "",
                                        Position = initialize(sourceTable.keybindPill and sourceTable.keybindPill.frame.Size.X.Offset or 0),
                                        Size = UDim2.new(0, 20, 0, 21),
                                        ZIndex = 3,
                                        Parent = line.mainFrame,
                                })

                                sourceTable.notifyIcon = createInstance("ImageLabel", {
                                        Name = "BellIcon",
                                        BackgroundTransparency = 1,
                                        BorderSizePixel = 0,
                                        Image = "rbxassetid://128533908255115",
                                        ImageColor3 = sourceTable.notify and line.Library.config.Colors.Text or line.Library.config.Colors.Muted,
                                        ImageTransparency = sourceTable.notify and 0 or 0.5,
                                        Position = UDim2.new(0.5, -9, 0.5, -(tonumber(9) or 9)),
                                        Size = UDim2.new(0, 18, 0, 18),
                                        ZIndex = 4,
                                        Parent = sourceTable.notifyButton,
                                })

                                sourceTable.notifyScale = createInstance("UIScale", { Scale = 1, Parent = sourceTable.notifyIcon })

                                sourceTable.SetNotify = function(descendant, radius)
                                        local isAbsolute = radius == true
                                        sourceTable.notify = isAbsolute
                                        sourceTable.notifyIcon.Rotation = isAbsolute and -14 or 14
                                        sourceTable.notifyScale.Scale = 0.82

                                        tweenInstance(sourceTable.notifyIcon, {
                                                ImageColor3 = isAbsolute and line.Library.config.Colors.Text or line.Library.config.Colors.Muted,
                                                ImageTransparency = isAbsolute and 0 or 0.5,
                                                Rotation = 0,
                                        }, 0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

                                        tweenInstance(sourceTable.notifyScale, { Scale = 1 }, 0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                                        configData.Toggles[concatenated] = isAbsolute
                                        saveConfig()
                                end

                                sourceTable.notifyButton.MouseButton1Click:Connect(function()
                                                sourceTable:SetNotify(not sourceTable.notify)
                                        end)

                                sourceTable.notifyButton.MouseEnter:Connect(function()
                                                if not sourceTable.notify then
                                                        tweenInstance(sourceTable.notifyIcon, { ImageColor3 = line.Library.config.Colors.TextHover, ImageTransparency = 0.5 }, 0.15)
                                                end
                                        end)

                                sourceTable.notifyButton.MouseLeave:Connect(function()
                                                if not sourceTable.notify then
                                                        tweenInstance(sourceTable.notifyIcon, { ImageColor3 = line.Library.config.Colors.Muted, ImageTransparency = 0.5 }, 0.15)
                                                end
                                        end)
                        end

                        sourceTable.Set = function(descendant, radius)
                                local yString = sourceTable.value
                                sourceTable.value = radius == true

                                if sourceTable.value then
                                        tweenInstance(sourceTable.switchFrame, { BackgroundColor3 = line.Library.config.AccentColor }, 0.4)
                                        tweenInstance(sourceTable.circleFrame, { Position = bottomGoal, BackgroundColor3 = line.Library.config.Colors.White }, 0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                                        tweenInstance(sourceTable.labelText, { TextColor3 = line.Library.config.Colors.Text }, 0.3, Enum.EasingStyle.Quint)
                                else
                                        tweenInstance(sourceTable.switchFrame, { BackgroundColor3 = line.Library.config.Colors.Element }, 0.4)
                                        tweenInstance(sourceTable.circleFrame, { Position = targetSize, BackgroundColor3 = line.Library.config.Colors.Muted }, 0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                                        tweenInstance(sourceTable.labelText, { TextColor3 = line.Library.config.Colors.SubText }, 0.3, Enum.EasingStyle.Quint)
                                end

                                if not object.NoSave then
                                        configData.Toggles[index55] = sourceTable.value
                                end

                                if object.Callback then
                                        object.Callback(sourceTable.value)
                                end

                                if not object.NoSave then
                                        task.defer(saveConfig)
                                end

                                local deferredFunction = qState and qState.RefreshKeybinds
                                if type(deferredFunction) == "function" then
                                        task.defer(deferredFunction)
                                end

                                if object.Notify and sourceTable.notify and yString ~= sourceTable.value then
                                        line.Library:Notify({ Title = (sourceTable.value and "Enabled " or "Disabled ") .. (object.NotifyName or object.Name) })
                                end
                        end

                        button.MouseButton1Click:Connect(function()
                                        sourceTable:Set(not sourceTable.value)
                                end)

                        button.InputBegan:Connect(function(inputObject)
                                        if inputObject.UserInputType == Enum.UserInputType.MouseButton2 and sourceTable.keybindPill then
                                                sourceTable.keybindPill:OpenMode(inputObject.Position)
                                        end
                                end)

                        button.MouseEnter:Connect(function()
                                        if not sourceTable.value then
                                                tweenInstance(sourceTable.labelText, { TextColor3 = line.Library.config.Colors.TextHover }, 0.2, Enum.EasingStyle.Quint)
                                        end
                                end)

                        button.MouseLeave:Connect(function()
                                        if not sourceTable.value then
                                                tweenInstance(sourceTable.labelText, { TextColor3 = line.Library.config.Colors.SubText }, 0.2, Enum.EasingStyle.Quint)
                                        end
                                end)

                        line.elementYPos = line.elementYPos + 28
                        success10()
                        table.insert(line.elementsInGroup, sourceTable)
                        sourceTable:Set(sourceTable.value)
                        return sourceTable
                end

                addSlider = function(line, object)
                        local packed = obj[line]
                        local player23 = packed.TabConfig
                        local player4 = packed.GroupConfig
                        local success10 = packed.UpdateSize
                        object = object or {}
                        object.Name = object.Name or "Slider"
                        object.Min = object.Min or 0
                        object.Max = objec
