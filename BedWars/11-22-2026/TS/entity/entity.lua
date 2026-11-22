-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitServer = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitServer
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService, Workspace = services.CollectionService, services.Players, services.RunService, services.Workspace
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "Entity"
    end
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 28
    -- upvalues: KnitServer (copy), RunService (copy)
    p1.instance = p2
    p1.shieldThreads = {}

    if not RunService:IsServer() then
        return
    end

    local CompletedSetup = p1.instance:GetAttribute("CompletedSetup")

    if CompletedSetup == 0 then
        p1:onServerSetup()
        task.defer(function() -- line: 36
            -- upvalues: p1 (copy), KnitServer (copy)
            KnitServer.Services.EntitySpawnService:fireEntitySpawnEvent(p1)
        end)
        p1.instance:SetAttribute("CompletedSetup", true)
    elseif CompletedSetup == CompletedSetup then
        if CompletedSetup == "" or not CompletedSetup then
            p1:onServerSetup()
            task.defer(function() -- line: 36
                -- upvalues: p1 (copy), KnitServer (copy)
                KnitServer.Services.EntitySpawnService:fireEntitySpawnEvent(p1)
            end)
            p1.instance:SetAttribute("CompletedSetup", true)
        end
    else
        p1:onServerSetup()
        task.defer(function() -- line: 36
            -- upvalues: p1 (copy), KnitServer (copy)
            KnitServer.Services.EntitySpawnService:fireEntitySpawnEvent(p1)
        end)
        p1.instance:SetAttribute("CompletedSetup", true)
    end

    local Health = p1.instance:FindFirstChild("Health")

    if Health then
        Health:Destroy()
    end
end

function self.onServerSetup(p3) -- line: 47
    -- upvalues: default (copy), make (copy), CollectionService (copy), Workspace (copy)
    p3.instance:SetAttribute("MaxHealth", 100)
    p3.instance:SetAttribute("BaseMaxHealth", 100)
    p3.instance:SetAttribute("Health", 100)
    p3.instance:SetAttribute("LastDamageTakenTime", 0)
    p3.instance:SetAttribute("SpawnTime", Workspace:GetServerTimeNow())
    p3.instance:SetAttribute("CanHealthRegen", true)
    CollectionService:AddTag(p3.instance, "DontBlockSwordRaycast")
    p3.instance:SetAttribute("lastHitTime", 0)
    task.spawn(function() -- line: 59
        -- upvalues: p3 (copy)
        if p3.instance:GetAttribute("NoNametag") == true then
            return nil
        end
    end)
    task.spawn(function() -- line: 65
        -- upvalues: p3 (copy), default (copy), make (copy), Workspace (copy)
        local v5 = p3.instance:WaitForChild("Humanoid", 10)

        if v5 then
            if not v5:FindFirstChildOfClass("Animator") then
                make("Animator", {
                    Name = "Animator",
                    Parent = v5
                })
            end
        elseif p3.instance:IsDescendantOf(Workspace) then
            default.Warn("[Entity] Timed out waiting for " .. p3.instance.Name .. ".Humanoid")
        end
    end)
    CollectionService:AddTag(p3.instance, "entity")
end

function self.enableHealthRegen(p4) -- line: 80
    p4.instance:SetAttribute("CanHealthRegen", true)
end

function self.disableHealthRegen(p5) -- line: 83
    p5.instance:SetAttribute("CanHealthRegen", false)
end

function self.canHealthRegen(p6) -- line: 86
    local CanHealthRegen = p6.instance:GetAttribute("CanHealthRegen")

    if CanHealthRegen == nil then
        CanHealthRegen = true
    end

    return CanHealthRegen
end

function self.getSpawnTime(p7) -- line: 93
    return p7.instance:GetAttribute("SpawnTime")
end

function self.getShield(p8, p9) -- line: 96
    local Attribute = p8.instance:GetAttribute("Shield_" .. p9)

    if Attribute == nil then
        Attribute = 0
    end

    return Attribute
end

function self.getAllShield(p10) -- line: 103
    local TotalShield = p10:getInstance():GetAttribute("TotalShield")

    if TotalShield == nil then
        TotalShield = 0
    end

    return (math.max(TotalShield, 0))
end

