-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, WatchCharacter, WatchCollectionTag = out.RandomUtil, out.WatchCharacter, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local AnniversaryHat2025 = ReplicatedStorage.Assets.Misc.AnniversaryHat2025
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "AnniversaryHatController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "AnniversaryHatController"
    p1.disabled = true
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: RandomUtil (copy), WatchCharacter (copy), WatchCollectionTag (copy), KnitController (copy), PlaceUtil (copy), WeldUtil (copy), AnniversaryHat2025 (copy)
    if p2.disabled then
        return nil
    end

    KnitController.KnitStart(p2)

    if PlaceUtil.isLobbyServer() then
        WatchCharacter(function(_, p4) -- line: 38
            -- upvalues: RandomUtil (copy), WeldUtil (copy), AnniversaryHat2025 (copy)
            local Children = AnniversaryHat2025:GetChildren()

            RandomUtil.fromList(unpack(Children)):Clone().Parent = p4
            WeldUtil:weldCharacterAccessories(p4)
        end)
        WatchCollectionTag("NpcModel", function(p5) -- line: 44
            -- upvalues: RandomUtil (copy), WeldUtil (copy), AnniversaryHat2025 (copy)
            task.spawn(function() -- line: 45
                -- upvalues: p5 (copy), RandomUtil (copy), WeldUtil (copy), AnniversaryHat2025 (copy)
                local Descendants = p5:GetDescendants()

                local function v3(p6) -- line: 47
                    local v4 = p6:IsA("MeshPart") and string.find(string.lower(p6.Name), "hat")

                    if v4 ~= 0 and v4 == v4 and v4 then
                        p6:Destroy()
                    end
                end

                for v5, v6 in Descendants do
                    local _ = v5 - 1
                    local v7 = v6:IsA("MeshPart") and string.find(string.lower(v6.Name), "hat")

                    if v7 ~= 0 and v7 == v7 and v7 then
                        v6:Destroy()
                    end
                end

                local Children = AnniversaryHat2025:GetChildren()

                RandomUtil.fromList(unpack(Children)):Clone().Parent = p5
                WeldUtil:weldCharacterAccessories(p5)
            end)
        end)
    end
end

KnitClient.CreateController(self.new())

return nil
