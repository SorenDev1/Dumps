-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AbilityState, AudioManager = out.AudioCategory, out.AbilityState, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService, Workspace = services.CollectionService, services.Players, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "slime-tamer", "slime-util")
local SlimeMeta, SlimeState, SlimeType = v2.SlimeMeta, v2.SlimeState, v2.SlimeType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local SlimeTamerSidebar = RuntimeLib.import(script, script.Parent, "ui", "slime-tamer-sidebar").SlimeTamerSidebar
local SlimeTamerTarget = RuntimeLib.import(script, script.Parent, "ui", "slime-tamer-target").SlimeTamerTarget
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 41
        return "SlimeTamerFluteController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 47
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 51
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "SlimeTamerFluteController"
    p1.maid = Maid.new()
    p1.selectedSlimeType = 0
    p1.tamedSlimes = {}
    p1.tamedSlimeData = {}
    p1.validSlimeSelected = false
    p1.awaySlimeSelected = false
end

function self.KnitStart(p2) -- line: 61
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsImageId (copy), ItemType (copy), GameSound (copy)
    HandKnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.SLIME_TAMER_FLUTE, {
        animations = {
            AnimationType.SLIME_TAMER_FLUTE_USE,
            AnimationType.SLIME_TAMER_FLUTE_USE_FP
        },
        sounds = {
            GameSound.SLIME_RECALL,
            GameSound.SLIME_DIRECT_3,
            GameSound.SLIME_DIRECT_2,
            GameSound.SLIME_DIRECT_1,
            GameSound.SLIME_DIRECT_4
        },
        imageIds = {
            BedwarsImageId.SLIME_CYCLE,
            BedwarsImageId.SLIME_DIRECT
        }
    })
    ClientSyncEvents.AbilityUsed:connect(function(p3) -- line: 72
        -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        if p3.ability ~= AbilityId.SLIME_DIRECT then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3.userCharacter)

        if not PlayerFromCharacter or PlayerFromCharacter == Players.LocalPlayer then
            return nil
        end

        GameAnimationUtil:playAnimation(PlayerFromCharacter, AnimationType.SLIME_TAMER_FLUTE_USE)
        AudioManager:playAudio(GameSound.COIN_COLLECT, {
            position = p3.userCharacter:GetPivot().Position,
            category = AudioCategory.EFFECTS
        })
    end)
end

function self.isRelevantItem(_, p5) -- line: 90
    -- upvalues: ItemType (copy)
    return p5.itemType == ItemType.SLIME_TAMER_FLUTE
end