function self.setShield(p11, p12, p13, p14, p15) -- line: 111
    -- upvalues: KnitServer (copy), RunService (copy)
    if p11:isDead() then
        return nil
    end

    local v6 = math.max(0, p13)

    if RunService:IsServer() then
        local v7 = KnitServer.Services.DamageService:getServerShieldAmount(p11, v6, p12, p14)

        if v7 == nil then
            return nil
        end

        local v8 = p11:getShield(p12)

        v6 = math.max(0, v8 + v7)

        local TotalShield = p11.instance:GetAttribute("TotalShield")

        if TotalShield == nil then
            TotalShield = 0
        end

        local v10 = TotalShield + (v6 - v8)

        p11.instance:SetAttribute("TotalShield", v10)
    end

    p11.instance:SetAttribute("Shield_" .. p12, v6)

    local v11 = true

    if p15 == 0 then
    elseif p15 == p15 and p15 then
        local v12 = p11.shieldThreads[p12]

        if v12 then
            task.cancel(v12)
        end

        v11 = false
    end

    if v11 then
        return
    end

    local v13 = task.delay(p15, function() -- line: 141
        -- upvalues: p11 (copy), p12 (copy)
        p11.shieldThreads[p12] = nil

        local v14 = p11:getShield(p12)
        local TotalShield = p11.instance:GetAttribute("TotalShield")

        if TotalShield == nil then
            TotalShield = 0
        end

        p11.instance:SetAttribute("TotalShield", TotalShield - v14)
        p11.instance:SetAttribute("Shield_" .. p12, 0)
    end)

    p11.shieldThreads[p12] = v13
end

function self.onShieldChanged(p16, p17) -- line: 161
    return p16.instance:GetAttributeChangedSignal("Shield_" .. p17)
end

function self.getShields(p18) -- line: 164
    -- upvalues: v1 (copy), v2 (copy)
    local v15 = v1.keys(p18.instance:GetAttributes())

    local function v16(p19) -- line: 166
        -- upvalues: v2 (copy)
        return if v2.includes(p19, "Shield_") then p19 else nil
    end

    local t4 = {}
    local n1 = 0

    for v17, v18 in v15 do
        local _ = v17 - 1
        local v19 = if v2.includes(v18, "Shield_") then v18 else nil

        if v19 ~= nil then
            n1 += 1
            t4[n1] = v19
        end
    end

    return t4
end

function self.waitForSetupCompleted(p20) -- line: 186
    if p20.instance:GetAttribute("CompletedSetup") == true then
        return nil
    end

    p20.instance:GetAttributeChangedSignal("CompletedSetup"):Wait()
end

function self.shouldShowNametag(p21) -- line: 192
    local NoNametag = p21.instance:GetAttribute("NoNametag")

    if NoNametag == nil then
        NoNametag = false
    end

    return not NoNametag
end

function self.hideLobbyDisplayName(p22) -- line: 200
    -- upvalues: PlaceUtil (copy)
    if PlaceUtil.isGameServer() then
        return nil
    end

    local v20 = p22.instance:WaitForChild("Head", 3)

    if v20 ~= nil then
        v20 = v20:WaitForChild("Nametag", 3)
    end

    local v21 = if v20 == nil then v20 else v20:WaitForChild("DisplayNameContainer", 3)

    if v21 then
        v21.Visible = false
    end

    local v22 = if v21 == nil then v21 else v21:WaitForChild("DisplayName", 3)

    if v22 then
        v22.Visible = false
    end

    if v20 ~= nil then
        v20 = v20:FindFirstChild("TeamIndicator")
    end

    if v20 then
        v20.Visible = false
    end

    if v21 ~= nil then
        v21 = v21:FindFirstChildWhichIsA("UIStroke")
    end

    if v21 then
        v21.Enabled = false
    end
end

function self.showLobbyDisplayName(p23) -- line: 243
    -- upvalues: PlaceUtil (copy)
    if PlaceUtil.isGameServer() then
        return nil
    end

    local v23 = p23.instance:WaitForChild("Head", 3)

    if v23 ~= nil then
        v23 = v23:WaitForChild("Nametag", 3)
    end

    local v24 = if v23 == nil then v23 else v23:WaitForChild("DisplayNameContainer", 3)

    if v24 then
        v24.Visible = true
    end

    local v25 = if v24 == nil then v24 else v24:WaitForChild("DisplayName", 3)

    if v25 then
        v25.Visible = true
    end

    if v23 ~= nil then
        v23 = v23:FindFirstChild("TeamIndicator")
    end

    if v23 then
        v23.Visible = true
    end

    if v24 ~= nil then
        v24 = v24:FindFirstChildWhichIsA("UIStroke")
    end

    if v24 then
        v24.Enabled = false
    end
