-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local InQuint = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuint
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "YuziSkinController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.DASHER)
    p1.Name = "YuziSkinController"
    p1.spinMotorCache = {}
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(_, _) -- line: 35
end

function self.onKitLocalDeactivated(_) -- line: 37
end

function self.onKitReplicationActivated(p6, p7) -- line: 39
    -- upvalues: WatchCharacter (copy), KnitClient (copy), BedwarsKitSkin (copy), BedwarsKit (copy), isUsingKit (copy)
    p7:GiveTask(WatchCharacter(function(p8, p9, p10) -- line: 40
        -- upvalues: p6 (copy), KnitClient (copy), BedwarsKitSkin (copy), BedwarsKit (copy), isUsingKit (copy)
        local v3 = KnitClient.Controllers.KitController:getKitSkin(p9)

        if isUsingKit(p8, BedwarsKit.DASHER) then
            return nil
        end

        local function v4(p11) -- line: 45
            -- upvalues: p9 (copy), p10 (copy), p6 (copy), BedwarsKitSkin (copy)
            if p11 ~= BedwarsKitSkin.DASHER_CURSED then
                return false
            end

            p10:GiveTask(p6:applyVoodooSkinEffect(p9))

            return true
        end

        if not v4(v3) then
            p10:GiveTask(p9:GetAttributeChangedSignal("KitSkin"):Connect(function() -- line: 59
                -- upvalues: p9 (copy), v4 (copy), KnitClient (copy)
                v4((KnitClient.Controllers.KitController:getKitSkin(p9)))
            end))
        end
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 66
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 68
end

function self.onAbilityUsed(_, _, _) -- line: 70
end

function self.applyVoodooSkinEffect(p19, p20) -- line: 72
    -- upvalues: InQuint (copy), Maid (copy), RunService (copy), default (copy)
    local v6 = Maid.new()
    local v7 = p19:getSpinMotor(p20)

    if v7 then
        local n1 = 0

        v6:GiveTask(RunService.Heartbeat:Connect(function(p21) -- line: 86
            -- upvalues: v7 (copy), n1 (ref), InQuint (copy), default (copy)
            if n1 > 1 then
                default(0.2, InQuint, function(p22) -- line: 78
                    -- upvalues: v7 (copy)
                    v7.C0 = v7.C0 * CFrame.Angles(0, 0, (math.rad(p22)))
                end, 0, 3)
                n1 = 0
            end

            n1 += p21
        end))
    end

    return v6
end

function self.windUpMotor(p23, p24) -- line: 96
    -- upvalues: InQuint (copy), default (copy)
    local v9 = p23:getSpinMotor(p24)

    if not v9 then
        return nil
    end

    default(0.45, InQuint, function(p25) -- line: 101
        -- upvalues: v9 (copy)
        v9.C0 = v9.C0 * CFrame.Angles(0, 0, (math.rad(p25)))
    end, 0, 1440)
end

function self.getSpinMotor(p26, p27) -- line: 107
    if p26.spinMotorCache[p27] == nil then
        local connection

        connection = p27.AncestryChanged:Connect(function() -- line: 121
            -- upvalues: p26 (copy), p27 (copy), connection (ref)
            if p27.Parent then
                return
            end

            connection:Disconnect()
            p26.spinMotorCache[p27] = nil
        end)

        local v11 = p27:WaitForChild("3DClothing", 3)

        if v11 ~= nil then
            v11 = v11:WaitForChild("Spin", 3)
        end

        local v12 = p27:WaitForChild("3DClothing", 3)

        if v12 ~= nil then
            v12 = v12:WaitForChild("Welding", 3)

            if v12 ~= nil then
                v12 = v12:WaitForChild("Spin->UpperTorso", 3)
            end
        end

        local v13 = p27:WaitForChild("UpperTorso", 3)

        if v11 and v12 and v13 then
            p26.spinMotorCache[p27] = {
                motor = v12
            }

            return v12
        end

        p26.spinMotorCache[p27] = {
            motor = nil
        }

        return nil
    end

    local v14 = p26.spinMotorCache[p27]

    if v14 ~= nil then
        v14 = v14.motor
    end

    return v14
end

KnitClient.CreateController(self.new())

return nil
