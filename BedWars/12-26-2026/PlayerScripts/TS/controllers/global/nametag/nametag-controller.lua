-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, Workspace = services.CollectionService, services.Players, services.Workspace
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
    __tostring = function() -- __tostring | line: 31
        return "NametagController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "NametagController"
    p1.forceRescaleMaid = {}
    p1.gameNametags = {}
    p1.hoverCallbacks = {}
    p1.nametagChangedConnectionMaid = {}
end

function self.KnitStart(p2) -- line: 49
    -- upvalues: RuntimeLib (copy), default (copy), WatchCharacter (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), src2 (copy), CollectionService (copy), Players (copy), Workspace (copy), ClientStore (copy), PlayerEntity (copy), EntityUtil (copy), PlaceUtil (copy), NameTag (copy)
    if PlaceUtil.isLobbyServer() then
        ClientStore.changed:connect(function(p3, p4) -- line: 51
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

            local function v6(p5) -- line: 72
                return p5.userId
            end

            local v8 = table.create(#t5)

            for v9, v10 in t5 do
                local _ = v9 - 1

                v8[v9] = v10.userId
            end

            local t6 = {
                p3.Party.leader
            }
            local v11 = #t6
            local members2 = p3.Party.members

            table.move(members2, 1, #members2, v11 + 1, t6)

            local function v12(p6) -- line: 86
                return p6.userId
            end

            local v14 = table.create(#t6)

            for v15, v16 in t6 do
                local _ = v15 - 1

                v14[v15] = v16.userId
            end

            RuntimeLib.Promise.defer(function() -- line: 96
                -- upvalues: v8 (copy), v14 (copy), p2 (copy), Players (copy), EntityUtil (copy)
                for _, v17 in v8 do
                    local PlayerByUserId = Players:GetPlayerByUserId(v17)

                    if PlayerByUserId then
                        local v18 = EntityUtil:getEntity(PlayerByUserId)

                        if v18 ~= nil then
                            v18:setNametag(p2:getNewNametagTextForPlayer(PlayerByUserId))
                        end
                    end
                end

                for _, v19 in v14 do
                    local PlayerByUserId = Players:GetPlayerByUserId(v19)

                    if PlayerByUserId then
                        local v20 = EntityUtil:getEntity(PlayerByUserId)

                        if v20 ~= nil then
                            v20:setNametag(p2:getNewNametagTextForPlayer(PlayerByUserId), Color3.fromRGB(85, 255, 85))
                        end
                    end
                end
            end)
        end)
        KnitClient.Controllers.EntityHoverController:watchEntityMouseHover(function(p7) -- line: 120
            -- upvalues: p2 (copy)
            local v21 = p2.hoverCallbacks[p7:getInstance()]

            if v21 ~= nil then
                v21(true)
            end
        end)
        KnitClient.Controllers.EntityHoverController:watchEntityMouseUnHover(function(p8) -- line: 128
            -- upvalues: p2 (copy)
            if p8 then
                local v22 = p2.hoverCallbacks[p8:getInstance()]

                if v22 ~= nil then
                    v22(false)
                end
            end
        end)
        WatchCharacter(function(p9, p10, p11) -- line: 138
            -- upvalues: p2 (copy), default (copy), src2 (copy), Workspace (copy), ClientStore (copy), EntityUtil (copy), NameTag (copy)
            task.spawn(function() -- line: 139
                -- upvalues: p9 (copy), p10 (copy), p11 (copy), p2 (copy), default (copy), src2 (copy), Workspace (copy), ClientStore (copy), EntityUtil (copy), NameTag (copy)
                local v23 = p10:WaitForChild("Head", 5)

                if not v23 then
                    if p9.Character == p10 and p10:IsDescendantOf(Workspace) then
                        default.Warn("[NametagController] Timed out waiting for " .. p10:GetFullName() .. ".Head")
                    end

                    return nil
                end

                if not p10:IsDescendantOf(Workspace) then
                    p10.AncestryChanged:Wait()
                end

                if p9.Character ~= p10 or not p10:IsDescendantOf(Workspace) then
                    return nil
                end

                local Humanoid = p10:FindFirstChildWhichIsA("Humanoid")

                if Humanoid then
                    Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
                end

                local Nametag = src2.mount(src2.createElement(NameTag, {
                    EntityInstance = p10
                }), v23, "Nametag")

                p11:GiveTask(function() -- line: 161
                    -- upvalues: Nametag (copy), src2 (copy)
                    return src2.unmount(Nametag)
                end)

                local t7 = {
                    ClientStore:getState().Party.leader
                }
                local v24 = #t7
                local members = ClientStore:getState().Party.members

                table.move(members, 1, #members, v24 + 1, t7)

                local function v25(p12) -- line: 168
                    return p12.userId
                end

                local v27 = table.create(#t7)

                for v28, v29 in t7 do
                    local _ = v28 - 1

                    v27[v28] = v29.userId
                end

                local UserId = p9.UserId

                if table.find(v27, UserId) ~= nil then
                    local v30 = EntityUtil:getEntity(p9)

                    if v30 then
                        local v31 = v30:getInstance()
                        local v32 = v31:WaitForChild("Humanoid", 5)

                        if not (v32 and v32:IsA("Humanoid")) then
                            if p9.Character == p10 and p10:IsDescendantOf(Workspace) then
                                default.Warn("[NametagController] Timed out waiting for " .. v31:GetFullName() .. ".Humanoid")
                            end

                            return nil
                        end

                        v32.NameDisplayDistance = 0

                        if v30 ~= nil then
                            v30:setNametag(p2:getNewNametagTextForPlayer(p9), Color3.fromRGB(85, 255, 85))
                        end
                    end
                end
            end)
        end)
    end

    if not PlaceUtil.isGameServer() then
        return
    end

    CollectionService:GetInstanceAddedSignal("entity"):Connect(function(p13) -- line: 204
        -- upvalues: p2 (copy), RuntimeLib (copy), Maid (copy), PlayerEntity (copy), EntityUtil (copy)
        local v33 = EntityUtil:getEntity(p13)

        if not v33 or RuntimeLib.instanceof(v33, PlayerEntity) then
            return nil
        end

        local v34 = Maid.new()

        p2:addGameNametag(v33:getInstance())
        v34:GiveTask(function() -- line: 211
            -- upvalues: v33 (copy), p2 (copy)
            return p2:removeGameNametag(v33:getInstance())
        end)
        v34:GiveTask((v33:getInstance():GetAttributeChangedSignal("NoNametag"):Connect(function() -- line: 214
            -- upvalues: v33 (copy), p2 (copy)
            if v33:shouldShowNametag() then
                p2:addGameNametag(v33:getInstance())
            else
                p2:removeGameNametag(v33:getInstance())
            end
        end)))
        p2.nametagChangedConnectionMaid[p13] = v34
    end)
    CollectionService:GetInstanceRemovedSignal("entity"):Connect(function(p14) -- line: 226
        -- upvalues: p2 (copy)
        local v35 = p2.nametagChangedConnectionMaid[p14]

        if v35 ~= nil then
            v35:Destroy()
        end

        p2.nametagChangedConnectionMaid[p14] = nil
    end)
    WatchCharacter(function(p15, p16, p17) -- line: 238
        -- upvalues: p2 (copy), default (copy), Workspace (copy), EntityUtil (copy)
        local v36 = p16:WaitForChild("Humanoid", 5)

        if not (v36 and v36:IsA("Humanoid")) then
            if p15.Character == p16 and p16:IsDescendantOf(Workspace) then
                default.Warn("[NametagController] Timed out waiting for " .. p16:GetFullName() .. ".Humanoid")
            end

            return nil
        end

        if p15.Character ~= p16 then
            return nil
        end

        v36.NameDisplayDistance = 0
        v36.HealthDisplayDistance = 0
        v36.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        v36.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff

        local v37 = EntityUtil:getEntity(p16)

        if not v37 then
            return nil
        end

        local v38 = v37:getInstance()

        p2:addGameNametag(v38)
        p17:GiveTask(function() -- line: 261
            -- upvalues: v38 (copy), p2 (copy)
            return p2:removeGameNametag(v38)
        end)
        p17:GiveTask((v38:GetAttributeChangedSignal("NoNametag"):Connect(function() -- line: 265
            -- upvalues: v37 (copy), v38 (copy), p2 (copy)
            if v37:shouldShowNametag() then
                p2:addGameNametag(v38)
            else
                p2:removeGameNametag(v38)
            end
        end)))
    end)
    KnitClient2.Controllers.CameraPerspectiveController.PerspectiveChanged:Connect(function(p18) -- line: 275
        -- upvalues: p2 (copy), EntityUtil (copy)
        local v39 = EntityUtil:getLocalPlayerEntity()

        if v39 ~= nil then
            v39 = v39:getInstance()
        end

        if not v39 then
            return nil
        end

        if p18 == 0 then
            p2:removeGameNametag(v39)
        else
            p2:addGameNametag(v39)
        end
    end)
end

function self.hideNametag(_, p20) -- line: 292
    local v40 = p20:FindFirstChild("Nametag", true)

    if v40 then
        v40.Enabled = false
    end
end

function self.watchNametagHover(p21, p22, p23) -- line: 298
    p21.hoverCallbacks[p22] = p23

    return function() -- line: 303
        -- upvalues: p21 (copy), p22 (copy)
        local hoverCallbacks = p21.hoverCallbacks
        local v41 = hoverCallbacks[p22] ~= nil

        hoverCallbacks[p22] = nil

        return v41
    end
end

function self.requestNametagData(_, p25) -- line: 313
    -- upvalues: default2 (copy)
    return default2.Client:Get("NametagDataRequest"):CallServerAsync(p25.UserId)
end

function self.addGameNametag(p26, p27) -- line: 316
    -- upvalues: KnitClient2 (copy), Maid (copy), src2 (copy), StoreProvider (copy), Workspace (copy), ClientStore (copy), EntityUtil (copy), GamePlayerNametag (copy)
    if p26.gameNametags[p27] ~= nil then
        return nil
    end

    local NoNametag = p27:GetAttribute("NoNametag")

    if NoNametag ~= 0 and NoNametag == NoNametag and NoNametag ~= "" and NoNametag then
        return nil
    end

    local v42 = EntityUtil:getLocalPlayerEntity()

    if v42 ~= nil then
        v42 = v42:getInstance()
    end

    if p27 == v42 and KnitClient2.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 then
        return nil
    end

    local v43 = EntityUtil:getEntity(p27)

    if v43 ~= nil then
        v43 = v43:shouldShowNametag()
    end

    if not v43 then
        return nil
    end

    local v44 = Maid.new()

    p26.gameNametags[p27] = v44
    v44:GiveTask(p27.Destroying:Once(function() -- line: 349
        -- upvalues: p26 (copy), p27 (copy)
        return p26:removeGameNametag(p27)
    end))
    task.spawn(function() -- line: 352
        -- upvalues: p26 (copy), p27 (copy), v44 (copy), src2 (copy), StoreProvider (copy), Workspace (copy), ClientStore (copy), EntityUtil (copy), GamePlayerNametag (copy)
        if not p27:IsDescendantOf(Workspace) then
            p27.AncestryChanged:Wait()
        end

        if p26.gameNametags[p27] ~= v44 then
            return nil
        end

        local v45 = p27:WaitForChild("Head", 5)

        if p26.gameNametags[p27] ~= v44 then
            return nil
        end

        local v46 = not v45 or not p27:IsDescendantOf(Workspace)

        if not v46 then
            local v47 = EntityUtil:getEntity(p27)

            if v47 ~= nil then
                v47 = v47:shouldShowNametag()
            end

            v46 = not v47
        end

        if v46 then
            p26:removeGameNametag(p27)

            return nil
        end

        local Nametag = src2.mount(src2.createElement(StoreProvider, {
            store = ClientStore
        }, {
            src2.createElement(GamePlayerNametag, {
                AppId = "GameNametag",
                EntityInstance = p27
            })
        }), v45, "Nametag")

        v44:GiveTask(function() -- line: 387
            -- upvalues: Nametag (copy), src2 (copy)
            return src2.unmount(Nametag)
        end)
    end)
end

function self.removeGameNametag(p28, p29) -- line: 392
    local v48 = p28.gameNametags[p29]

    p28.gameNametags[p29] = nil

    if v48 ~= nil then
        v48:DoCleaning()
    end
end

function self.updateTeam(p30, p31, p32) -- line: 404
    -- upvalues: default (copy), Players (copy), Workspace (copy), ClientStore (copy), EntityUtil (copy), Theme (copy), PlaceUtil (copy)
    task.spawn(function() -- line: 405
        -- upvalues: p30 (copy), p31 (copy), p32 (copy), default (copy), Players (copy), Workspace (copy), ClientStore (copy), EntityUtil (copy), Theme (copy), PlaceUtil (copy)
        local v49 = p32:WaitForChild("Head", 5)

        if v49 then
            local v50 = v49:WaitForChild("Nametag", 5)

            if v50 and v50:IsA("BillboardGui") then
                if v50 ~= nil then
                    local v51 = v50:WaitForChild("DisplayNameContainer", 5)

                    if v51 ~= nil then
                        v51:WaitForChild("DisplayName", 5)
                    end
                end

                p30:rescaleNametag(v50)

                if p31 == Players.LocalPlayer then
                    for _, player in Players:GetPlayers() do
                        if player.Character and player ~= Players.LocalPlayer then
                            p30:updateTeam(player, player.Character)
                        end
                    end
                end

                local Team = p32:GetAttribute("Team")
                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character = Character:GetAttribute("Team")
                end

                local v52

                if Team ~= "" and Team then
                    for v53, v54 in ClientStore:getState().Game.teams do
                        local _ = v53 - 1

                        if v54.id == Team == true then
                            v52 = v54
                            break
                        end

                        v52 = nil
                    end
                end

                if p31 == Players.LocalPlayer then
                    if PlaceUtil.isLobbyServer() then
                        local v55 = EntityUtil:getEntity(p31)

                        if v55 ~= nil then
                            v55:hideLobbyDisplayName()
                        end

                        if v55 ~= nil then
                            v55:centerLobbyNameTag()
                        end
                    else
                        v50.PlayerToHideFrom = Players.LocalPlayer
                    end
                end

                if PlaceUtil.isGameServer() and v52 then
                    local v56 = v50:WaitForChild("TeamIndicator", 3)

                    if v56 and v56:IsA("ImageLabel") then
                        v56.Visible = true
                        v56.BackgroundColor3 = v52.color
                    elseif p31.Character == p32 and p32:IsDescendantOf(Workspace) then
                        default.Warn("[NametagController] Timed out waiting for " .. v50:GetFullName() .. ".TeamIndicator")
                    end
                end

                local v57, v58

                if PlaceUtil.isGameServer() then
                    v57 = EntityUtil:getEntity(p31)

                    if v57 then
                        v58 = if Team == Character then Theme.mcGreen else Color3.fromRGB(240, 26, 26)
                        v57:setNametag(p30:getNewNametagTextForPlayer(p31), v58)
                        v57:setNametagBorderColor(v58)
                    end
                end

                return
            end

            if p31.Character == p32 and p32:IsDescendantOf(Workspace) then
                default.Warn("[NametagController] Timed out waiting for " .. v49:GetFullName() .. ".Nametag")
            end
        elseif p31.Character == p32 and p32:IsDescendantOf(Workspace) then
            default.Warn("[NametagController] Timed out waiting for " .. p32:GetFullName() .. ".Head")
        end

        return nil
    end)
end

function self.rescaleNametag(p33, p34) -- line: 504
    -- upvalues: Maid (copy), make (copy), Players (copy)
    local DisplayNameContainer = p34:FindFirstChild("DisplayNameContainer")

    if not DisplayNameContainer then
        return nil
    end

    local v59 = make("ScreenGui", {})

    DisplayNameContainer.Parent = make("Frame", {
        Parent = v59,
        Size = UDim2.fromOffset(600, 65)
    })

    local v60 = DisplayNameContainer:FindFirstChildOfClass("UIListLayout") or make("UIListLayout", {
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

    v59.Parent = Players.LocalPlayer:FindFirstChild("PlayerGui")

    for _, child in DisplayNameContainer:GetChildren() do
        if child:IsA("TextLabel") then
            t9[child] = UDim2.fromScale(child.AbsoluteSize.X / DisplayNameContainer.AbsoluteSize.X, child.AbsoluteSize.Y / DisplayNameContainer.AbsoluteSize.Y)

            if p33.forceRescaleMaid[child] == nil then
                local v61 = Maid.new()

                v61:GiveTask(child.AncestryChanged:Connect(function() -- line: 547
                    -- upvalues: p33 (copy), child (copy), v61 (copy)
                    if child.Parent then
                        return nil
                    end

                    v61:DoCleaning()
                    p33.forceRescaleMaid[child] = nil
                end))
                v61:GiveTask(child:GetPropertyChangedSignal("Text"):Connect(function() -- line: 554
                    -- upvalues: p33 (copy), p34 (copy)
                    p33:rescaleNametag(p34)
                end))
                p33.forceRescaleMaid[child] = v61
            end
        end

        if child:IsA("GuiObject") then
            local v62 = child.AbsolutePosition - DisplayNameContainer.AbsolutePosition

            t8[child] = UDim2.fromScale(v62.X / DisplayNameContainer.AbsoluteSize.X, v62.Y / DisplayNameContainer.AbsoluteSize.Y)
        end
    end

    if v60 ~= nil then
        v60:Destroy()
    end

    local function v63(p35, p36) -- line: 572
        p36.Position = p35

        return p36.Position
    end

    for v64, v65 in t8 do
        v64.Position = v65

        local _ = v64.Position
    end

    local function v66(p37, p38) -- line: 579
        p38.AutomaticSize = Enum.AutomaticSize.None
        p38.RichText = false
        p38.Size = p37
    end

    for v67, v68 in t9 do
        v67.AutomaticSize = Enum.AutomaticSize.None
        v67.RichText = false
        v67.Size = v68
    end

    DisplayNameContainer.Parent = p34
    v59:Destroy()
end

function self.getNewNametagTextForPlayer(_, p40) -- line: 590
    -- upvalues: GamePlayerUtil (copy), PlaceUtil (copy)
    local v69 = GamePlayerUtil.getGamePlayer(p40):getClanTag()
    local v70 = v69 ~= ""
    local v71 = GamePlayerUtil.getGamePlayer(p40):getDisplayName()

    if not (v70 and PlaceUtil.isLobbyServer()) then
        return v71
    end

    return "<font color=\"rgb(219,219,219)\">[" .. v69 .. "]</font> <b>" .. v71 .. "</b>"
end

return {
    NametagController = KnitClient.CreateController(self.new())
}