end

function self.setNametag(p24, p25, p26) -- line: 286
    local v26 = p24.instance:WaitForChild("Head", 5)

    if v26 ~= nil then
        v26 = v26:WaitForChild("Nametag", 5)
    end

    if v26 ~= nil then
        v26 = v26:WaitForChild("DisplayNameContainer", 5)
    end

    if v26 ~= nil then
        v26 = v26:WaitForChild("DisplayName", 5)
    end

    if not v26 then
        return nil
    end

    v26.Text = p25
    v26.TextColor3 = p26 or Color3.fromRGB(255, 255, 255)
end

function self.setNametagBorderColor(p27, p28) -- line: 309
    -- upvalues: PlaceUtil (copy)
    if PlaceUtil.isGameServer() then
        return nil
    end

    local v27 = p27.instance:WaitForChild("Head", 5)

    if v27 ~= nil then
        v27 = v27:WaitForChild("Nametag", 5)
    end

    if v27 ~= nil then
        v27 = v27:WaitForChild("DisplayNameContainer", 5)
    end

    if v27 ~= nil then
        v27 = v27:WaitForChild("Stroke", 5)
    end

    if not v27 then
        return nil
    end

    v27.Color = p28
    v27.Transparency = 0
end

function self.disableLobbyNametagAlwaysOnTop(p29) -- line: 335
    -- upvalues: PlaceUtil (copy)
    if PlaceUtil.isGameServer() then
        return nil
    end

    local v28 = p29.instance:WaitForChild("Head", 5)

    if v28 ~= nil then
        v28 = v28:WaitForChild("Nametag", 5)
    end

    if not v28 then
        return nil
    end

    v28.AlwaysOnTop = false
end

function self.hideNametag(p30) -- line: 350
    -- upvalues: PlaceUtil (copy)
    if PlaceUtil.isLobbyServer() then
        local v29 = p30.instance:WaitForChild("Head", 3)

        if v29 ~= nil then
            v29 = v29:WaitForChild("Nametag", 3)
        end

        if v29 then
            v29.Enabled = false
        end
    end

    p30.instance:SetAttribute("NoNametag", true)
end

function self.showNametag(p31) -- line: 364
    -- upvalues: PlaceUtil (copy)
    if PlaceUtil.isLobbyServer() then
        local v30 = p31.instance:WaitForChild("Head", 3)

        if v30 ~= nil then
            v30 = v30:WaitForChild("Nametag", 3)
        end

        if v30 then
            v30.Enabled = true
        end
    end

    p31.instance:SetAttribute("NoNametag", false)
end

function self.centerLobbyNameTag(p32) -- line: 378
    -- upvalues: make (copy), PlaceUtil (copy)
    if PlaceUtil.isGameServer() then
        return nil
    end

    local v31 = p32.instance:WaitForChild("Head", 3)

    if v31 ~= nil then
        v31 = v31:WaitForChild("Nametag", 3)
    end

    if not v31 then
        return nil
    end

    make("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 10)
    }).Parent = v31
end

function self.isHumanEntity(p33) -- line: 400
    -- upvalues: CollectionService (copy)
    local v32 = p33:isPlayer()

    if not v32 then
        v32 = p33.instance:GetAttribute("DummyPlayerEntity") == true or CollectionService:HasTag(p33.instance, "trainingRoomDummy")
    end

    return v32
end

function self.getHealth(p34) -- line: 403
    local Health = p34.instance:GetAttribute("Health")

    if Health ~= nil then
        return Health
    end

    local v33 = p34:getHumanoid()

    if v33 ~= nil then
        v33 = v33.Health
    end

    if v33 == nil then
        v33 = 0
    end

    return v33
end

function self.getHealthPercent(p35) -- line: 418
    return p35:getHealth() / p35:getMaxHealth()
end

function self.setHealth(p36, p37) -- line: 421
    p36.instance:SetAttribute("Health", p37)

    local v34 = p36:getHumanoid()

    if v34 then
        v34.Health = p37
    end