function self.onEnable(p6, _, _) -- line: 93
    -- upvalues: Flamework (copy), AbilityState (copy), KnitClient (copy), KnitClient2 (copy), src2 (copy), default (copy), CollectionService (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), BedwarsImageId (copy), GameWorldUtil (copy), SlimeTamerSidebar (copy), SlimeTamerTarget (copy)
    p6:setupYield(function() -- line: 94
        -- upvalues: p6 (copy), Flamework (copy), AbilityState (copy), KnitClient (copy), KnitClient2 (copy), src2 (copy), default (copy), CollectionService (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), BedwarsImageId (copy), SlimeTamerSidebar (copy)
        p6.tamedSlimes = KnitClient.Controllers.SlimeTamerController:getTamedSlimeTypes(Players.LocalPlayer.UserId)
        p6.tamedSlimeData = KnitClient.Controllers.SlimeTamerController:getTamedSlimeData(Players.LocalPlayer.UserId)
        p6:updateSlimeSelection()

        local v5 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if v5 then
            local v6 = src2.mount(src2.createElement(SlimeTamerSidebar, {
                tamedSlimes = p6.tamedSlimes,
                selectedSlimeType = p6.selectedSlimeType,
                tamedSlimeData = p6.tamedSlimeData
            }), v5)

            p6.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.SLIME_CYCLE, {
                abilityType = "ItemPrimary",
                abilityButton = {
                    icon = BedwarsImageId.SLIME_CYCLE,
                    stateColors = {
                        [AbilityState.READY] = Color3.fromRGB(89, 148, 48)
                    }
                }
            }):expect())
            p6.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.SLIME_DIRECT, {
                abilityType = "ItemSecondary",
                abilityButton = {
                    icon = BedwarsImageId.SLIME_DIRECT,
                    stateColors = {
                        [AbilityState.READY] = Color3.fromRGB(89, 148, 48)
                    }
                }
            }):expect())
            p6.maid:GiveTask(CollectionService:GetInstanceAddedSignal("SlimeData"):Connect(function(p9) -- line: 129
                -- upvalues: v6 (copy), p6 (copy), KnitClient (copy), src2 (copy), default (copy), Players (copy), SlimeTamerSidebar (copy)
                local v7 = p9:WaitForChild("Tamer", 5)

                if not v7 then
                    default.Warn("Timed out waiting for " .. p9:GetFullName() .. ".Tamer")

                    return nil
                end

                if v7.Value ~= Players.LocalPlayer.UserId then
                    return nil
                end

                p6.tamedSlimes = KnitClient.Controllers.SlimeTamerController:getTamedSlimeTypes(Players.LocalPlayer.UserId)
                p6.tamedSlimeData = KnitClient.Controllers.SlimeTamerController:getTamedSlimeData(Players.LocalPlayer.UserId)
                src2.update(v6, src2.createElement(SlimeTamerSidebar, {
                    tamedSlimes = p6.tamedSlimes,
                    selectedSlimeType = p6.selectedSlimeType,
                    tamedSlimeData = p6.tamedSlimeData
                }))
                p6:updateSlimeSelection()
            end))
            p6.maid:GiveTask(ClientSyncEvents.AbilityUsed:connect(function(p10) -- line: 149
                -- upvalues: v6 (copy), p6 (copy), KnitClient (copy), src2 (copy), Players (copy), AbilityId (copy), SlimeTamerSidebar (copy)
                if p10.ability ~= AbilityId.SLIME_CYCLE or p10.userCharacter ~= Players.LocalPlayer.Character then
                    return nil
                end

                p6.tamedSlimes = KnitClient.Controllers.SlimeTamerController:getTamedSlimeTypes(Players.LocalPlayer.UserId)
                p6.tamedSlimeData = KnitClient.Controllers.SlimeTamerController:getTamedSlimeData(Players.LocalPlayer.UserId)
                p6:cycleSlimes()
                src2.update(v6, src2.createElement(SlimeTamerSidebar, {
                    tamedSlimes = p6.tamedSlimes,
                    selectedSlimeType = p6.selectedSlimeType,
                    tamedSlimeData = p6.tamedSlimeData
                }))
                p6:updateSlimeSelection()
            end))
            p6.maid:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p11) -- line: 167
                -- upvalues: Players (copy), AbilityId (copy), EntityUtil (copy)
                if p11.ability ~= AbilityId.SLIME_DIRECT and p11.ability ~= AbilityId.SLIME_CYCLE or p11.userCharacter ~= Players.LocalPlayer.Character then
                    return nil
                end

                local v8 = EntityUtil:getLocalPlayerEntity()

                if v8 ~= nil then
                    v8 = v8:isDead()
                end

                if v8 then
                    return nil
                end
            end))
            p6.maid:GiveTask(ClientSyncEvents.AbilityUsed:connect(function(p12) -- line: 184
                -- upvalues: p6 (copy), KnitClient2 (copy), Players (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy)
                if p12.ability ~= AbilityId.SLIME_DIRECT or p12.userCharacter ~= Players.LocalPlayer.Character then
                    return nil
                end

                task.spawn(function() -- line: 191
                    -- upvalues: p6 (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
                    local v9 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.SLIME_TAMER_FLUTE_USE)
                    local v10 = KnitClient2.Controllers.ViewmodelController:playAnimation(AnimationType.SLIME_TAMER_FLUTE_USE_FP)

                    p6.maid:GiveTask(function() -- line: 194
                        -- upvalues: v9 (copy), v10 (copy)
                        if v9 ~= nil then
                            v9:Stop()
                        end

                        if v9 ~= nil then
                            v9:Destroy()
                        end

                        if v10 ~= nil then
                            v10:Stop()
                        end

                        if v10 ~= nil then
                            v10:Destroy()
                        end
                    end)
                    p6:moveSlime()
                    p6:updateSlimeSelection()
                end)
            end))

            return function() -- line: 216
                -- upvalues: v6 (copy), src2 (copy)
                src2.unmount(v6)
            end
        end

        default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

        return function() -- line: 102
        end
    end)
    p6.maid:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 221
        -- upvalues: p6 (copy), KnitClient2 (copy), src2 (copy), Players (copy), Workspace (copy), EntityUtil (copy), GameWorldUtil (copy), SlimeTamerTarget (copy)
        if p6.validSlimeSelected and not p6.awaySlimeSelected then
            local CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera ~= nil then
                CurrentCamera = CurrentCamera.CFrame
            end

            if CurrentCamera and EntityUtil:getLocalPlayerEntity() then
                local Team = Players.LocalPlayer:GetAttribute("Team")

                if Team ~= 0 and Team == Team and Team then
                    if not KnitClient2.Controllers.TeamController:getTeamById((tostring(Team))) then
                        return nil
                    end

                    local Character = Players.LocalPlayer.Character

                    if Character ~= nil then
                        Character = Character.PrimaryPart

                        if Character ~= nil then
                            Character = Character.Position
                        end
                    end

                    if not Character then
                        return nil
                    end

                    local v11 = GameWorldUtil.getEntitiesWithinRadius(Character, 75)
                    local t4 = {}
                    local n1 = 0

                    for v12, v13 in v11 do
                        local _ = v12 - 1
                        local PlayerFromCharacter = Players:GetPlayerFromCharacter(v13:getInstance())
                        local v14 = PlayerFromCharacter

                        if PlayerFromCharacter then
                            v14 = not PlayerFromCharacter:HasTag("PlayerHidden")

                            if v14 then
                                v14 = PlayerFromCharacter ~= Players.LocalPlayer and PlayerFromCharacter:GetAttribute("Team") == Team
                            end
                        end

                        if v14 == true then
                            n1 += 1
                            t4[n1] = v13
                        end
                    end

                    local Unit = Ray.new(CurrentCamera.Position, CurrentCamera.LookVector).Unit

                    local function v15(p14, p15) -- line: 278
                        -- upvalues: Unit (copy)
                        local Position = p14:getInstance():GetPivot().Position
                        local v16 = Unit:ClosestPoint(Position)
                        local Magnitude = (Position - v16).Magnitude
                        local Magnitude2 = (Unit.Origin - v16).Magnitude
                        local Position2 = p15:getInstance():GetPivot().Position
                        local v17 = Unit:ClosestPoint(Position2)
                        local Magnitude3 = (Position2 - v17).Magnitude
                        local Magnitude4 = (Unit.Origin - v17).Magnitude

                        return Magnitude + Magnitude2 / 3 < Magnitude3 + Magnitude4 / 3
                    end

                    table.sort(t4, v15)

                    local v18

                    for _, v19 in t4 do
                        local Position = v19:getInstance():GetPivot().Position

                        if not ((Position - CurrentCamera.Position):Dot(CurrentCamera.LookVector) < 0) then
                            local Character = Players.LocalPlayer.Character

                            if Character ~= nil then
                                Character = Character.PrimaryPart

                                if Character ~= nil then
                                    Character = Character.Position
                                end
                            end

                            if Character and not ((Position - Unit:ClosestPoint(Position)).Magnitude > 75) then
                                v18 = v19:getInstance()
                                break
                            end
                        end

                        v18 = nil
                    end

                    if p6.targetEntity ~= v18 then
                        p6:removeTarget()

                        if v18 then
                            p6.targetIcon = src2.mount(src2.createElement(SlimeTamerTarget), v18.PrimaryPart)
                        end
                    end

                    p6.targetEntity = v18

                    return
                end
            else
                p6:removeTarget()
            end

            return nil
        end

        p6:removeTarget()

        return nil
    end))
