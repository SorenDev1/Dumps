-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DeviceUtil, MobileButton, AudioManager = out.AudioCategory, out.DeviceUtil, out.MobileButton, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Debris, Players, ReplicatedStorage = services.ContextActionService, services.Debris, services.Players, services.ReplicatedStorage
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local PARTY_POPPER = ItemType.PARTY_POPPER
local PARTY_POPPER2 = AbilityId.PARTY_POPPER
local sword_swing_ability_icon = images.ui.abilities.sword_swing_ability_icon
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 43
        return "PartyPopperController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 49
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 53
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "PartyPopperController"
    p1.abilityMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 58
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
    p2:listenForAbility()
end

function self.onEnable(p3, _, _) -- line: 63
    p3:setupPopperControls()
end

function self.onDisable(p6) -- line: 66
    p6.abilityMaid:DoCleaning()
end

function self.listenForAbility(p7) -- line: 69
    -- upvalues: AudioCategory (copy), AudioManager (copy), Debris (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), GameSound (copy), PARTY_POPPER2 (copy)
    ClientSyncEvents.AbilityUsed:connect(function(p8) -- line: 70
        -- upvalues: p7 (copy), AudioCategory (copy), AudioManager (copy), Debris (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), PARTY_POPPER2 (copy)
        if p8:isCancelled() or p8.ability ~= PARTY_POPPER2 then
            return nil
        end

        if p8.ability == PARTY_POPPER2 and p8.userCharacter == Players.LocalPlayer.Character and not p7:isPopperInHand() then
            p8:setCancelled(true)

            return nil
        end

        AudioManager:playAudio(GameSound.CONFETTI_POPPER, {
            position = if p8.userCharacter == Players.LocalPlayer.Character then nil else p8.userCharacter:GetPivot().Position,
            category = AudioCategory.EFFECTS
        })

        local clone = ReplicatedStorage.Assets.Effects.NewYearsConfetti:Clone()

        clone.CFrame = p8.userCharacter:GetPivot() + p8.userCharacter:GetPivot().LookVector * 5.5
        clone.Parent = Workspace

        local v3 = clone:FindFirstChildWhichIsA("ParticleEmitter", true)

        if v3 then
            v3:Emit(40)
        end

        Debris:AddItem(clone, 1.25)
    end)
end

function self.setupPopperControls(p9) -- line: 101
    -- upvalues: Flamework (copy), default (copy), DeviceUtil (copy), MobileButton (copy), src (copy), ContextActionService (copy), Players (copy), BedwarsUI (copy), PARTY_POPPER2 (copy), sword_swing_ability_icon (copy)
    p9:setupDestroyableYield(function() -- line: 103
        -- upvalues: Flamework (copy), PARTY_POPPER2 (copy)
        return Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(PARTY_POPPER2, nil):expect()
    end)
    p9.abilityMaid:GiveTask(function() -- line: 106
        -- upvalues: ContextActionService (copy)
        return ContextActionService:UnbindAction("use-popper")
    end)

    local v5 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "use-popper",
        boundFunction = function(_, p11, _) -- boundFunction | line: 113
            -- upvalues: p9 (copy)
            if p11 == Enum.UserInputState.Begin then
                p9:tryUseAbility()
            end
        end
    })

    p9.abilityMaid:GiveTask(v5)

    if DeviceUtil.isMobileControls() then
        p9:setupYield(function() -- line: 123
            -- upvalues: p9 (copy), default (copy), MobileButton (copy), src (copy), Players (copy), BedwarsUI (copy), sword_swing_ability_icon (copy)
            local v6 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v6 then
                local v7 = src.mount(src.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, {
                    src.createElement(MobileButton, {
                        Image = sword_swing_ability_icon,
                        Position = BedwarsUI:getActionMobileButtonPosition(),
                        OnClick = function() -- OnClick | line: 135
                            -- upvalues: p9 (copy)
                            return p9:tryUseAbility()
                        end
                    })
                }), v6)

                return function() -- line: 140
                    -- upvalues: v7 (copy), src (copy)
                    src.unmount(v7)
                end
            end

            default.Warn("PartyPopperController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

            return function() -- line: 127
            end
        end)
    end
end

function self.tryUseAbility(_) -- line: 146
    -- upvalues: Flamework (copy), PARTY_POPPER2 (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):canUseAbility(PARTY_POPPER2) then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(PARTY_POPPER2)
    end
end

function self.isPopperInHand(p14) -- line: 151
    -- upvalues: Players (copy), InventoryUtil (copy)
    local v8 = InventoryUtil.getHandItem(Players.LocalPlayer)

    if v8 then
        return p14:isRelevantItem(v8)
    end

    return false
end

function self.isRelevantItem(_, p16) -- line: 158
    -- upvalues: PARTY_POPPER (copy)
    return p16.itemType == PARTY_POPPER
end

KnitClient.CreateController(self.new())

return nil