end

function self.getlastHitTime(p38) -- line: 428
    return p38.instance:GetAttribute("lastHitTime")
end

function self.setlastHitTime(p39, p40) -- line: 431
    p39.instance:SetAttribute("lastHitTime", p40)
end

function self.getBaseMaxHealth(p41) -- line: 434
    return p41.instance:GetAttribute("BaseMaxHealth")
end

function self.setBaseMaxHealth(p42, p43) -- line: 437
    p42.instance:SetAttribute("BaseMaxHealth", p43)

    local v35 = p42:getHumanoid()

    if v35 then
        v35.MaxHealth = p43
    end
end

function self.getMaxHealth(p44) -- line: 444
    return p44.instance:GetAttribute("MaxHealth")
end

function self.setMaxHealth(p45, p46) -- line: 447
    p45.instance:SetAttribute("MaxHealth", p46)

    local v36 = p45:getHumanoid()

    if v36 then
        v36.MaxHealth = p46
    end
end

function self.getLastDamageTakenTime(p47) -- line: 454
    return p47.instance:GetAttribute("LastDamageTakenTime")
end

function self.getLastDamageTakenTimeTrue(p48) -- line: 457
    local LastDamageTakenTimeTrue = p48.instance:GetAttribute("LastDamageTakenTimeTrue")

    if LastDamageTakenTimeTrue == nil then
        LastDamageTakenTimeTrue = 0
    end

    return LastDamageTakenTimeTrue
end

function self.setLastDamageTakenTime(p49, p50) -- line: 464
    p49.instance:SetAttribute("LastDamageTakenTime", p50)
end

function self.setLastSwordHitTime(p51, p52) -- line: 467
    p51.instance:SetAttribute("LastSwordHitTime", p52)
end

function self.getLastSwordHitTime(p53) -- line: 470
    local LastSwordHitTime = p53.instance:GetAttribute("LastSwordHitTime")

    if LastSwordHitTime == nil then
        LastSwordHitTime = 0
    end

    return LastSwordHitTime
end

function self.kill(p54) -- line: 477
    local v37 = p54:getHumanoid()

    if v37 then
        v37.Health = 0
    end
end

function self.getInstance(p55) -- line: 483
    return p55.instance
end

function self.isStreamedIn(p56) -- line: 486
    return p56.instance.Parent ~= nil
end

function self.getAnimator(p57) -- line: 492
    local v38 = p57.instance:WaitForChild("Humanoid", 5)

    if v38 ~= nil then
        v38 = v38:WaitForChild("Animator", 5)
    end

    return v38
end

function self.playAnimation(p58, p59, p60) -- line: 499
    -- upvalues: GameAnimationUtil (copy)
    local v39 = p58:getAnimator()

    if not v39 then
        return nil
    end

    local track = v39:LoadAnimation(GameAnimationUtil:getAnimation(p59))

    if (if p60 == nil then p60 else p60.looped) ~= nil then
        track.Looped = p60.looped
    end

    track:Play()
end

function self.getHumanoid(p61) -- line: 514
    return p61.instance:FindFirstChild("Humanoid")
end

function self.isAlive(p62) -- line: 517
    -- upvalues: Players (copy)
    local v40 = p62:getHumanoid()

    if (v40 == nil or v40.Parent == nil) and Players:GetPlayerFromCharacter(p62.instance) or v40 and v40.Health <= 0 or p62:getHealth() <= 0 then
        return false
    end

    return p62:getInstance():GetAttribute("Dead") ~= true
end

function self.isDead(p63) -- line: 533
    return not p63:isAlive()
end

function self.canAttack(p64, p65) -- line: 536
    return p65:getInstance() ~= p64.instance
end

function self.isLocalPlayer(p66) -- line: 542
    -- upvalues: Players (copy)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer ~= nil then
        LocalPlayer = LocalPlayer.Character
    end

    return LocalPlayer == p66.instance
end

function self.getPlayer(p67) -- line: 549
    -- upvalues: Players (copy)
    return Players:GetPlayerFromCharacter(p67.instance)
end

function self.isPlayer(p68) -- line: 552
    return p68:getPlayer() ~= nil
end

return {
    DEFAULT_ENTITY_MAX_HEALTH = 100,
    Entity = self
}