end

function self.onDisable(p16) -- line: 334
    p16.maid:DoCleaning()
    p16:removeTarget()
end

function self.cycleSlimes(p17) -- line: 338
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), v1 (copy), Players (copy), SlimeMeta (copy), SlimeType (copy)
    local selectedSlimeType = p17.selectedSlimeType

    if selectedSlimeType == nil then
        selectedSlimeType = 0
    end

    p17.selectedSlimeType = (selectedSlimeType + 1) % #v1.values(SlimeType)
    task.spawn(function() -- line: 345
        -- upvalues: p17 (copy), selectedSlimeType (ref), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), SlimeMeta (copy)
        local v20 = KnitClient.Controllers.SlimeTamerController:getTamedSlimeTypes(Players.LocalPlayer.UserId)
        local selectedSlimeType2 = p17.selectedSlimeType

        if table.find(v20, selectedSlimeType2) ~= nil then
            AudioManager:playAudio(SlimeMeta[selectedSlimeType].alertSound, {
                position = nil,
                volumeMultiplier = 0.75,
                category = AudioCategory.EFFECTS
            })
        end
    end)
end

function self.updateSlimeSelection(p18) -- line: 357
    -- upvalues: KnitClient (copy), Players (copy)
    local v21 = KnitClient.Controllers.SlimeTamerController:getTamedSlimeTypes(Players.LocalPlayer.UserId)
    local selectedSlimeType = p18.selectedSlimeType

    if table.find(v21, selectedSlimeType) == nil then
        p18.validSlimeSelected = false
        p18.awaySlimeSelected = false

        return nil
    end

    p18.validSlimeSelected = true

    local v22 = KnitClient.Controllers.SlimeTamerController:getTamedSlimeData(Players.LocalPlayer.UserId)
    local t5 = {}
    local n2 = 0

    for v23, v24 in v22 do
        local _ = v23 - 1

        if v24:GetAttribute("SlimeType") == p18.selectedSlimeType == true then
            n2 += 1
            t5[n2] = v24
        end
    end

    local v25 = t5[1]

    if v25.Following.Value == v25.Tamer.Value then
        p18.awaySlimeSelected = false
    else
        p18.awaySlimeSelected = true
    end
