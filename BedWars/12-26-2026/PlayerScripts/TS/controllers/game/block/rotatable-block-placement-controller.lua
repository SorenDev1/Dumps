-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "block-placement-rotation")
local encodeHorizontalBlockRotation, getHorizontalBlockRotationIndex = v1.encodeHorizontalBlockRotation, v1.getHorizontalBlockRotationIndex
local getBlockRotationNormalsList = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "rotatable-greedy-block-handler").getBlockRotationNormalsList
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "RotatableBlockController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "RotatableBlockController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: Workspace (copy), ClientSyncEvents (copy), KnitController (copy), getItemMeta (copy), encodeHorizontalBlockRotation (copy), getHorizontalBlockRotationIndex (copy), getBlockRotationNormalsList (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.PlaceBlock:connect(function(p3) -- line: 32
        -- upvalues: Workspace (copy), getItemMeta (copy), encodeHorizontalBlockRotation (copy), getHorizontalBlockRotationIndex (copy), getBlockRotationNormalsList (copy)
        local block = getItemMeta(p3.blockType).block
        local Unit = Workspace.CurrentCamera.CFrame.LookVector.Unit
        local v4 = if block == nil then block else block.rotateBasedOnCamera

        if v4 then
            p3.blockData = encodeHorizontalBlockRotation(getHorizontalBlockRotationIndex(Unit, v4.localForwardDirection))

            return nil
        end

        if block ~= nil then
            block = block.greedyMesh

            if block ~= nil then
                block = block.rotation
            end
        end

        if not block then
            return nil
        end

        local v5 = getBlockRotationNormalsList()
        local n1 = -1
        local n2 = 0
        local v6 = false

        while true do
            if v6 then
                n2 += 1
            else
                v6 = true
            end

            if not (n2 < #v5) then
                break
            end

            local v7 = v5[n2 + 1]
            local disallowedRotationDirections = block.disallowedRotationDirections

            if disallowedRotationDirections ~= nil then
                disallowedRotationDirections = table.find(disallowedRotationDirections, v7) ~= nil
            end

            local v8, v9

            if disallowedRotationDirections then
                v8 = n1
                v9 = true
            elseif n1 == -1 then
                v9 = false
            else
                local v10 = v5[n2 + 1]

                if v10 == Enum.NormalId.Top then
                    v10 = Enum.NormalId.Bottom
                elseif v10 == Enum.NormalId.Bottom then
                    v10 = Enum.NormalId.Top
                end

                local Magnitude = (Unit - Vector3.FromNormalId(v10) * Vector3.new(1, 2, 1)).Magnitude
                local v11 = v5[n1 + 1]

                if v11 == Enum.NormalId.Top then
                    v11 = Enum.NormalId.Bottom
                elseif v11 == Enum.NormalId.Bottom then
                    v11 = Enum.NormalId.Top
                end

                if Magnitude < (Unit - Vector3.FromNormalId(v11) * Vector3.new(1, 2, 1)).Magnitude then
                    v9 = false
                else
                    v8 = n1
                    v9 = true
                end
            end

            if not v9 then
                v8 = n2
            end

            n1 = v8
        end

        if n1 ~= -1 then
            p3.blockData = n1
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
