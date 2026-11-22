-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ConstraintType, IndicatorUIType, WatchCharacter = out.ColorUtil, out.ConstraintType, out.IndicatorUIType, out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local getTutorialQueueTypes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tutorial", "tutorial-meta").getTutorialQueueTypes
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "IndicatorController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "IndicatorController"
    p1.baseIndicatorRefreshId = 0
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: WatchCharacter (copy), KnitClient (copy), Players (copy), KnitController (copy), ClientSyncEvents (copy), MatchState (copy), getTutorialQueueTypes (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)

    local v3, v4 = KnitClient.Controllers.MatchController:getCustomMatchConfigAsync():await()
    local v5, v6 = KnitClient.Controllers.MatchController:getQueueTypeAsync():await()
    local v7 = PlaceUtil.isGameServer()

    if v3 and v5 and not v4 and v7 and table.find(getTutorialQueueTypes(), v6) == nil then
        WatchCharacter(function(p3) -- line: 50
            -- upvalues: p2 (copy), Players (copy)
            if p3 ~= Players.LocalPlayer then
                return nil
            end

            p3:GetAttributeChangedSignal("Team"):Connect(function() -- line: 54
                -- upvalues: p3 (copy), p2 (copy)
                p2:refreshBaseIndicator(p3)
            end)
        end)
        ClientSyncEvents.MatchStateChange:connect(function(p4) -- line: 58
            -- upvalues: p2 (copy), Players (copy), MatchState (copy)
            if p4.matchState == MatchState.RUNNING then
                p2:refreshBaseIndicator(Players.LocalPlayer)
            else
                p2:cancelBaseIndicatorRefresh()
                p2:removeBaseIndicator()
            end
        end)

        if KnitClient.Controllers.MatchController:getMatchState() == MatchState.RUNNING then
            p2:refreshBaseIndicator(Players.LocalPlayer)
        end

        return
    end

    return nil
end

function self.refreshBaseIndicator(p5, p6) -- line: 70
    -- upvalues: RuntimeLib (copy), KnitClient (copy), MatchState (copy)
    if KnitClient.Controllers.MatchController:getMatchState() ~= MatchState.RUNNING then
        p5:cancelBaseIndicatorRefresh()
        p5:removeBaseIndicator()

        return nil
    end

    p5.baseIndicatorRefreshId += 1

    local baseIndicatorRefreshId = p5.baseIndicatorRefreshId

    RuntimeLib.Promise.new(function(p7) -- line: 78
        -- upvalues: KnitClient (copy)
        KnitClient.Controllers.MapController:getCFramesFolder()
        p7()
    end):andThen(function() -- line: 81
        -- upvalues: p5 (copy), p6 (copy), baseIndicatorRefreshId (copy), RuntimeLib (copy), KnitClient (copy)
        return RuntimeLib.Promise.retryWithDelay(function() -- line: 82
            -- upvalues: p5 (copy), p6 (copy), baseIndicatorRefreshId (copy), RuntimeLib (copy), KnitClient (copy)
            return RuntimeLib.Promise.new(function(p8, p9) -- line: 83
                -- upvalues: p5 (copy), p6 (copy), baseIndicatorRefreshId (copy), KnitClient (copy)
                if baseIndicatorRefreshId ~= p5.baseIndicatorRefreshId then
                    return p9("Base indicator refresh is stale")
                end

                local v8 = KnitClient.Controllers.TeamController:getPlayerTeam(p6)

                if not v8 then
                    return p9("Base indicator team is not loaded")
                end

                local v9 = p5:getBaseIndicatorLocation(v8.id)

                if v9 then
                    return p8({
                        team = v8,
                        location = v9
                    })
                end

                return p9("Base indicator location is not loaded")
            end)
        end, 20, 0.25)
    end):andThen(function(p10) -- line: 101
        -- upvalues: p5 (copy), baseIndicatorRefreshId (copy)
        local team, location = p10.team, p10.location

        if baseIndicatorRefreshId ~= p5.baseIndicatorRefreshId then
            return nil
        end

        p5:createBaseIndicator(team, location)
    end):catch(function() -- line: 108
        -- upvalues: p5 (copy), baseIndicatorRefreshId (copy)
        if baseIndicatorRefreshId ~= p5.baseIndicatorRefreshId then
            return nil
        end

        p5:removeBaseIndicator()
    end)
