-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TextChatService, UserInputService, Workspace = services.Players, services.TextChatService, services.UserInputService, services.Workspace
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local ChatTagMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "chat", "chat-tag-meta").ChatTagMeta
local ChatTagType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "chat", "chat-tag-type").ChatTagType
local ChatUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "chat", "chat-util").ChatUtil
local CommandMenuKeybinds = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "chat", "command-menu-keybinds").CommandMenuKeybinds
local CustomMatchRoleAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "custom-match", "custom-match-role").CustomMatchRoleAttribute
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Setting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").Setting
local t1 = {
    5, 15, 30
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "ChatController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 37
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 41
    -- upvalues: signal (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ChatController"
    p1.commandCatalogUpdated = signal.new()
    p1.commandCatalogLoadStateUpdated = signal.new()
    p1.defaultChatChannel = "RBXGeneral"
    p1.playerChatGradients = {}
    p1.locallyVisibleAutocompleteCommands = {}
    p1.commandCatalog = {}
    p1.accessibleAutocompleteAliases = {}
    p1.commandCatalogRequestId = 0
    p1.commandCatalogRequestPending = false
    p1.commandCatalogRefreshQueued = false
    p1.nextCommandCatalogRequestTime = 0
    p1.commandCatalogRetryAttempt = 0
    p1.commandCatalogLoadState = "loading"
end

function self.KnitStart(p2) -- line: 58
    -- upvalues: Flamework (copy), ColorUtil (copy), KnitClient (copy), default (copy), make (copy), Players (copy), UserInputService (copy), Workspace (copy), KnitController (copy), ClientStore (copy), BedwarsAppIds (copy), ChatTagType (copy), ChatUtil (copy), CommandMenuKeybinds (copy), CustomMatchRoleAttribute (copy), Setting (copy)
    KnitController.KnitStart(p2)

    local TextChatService = game:GetService("TextChatService")

    task.spawn(function() -- line: 61
        -- upvalues: p2 (copy), TextChatService (copy), default (copy)
        local v4 = TextChatService:WaitForChild("ChatWindowConfiguration", 5)

        if not (if v4 == nil then v4 else v4:IsA("ChatWindowConfiguration")) then
            default.Warn("[ChatController] ChatWindowConfiguration was not available after 5 seconds.")

            return nil
        end

        p2.windowConfig = v4
        p2.windowConfig.HeightScale = 0.85
        p2.windowConfig.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        p2.windowConfig.TextStrokeTransparency = 0.5
        p2.windowConfig.FontFace = Font.new(Font.fromEnum(Enum.Font.Gotham).Family, Enum.FontWeight.Bold)
    end)
    task.spawn(function() -- line: 77
        -- upvalues: TextChatService (copy), default (copy)
        local v5 = TextChatService:WaitForChild("BubbleChatConfiguration", 5)

        if not (if v5 == nil then v5 else v5:IsA("BubbleChatConfiguration")) then
            default.Warn("[ChatController] BubbleChatConfiguration was not available after 5 seconds.")

            return nil
        end

        v5.LocalPlayerStudsOffset = Vector3.new(0, 1.5, 0)
    end)
    task.spawn(function() -- line: 89
        -- upvalues: p2 (copy)
        p2:enableChannelTabs()
    end)
    KnitClient.Controllers.PermissionController.onPlayerReady:Connect(function() -- line: 92
        -- upvalues: p2 (copy)
        return p2:refreshCommandCatalog()
    end)
    UserInputService.InputBegan:Connect(function(p3, p4) -- line: 95
        -- upvalues: p2 (copy), Flamework (copy), KnitClient (copy), UserInputService (copy), BedwarsAppIds (copy), CommandMenuKeybinds (copy), Setting (copy)
        if p3.UserInputType ~= Enum.UserInputType.Keyboard then
            return nil
        end

        local v6 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")

        if v6:isAppOpen("SettingsApp") then
            return nil
        end

        local v7 = CommandMenuKeybinds.fromName(KnitClient.Controllers.SettingsController:getSetting(Setting.COMMAND_MENU_KEYBIND)) or CommandMenuKeybinds.DEFAULT_KEYCODE

        if p3.KeyCode ~= v7 then
            return nil
        end

        if v6:isAppOpen(BedwarsAppIds.COMMAND_MENU) then
            v6:closeApp(BedwarsAppIds.COMMAND_MENU)

            return nil
        end

        if p4 or UserInputService:GetFocusedTextBox() then
            return nil
        end

        p2:openCommandMenu(true)
    end)
    Players.LocalPlayer:GetAttributeChangedSignal(CustomMatchRoleAttribute):Connect(function() -- line: 116
        -- upvalues: p2 (copy)
        return p2:refreshCommandCatalog()
    end)
    Workspace:GetAttributeChangedSignal("GameType"):Connect(function() -- line: 119
        -- upvalues: p2 (copy)
        return p2:refreshCommandCatalog()
    end)
    ClientStore.changed:connect(function(p5, p6) -- line: 122
        -- upvalues: p2 (copy)
        if p5.Party.leader ~= p6.Party.leader then
            p2:refreshCommandCatalog()
        end
    end)
    task.spawn(function() -- line: 127
        -- upvalues: p2 (copy)
        return p2:refreshCommandCatalog()
    end)

    if not ChatUtil.LEGACY_TEXT_CHAT_ENABLED then
        task.spawn(function() -- line: 131
            -- upvalues: p2 (copy)
            return p2:setupCommandAutocomplete()
        end)
    end

    TextChatService.OnChatWindowAdded = function(p7) -- line: 135
        -- upvalues: p2 (copy), ColorUtil (copy), make (copy), Players (copy), ChatTagType (copy)
        local v8 = p2.windowConfig:DeriveNewMessageProperties()
        local TextSource = p7.TextSource

        if TextSource ~= nil then
            TextSource = TextSource.UserId
        end

        local v9 = if TextSource ~= 0 and TextSource == TextSource and TextSource then Players:GetPlayerByUserId(TextSource) else nil

        if v9 then
            local ChatNameColor = v9:GetAttribute("ChatNameColor")

            if ChatNameColor then
                local v10 = ColorUtil.richTextColor(ChatNameColor)
                local PrefixText = p7.PrefixText

                if PrefixText == nil then
                    PrefixText = ""
                end

                p7.PrefixText = "<font color='" .. v10 .. "'>" .. PrefixText .. "</font>"
            end

            if p2.playerChatGradients[v9.UserId] == nil then
                local v11 = p2:getPrefixTagsGradient(v9)
                local v12 = if v11 then make("UIGradient", {
                    Color = v11
                }) else nil

                p2.playerChatGradients[v9.UserId] = v12
            end

            local v13 = p2.playerChatGradients[v9.UserId]

            if v13 then
                local v14 = p2:getPrefixTagsByType(v9)
                local v15 = if v14[ChatTagType.RANK] == nil then "" else tostring(v14[ChatTagType.RANK]) .. " "
                local v17 = v14[ChatTagType.CLAN]

                v8.PrefixText = if v17 == nil then "" else v17
                v8.Text = v15 .. p7.PrefixText .. " " .. p7.Text
                v8.PrefixTextProperties = p2.windowConfig:DeriveNewMessageProperties()
                v13:Clone().Parent = v8.PrefixTextProperties

                return v8
            end

            local v18 = p2:getPrefixTags(v9)
            local PrefixText = p7.PrefixText

            if PrefixText == nil then
                PrefixText = ""
            end

            v8.PrefixText = v18 .. PrefixText
            v8.Text = p7.Text
        end

        return v8
    end
end

function self.displayMessage(p8, p9, p10) -- line: 203
    local v19 = p8:getTextChannel(if p10 == nil then p8.defaultChatChannel else p10)

    if not v19 then
        return nil
    end

    v19:DisplaySystemMessage(p9)
end

function self.getCommandCatalog(p11) -- line: 215
    local t5 = {}
    local v20 = #t5
    local commandCatalog = p11.commandCatalog

    table.move(commandCatalog, 1, #commandCatalog, v20 + 1, t5)

    return t5
end

function self.hasAccessibleCommands(p12) -- line: 222
    return #p12.commandCatalog ~= 0
end

function self.getCommandCatalogLoadState(p13) -- line: 225
    return p13.commandCatalogLoadState
end

function self.refreshCommandCatalog(p14) -- line: 228
    p14.commandCatalogRetryAttempt = 0
    p14:requestCommandCatalog(p14.commandCatalogLoadState == "loading" and "loading" or "retrying")
end

function self.executeCommand(_, p16, p17) -- line: 232
    -- upvalues: default2 (copy)
    local t6 = {
        alias = p16,
        rawArguments = p17
    }

    return default2.Client:Get("ExecuteAccessibleChatCommand"):CallServerAsync(t6):andThen(function(p18) -- line: 238
        return p18 or {
            success = false,
            error = "No response from the server. Please try again."
        }
    end)
end

function self.openCommandMenu(_, p20) -- line: 246
    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
    local v21 = p20 ~= nil and p20

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.COMMAND_MENU, {
        FocusSearch = v21
    })
end

function self.enableChannelTabs(_) -- line: 254
    -- upvalues: TextChatService (copy), ChatUtil (copy)
    if ChatUtil.LEGACY_TEXT_CHAT_ENABLED or not ChatUtil.TEXT_CHANNELS_ENABLED then
        return nil
    end

    local v22 = TextChatService:WaitForChild("ChannelTabsConfiguration", 5)

    if not v22 then
        return nil
    end

    v22.Enabled = true
end

function self.disableChannelTabs(_) -- line: 264
    -- upvalues: TextChatService (copy)
    local v23 = TextChatService:WaitForChild("ChannelTabsConfiguration", 5)

    if not v23 then
        return nil
    end

    v23.Enabled = false
end

function self.getTextChannel(_, p24) -- line: 271
    -- upvalues: default (copy), TextChatService (copy), ChatUtil (copy)
    if ChatUtil.LEGACY_TEXT_CHAT_ENABLED or not ChatUtil.TEXT_CHANNELS_ENABLED then
        return nil
    end

    local v24 = TextChatService:WaitForChild("TextChannels", 5)

    if v24 then
        return v24:WaitForChild(p24, 5)
    end

    default.Warn("[ChatController] TextChannels was not available after 5 seconds.")

    return nil
end

function self.setupCommandAutocomplete(p25) -- line: 282
    -- upvalues: default (copy), TextChatService (copy)
    local v25 = TextChatService:WaitForChild("TextChatCommands", 5)

    if not v25 then
        default.Warn("[ChatController] TextChatCommands was not available after 5 seconds.")

        return nil
    end

    p25.textChatCommands = v25
    v25.ChildAdded:Connect(function(p26) -- line: 289
        -- upvalues: p25 (copy)
        return p25:showAutocompleteIfAccessible(p26)
    end)
    p25:applyCommandAutocompleteVisibility()
end

function self.requestCommandCatalog(p27, p28) -- line: 294
    p27.commandCatalogRequestId += 1
    p27:setCommandCatalogLoadState(p28)

    if p27.commandCatalogRequestPending then
        p27.commandCatalogRefreshQueued = true

        return nil
    end

    p27.commandCatalogRequestPending = true
    task.delay(math.max(0, p27.nextCommandCatalogRequestTime - os.clock()), function() -- line: 302
        -- upvalues: p27 (copy)
        p27.commandCatalogRefreshQueued = false
        p27:fetchCommandCatalog()
    end)
end

function self.fetchCommandCatalog(p29) -- line: 307
    -- upvalues: default (copy), default2 (copy), t1 (copy)
    local commandCatalogRequestId = p29.commandCatalogRequestId

    p29.nextCommandCatalogRequestTime = os.clock() + 3
    default2.Client:Get("GetAccessibleChatCommands"):CallServerAsync():andThen(function(p30) -- line: 311
        -- upvalues: p29 (copy), commandCatalogRequestId (copy)
        if commandCatalogRequestId ~= p29.commandCatalogRequestId then
            return nil
        end

        if type(p30) ~= "table" then
            error("Command catalog unavailable. Please try again.")
        end

        p29.commandCatalogRetryAttempt = 0
        p29.commandCatalog = p30
        table.clear(p29.accessibleAutocompleteAliases)

        for _, v27 in p30 do
            for _, v28 in v27.aliases do
                if string.sub(v28, 1, 1) ~= "/" then
                    p29.accessibleAutocompleteAliases["/" .. string.lower(v28)] = true
                end
            end
        end

        p29:applyCommandAutocompleteVisibility()
        p29:setCommandCatalogLoadState("ready")
        p29.commandCatalogUpdated:Fire(p29:getCommandCatalog())
    end):catch(function(p31) -- line: 336
        -- upvalues: p29 (copy), commandCatalogRequestId (copy), default (copy), t1 (copy)
        if commandCatalogRequestId ~= p29.commandCatalogRequestId then
            return nil
        end

        default.Warn("[ChatController] Failed to load accessible chat commands: " .. tostring(p31))
        p29:setCommandCatalogLoadState("failed")

        local v29 = t1[p29.commandCatalogRetryAttempt + 1]

        if v29 == nil then
            return nil
        end

        p29.commandCatalogRetryAttempt += 1
        task.delay(v29, function() -- line: 347
            -- upvalues: p29 (copy), commandCatalogRequestId (copy)
            if commandCatalogRequestId ~= p29.commandCatalogRequestId or p29.commandCatalogLoadState ~= "failed" then
                return nil
            end

            p29:requestCommandCatalog("retrying")
        end)
    end):finally(function() -- line: 353
        -- upvalues: p29 (copy)
        p29.commandCatalogRequestPending = false

        if p29.commandCatalogRefreshQueued then
            p29.commandCatalogRefreshQueued = false
            p29:requestCommandCatalog("retrying")
        end
    end)
end

function self.setCommandCatalogLoadState(p32, p33) -- line: 361
    if p32.commandCatalogLoadState == p33 then
        return nil
    end

    p32.commandCatalogLoadState = p33
    p32.commandCatalogLoadStateUpdated:Fire(p33)
end

function self.applyCommandAutocompleteVisibility(p34) -- line: 368
    for v30 in p34.locallyVisibleAutocompleteCommands do
        if v30.Parent then
            v30.AutocompleteVisible = false
        end
    end

    table.clear(p34.locallyVisibleAutocompleteCommands)

    local textChatCommands = p34.textChatCommands

    if textChatCommands ~= nil then
        textChatCommands = textChatCommands:GetChildren()
    end

    if textChatCommands == nil then
        textChatCommands = {}
    end

    for _, v31 in textChatCommands do
        p34:showAutocompleteIfAccessible(v31)
    end
end

function self.showAutocompleteIfAccessible(p35, p36) -- line: 387
    if not p36:IsA("TextChatCommand") or p35.accessibleAutocompleteAliases[string.lower(p36.PrimaryAlias)] == nil then
        return nil
    end

    p36.AutocompleteVisible = true
    p35.locallyVisibleAutocompleteCommands[p36] = true
end

function self.getPrefixTags(_, p38) -- line: 401
    -- upvalues: v1 (copy), ChatTagMeta (copy), ChatTagType (copy)
    local Tags = p38:FindFirstChild("Tags")

    if not Tags then
        return ""
    end

    local v32 = v1.values(ChatTagType)

    local function v33(p39, p40) -- line: 408
        -- upvalues: ChatTagMeta (copy)
        return ChatTagMeta[p39].displayOrder < ChatTagMeta[p40].displayOrder
    end

    table.sort(v32, v33)

    local v34 = ""

    for _, v35 in v32 do
        local child

        for _, child2 in Tags:GetChildren() do
            if child2.Name == tostring(v35) and child2:IsA("StringValue") then
                local v36 = not child

                if not v36 then
                    local Priority = child:GetAttribute("Priority")

                    if Priority == nil then
                        Priority = 0
                    end

                    local Priority2 = child2:GetAttribute("Priority")

                    if Priority2 == nil then
                        Priority2 = 0
                    end

                    v36 = Priority < Priority2
                end

                if v36 then
                    child = child2
                end
            end
        end

        if child then
            v34 ..= child.Value .. " "
        end
    end

    return v34
end

function self.getPrefixTagsByType(_, p42) -- line: 445
    -- upvalues: v1 (copy), ChatTagType (copy)
    local Tags = p42:FindFirstChild("Tags")

    if not Tags then
        return {}
    end

    local t7 = {}

    for _, v37 in v1.values(ChatTagType) do
        local child

        for _, child2 in Tags:GetChildren() do
            if child2.Name == tostring(v37) and child2:IsA("StringValue") then
                local v38 = not child

                if not v38 then
                    local Priority = child:GetAttribute("Priority")

                    if Priority == nil then
                        Priority = 0
                    end

                    local Priority2 = child2:GetAttribute("Priority")

                    if Priority2 == nil then
                        Priority2 = 0
                    end

                    v38 = Priority < Priority2
                end

                if v38 then
                    child = child2
                end
            end
        end

        if child then
            t7[v37] = child.Value
        end
    end

    return t7
end

function self.getPrefixTagsGradient(_, p44) -- line: 484
    -- upvalues: v1 (copy), ChatTagMeta (copy), ChatTagType (copy)
    local Tags = p44:FindFirstChild("Tags")

    if not Tags then
        return nil
    end

    local v39 = v1.values(ChatTagType)

    local function v40(p45, p46) -- line: 490
        -- upvalues: ChatTagMeta (copy)
        return ChatTagMeta[p45].displayOrder < ChatTagMeta[p46].displayOrder
    end

    table.sort(v39, v40)

    local t8 = {}
    local n1 = 0

    for v41, v42 in v39 do
        local _ = v41 - 1
        local v43 = Tags:FindFirstChild(v42)
        local Gradient = if if v43 == nil then v43 else v43:IsA("StringValue") then v43:GetAttribute("Gradient") else nil

        if Gradient ~= nil then
            n1 += 1
            t8[n1] = Gradient
        end
    end

    return if #t8 ~= 0 then t8[1] else nil
end

KnitClient.CreateController(self.new())

return nil
