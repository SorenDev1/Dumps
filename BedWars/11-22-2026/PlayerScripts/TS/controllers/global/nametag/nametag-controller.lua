-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, HttpService, Players, Workspace = services.CollectionService, services.HttpService, services.Players, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local GamePlayerNametag = RuntimeLib.import(script, script.Parent.Parent, "entity", "game-player-nametag").GamePlayerNametag
local NameTag = RuntimeLib.import(script, script.Parent, "ui", "nametag").NameTag
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "NametagController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 42
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "NametagController"
    p1.forceRescaleMaid = {}
    p1.nametagUUID = {}
    p1.nametagChangedConnectionMaid = {}
    p1.nametagDataCache = {}
end

function self.KnitStart(p2) -- line: 50
    -- upvalues: RuntimeLib (copy), default (copy), WatchCharacter (copy), KnitClient2 (copy), Maid (copy), src2 (copy), CollectionService (copy), Players (copy), Workspace (copy), ClientStore (copy), PlayerEntity (copy), EntityUtil (copy), PlaceUtil (copy), NameTag (copy)
    if PlaceUtil.isLobbyServer() then
        ClientStore.changed:connect(function(p3, p4) -- line: 52
            -- upvalues: p2 (copy), RuntimeLib (copy), Players (copy), EntityUtil (copy)
            if p3.Party.members == p4.Party.members and p3.Party.leader == p4.Party.leader then
                return
            end

            local t4 = {
                p4.Party.leader
            }
            local v3 = #t4
            local members = p4.Party.members

            table.move(members, 1, #members, v3 + 1, t4)

            local t5 = {}
            local n1 = 0

            for v4, v5 in t4 do
                local _ = v4 - 1
                local members = p3.Party.members

                if table.find(members, v5) == nil == true then
                    n1 += 1
                    t5[n1] = v5
                end
            end

            local function v6(p5) -- line: 73
                return p5.userId
            end

            local v7 = table.create(#t5)

            for v8, v9 in t5 do
                local _ = v8 - 1

                v7[v8] = v9.userId
            end

            local t6 = {
                p3.Party.leader
            }
            local v10 = #t6
            local members2 = p3.Party.members

            table.move(members2, 1, #members2, v10 + 1, t6)

            local function v11(p6) -- line: 87
                return p6.userId
            end

            local v12 = table.create(#t6)

            for v13, v14 in t6 do
                local _ = v13 - 1

                v12[v13] = v14.userId
            end

            RuntimeLib.Promise.defer(function() -- line: 97
                -- upvalues: v7 (copy), v12 (copy), p2 (copy), Players (copy), EntityUtil (copy)
                for _, v15 in v7 do
                    local PlayerByUserId = Players:GetPlayerByUserId(v15)

                    if PlayerByUserId then
                        local v16 = EntityUtil:getEntity(PlayerByUserId)

                        if v16 ~= nil then
                            v16:setNametag(p2:getNewNametagTextForPlayer(PlayerByUserId))
                        end
                    end
                end

                for _, v17 in v12 do
                    local PlayerByUserId = Players:GetPlayerByUserId(v17)

                    if PlayerByUserId then
                        local v18 = EntityUtil:getEntity(PlayerByUserId)

                        if v18 ~= nil then
                            v18:setNametag(p2:getNewNametagTextForPlayer(PlayerByUserId), Color3.fromRGB(85, 255, 85))
                        end
                    end
                end
            end)
        end)
        Players.PlayerRemoving:Connect(function(p7) -- line: 121
            -- upvalues: p2 (copy)
            p2.nametagDataCache[p7] = nil
        end)
        WatchCharacter(function(p8, p9) -- line: 126
            -- upvalues: p2 (copy), default (copy), src2 (copy), Workspace (copy), ClientStore (copy), EntityUtil (copy), NameTag (copy)
            task.spawn(function() -- line: 127
                -- upvalues: p8 (copy), p9 (copy), p2 (copy), default (copy), src2 (copy), Workspace (copy), ClientStore (copy), EntityUtil (copy), NameTag (copy)
                local v19 = p9:WaitForChild("Head", 5)

                if not v19 then
                    if p8.Character == p9 and p9:IsDescendantOf(Workspace) then
                        default.Warn("[NametagController] Timed out waiting for " .. p9:GetFullName() .. ".Head")
                    end

                    return nil
                end

                if not p9:IsDescendantOf(Workspace) then
                    p9.AncestryChanged:Wait()
                end

                local Humanoid = p9:FindFirstChildWhichIsA("Humanoid")

                if Humanoid then
                    Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
                end

                src2.mount(src2.createElement(NameTag, {
                    EntityInstance = p9
                }), v19, "Nametag")

                local t7 = {
                    ClientStore:getState().Party.leader
                }
                local v20 = #t7
                local members = ClientStore:getState().Party.members

                table.move(members, 1, #members, v20 + 1, t7)

                local function v21(p10) -- line: 150
                    return p10.userId
                end

                local v22 = table.create(#t7)

                for v23, v24 in t7 do
                    local _ = v23 - 1

                    v22[v23] = v24.userId
                end

                local UserId = p8.UserId

                if table.find(v22, UserId) ~= nil then
                    local v25 = EntityUtil:getEntity(p8)

                    if v25 then
                        local v26 = v25:getInstance()
                        local v27 = v26:WaitForChild("Humanoid", 5)

                        if not (v27 and v27:IsA("Humanoid")) then
                            if p8.Character == p9 and p9:IsDescendantOf(Workspace) then
                                default.Warn("[NametagController] Timed out waiting for " .. v26:GetFullName() .. ".Humanoid")
                            end

                            return nil
                        end

                        v27.NameDisplayDistance = 0

                        if v25 ~= nil then
                            v25:setNametag(p2:getNewNametagTextForPlayer(p8), Color3.fromRGB(85, 255, 85))
                        end
                    end
                end
            end)
        end)
    end

    if not PlaceUtil.isGameServer() then
        return
    end

    CollectionService:GetInstanceAddedSignal("entity"):Connect(function(p11) -- line: 186
        -- upvalues: p2 (copy), RuntimeLib (copy), Maid (copy), PlayerEntity (copy), EntityUtil (copy)
        local v28 = Maid.new()
        local v29 = EntityUtil:getEntity(p11)

        if not v29 or RuntimeLib.instanceof(v29, PlayerEntity) then
            return nil
        end

        p2:addGameNametag(v29:getInstance())
        v28:GiveTask((v29:getInstance():GetAttributeChangedSignal("NoNametag"):Connect(function() -- line: 196
            -- upvalues: v29 (copy), p2 (copy)
            if v29:shouldShowNametag() then
                p2:addGameNametag(v29:getInstance())
            else
                p2:removeGameNametag(v29:getInstance())
            end
        end)))
        p2.nametagChangedConnectionMaid[p11] = v28
    end)
    CollectionService:GetInstanceRemovedSignal("entity"):Connect(function(p12) -- line: 208
        -- upvalues: p2 (copy), EntityUtil (copy)
        if not EntityUtil:getEntity(p12) then
            return nil
        end

        local v30 = p2.nametagChangedConnectionMaid[p12]

        if v30 ~= nil then
            v30:Destroy()
        end

        p2.nametagChangedConnectionMaid[p12] = nil
    end)
    WatchCharacter(function(p13, p14, p15) -- line: 224
        -- upvalues: p2 (copy), default (copy), Workspace (copy), EntityUtil (copy)
        local v31 = p14:WaitForChild("Humanoid", 5)

        if not (v31 and v31:IsA("Humanoid")) then
            if p13.Character == p14 and p14:IsDescendantOf(Workspace) then
                default.Warn("[NametagController] Timed out waiting for " .. p14:GetFullName() .. ".Humanoid")
            end

            return nil
        end

        v31.NameDisplayDistance = 0
        v31.HealthDisplayDistance = 0
        v31.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        v31.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff

        local v32 = EntityUtil:getEntity(p14)

        if not v32 then
            return nil
        end

        local v33 = v32:getInstance()

        p2:addGameNametag(v33)
        p15:GiveTask((v33:GetAttributeChangedSignal("NoNametag"):Connect(function() -- line: 245
            -- upvalues: v32 (copy), v33 (copy), p2 (copy)
            if v32:shouldShowNametag() then
                p2:addGameNametag(v33)
            else
                p2:removeGameNametag(v33)
            end
        end)))
    end)
    KnitClient2.Controllers.CameraPerspectiveController.PerspectiveChanged:Connect(function(p16) -- line: 255
        -- upvalues: p2 (copy), EntityUtil (copy)
        local v34 = EntityUtil:getLocalPlayerEntity()

        if v34 ~= nil then
            v34 = v34:getInstance()
        end

        if not v34 then
            return nil
        end

        if p16 == 0 then
            p2:removeGameNametag(v34)
        else
            p2:addGameNametag(v34)
        end
    end)
end

function self.hideNametag(_, p18) -- line: 272
    local v35 = p18:FindFirstChild("Nametag", true)

    if v35 then
        v35.Enabled = false
    end
end

function self.requestNametagData(p19, p20) -- line: 278
    -- upvalues: RuntimeLib (copy), default2 (copy)
    local v36 = p19.nametagDataCache[p20]

    if not v36 then
        return default2.Client:Get("NametagDataRequest"):CallServerAsync(p20.UserId)
    end

    return RuntimeLib.Promise.new(function(p21) -- line: 283
        -- upvalues: v36 (copy)
        return p21(v36)
    end)
end

function self.addGameNametag(p22, p23) -- line: 290
    -- upvalues: Flamework (copy), default (copy), KnitClient2 (copy), HttpService (copy), Workspace (copy), EntityUtil (copy), GamePlayerNametag (copy)
    local NoNametag = p23:GetAttribute("NoNametag")

    if NoNametag ~= 0 and NoNametag == NoNametag and NoNametag ~= "" and NoNametag then
        return nil
    end

    local v37 = EntityUtil:getLocalPlayerEntity()

    if v37 ~= nil then
        v37 = v37:getInstance()
    end

    if p23 == v37 and KnitClient2.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 then
        return nil
    end

    local v38 = EntityUtil:getEntity(p23)

    if v38 ~= nil then
        v38 = v38:shouldShowNametag()
    end

    if not v38 then
        return nil
    end

    local v39 = p22.nametagUUID[p23]

    if v39 == "" or not v39 then
        v39 = HttpService:GenerateGUID()
        p22.nametagUUID[p23] = v39
    end

    local v40 = "GameNametag_" .. p23.Name .. v39

    task.spawn(function() -- line: 325
        -- upvalues: p23 (copy), v40 (copy), Flamework (copy), default (copy), Workspace (copy), EntityUtil (copy), GamePlayerNametag (copy)
        if not p23:IsDescendantOf(Workspace) then
            p23.AncestryChanged:Wait()
        end

        local v41 = p23:WaitForChild("Head", 5)

        if not v41 then
            if p23:IsDescendantOf(Workspace) then
                default.Warn("[NametagController] Timed out waiting for " .. p23:GetFullName() .. ".Head")
            end

            return nil
        end

        if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(v40) then
            return nil
        end

        local v42 = EntityUtil:getEntity(p23)

        if v42 ~= nil then
            v42 = v42:shouldShowNametag()
        end

        if not v42 then
            return nil
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            app = GamePlayerNametag,
            appId = v40
        }, {
            EntityInstance = p23
        }, nil, v41)
    end)
end

function self.removeGameNametag(p24, p25) -- line: 355
    -- upvalues: Flamework (copy)
    local v43 = p24.nametagUUID[p25]

    if v43 == nil then
        v43 = ""
    end

    local v44 = "GameNametag_" .. p25.Name .. v43

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(v44)
end

function self.updateTeam(p26, p27, p28) -- line: 366
    -- upvalues: default (copy), Players (copy), Workspace (copy), ClientStore (copy), EntityUtil (copy), Theme (copy), PlaceUtil (copy)
    task.spawn(function() -- line: 367
        -- upvalues: p26 (copy), p27 (copy), p28 (copy), default (copy), Players (copy), Workspace (copy), ClientStore (copy), EntityUtil (copy), Theme (copy), PlaceUtil (copy)
        local v45 = p28:WaitForChild("Head", 5)

        if v45 then
            local v46 = v45:WaitForChild("Nametag", 5)

            if v46 and v46:IsA("BillboardGui") then
                if v46 ~= nil then
                    local v47 = v46:WaitForChild("DisplayNameContainer", 5)

                    if v47 ~= nil then
                        v47:WaitForChild("DisplayName", 5)
                    end
                end

                p26:rescaleNametag(v46)

                if p27 == Players.LocalPlayer then
                    for _, player in Players:GetPlayers() do
                        if player.Character and player ~= Players.LocalPlayer then
                            p26:updateTeam(player, player.Character)
                        end
                    end
                end

                local Team = p28:GetAttribute("Team")
                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character = Character:GetAttribute("Team")
                end

                local v48

                if Team ~= "" and Team then
                    for v49, v50 in ClientStore:getState().Game.teams do
                        local _ = v49 - 1

                        if v50.id == Team == true then
                            v48 = v50
                            break
                        end

                        v48 = nil
                    end
                end

                if p27 == Players.LocalPlayer then
                    if PlaceUtil.isLobbyServer() then
                        local v51 = EntityUtil:getEntity(p27)

                        if v51 ~= nil then
                            v51:hideLobbyDisplayName()
                        end

                        if v51 ~= nil then
                            v51:centerLobbyNameTag()
                        end
                    else
                        v46.PlayerToHideFrom = Players.LocalPlayer
                    end
                end

                if PlaceUtil.isGameServer() and v48 then
                    local v52 = v46:WaitForChild("TeamIndicator", 3)

                    if v52 and v52:IsA("ImageLabel") then
                        v52.Visible = true
                        v52.BackgroundColor3 = v48.color
                    elseif p27.Character == p28 and p28:IsDescendantOf(Workspace) then
                        default.Warn("[NametagController] Timed out waiting for " .. v46:GetFullName() .. ".TeamIndicator")
                    end
                end

                local v53, v54

                if PlaceUtil.isGameServer() then
                    v53 = EntityUtil:getEntity(p27)

                    if v53 then
                        v54 = if Team == Character then Theme.mcGreen else Color3.fromRGB(240, 26, 26)
                        v53:setNametag(p26:getNewNametagTextForPlayer(p27), v54)
                        v53:setNametagBorderColor(v54)
                    end
                end

                return
            end

            if p27.Character == p28 and p28:IsDescendantOf(Workspace) then
                default.Warn("[NametagController] Timed out waiting for " .. v45:GetFullName() .. ".Nametag")
            end
        elseif p27.Character == p28 and p28:IsDescendantOf(Workspace) then
            default.Warn("[NametagController] Timed out waiting for " .. p28:GetFullName() .. ".Head")
        end

        return nil
    end)
end

function self.rescaleNametag(p29, p30) -- line: 466
    -- upvalues: Maid (copy), make (copy), Players (copy)
    local DisplayNameContainer = p30:FindFirstChild("DisplayNameContainer")

    if not DisplayNameContainer then
        return nil
    end

    local v55 = make("ScreenGui", {})

    DisplayNameContainer.Parent = make("Frame", {
        Parent = v55,
        Size = UDim2.fromOffset(600, 65)
    })

    local v56 = DisplayNameContainer:FindFirstChildOfClass("UIListLayout") or make("UIListLayout", {
        Parent = DisplayNameContainer,
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0.01, 0)
    })

    for _, child in DisplayNameContainer:GetChildren() do
        if child:IsA("TextLabel") then
            child.AutomaticSize = Enum.AutomaticSize.X
            child.RichText = false
        end
    end

    local t8 = {}
    local t9 = {}

    v55.Parent = Players.LocalPlayer:FindFirstChild("PlayerGui")

    for _, child in DisplayNameContainer:GetChildren() do
        if child:IsA("TextLabel") then
            t9[child] = UDim2.fromScale(child.AbsoluteSize.X / DisplayNameContainer.AbsoluteSize.X, child.AbsoluteSize.Y / DisplayNameContainer.AbsoluteSize.Y)

            if p29.forceRescaleMaid[child] == nil then
                local v57 = Maid.new()

                v57:GiveTask(child.AncestryChanged:Connect(function() -- line: 509
                    -- upvalues: p29 (copy), child (copy), v57 (copy)
                    if child.Parent then
                        return nil
                    end

                    v57:DoCleaning()
                    p29.forceRescaleMaid[child] = nil
                end))
                v57:GiveTask(child:GetPropertyChangedSignal("Text"):Connect(function() -- line: 516
                    -- upvalues: p29 (copy), p30 (copy)
                    p29:rescaleNametag(p30)
                end))
                p29.forceRescaleMaid[child] = v57
            end
        end

        if child:IsA("GuiObject") then
            local v58 = child.AbsolutePosition - DisplayNameContainer.AbsolutePosition

            t8[child] = UDim2.fromScale(v58.X / DisplayNameContainer.AbsoluteSize.X, v58.Y / DisplayNameContainer.AbsoluteSize.Y)
        end
    end

    if v56 ~= nil then
        v56:Destroy()
    end

    local function v59(p31, p32) -- line: 534
        p32.Position = p31

        return p32.Position
    end

    for v60, v61 in t8 do
        v60.Position = v61

        local _ = v60.Position
    end

    local function v62(p33, p34) -- line: 541
        p34.AutomaticSize = Enum.AutomaticSize.None
        p34.RichText = false
        p34.Size = p33
    end

    for v63, v64 in t9 do
        v63.AutomaticSize = Enum.AutomaticSize.None
        v63.RichText = false
        v63.Size = v64
    end

    DisplayNameContainer.Parent = p30
    v55:Destroy()
end

function self.getNewNametagTextForPlayer(_, p36) -- line: 552
    -- upvalues: GamePlayerUtil (copy), PlaceUtil (copy)
    local v65 = GamePlayerUtil.getGamePlayer(p36):getClanTag()
    local v66 = v65 ~= ""
    local v67 = GamePlayerUtil.getGamePlayer(p36):getDisplayName()

    if not (v66 and PlaceUtil.isLobbyServer()) then
        return v67
    end

    return "<font color=\"rgb(219,219,219)\">[" .. v65 .. "]</font> <b>" .. v67 .. "</b>"
end

return {
    NametagController = KnitClient.CreateController(self.new())
}