end

function self.moveSlime(p19) -- line: 388
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), SlimeMeta (copy), SlimeState (copy), default2 (copy), GameSound (copy)
    if not Players.LocalPlayer.Character then
        return nil
    end

    local targetEntity, selectedSlimeType = p19.targetEntity, p19.selectedSlimeType
    local v26 = KnitClient.Controllers.SlimeTamerController:getTamedSlimeData(Players.LocalPlayer.UserId)
    local t6 = {}
    local n3 = 0

    for v27, v28 in v26 do
        local _ = v27 - 1

        if v28:GetAttribute("SlimeType") == selectedSlimeType == true then
            n3 += 1
            t6[n3] = v28
        end
    end

    if not t6 or #t6 == 0 then
        warn("Tamer does not own any slimes of this type " .. tostring(selectedSlimeType))

        return nil
    end

    local v29 = t6[1]

    if v29:GetAttribute("SlimeState") == SlimeState.CHANGING_PLAYER then
        warn("Slime is already changing players")

        return nil
    end

    if v29.Following.Value ~= v29.Tamer.Value then
        AudioManager:playAudio(GameSound.SLIME_RECALL, {
            position = nil
        })
        default2.Client:Get("RequestMoveSlime"):CallServer({
            slimeId = v29:GetAttribute("Id"),
            targetPlayerUserId = Players.LocalPlayer.UserId
        })

        return
    end

    local PlayerFromCharacter = Players:GetPlayerFromCharacter(targetEntity)

    if not PlayerFromCharacter then
        return nil
    end

    local UserId = PlayerFromCharacter.UserId
    local v30

    for v31, v32 in (KnitClient.Controllers.SlimeTamerController:getFollowingSlimeData(UserId)) do
        local _ = v31 - 1

        if v32:GetAttribute("SlimeType") == selectedSlimeType == true then
            v30 = v32
            break
        end

        v30 = nil
    end

    if v30 then
        warn("Player " .. tostring(PlayerFromCharacter) .. " already has a slime of this type following them")

        return nil
    end

    AudioManager:playAudio(SlimeMeta[selectedSlimeType].directSound, {
        position = nil,
        volumeMultiplier = 0.75,
        category = AudioCategory.EFFECTS
    })
    default2.Client:Get("RequestMoveSlime"):CallServer({
        slimeId = v29:GetAttribute("Id"),
        targetPlayerUserId = UserId
    })
end

function self.removeTarget(p20) -- line: 463
    -- upvalues: src2 (copy)
    p20.targetEntity = nil

    if p20.targetIcon then
        src2.unmount(p20.targetIcon)
    end
end

KnitClient.CreateController(self.new())

return nil
