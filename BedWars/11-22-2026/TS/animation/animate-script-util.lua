-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.IdleAnimation = "idle"
t1.idle = "IdleAnimation"
self.RunAnimation = "run"
t1.run = "RunAnimation"
self.WalkAnimation = "walk"
t1.walk = "WalkAnimation"
self.JumpAnimation = "jump"
t1.jump = "JumpAnimation"
self.FallAnimation = "fall"
t1.fall = "FallAnimation"
self.ClimbAnimation = "climb"
t1.climb = "ClimbAnimation"
self.SwimAnimation = "swim"
t1.swim = "SwimAnimation"
self.SwimIdleAnimation = "swimidle"
t1.swimidle = "SwimIdleAnimation"
self.SitAnimation = "sit"
t1.sit = "SitAnimation"
self.WaveAnimation = "wave"
t1.wave = "WaveAnimation"
self.PointAnimation = "point"
t1.point = "PointAnimation"
self.DanceAnimation = "dance"
t1.dance = "DanceAnimation"
self.Dance2Animation = "dance2"
t1.dance2 = "Dance2Animation"
self.Dance3Animation = "dance3"
t1.dance3 = "Dance3Animation"
self.LaughAnimation = "laugh"
t1.laugh = "LaughAnimation"
self.CheerAnimation = "cheer"
t1.cheer = "CheerAnimation"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.ADDIDAS_SPORTS_FALL = 18538164337
t4[18538164337] = "ADDIDAS_SPORTS_FALL"
self2.ADDIDAS_SPOTRS_FALL_2 = 18537367238
t4[18537367238] = "ADDIDAS_SPOTRS_FALL_2"
self2.POPULAR_JUMP = 104325245285198
t4[104325245285198] = "POPULAR_JUMP"
self2.CATWALK_JUMP = 116936326516985
t4[116936326516985] = "CATWALK_JUMP"
self2.CATWALK_FALL = 92294537340807
t4[92294537340807] = "CATWALK_FALL"
self2.ADDIDAS_COMMUNITY_FALL = 98600215928904
t4[98600215928904] = "ADDIDAS_COMMUNITY_FALL"
self2.ADDIDAS_AURA_JUMP = 109996626521204
t4[109996626521204] = "ADDIDAS_AURA_JUMP"
self2.ADDIDAS_AURA_CLIMB = 97824616490448
t4[97824616490448] = "ADDIDAS_AURA_CLIMB"
self2.ADDIDAS_AURA_FALL = 95603166884636
t4[95603166884636] = "ADDIDAS_AURA_FALL"
self2.ADDIDAS_SPORTS_CLIMB = 18537363391
t4[18537363391] = "ADDIDAS_SPORTS_CLIMB"

local t7 = {
    [self.IdleAnimation] = {},
    [self.RunAnimation] = {},
    [self.WalkAnimation] = {},
    [self.JumpAnimation] = {
        self2.POPULAR_JUMP,
        self2.CATWALK_JUMP,
        self2.ADDIDAS_AURA_JUMP
    },
    [self.FallAnimation] = {
        self2.ADDIDAS_SPORTS_FALL,
        self2.ADDIDAS_SPOTRS_FALL_2,
        self2.CATWALK_FALL,
        self2.ADDIDAS_COMMUNITY_FALL,
        self2.ADDIDAS_AURA_FALL
    },
    [self.ClimbAnimation] = {
        self2.ADDIDAS_AURA_CLIMB,
        self2.ADDIDAS_SPORTS_CLIMB
    },
    [self.SwimAnimation] = {},
    [self.SwimIdleAnimation] = {},
    [self.SitAnimation] = {},
    [self.WaveAnimation] = {},
    [self.PointAnimation] = {},
    [self.DanceAnimation] = {},
    [self.Dance2Animation] = {},
    [self.Dance3Animation] = {},
    [self.LaughAnimation] = {},
    [self.CheerAnimation] = {}
}
local t8 = {
    [self.IdleAnimation] = { 507766666, 507766951, 507766388 },
    [self.RunAnimation] = { 507767714, 913376220 },
    [self.WalkAnimation] = { 507777826, 913402848 },
    [self.JumpAnimation] = { 507765000 },
    [self.FallAnimation] = { 507767968, 10921262864 },
    [self.ClimbAnimation] = { 507765644 },
    [self.SwimAnimation] = { 507784897, 913384386 },
    [self.SwimIdleAnimation] = { 507785072 },
    [self.SitAnimation] = { 2506281703, 507768133 },
    [self.WaveAnimation] = { 507770239 },
    [self.PointAnimation] = { 507770453 },
    [self.DanceAnimation] = { 507771019, 507771955, 507772104 },
    [self.Dance2Animation] = { 507776043, 507776720, 507776879 },
    [self.Dance3Animation] = { 507777268, 507777451, 507777623 },
    [self.LaughAnimation] = { 507770818 },
    [self.CheerAnimation] = { 507770677 }
}
local v4
local t9 = {}

