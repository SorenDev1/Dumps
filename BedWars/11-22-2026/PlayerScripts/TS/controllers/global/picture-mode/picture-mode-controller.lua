-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ContextActionService, Players, StarterGui = services.CollectionService, services.ContextActionService, services.Players, services.StarterGui
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local Setting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").Setting
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local t1 = {
    "TopBarAppGui",
    "PacketProfiler",
    "PacketChart",
    "MatchDraftApp",
    "CombinedKitDraftApp",
    "AllRandomKitDraftApp"
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "PictureModeController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PictureModeController"
    p1.pictureModeEnabled = false
    p1.lobbyHudHidden = false
    p1.hudHiddenId = "picture-mode"
    p1.shouldShowPlayerList = true
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: Flamework (copy), ContextActionService (copy), ClientSyncEvents (copy), KnitController (copy), BedwarsAppIds (copy), Setting (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)

    local t5 = {
        Enum.KeyCode.F1
    }

    if not PlaceUtil.isAfkServer() then
        ContextActionService:BindAction("picture-mode-toggle", function(_, p4, _) -- line: 46
            -- upvalues: p2 (copy)
            if p4 == Enum.UserInputState.Begin then
                task.spawn(function() -- line: 48
                    -- upvalues: p2 (copy)
                    p2:togglePictureMode()
                end)
            end
        end, false, unpack(t5))
    end

    ClientSyncEvents.SettingChanged:connect(function(p6) -- line: 55
        -- upvalues: p2 (copy), Flamework (copy), BedwarsAppIds (copy), Setting (copy)
        if p6.setting ~= Setting.PICTURE_MODE then
            return nil
        end

        local value = p6.value

        if value == 0 or value ~= value or value == "" or not value then
            p2:disablePictureMode(false)

            return
        end

        p2:enablePictureMode(false)

        local v3 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")

        v3:closeApp("SettingsApp")
        v3:closeApp(BedwarsAppIds.LOBBY_PLAY_MENU_APP)
    end)
end

function self.enablePictureMode(p7, p8) -- line: 70
    -- upvalues: default (copy), WatchCollectionTag (copy), KnitClient (copy), make (copy), CollectionService (copy), Players (copy), StarterGui (copy), Workspace (copy), Setting (copy), PlaceUtil (copy), t1 (copy)
    local v4 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v4 then
        default.Warn("[PictureModeController] Timed out waiting for LocalPlayer.PlayerGui; picture mode was not enabled")

        return nil
    end

    if p7.pictureModeEnabled then
        return nil
    end

    p7.pictureModeEnabled = true
    KnitClient.Controllers.HotbarController:hideHotbar(p7.hudHiddenId)

    if PlaceUtil.isLobbyServer() then
        KnitClient.Controllers.LobbyHudController:hideLobbyHud(p7.hudHiddenId)
        p7.lobbyHudHidden = true
    end

    if p8 then
        KnitClient.Controllers.SettingsController:setSetting(Setting.PICTURE_MODE, true)
    end

    local Children = v4:GetChildren()

    local function v5(p9) -- line: 91
        -- upvalues: t1 (copy)
        local ScreenGui = p9:IsA("ScreenGui")

        if ScreenGui then
            local Name = p9.Name

            ScreenGui = table.find(t1, Name) == nil
        end

        if ScreenGui then
            p9.Enabled = false
        end
    end

    for v6, v7 in Children do
        local _ = v6 - 1
        local ScreenGui = v7:IsA("ScreenGui")

        if ScreenGui then
            local Name = v7.Name

            ScreenGui = table.find(t1, Name) == nil
        end

        if ScreenGui then
            v7.Enabled = false
        end
    end

    p7.shouldShowPlayerList = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.PlayerList)
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu, false)

    local Billboard = CollectionService:GetTagged("Billboard")

    local function v8(p10) -- line: 111
        local BillboardGui = p10:FindFirstChildWhichIsA("BillboardGui")

        if BillboardGui then
            BillboardGui.Enabled = false
        end
    end

    for v9, v10 in Billboard do
        local _ = v9 - 1
        local BillboardGui = v10:FindFirstChildWhichIsA("BillboardGui")

        if BillboardGui then
            BillboardGui.Enabled = false
        end
    end

    p7.tagConnection = WatchCollectionTag("EntityNameTag", function(p11) -- line: 121
        p11.Enabled = false
    end)

    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera then
        make("DepthOfFieldEffect", {
            Name = "PictureDepthOfFieldEffect",
            InFocusRadius = 15,
            Parent = CurrentCamera
        })
    end
end

function self.disablePictureMode(p12, p13) -- line: 134
    -- upvalues: default (copy), KnitClient (copy), CollectionService (copy), Players (copy), StarterGui (copy), Workspace (copy), Setting (copy), t1 (copy)
    local v11 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v11 then
        default.Warn("[PictureModeController] Timed out waiting for LocalPlayer.PlayerGui; picture mode was not disabled")

        return nil
    end

    if not p12.pictureModeEnabled then
        return nil
    end

    p12.pictureModeEnabled = false

    if p13 then
        KnitClient.Controllers.SettingsController:setSetting(Setting.PICTURE_MODE, false)
    end

    local Children = v11:GetChildren()

    local function v12(p14) -- line: 149
        -- upvalues: t1 (copy)
        local ScreenGui = p14:IsA("ScreenGui")

        if ScreenGui then
            local Name = p14.Name

            ScreenGui = table.find(t1, Name) == nil
        end

        if ScreenGui then
            p14.Enabled = true
        end
    end

    for v13, v14 in Children do
        local _ = v13 - 1
        local ScreenGui = v14:IsA("ScreenGui")

        if ScreenGui then
            local Name = v14.Name

            ScreenGui = table.find(t1, Name) == nil
        end

        if ScreenGui then
            v14.Enabled = true
        end
    end

    if p12.shouldShowPlayerList then
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)
    end

    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu, true)

    local Billboard = CollectionService:GetTagged("Billboard")

    local function v15(p15) -- line: 170
        local BillboardGui = p15:FindFirstChildWhichIsA("BillboardGui")

        if BillboardGui then
            BillboardGui.Enabled = true
        end
    end

    for v16, v17 in Billboard do
        local _ = v16 - 1
        local BillboardGui = v17:FindFirstChildWhichIsA("BillboardGui")

        if BillboardGui then
            BillboardGui.Enabled = true
        end
    end

    local tagConnection = p12.tagConnection

    if tagConnection ~= nil then
        tagConnection:Disconnect()
    end

    p12.tagConnection = nil

    local EntityNameTag = CollectionService:GetTagged("EntityNameTag")

    local function v18(p16) -- line: 186
        p16.Enabled = true
    end

    for v19, v20 in EntityNameTag do
        local _ = v19 - 1

        v20.Enabled = true
    end

    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera then
        local PictureDepthOfFieldEffect = CurrentCamera:FindFirstChild("PictureDepthOfFieldEffect")

        if PictureDepthOfFieldEffect ~= nil then
            PictureDepthOfFieldEffect:Destroy()
        end
    end

    if p12.lobbyHudHidden then
        KnitClient.Controllers.LobbyHudController:unhideLobbyHud(p12.hudHiddenId)
        p12.lobbyHudHidden = false
    end

    KnitClient.Controllers.HotbarController:unhideHotbar(p12.hudHiddenId)
end

function self.togglePictureMode(p17) -- line: 207
    if p17.pictureModeEnabled then
        p17:disablePictureMode(true)
    else
        p17:enablePictureMode(true)
    end
end

KnitClient.CreateController(self.new())

return nil
