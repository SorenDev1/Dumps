-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, GameQueryUtil = out.Empty, out.GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, TweenService, Workspace = services.Lighting, services.Players, services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local ItemViewport = RuntimeLib.import(script, script.Parent.Parent, "inventory", "ui", "item-viewport").ItemViewport
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "BillboardRiseController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BillboardRiseController"
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: default2 (copy)
    default2.Client:WaitFor("BillboardRiseEffect"):andThen(function(p3) -- line: 39
        -- upvalues: p2 (copy)
        p3:Connect(function(p4) -- line: 40
            -- upvalues: p2 (copy)
            p2:playEffect(p4.position, {
                image = p4.image,
                imageColor = p4.imageColor,
                itemType = p4.itemType,
                size = p4.size
            })
        end)
    end)
end

function self.playEffect(_, p6, p7) -- line: 51
    -- upvalues: RuntimeLib (copy), default (copy), Empty (copy), GameQueryUtil (copy), make (copy), src (copy), Lighting (copy), Players (copy), TweenService (copy), Workspace (copy), ItemViewport (copy)
    if (p6 - Workspace.CurrentCamera.CFrame.Position).Magnitude >= 100 then
        return nil
    end

    local v3 = make("Part", {
        Name = "HarvestCropFloatEffect",
        Size = Vector3.new(1, 1, 1),
        Transparency = 1,
        Anchored = true,
        CanCollide = false,
        CFrame = CFrame.new(p6),
        Parent = Lighting
    })

    GameQueryUtil:setQueryIgnored(v3, true)

    local v4 = p7.size or UDim2.fromScale(2.5, 2.5)
    local v5 = src.createRef()
    local v6 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if v6 then
        local t4 = {
            [src.Ref] = v5,
            Adornee = v3,
            Size = v4,
            LightInfluence = 0
        }
        local t5 = {}
        local v7 = #t5
        local t6 = {
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }
        local t7 = {}
        local v8 = #t7
        local v9 = p7.itemType ~= nil and src.createElement(ItemViewport, {
            ItemType = p7.itemType
        })

        if v9 then
            t7[v8 + 1] = v9
        end

        local v10 = #t7
        local v11 = p7.image ~= nil and src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = p7.image,
            ImageColor3 = p7.imageColor,
            Size = UDim2.fromScale(1, 1)
        })

        if v11 then
            t7[v10 + 1] = v11
        end

        t5[v7 + 1] = src.createElement(Empty, t6, t7)

        local v12 = src.mount(src.createElement("BillboardGui", t4, t5), v6)

        TweenService:Create(v5:getValue(), TweenInfo.new(0.7), {
            StudsOffsetWorldSpace = Vector3.new(0, 3.2, 0)
        }):Play()
        RuntimeLib.Promise.delay(0.5):andThen(function() -- line: 114
            -- upvalues: v5 (copy), TweenService (copy)
            TweenService:Create(v5:getValue(), TweenInfo.new(0.2), {
                Size = UDim2.fromScale(0, 0)
            }):Play()
        end)
        RuntimeLib.Promise.delay(1.5):andThen(function() -- line: 121
            -- upvalues: v12 (copy), src (copy)
            src.unmount(v12)
        end)

        return
    end

    default.Warn("[BillboardRiseController] PlayerGui was not available after 5 seconds.")
    v3:Destroy()

    return nil
end

return {
    BillboardRiseController = KnitClient.CreateController(self.new())
}