t9.validateAnimations = function(p1) -- line: 122
    -- upvalues: v1 (copy), t7 (copy), t8 (copy), v4 (ref)
    v4(p1):andThen(function(p2) -- line: 124
        -- upvalues: v1 (copy), t7 (copy), t8 (copy)
        local v5 = v1.entries(t7)

        local function v6(p3) -- line: 127
            -- upvalues: p2 (copy), t8 (copy)
            local v7 = p3[1]
            local v8 = p3[2]
            local v9 = p2:WaitForChild(v7, 3)

            if not v9 then
                return nil
            end

            local Children = v9:GetChildren()

            local function v10(p4) -- line: 136
                return p4:IsA("Animation")
            end

            local t10 = {}
            local n1 = 0

            for v11, v12 in Children do
                local _ = v11 - 1

                if v12:IsA("Animation") == true then
                    n1 += 1
                    t10[n1] = v12
                end
            end

            if #t10 == 0 then
                return nil
            end

            local function v13(p5) -- line: 154
                -- upvalues: v7 (copy), v8 (copy), t8 (copy)
                local v15 = tonumber(string.split(p5.AnimationId, "http://www.roblox.com/asset/?id=")[2])

                if v15 == nil then
                    v15 = tonumber(string.split(p5.AnimationId, "rbxassetid://")[2])
                end

                if v15 == nil then
                    return nil
                end

                if table.find(v8, v15) ~= nil then
                    p5.AnimationId = "http://www.roblox.com/asset/?id=" .. tostring(t8[v7][1])
                end
            end

            for v18, v19 in t10 do
                v13(v19, v18 - 1, t10)
            end
        end

        for v20, v21 in v5 do
            v6(v21, v20 - 1, v5)
        end
    end):catch(function() -- line: 178
    end)
end

local v22

t9.setAnimation = function(p6, p7, p8) -- line: 182
    -- upvalues: Maid (copy), v22 (ref)
    local v23 = Maid.new()
    local v24 = v22(p6, p7)

    if v24 then
        local AnimationId = v24.AnimationId

        v23:GiveTask(function() -- line: 189
            -- upvalues: v24 (copy), AnimationId (copy)
            v24.AnimationId = AnimationId
        end)

        if type(p8) == "string" then
            v24.AnimationId = p8
        else
            v24.AnimationId = "http://www.roblox.com/asset/?id=" .. tostring(p8)
        end
    end

    return v23
end

v22 = function(p9, p10) -- line: 201
    local Animate = p9:FindFirstChild("Animate")

    if Animate ~= nil then
        Animate = Animate:FindFirstChild(p10)

        if Animate ~= nil then
            Animate = Animate:FindFirstChildWhichIsA("Animation")
        end
    end

    return Animate
end

t9.getAnimation = v22

t9.getAllAnimations = function(p11) -- line: 212
    -- upvalues: v4 (ref)
    local v25 = v4(p11):expect()

    if not v25 then
        return nil
    end

    local t11 = {}

    for v26, descendant in (v25:GetDescendants()) do
        local _ = v26 - 1

        if descendant:IsA("Animation") then
            table.insert(t11, descendant)
        end
    end

    return t11
end

v4 = function(p12) -- line: 231
    -- upvalues: RuntimeLib (copy)
    return RuntimeLib.Promise.new(function(p13, p14) -- line: 232
        -- upvalues: p12 (copy)
        local v27 = p12:WaitForChild("Animate", 1)

        if v27 then
            return p13(v27)
        end

        p14()
    end)
end

t9.getAnimateScript = v4

return {
    bannedHumanoidAnimations = t7,
    defaultHumanoidAnimations = t8,
    AnimateScriptUtil = t9
}
