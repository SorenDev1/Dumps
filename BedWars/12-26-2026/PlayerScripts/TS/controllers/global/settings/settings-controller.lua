-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Setting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").Setting
local makeStarterSettings = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-util").makeStarterSettings
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "SettingsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 31
    -- upvalues: signal (copy), KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "SettingsController"
    p1.getSettingsEvent = signal.new()
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: KnitController (copy), ClientStore (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:WaitFor("GetSettings"):andThen(function(p3) -- line: 39
        -- upvalues: p2 (copy), ClientStore (copy)
        local v4 = p3:CallServer()

        if not v4 then
            return
        end

        ClientStore:dispatch({
            type = "SettingsUpdateAll",
            settings = v4
        })
        p2.settings = v4
        p2.getSettingsEvent:Fire(v4)
    end)
end

function self.getSetting(p4, p5) -- line: 52
    local settings = p4.settings

    if settings ~= nil then
        settings = settings[p5]
    end

    return settings
end

function self.getSettings(p6) -- line: 59
    return p6.settings
end

function self.waitForSettings(p7) -- line: 62
    if p7.settings then
        return p7.settings
    end

    return (p7.getSettingsEvent:Wait())
end

function self.waitForSettingsAsync(p8) -- line: 70
    -- upvalues: RuntimeLib (copy)
    return RuntimeLib.Promise.new(function(p9) -- line: 71
        -- upvalues: p8 (copy)
        if p8.settings then
            p9(p8.settings)
        else
            p9((p8.getSettingsEvent:Wait()))
        end
    end)
end

function self.setSetting(p10, p11, p12) -- line: 80
    -- upvalues: ClientSyncEvents (copy), ClientStore (copy), default (copy)
    p10:waitForSettings()[p11] = p12
    ClientStore:dispatch({
        type = "SettingsUpdateSome",
        settings = {
            [p11] = p12
        }
    })
    ClientSyncEvents.SettingChanged:fire(p11, p12)
    p10:onSettingChange(p11, p12)
    default.Client:WaitFor("SetSettings"):andThen(function(p13) -- line: 96
        -- upvalues: p11 (copy), p12 (copy)
        p13:SendToServer({
            [p11] = p12
        })
    end)
end

function self.requestCloseSettingsApp(_) -- line: 103
    -- upvalues: Flamework (copy), KnitClient (copy), BedwarsAppIds (copy), Theme (copy)
    local v5 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")

    if not KnitClient.Controllers.KeybindLoadController:hasUnsavedKeyboardKeybindChanges() then
        v5:closeApp("SettingsApp")

        return nil
    end

    if v5:isAppOpen(BedwarsAppIds.CONFIRMATION_MODAL) then
        return nil
    end

    v5:openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
        Title = "Unsaved Keybind Changes",
        Body = "You have unsaved keybind changes. Discard them and close Settings?",
        PrimaryBtnProps = {
            Text = "DISCARD CHANGES",
            BackgroundColor3 = Theme.backgroundError
        },
        SecondaryBtnProps = {
            Text = "KEEP EDITING"
        },
        OnPrimaryBtnClick = function() -- OnPrimaryBtnClick | line: 122
            -- upvalues: v5 (copy), KnitClient (copy)
            KnitClient.Controllers.KeybindLoadController:discardKeyboardKeybindDraft()
            v5:closeApp("SettingsApp")
        end
    })
end

function self.requestResetAllSettings(p15) -- line: 128
    -- upvalues: Flamework (copy), ColorUtil (copy), BedwarsAppIds (copy), Theme (copy)
    local v6 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")

    if v6:isAppOpen(BedwarsAppIds.CONFIRMATION_MODAL) then
        return nil
    end

    v6:openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
        Title = "Reset All Settings",
        Body = "Reset gameplay, video, audio, social, privacy, PC, and mobile settings to their defaults? Keyboard controls use their own Reset button.\n\n<font color=\"" .. ColorUtil.richTextColor(Theme.backgroundError) .. "\"><b>Warning:</b> This cannot be undone.</font>",
        TextBodyProps = {
            TextWrapped = true
        },
        PrimaryBtnProps = {
            Text = "RESET ALL",
            BackgroundColor3 = Theme.backgroundError
        },
        SecondaryBtnProps = {
            Text = "CANCEL"
        },
        OnPrimaryBtnClick = function() -- OnPrimaryBtnClick | line: 146
            -- upvalues: p15 (copy)
            return p15:resetAllSettings()
        end
    })
end

function self.resetAllSettings(p16) -- line: 151
    -- upvalues: v1 (copy), ClientSyncEvents (copy), ClientStore (copy), default (copy), makeStarterSettings (copy)
    local v7 = p16:waitForSettings()
    local v8 = makeStarterSettings()

    p16.settings = v8
    ClientStore:dispatch({
        type = "SettingsUpdateAll",
        settings = v8
    })

    for _, v9 in v1.entries(v8) do
        local v10 = v9[1]
        local v11 = v9[2]

        if v7[v10] ~= v11 then
            ClientSyncEvents.SettingChanged:fire(v10, v11)
            p16:onSettingChange(v10, v11)
        end
    end

    default.Client:WaitFor("SetSettings"):andThen(function(p17) -- line: 169
        -- upvalues: v8 (copy)
        p17:SendToServer(v8)
    end)
end

function self.onSettingChange(_, p19, p20) -- line: 174
    -- upvalues: Flamework (copy), Setting (copy)
    if p19 == Setting.FRIEND_NOTIFICATIONS then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/friends/easy-friends-controller@EasyFriendsController"):setShowNotifications(p20)
    end
end

KnitClient.CreateController(self.new())

return nil
