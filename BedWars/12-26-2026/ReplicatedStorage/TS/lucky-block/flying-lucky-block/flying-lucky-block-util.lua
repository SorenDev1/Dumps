-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InOutSine, Linear = v1.InOutSine, v1.Linear
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local StatefulEntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-util").StatefulEntityUtil
local FLYING_LUCKY_BLOCK_SPEED = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "lucky-block", "flying-lucky-block", "flying-lucky-block-constants").FLYING_LUCKY_BLOCK_SPEED
local t1 = {}

function t1.moveFlyingLuckyBlock(p1, p2, p3) -- line: 14
    -- upvalues: InOutSine (copy), Linear (copy), default (copy), StatefulEntityUtil (copy), FLYING_LUCKY_BLOCK_SPEED (copy)
    local Position, Rotation = p1:GetPivot().Position, p1:GetPivot().Rotation
    local v2 = StatefulEntityUtil:getMoveToDuration(p1, p2, FLYING_LUCKY_BLOCK_SPEED)

    if p3 then
        default(v2, Linear, function(p4) -- line: 21
            -- upvalues: p1 (copy), Rotation (copy)
            p1:PivotTo(CFrame.new((Vector3.new(p4.X, p4.Y, p4.Z))) * Rotation)
        end, Position, p2):Wait()
    else
        task.spawn(function() -- line: 26
            -- upvalues: p1 (copy), p2 (copy), Position (copy), Rotation (copy), v2 (copy), InOutSine (copy), default (copy)
            local v3 = Position + Vector3.new(0, -1.25, 0)
            local v4 = Position + Vector3.new(0, 1.25, 0)
            local n1 = 0
            local v5 = false

            while true do
                if v5 then
                    n1 += 2
                else
                    v5 = true
                end

                if n1 < v2 - 4 then
                    default(1, InOutSine, function(p5) -- line: 43
                        -- upvalues: p1 (copy), Rotation (copy)
                        local Position = p1:GetPivot().Position

                        p1:PivotTo(CFrame.new((Vector3.new(Position.X, p5.Y, Position.Z))) * Rotation)
                    end, p1:GetPivot().Position, v4):Wait()
                    default(1, InOutSine, function(p6) -- line: 47
                        -- upvalues: p1 (copy), Rotation (copy)
                        local Position = p1:GetPivot().Position

                        p1:PivotTo(CFrame.new((Vector3.new(Position.X, p6.Y, Position.Z))) * Rotation)
                    end, p1:GetPivot().Position, v3):Wait()
                    continue
                end

                break
            end

            default(1, InOutSine, function(p7) -- line: 53
                -- upvalues: p1 (copy), Rotation (copy)
                local Position = p1:GetPivot().Position

                p1:PivotTo(CFrame.new((Vector3.new(Position.X, p7.Y, Position.Z))) * Rotation)
            end, p2, Position):Wait()
        end)
        default(v2, Linear, function(p8) -- line: 58
            -- upvalues: p1 (copy), Rotation (copy)
            p1:PivotTo(CFrame.new((Vector3.new(p8.X, p1:GetPivot().Position.Y, p8.Z))) * Rotation)
        end, p1:GetPivot().Position, p2):Wait()
    end
end

return {
    FlyingLuckyBlockUtil = t1
}
