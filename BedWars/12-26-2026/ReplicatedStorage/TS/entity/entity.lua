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
    -- upvalues: default (copy), make (copy), CollectionService (copy), Players (copy), Workspace (copy)
    p3.instance:SetAttribute("MaxHealth", 100)
    p3.instance:SetAttribute("BaseMaxHealth", 100)
    p3.instance:SetAttribute("Health", 100)
    p3.instance:SetAttribute("SpawnTime", Workspace:GetServerTimeNow())
    p3.instance:SetAttribute("CanHealthRegen", true)
    CollectionService:AddTag(p3.instance, "DontBlockSwordRaycast")
    p3.instance:SetAttribute("lastHitTime", 0)
    task.spawn(function() -- line: 58
        -- upvalues: p3 (copy)
        if p3.instance:GetAttribute("NoNametag") == true then
            return nil
        end
    end)
    task.spawn(function() -- line: 64
        -- upvalues: p3 (copy), default (copy), make (copy), Players (copy), Workspace (copy)
        local v5 = Players:GetPlayerFromCharacter(p3.instance) ~= nil
        local v6 = if v5 then p3.instance:WaitForChild("Humanoid", 10) else p3.instance:FindFirstChild("Humanoid")

        if v6 then
            if not v6:FindFirstChildOfClass("Animator") then
                make("Animator", {
                    Name = "Animator",
                    Parent = v6
                })
            end
        elseif v5 and p3.instance:IsDescendantOf(Workspace) then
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

    local v7 = math.max(0, p13)

    if RunService:IsServer() then
        local v8 = KnitServer.Services.DamageService:getServerShieldAmount(p11, v7, p12, p14)

        if v8 == nil then
            return nil
        end

        local v9 = p11:getShield(p12)

        v7 = math.max(0, v9 + v8)

        local TotalShield = p11.instance:GetAttribute("TotalShield")

        if TotalShield == nil then
            TotalShield = 0
        end

        local v11 = TotalShield + (v7 - v9)

        p11.instance:SetAttribute("TotalShield", v11)
    end

    p11.instance:SetAttribute("Shield_" .. p12, v7)

    local v12 = true

    if p15 == 0 then
    elseif p15 == p15 and p15 then
        local v13 = p11.shieldThreads[p12]

        if v13 then
            task.cancel(v13)
        end

        v12 = false
    end

    if v12 then
        return
    end

    local v14 = task.delay(p15, function() -- line: 141
        -- upvalues: p11 (copy), p12 (copy)
        p11.shieldThreads[p12] = nil

        local v15 = p11:getShield(p12)
        local TotalShield = p11.instance:GetAttribute("TotalShield")

        if TotalShield == nil then
            TotalShield = 0
        end

        p11.instance:SetAttribute("TotalShield", TotalShield - v15)
        p11.instance:SetAttribute("Shield_" .. p12, 0)
    end)

    p11.shieldThreads[p12] = v14
end

function self.onShieldChanged(p16, p17) -- line: 161
    return p16.instance:GetAttributeChangedSignal("Shield_" .. p17)
end

function self.getShields(p18) -- line: 164
    -- upvalues: v1 (copy), v2 (copy)
    local v16 = v1.keys(p18.instance:GetAttributes())

    local function v17(p19) -- line: 166
        -- upvalues: v2 (copy)
        return if v2.includes(p19, "Shield_") then p19 else nil
    end

    local t4 = {}
    local n1 = 0

    for v18, v19 in v16 do
        local _ = v18 - 1
        local v20 = if v2.includes(v19, "Shield_") then v19 else nil

        if v20 ~= nil then
            n1 += 1
            t4[n1] = v20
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

    local v21 = p22.instance:WaitForChild("Head", 3)

    if v21 ~= nil then
        v21 = v21:WaitForChild("Nametag", 3)
    end

    local v22 = if v21 == nil then v21 else v21:WaitForChild("DisplayNameContainer", 3)

    if v22 then
        v22.Visible = false
    end

    local v23 = if v22 == nil then v22 else v22:WaitForChild("DisplayName", 3)

    if v23 then
        v23.Visible = false
    end

    if v21 ~= nil then
        v21 = v21:FindFirstChild("TeamIndicator")
    end

    if v21 then
        v21.Visible = false
    end

    if v22 ~= nil then
        v22 = v22:FindFirstChildWhichIsA("UIStroke")
    end

    if v22 then
        v22.Enabled = false
    end
end

function self.showLobbyDisplayName(p23) -- line: 243
    -- upvalues: PlaceUtil (copy)
    if PlaceUtil.isGameServer() then
        return nil
    end

    local v24 = p23.instance:WaitForChild("Head", 3)

    if v24 ~= nil then
        v24 = v24:WaitForChild("Nametag", 3)
    end

    local v25 = if v24 == nil then v24 else v24:WaitForChild("DisplayNameContainer", 3)

    if v25 then
        v25.Visible = true
    end

    local v26 = if v25 == nil then v25 else v25:WaitForChild("DisplayName", 3)

    if v26 then
        v26.Visible = true
    end

    if v24 ~= nil then
        v24 = v24:FindFirstChild("TeamIndicator")
    end

    if v24 then
        v24.Visible = true
    end

    if v25 ~= nil then
        v25 = v25:FindFirstChildWhichIsA("UIStroke")
    end

    if v25 then
        v25.Enabled = false
    end
end

function self.setNametag(p24, p25, p26) -- line: 286
    local v27 = p24.instance:WaitForChild("Head", 5)

    if v27 ~= nil then
        v27 = v27:WaitForChild("Nametag", 5)
    end

    if v27 ~= nil then
        v27 = v27:WaitForChild("DisplayNameContainer", 5)
    end

    if v27 ~= nil then
        v27 = v27:WaitForChild("DisplayName", 5)
    end

    if not v27 then
        return nil
    end

    v27.Text = p25
    v27.TextColor3 = p26 or Color3.fromRGB(255, 255, 255)
end

function self.setNametagBorderColor(p27, p28) -- line: 309
    -- upvalues: PlaceUtil (copy)
    if PlaceUtil.isGameServer() then
        return nil
    end

    local v28 = p27.instance:WaitForChild("Head", 5)

    if v28 ~= nil then
        v28 = v28:WaitForChild("Nametag", 5)
    end

    if v28 ~= nil then
        v28 = v28:WaitForChild("DisplayNameContainer", 5)
    end

    if v28 ~= nil then
        v28 = v28:WaitForChild("Stroke", 5)
    end

    if not v28 then
        return nil
    end

    v28.Color = p28
    v28.Transparency = 0
end

function self.disableLobbyNametagAlwaysOnTop(p29) -- line: 335
    -- upvalues: PlaceUtil (copy)
    if PlaceUtil.isGameServer() then
        return nil
    end

    local v29 = p29.instance:WaitForChild("Head", 5)

    if v29 ~= nil then
        v29 = v29:WaitForChild("Nametag", 5)
    end

    if not v29 then
        return nil
    end

    v29.AlwaysOnTop = false
end

function self.hideNametag(p30) -- line: 350
    -- upvalues: PlaceUtil (copy)
    if PlaceUtil.isLobbyServer() then
        local v30 = p30.instance:WaitForChild("Head", 3)

        if v30 ~= nil then
            v30 = v30:WaitForChild("Nametag", 3)
        end

        if v30 then
            v30.Enabled = false
        end
    end

    p30.instance:SetAttribute("NoNametag", true)
end

function self.showNametag(p31) -- line: 364
    -- upvalues: PlaceUtil (copy)
    if PlaceUtil.isLobbyServer() then
        local v31 = p31.instance:WaitForChild("Head", 3)

        if v31 ~= nil then
            v31 = v31:WaitForChild("Nametag", 3)
        end

        if v31 then
            v31.Enabled = true
        end
    end

    p31.instance:SetAttribute("NoNametag", false)
end

function self.centerLobbyNameTag(p32) -- line: 378
    -- upvalues: make (copy), PlaceUtil (copy)
    if PlaceUtil.isGameServer() then
        return nil
    end

    local v32 = p32.instance:WaitForChild("Head", 3)

    if v32 ~= nil then
        v32 = v32:WaitForChild("Nametag", 3)
    end

    if not v32 then
        return nil
    end

    make("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 10)
    }).Parent = v32
