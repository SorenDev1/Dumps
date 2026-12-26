-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local LuckyBlockRotationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "lucky-block", "rotation", "lucky-block-rotation-util").LuckyBlockRotationUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "LuckyBlockLobbyDisplayController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "LuckyBlockLobbyDisplayController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: CollectionService (copy), KnitController (copy)
    KnitController.KnitStart(p2)

    for v3, v4 in (CollectionService:GetTagged("LuckyBlockDisplay")) do
        local _ = v3 - 1

        if v4:IsA("Model") and v4.PrimaryPart then
            p2:setUpLuckyBlockTextures(v4.PrimaryPart)
        end
    end

    CollectionService:GetInstanceAddedSignal("LuckyBlockDisplay"):Connect(function(p3) -- line: 38
        -- upvalues: p2 (copy)
        if p3:IsA("Model") and p3.PrimaryPart then
            p2:setUpLuckyBlockTextures(p3.PrimaryPart)
        end
    end)
end

function self.setUpLuckyBlockTextures(_, p5) -- line: 44
    -- upvalues: make (copy), LuckyBlockRotationUtil (copy)
    local v5 = LuckyBlockRotationUtil.getCurrentRotation()
    local v6 = LuckyBlockRotationUtil.getLuckyBlockTextures(v5)

    if not v6 then
        return nil
    end

    local Children = p5:GetChildren()

    local function v7(p6) -- line: 51
        if p6:IsA("Texture") and p6.Name == "Normal" then
            p6:Destroy()
        end
    end

    for v8, v9 in Children do
        local _ = v8 - 1

        if v9:IsA("Texture") and v9.Name == "Normal" then
            v9:Destroy()
        end
    end

    make("Texture", {
        Name = "Top",
        StudsPerTileU = 6,
        StudsPerTileV = 6,
        Face = Enum.NormalId.Top,
        Texture = v6[1],
        Parent = p5
    })
    make("Texture", {
        Name = "Bottom",
        StudsPerTileU = 6,
        StudsPerTileV = 6,
        Face = Enum.NormalId.Bottom,
        Texture = if #v6 == 1 then v6[1] else v6[2],
        Parent = p5
    })
    make("Texture", {
        Name = "Left",
        StudsPerTileU = 6,
        StudsPerTileV = 6,
        Face = Enum.NormalId.Left,
        Texture = if #v6 == 1 then v6[1] else v6[3],
        Parent = p5
    })
    make("Texture", {
        Name = "Front",
        StudsPerTileU = 6,
        StudsPerTileV = 6,
        Face = Enum.NormalId.Front,
        Texture = if #v6 == 1 then v6[1] else v6[4],
        Parent = p5
    })
    make("Texture", {
        Name = "Right",
        StudsPerTileU = 6,
        StudsPerTileV = 6,
        Face = Enum.NormalId.Right,
        Texture = if #v6 == 1 then v6[1] else v6[5],
        Parent = p5
    })
    make("Texture", {
        Name = "Back",
        StudsPerTileU = 6,
        StudsPerTileV = 6,
        Face = Enum.NormalId.Back,
        Texture = if #v6 == 1 then v6[1] else v6[6],
        Parent = p5
    })
end

KnitClient.CreateController(self.new())

return nil