end

function self.createBaseIndicator(p11, p12, p13) -- line: 115
    -- upvalues: Flamework (copy), ColorUtil (copy), ConstraintType (copy), IndicatorUIType (copy), make (copy), Players (copy), TweenService (copy), BLOCK_SIZE (copy), BedwarsImageId (copy)
    local v10 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/indicators/world-indicator-controller@WorldIndicatorController")
    local activeIndicatorId = p11.activeIndicatorId

    if activeIndicatorId ~= "" and activeIndicatorId then
        v10:removeIndicator(p11.activeIndicatorId)
    end

    p11.activeIndicatorId = v10:addIndicator({
        uiType = IndicatorUIType.Custom,
        uiConfig = {
            distanceRelativeToPlayer = true,
            scaleWithAlpha = false,
            scaleOnFade = false,
            easeOutOnAppoach = false,
            color3 = Color3.new(255, 255, 255),
            template = make("Frame", {
                Name = "Container",
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(1, 1),
                Children = {
                    make("ImageLabel", {
                        Name = "BedIcon",
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2.new(0.5, 1),
                        Position = UDim2.fromScale(0.5, 0.85),
                        Size = UDim2.fromScale(0.7, 0.7),
                        ImageColor3 = ColorUtil.brighten(p12.color, 0.1),
                        Image = BedwarsImageId.HOME
                    })
                }
            }),
            transparency = function(p14, p15, _) -- transparency | line: 141
                -- upvalues: BLOCK_SIZE (copy)
                local v12 = 1 - math.min((p15 - BLOCK_SIZE * 30) / (BLOCK_SIZE * 5), 1)

                for v13, descendant in (p14:GetDescendants()) do
                    local _ = v13 - 1

                    if descendant:IsA("TextLabel") then
                        descendant.TextTransparency = v12
                    end

                    if descendant:IsA("ImageLabel") then
                        descendant.ImageTransparency = v12
                    end
                end

                return v12
            end,
            onEnterAnimation = function(p17) -- onEnterAnimation | line: 161
                -- upvalues: TweenService (copy)
                local PingIcon = p17:FindFirstChild("PingIcon")

                if PingIcon ~= nil then
                    PingIcon = PingIcon:Clone()
                end

                if not PingIcon then
                    return nil
                end

                PingIcon.Parent = p17

                local v14 = TweenService:Create(PingIcon, TweenInfo.new(0.15), {
                    ImageTransparency = 1,
                    Size = UDim2.fromScale(1.5, 1.5)
                })

                v14:Play()
                v14.Completed:Connect(function() -- line: 176
                    -- upvalues: PingIcon (ref), v14 (copy)
                    v14:Destroy()
                    PingIcon:Destroy()
                end)
            end
        },
        creator = Players.LocalPlayer,
        attachTo = p13,
        constraintType = ConstraintType.Hidden
    }):getId()
end

function self.removeBaseIndicator(p18) -- line: 187
    -- upvalues: Flamework (copy)
    local activeIndicatorId = p18.activeIndicatorId

    if activeIndicatorId == "" or not activeIndicatorId then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/indicators/world-indicator-controller@WorldIndicatorController"):removeIndicator(p18.activeIndicatorId)
    p18.activeIndicatorId = nil
end

function self.cancelBaseIndicatorRefresh(p19) -- line: 195
    p19.baseIndicatorRefreshId += 1
end

function self.getBaseIndicatorLocation(_, p21) -- line: 198
    -- upvalues: KnitClient (copy), BLOCK_SIZE (copy)
    for _, v15 in {
            p21 .. "_generator",
            p21 .. "_bed"
        } do
        local v16 = KnitClient.Controllers.MapController:getCFrameWithoutYield(v15)

        if v16 then
            return v16.Position + Vector3.new(0, BLOCK_SIZE * 3, 0)
        end
    end

    local v18 = KnitClient.Controllers.BedwarsController:getTeamBed(p21)

    if v18 ~= nil then
        v18 = v18.Position + Vector3.new(0, BLOCK_SIZE * 3, 0)
    end

    return v18
end

KnitClient.CreateController(self.new())

return nil
