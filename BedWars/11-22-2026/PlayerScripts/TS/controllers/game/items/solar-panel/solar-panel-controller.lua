-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, TweenService = services.RunService, services.TweenService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "SolarPanelController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SolarPanelController"
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: default (copy), AudioManager (copy), WatchCollectionTag (copy), Maid (copy), RunService (copy), TweenService (copy), KnitController (copy), BalanceFile (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("SolarPanel", function(p3) -- line: 36
        -- upvalues: default (copy), AudioManager (copy), Maid (copy), RunService (copy), TweenService (copy), BalanceFile (copy), GameSound (copy)
        local v3 = Maid.new()
        local v4 = p3:WaitForChild("Generated", 5)

        if not v4 then
            default.Warn("SolarPanelController: \"Generated\" did not appear under " .. p3:GetFullName())

            return nil
        end

        local Inner = v4.Inner
        local Outer = p3.Generated.Outer
        local Children = p3.Fins.Frame:GetChildren()
        local Descendants = Inner:GetDescendants()

        local function v5(p4) -- line: 47
            if p4:IsA("Beam") then
                return p4
            end
        end

        local t4 = {}
        local n1 = 0

        for v6, v7 in Descendants do
            local _ = v6 - 1
            local v8 = if v7:IsA("Beam") then v7 else nil

            if v8 ~= nil then
                n1 += 1
                t4[n1] = v8
            end
        end

        Inner.Transparency = 1
        Outer.Transparency = 1

        local v9 = TweenService:Create(Inner, TweenInfo.new(BalanceFile.SOLAR_PANEL_RESOURCE_GEN_TIME), {
            Transparency = 0
        })
        local v10 = TweenService:Create(Outer, TweenInfo.new(BalanceFile.SOLAR_PANEL_RESOURCE_GEN_TIME), {
            Transparency = 0
        })

        local function v11(p5) -- line: 72
            -- upvalues: TweenService (copy), BalanceFile (copy)
            return TweenService:Create(p5, TweenInfo.new(BalanceFile.SOLAR_PANEL_RESOURCE_GEN_TIME / 6), {
                Brightness = 4,
                TextureSpeed = p5.TextureSpeed * 1.25
            })
        end

        local n2 = 0

        p3:GetAttributeChangedSignal("Active"):Connect(function() -- line: 80
            -- upvalues: p3 (copy), Inner (copy), Outer (copy), Children (copy), t4 (copy), v9 (copy), v10 (copy), n2 (ref), AudioManager (copy), TweenService (copy), BalanceFile (copy), GameSound (copy)
            local Active = p3:GetAttribute("Active")

            for v12, v13 in t4 do
                local _ = v12 - 1

                v13.Enabled = Active

                local _ = v13.Enabled
            end

            if Active then
                local v14 = n2 + 1

                n2 = v14
                v9:Play()
                v10:Play()

                for _, v15 in Children do
                    if not p3:GetAttribute("Active") or n2 ~= v14 then
                        return
                    end

                    for _, child in v15:GetChildren() do
                        if child:IsA("Beam") then
                            TweenService:Create(child, TweenInfo.new(BalanceFile.SOLAR_PANEL_RESOURCE_GEN_TIME / 6), {
                                Brightness = 4,
                                TextureSpeed = child.TextureSpeed * 1.25
                            }):Play()
                            child.Enabled = Active
                        end

                        AudioManager:playAudio(GameSound.SOLAR_PANEL_ENERGY, {
                            position = p3.Position
                        })
                    end

                    task.wait(BalanceFile.SOLAR_PANEL_RESOURCE_GEN_TIME / 6)
                end
            else
                if v9.PlaybackState == Enum.PlaybackState.Playing then
                    v9:Cancel()
                end

                if v10.PlaybackState == Enum.PlaybackState.Playing then
                    v10:Cancel()
                end

                Inner.Transparency = 1
                Outer.Transparency = 1

                for _, v16 in Children do
                    for _, child in v16:GetChildren() do
                        if child:IsA("Beam") then
                            child.Enabled = Active
                            child.Brightness = 2
                            child.TextureSpeed = 0.6
                        end
                    end
                end
            end
        end)
        task.spawn(function() -- line: 131
            -- upvalues: p3 (copy), v3 (copy), RunService (copy)
            local Fins = p3.Fins
            local n3 = 0
            local Pivot = Fins:GetPivot()

            v3:GiveTask(RunService.Heartbeat:Connect(function(p6) -- line: 135
                -- upvalues: Fins (copy), n3 (ref), Pivot (copy), p3 (copy), v3 (copy)
                if p3:GetAttribute("Active") == false then
                    return nil
                end

                if p3.Parent == nil then
                    v3:DoCleaning()

                    return nil
                end

                n3 += p6
                Fins:PivotTo(Pivot * CFrame.Angles(0, math.rad(12.566370614359172 * n3 / 2), 0))
            end))
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
