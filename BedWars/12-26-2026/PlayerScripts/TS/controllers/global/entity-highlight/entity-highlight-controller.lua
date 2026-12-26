-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "EntityHighlightController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "EntityHighlightController"
    p1.entityCleanup = {}
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.highlight(p3, p4, p5) -- line: 32
    -- upvalues: Maid (copy), make (copy), TweenService (copy)
    local v3 = p5
    local v4 = p5

    if p5 == nil then
        v4 = {}
        v3 = v4
    end

    local v5 = p3.entityCleanup[p4]

    if v5 ~= nil then
        v5:DoCleaning()
    end

    local v6 = Maid.new()

    p3.entityCleanup[p4] = v6

    local v7 = true

    v6:GiveTask(function() -- line: 48
        -- upvalues: v7 (ref)
        v7 = false
    end)

    local t4 = {}
    local t5 = {}
    local v8 = #t5
    local Descendants = p4:GetDescendants()
    local v9 = #Descendants

    table.move(Descendants, 1, v9, v8 + 1, t5)
    t5[v8 + v9 + 1] = p4

    for _, v10 in t5 do
        if v10:IsA("BasePart") and (not v4.shouldApplyToPart or v4.shouldApplyToPart(v10)) and v10.Transparency ~= 1 then
            for _, v11 in p3:highlightPart(v10, v4.color, v4.textureId) do
                table.insert(t4, v11)
            end
        end
    end

    local transparency = v4.transparency

    if transparency == nil then
        transparency = 0.4
    end

    local fadeInTime = v4.fadeInTime

    if fadeInTime == nil then
        fadeInTime = 0
    end

    local v12 = fadeInTime > 0
    local v14 = make("NumberValue", {
        Value = if v12 then 1 else transparency
    })

    local function v15() -- line: 86
        -- upvalues: t4 (copy), v14 (copy)
        for _, v16 in t4 do
            if v16.Parent then
                v16.Transparency = v14.Value
            else
                local v17 = (table.find(t4, v16) or 0) - 1

                table.remove(t4, v17 + 1)
            end
        end
    end

    local connection = v14.Changed:Connect(function() -- line: 96
        -- upvalues: v15 (copy)
        v15()
    end)

    v15()
    v6:GiveTask(function() -- line: 100
        -- upvalues: v14 (copy), connection (copy)
        connection:Disconnect()
        v14:Destroy()
    end)
    task.spawn(function() -- line: 104
        -- upvalues: v3 (ref), v6 (copy), v7 (ref), transparency (ref), v12 (copy), v14 (copy), TweenService (copy)
        if v12 and v7 then
            local fadeInTime = v3.fadeInTime

            if fadeInTime == nil then
                fadeInTime = 0
            end

            local v18 = TweenService:Create(v14, TweenInfo.new(fadeInTime, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Value = transparency
            })

            v18:Play()
            v6:GiveTask(function() -- line: 115
                -- upvalues: v18 (copy)
                v18:Cancel()
            end)
            v18.Completed:Wait()
        end

        if v3.lastsForever then
            return nil
        end

        if v3.duration ~= nil and v7 then
            task.wait(v3.duration)
        end

        if v3.fadeOutTime == nil or not v7 then
            if v3.fadeOutTime == nil and v7 then
                v14.Value = 1
            end
        else
            local v19 = TweenService:Create(v14, TweenInfo.new(v3.fadeOutTime, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Value = 1
            })

            v19:Play()
            v6:GiveTask(function() -- line: 131
                -- upvalues: v19 (copy)
                v19:Cancel()
            end)
            v19.Completed:Wait()
        end

        v6:DoCleaning()
    end)

    return v6
end

function self.highlightPart(_, p7, p8, p9) -- line: 142
    -- upvalues: images (copy)
    local t6 = {}

    for _, v20 in Enum.NormalId:GetEnumItems() do
        local v21 = "entity-highlight-texture:" .. tostring(v20.Value)
        local v22 = p7:FindFirstChild(v21)

        if not v22 then
            v22 = Instance.new("Texture")
            v22.Name = v21
            v22.Face = v20
            v22.Parent = p7
        end

        if p9 ~= nil then
            v22.Texture = p9
        else
            v22.Texture = images.ui.common.entity_highlight_texture
        end

        v22.Color3 = p8 or Color3.new(1, 0, 0)
        v22.Transparency = 0.4
        table.insert(t6, v22)
    end

    return t6
end

KnitClient.CreateController(self.new())

return nil