end

function self.isHumanEntity(p33) -- line: 400
    -- upvalues: CollectionService (copy)
    local v33 = p33:isPlayer()

    if not v33 then
        v33 = p33.instance:GetAttribute("DummyPlayerEntity") == true or CollectionService:HasTag(p33.instance, "trainingRoomDummy")
    end

    return v33
end

function self.getHealth(p34) -- line: 403
    local Health = p34.instance:GetAttribute("Health")

    if Health ~= nil then
        return Health
    end

    local v34 = p34:getHumanoid()

    if v34 ~= nil then
        v34 = v34.Health
    end

    if v34 == nil then
        v34 = 0
    end

    return v34
end

function self.getHealthPercent(p35) -- line: 418
    return p35:getHealth() / p35:getMaxHealth()
end

function self.setHealth(p36, p37) -- line: 421
    p36.instance:SetAttribute("Health", p37)

    local v35 = p36:getHumanoid()

    if v35 then
        v35.Health = p37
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

    local v36 = p42:getHumanoid()

    if v36 then
        v36.MaxHealth = p43
    end
end

function self.getMaxHealth(p44) -- line: 444
    return p44.instance:GetAttribute("MaxHealth")
end

function self.setMaxHealth(p45, p46) -- line: 447
    p45.instance:SetAttribute("MaxHealth", p46)

    local v37 = p45:getHumanoid()

    if v37 then
        v37.MaxHealth = p46
    end
