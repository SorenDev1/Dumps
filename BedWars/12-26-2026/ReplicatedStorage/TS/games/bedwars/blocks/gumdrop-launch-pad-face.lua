-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local GumdropLaunchPadConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "blocks", "gumdrop-launch-pad-constants").GumdropLaunchPadConstants
local t1 = {
    Enum.NormalId.Top,
    Enum.NormalId.Bottom,
    Enum.NormalId.Front,
    Enum.NormalId.Back,
    Enum.NormalId.Left,
    Enum.NormalId.Right
}
local t2 = {}

function t2.encodeFromNormal(p1) -- line: 16
    -- upvalues: t1 (copy)
    local v4 = Vector3.new(math.round(p1.X), math.round(p1.Y), (math.round(p1.Z)))
    local n1 = -1

    for v5, v6 in t1 do
        local _ = v5 - 1

        if Vector3.FromNormalId(v6) == v4 == true then
            n1 = v5 - 1
            break
        end
    end

    if n1 == -1 then
        return 0
    end

    return n1
end

function t2.resolve(p2, p3) -- line: 40
    -- upvalues: BlockEngine (copy), t1 (copy)
    local v7 = t1[p3 + 1] or Enum.NormalId.Top

    if v7 == Enum.NormalId.Top or v7 == Enum.NormalId.Bottom then
        return Enum.NormalId.Top
    end

    local v8 = p2 - Vector3.FromNormalId(v7)

    if BlockEngine:getStore():getBlockAt(v8) == nil then
        return Enum.NormalId.Top
    end

    return v7
end

function t2.getLaunchDirection(p4) -- line: 55
    -- upvalues: GumdropLaunchPadConstants (copy)
    if p4 == Enum.NormalId.Top then
        return nil
    end

    local v9 = Vector3.FromNormalId(p4) * GumdropLaunchPadConstants.SIDE_LAUNCH_HORIZONTAL

    return (Vector3.new(v9.X, GumdropLaunchPadConstants.SIDE_LAUNCH_UPWARD, v9.Z))
end

return {
    GumdropLaunchPadFace = t2
}
