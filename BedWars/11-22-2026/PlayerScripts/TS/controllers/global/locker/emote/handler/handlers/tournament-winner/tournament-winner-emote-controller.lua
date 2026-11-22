-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, WatchCharacterAnimation = out.GameQueryUtil, out.WatchCharacterAnimation
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent.Parent, "emote-handler").EmoteHandler
local TournamentWinnerArrowBillboard = RuntimeLib.import(script, script.Parent, "tournament-winner-arrow-billboard").TournamentWinnerArrowBillboard
local TournamentWinnerBillboard = RuntimeLib.import(script, script.Parent, "tournament-winner-billboard").TournamentWinnerBillboard
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "TournamentWinnerEmoteController"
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
    p1.Name = "TournamentWinnerEmoteController"
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: GameQueryUtil (copy), WatchCharacterAnimation (copy), KnitClient (copy), src (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EmoteType (copy), EmoteHandler (copy), TournamentWinnerArrowBillboard (copy), TournamentWinnerBillboard (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local TOURNAMENT_WINNER = EmoteType.TOURNAMENT_WINNER
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 45
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 51
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 55
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(_, p5, p6, _, p8) -- line: 58
        -- upvalues: GameQueryUtil (copy), WatchCharacterAnimation (copy), src (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), TournamentWinnerArrowBillboard (copy), TournamentWinnerBillboard (copy)
        local TournamentWinnerBillboard2 = src.mount(src.createElement(TournamentWinnerBillboard, {
            Character = p6
        }), p6, "TournamentWinnerBillboard")
        local TournamentWinnerArrow = src.mount(src.createElement(TournamentWinnerArrowBillboard, {
            Character = p6
        }), p6, "TournamentWinnerArrow")
        local clone = ReplicatedStorage.Assets.Misc.TourneyPodium:Clone()
        local v5 = clone:FindFirstChild("3rdPlace")
        local v6 = clone:FindFirstChild("2ndPlace")
        local v7 = clone:FindFirstChild("1stPlace")

        clone.Parent = Workspace

        local Descendants = clone:GetDescendants()

        local function v8(p9) -- line: 71
            -- upvalues: GameQueryUtil (copy)
            if not p9:IsA("BasePart") then
                return
            end

            GameQueryUtil:setQueryIgnored(p9, true)
            p9.CanCollide = false
            p9.Anchored = true
        end

        for v9, v10 in Descendants do
            local _ = v9 - 1

            if v10:IsA("BasePart") then
                GameQueryUtil:setQueryIgnored(v10, true)
                v10.CanCollide = false
                v10.Anchored = true
            end
        end

        clone:PivotTo(p6.LowerTorso.CFrame + Vector3.new(0, -6.2, 0))
        TweenService:Create(v5, TweenInfo.new(1.9, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Position = v5.Position + Vector3.new(0, 6, 0)
        }):Play()
        TweenService:Create(v6, TweenInfo.new(1.9, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Position = v6.Position + Vector3.new(0, 6, 0)
        }):Play()
        TweenService:Create(v7, TweenInfo.new(1.9, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Position = v7.Position + Vector3.new(0, 6, 0)
        }):Play()

        local Descendants2 = v7:GetDescendants()

        local function v14(p10) -- line: 110
            -- upvalues: TweenService (copy)
            if not p10:IsA("BasePart") then
                return
            end

            TweenService:Create(p10, TweenInfo.new(1.9, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Position = p10.Position + Vector3.new(0, 6, 0)
            }):Play()
        end

        for v16, v17 in Descendants2 do
            v14(v17, v16 - 1, Descendants2)
        end

        p8:GiveTask((WatchCharacterAnimation({ GameAnimationUtil:getAssetId(AnimationType.TOURNAMENT_WINNER) }, function(p11, p12) -- line: 126
            -- upvalues: p5 (copy), p8 (copy), v5 (copy), v6 (copy), v7 (copy), TweenService (copy)
            if p11.UserId ~= p5 then
                return nil
            end

            p8:GiveTask(if p12 == nil then p12 else p12:GetMarkerReachedSignal("Falling"):Connect(function() -- line: 133
                -- upvalues: v5 (copy), v6 (copy), v7 (copy), TweenService (copy)
                TweenService:Create(v5, TweenInfo.new(0.52, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Position = v5.Position + Vector3.new(0, -6, 0)
                }):Play()
                TweenService:Create(v6, TweenInfo.new(0.52, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Position = v6.Position + Vector3.new(0, -6, 0)
                }):Play()
                TweenService:Create(v7, TweenInfo.new(0.52, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Position = v7.Position + Vector3.new(0, -6, 0)
                }):Play()

                local Descendants = v7:GetDescendants()

                local function v22(p13) -- line: 159
                    -- upvalues: TweenService (copy)
                    if not p13:IsA("BasePart") then
                        return
                    end

                    TweenService:Create(p13, TweenInfo.new(0.52, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                        Position = p13.Position + Vector3.new(0, -6, 0)
                    }):Play()
                end

                for v24, v25 in Descendants do
                    v22(v25, v24 - 1, Descendants)
                end
            end))
        end)))
        p8:GiveTask(function() -- line: 180
            -- upvalues: TournamentWinnerBillboard2 (copy), TournamentWinnerArrow (copy), clone (copy), src (copy)
            clone:Destroy()
            src.unmount(TournamentWinnerBillboard2)
            src.unmount(TournamentWinnerArrow)
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 186
    end

    EmoteHandlerController:registerHandler(TOURNAMENT_WINNER, self)
end

KnitClient.CreateController(self.new())

return nil