end

function self.getLastDamageTakenTime(p47) -- line: 454
    -- upvalues: self (copy)
    local v38 = self.lastDamageTakenTimes[p47.instance]

    if v38 == nil then
        v38 = 0
    end

    return v38
end

function self.getLastDamageTakenTimeTrue(p48) -- line: 463
    -- upvalues: self (copy)
    local v39 = self.lastDamageTakenTimesTrue[p48.instance]

    if v39 == nil then
        v39 = 0
    end

    return v39
end

function self.setLastDamageTakenTime(p49, p50) -- line: 472
    -- upvalues: self (copy)
    self.lastDamageTakenTimes[p49.instance] = p50
end

function self.setLastDamageTakenTimeTrue(p51, p52) -- line: 478
    -- upvalues: self (copy)
    self.lastDamageTakenTimesTrue[p51.instance] = p52
end

function self.setLastSwordHitTime(p53, p54) -- line: 484
    p53.instance:SetAttribute("LastSwordHitTime", p54)
end

function self.getLastSwordHitTime(p55) -- line: 487
    local LastSwordHitTime = p55.instance:GetAttribute("LastSwordHitTime")

    if LastSwordHitTime == nil then
        LastSwordHitTime = 0
    end

    return LastSwordHitTime
end

function self.kill(p56) -- line: 494
    local v40 = p56:getHumanoid()

    if v40 then
        v40.Health = 0
    end
end

function self.getInstance(p57) -- line: 500
    return p57.instance
end

function self.isStreamedIn(p58) -- line: 503
    return p58.instance.Parent ~= nil
end

function self.getAnimator(p59) -- line: 509
    local v41 = p59.instance:WaitForChild("Humanoid", 5)

    if v41 ~= nil then
        v41 = v41:WaitForChild("Animator", 5)
    end

    return v41
end

function self.playAnimation(p60, p61, p62) -- line: 516
    -- upvalues: GameAnimationUtil (copy)
    local v42 = p60:getAnimator()

    if not v42 then
        return nil
    end

    local track = v42:LoadAnimation(GameAnimationUtil:getAnimation(p61))

    if (if p62 == nil then p62 else p62.looped) ~= nil then
        track.Looped = p62.looped
    end

    track:Play()
end

function self.getHumanoid(p63) -- line: 531
    return p63.instance:FindFirstChild("Humanoid")
end

function self.isAlive(p64) -- line: 534
    -- upvalues: Players (copy)
    local v43 = p64:getHumanoid()

    if (v43 == nil or v43.Parent == nil) and Players:GetPlayerFromCharacter(p64.instance) or v43 and v43.Health <= 0 or p64:getHealth() <= 0 then
        return false
    end

    return p64:getInstance():GetAttribute("Dead") ~= true
end

function self.isDead(p65) -- line: 550
    return not p65:isAlive()
end

function self.canAttack(p66, p67) -- line: 553
    return p67:getInstance() ~= p66.instance
end

function self.isLocalPlayer(p68) -- line: 559
    -- upvalues: Players (copy)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer ~= nil then
        LocalPlayer = LocalPlayer.Character
    end

    return LocalPlayer == p68.instance
end

function self.getPlayer(p69) -- line: 566
    -- upvalues: Players (copy)
    return Players:GetPlayerFromCharacter(p69.instance)
end

function self.isPlayer(p70) -- line: 569
    return p70:getPlayer() ~= nil
end

self.lastDamageTakenTimes = setmetatable({}, {
    __mode = "k"
})
self.lastDamageTakenTimesTrue = setmetatable({}, {
    __mode = "k"
})

return {
    DEFAULT_ENTITY_MAX_HEALTH = 100,
    Entity = self
}
