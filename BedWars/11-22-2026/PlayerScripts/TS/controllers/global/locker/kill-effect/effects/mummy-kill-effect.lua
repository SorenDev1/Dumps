-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local CFrameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cframe", "cframe-util").CFrameUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local _ = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "visual-debug-util").VisualDebugUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "MummyKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 38
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 42
    -- upvalues: RuntimeLib (copy), AudioManager (copy), InQuad (copy), Maid (copy), make (copy), Workspace (copy), default (copy), CFrameUtil (copy), BedwarsImageId (copy), GameSound (copy), KillEffect (copy)
    local v3 = Maid.new()
    local v4 = make("Folder", {
        Name = "MummyKillEffect",
        Parent = Workspace
    })

    v3:GiveTask(v4)
    p5.Archivable = true

    local clone = p5:Clone()

    clone.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p6)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)
    v3:GiveTask(clone)

    local v5 = RaycastParams.new()

    v5.FilterType = Enum.RaycastFilterType.Whitelist
    v5.FilterDescendantsInstances = { clone }

    local v6 = clone.HumanoidRootPart.Position + Vector3.new(0, -3, 0)
    local LookVector, RightVector = clone.HumanoidRootPart.CFrame.LookVector, clone.HumanoidRootPart.CFrame.RightVector
    local v7 = clone.HumanoidRootPart.CFrame.LookVector * -1
    local v8 = clone.HumanoidRootPart.CFrame.RightVector * -1
    local UpVector = clone.HumanoidRootPart.CFrame.UpVector
    local v9 = clone.HumanoidRootPart.CFrame.UpVector * -1
    local v10 = false
    local v11 = false
    local v12 = Color3.fromHex("#eae5ae")
    local v13 = ColorSequence.new(v12, v12)

    v3:GiveTask(AudioManager:playAudio(GameSound.STRING_KILL_EFFECT, {
        rollOffMaxDistance = 150,
        rollOffMinDistance = 50,
        playbackSpeedMultiplier = 0.7,
        position = p6.Position
    }))

    local v14 = RuntimeLib.Promise.new(function() -- line: 80
        -- upvalues: v3 (copy), v4 (copy), v5 (copy), v6 (copy), LookVector (copy), RightVector (copy), v7 (copy), v8 (copy), v10 (ref), v13 (copy), InQuad (copy), make (copy), Workspace (copy), default (copy), BedwarsImageId (copy)
        local t4 = {}
        local n1 = 0
        local v15 = false

        while n1 <= 8 do
            local v18 = v6 + (LookVector * 5 + Vector3.new(0, n1, 0))
            local v19 = Workspace:Blockcast(CFrame.new(v18, v18 + v7), Vector3.new(10, 0.5, 0.1), v7 * 20, v5)
            local v20, v21

            if v19 then
                v20 = true
                v21 = v18 + v7 * (v19.Distance - 0.05)
            elseif v15 then
                break
            else
                v20 = v15
            end

            local v24 = v6 + (v7 * 5 + Vector3.new(0, n1, 0))
            local v25 = Workspace:Blockcast(CFrame.new(v24, v24 + LookVector), Vector3.new(10, 0.5, 0.1), LookVector * 20, v5)
            local v26, v27

            if v25 then
                v26 = true
                v27 = v24 + LookVector * (v25.Distance - 0.05)
            elseif v20 then
                break
            else
                v26 = v20
            end

            local v30 = v6 + (v8 * 5 + Vector3.new(0, n1, 0))
            local v31 = Workspace:Blockcast(CFrame.new(v30, v30 + RightVector), Vector3.new(10, 0.5, 0.1), RightVector * 20, v5)
            local v32, v33

            if v31 then
                v32 = true
                v33 = v30 + RightVector * (v31.Distance - 0.05)
            elseif v26 then
                break
            else
                v32 = v26
            end

            local v36 = v6 + (RightVector * 5 + Vector3.new(0, n1, 0))
            local v37 = Workspace:Blockcast(CFrame.new(v36, v36 + v8), Vector3.new(10, 0.5, 0.1), v8 * 20, v5)
            local v38, v39

            if v37 then
                v38 = true
                v39 = v36 + v8 * (v37.Distance - 0.05)
            elseif v32 then
                break
            else
                v38 = v32
            end

            v15 = v38

            local v40 = if v33 == nil then v33 else (v33 - (v39 or Vector3.new(0, 0, 0))).Magnitude

            if v40 == nil then
                v40 = 0
            end

            if v21 ~= nil then
                local _ = (v21 - (v27 or Vector3.new(0, 0, 0))).Magnitude
            end

            local v41 = if v21 == nil then v21 else v21 + v8 * (v40 / 2)

            if v41 == nil then
                v41 = Vector3.new(0, 0, 0)
            end

            if v21 ~= nil then
                v21 += RightVector * (v40 / 2)
            end

            if v21 == nil then
                v21 = Vector3.new(0, 0, 0)
            end

            local v44 = if v27 == nil then v27 else v27 + v8 * (v40 / 2)

            if v44 == nil then
                v44 = Vector3.new(0, 0, 0)
            end

            if v27 ~= nil then
                v27 += RightVector * (v40 / 2)
            end

            if v27 == nil then
                v27 = Vector3.new(0, 0, 0)
            end

            table.insert(t4, v41)
            table.insert(t4, v21)
            table.insert(t4, v27)
            table.insert(t4, v44)
            n1 += 0.5
        end

        local v47 = false
        local n2 = 0

        while true do
            if v47 then
                n2 += 1
            else
                v47 = true
            end

            if not (n2 < #t4 - 1) then
                break
            end

            local v48 = t4[n2 + 1]
            local v49 = t4[n2 + 1 + 1]

            if v48 ~= nil and v49 ~= nil then
                local v50 = make("Part", {
                    Name = "MummyKillEffect_Part",
                    Size = Vector3.new(0.1, 0.1, 0.1),
                    Anchored = true,
                    CanCollide = false,
                    CanTouch = false,
                    CanQuery = false,
                    Transparency = 1,
                    Position = v48,
                    Parent = v4
                })

                v3:GiveTask(v50)

                local clone = v50:Clone()

                v3:GiveTask(clone)
                clone.Parent = v4

                local v51 = make("Attachment", {
                    Parent = v50
                })

                v3:GiveTask(v51)

                local v52 = make("Attachment", {
                    Parent = clone
                })

                v3:GiveTask(v52)
                v3:GiveTask((make("Beam", {
                    Name = "MummyKillEffect_BandageBeam",
                    Width0 = 0.75,
                    Width1 = 0.75,
                    FaceCamera = false,
                    Segments = 2,
                    TextureSpeed = 0,
                    Attachment0 = v51,
                    Attachment1 = v52,
                    Transparency = NumberSequence.new(0),
                    Color = v13,
                    Parent = v4,
                    Texture = BedwarsImageId.MUMMY_BANDAGE_TEXTURE
                })))

                local v55 = default((v48 - v49).Magnitude / 60, InQuad, function(p7) -- line: 358
                    -- upvalues: v48 (copy), v49 (copy), clone (copy)
                    clone.Position = v48:Lerp(v49, p7)
                end, 0, 1)

                v3:GiveTask(function() -- line: 361
                    -- upvalues: v55 (copy)
                    return v55:Cancel()
                end)
                v55:Play():Wait()
            end
        end

        v10 = true
    end)

    v3:GiveTask(function() -- line: 369
        -- upvalues: v14 (copy)
        return v14:cancel()
    end)

    local v56 = RuntimeLib.Promise.new(function() -- line: 372
        -- upvalues: v3 (copy), v4 (copy), clone (copy), v5 (copy), LookVector (copy), RightVector (copy), v7 (copy), v8 (copy), UpVector (copy), v9 (copy), v11 (ref), v13 (copy), InQuad (copy), make (copy), Workspace (copy), default (copy), CFrameUtil (copy), BedwarsImageId (copy)
        local v57 = clone.HumanoidRootPart.Position + v8 * 3
        local t5 = {}

        CFrame.new()

        local n3 = 0

        while n3 <= 6 do
            local v58 = v57 + (UpVector * 5 + RightVector * n3)
            local v59 = CFrameUtil.rotateCframeLocalDegrees(clone.HumanoidRootPart.CFrame, (Vector3.new(-90, 0, 0)))
            local v61 = Workspace:Blockcast(CFrameUtil.setCframePositionWithoutChangingRotation(v59, v58), Vector3.new(0.5, 10, 0.1), v9 * 20, v5)
            local v62 = if v61 then v58 + v9 * (v61.Distance - 0.03) else Vector3.new(0, 0, 0)
            local v63 = v57 + (v9 * 5 + RightVector * n3)
            local v64 = CFrameUtil.rotateCframeLocalDegrees(clone.HumanoidRootPart.CFrame, (Vector3.new(-270, 0, 0)))

            CFrameUtil.setCframePositionWithoutChangingRotation(v64, v63)

            local v65 = Workspace:Blockcast(CFrame.new(v63, v63 + UpVector), Vector3.new(0.5, 10, 0.1), UpVector * 20, v5)
            local v66 = if v65 then v63 + UpVector * (v65.Distance - 0.03) else Vector3.new(0, 0, 0)
            local v67 = v57 + (LookVector * 5 + RightVector * n3)
            local v68 = CFrameUtil.rotateCframeLocalDegrees(clone.HumanoidRootPart.CFrame, (Vector3.new(0, 0, 0)))

            CFrameUtil.setCframePositionWithoutChangingRotation(v68, v67)

            local v69 = Workspace:Blockcast(CFrame.new(v67, v67 + v7), Vector3.new(0.5, 10, 0.1), v7 * 20, v5)
            local v70 = if v69 then v67 + v7 * (v69.Distance - 0.03) else Vector3.new(0, 0, 0)
            local v71 = v57 + (v7 * 5 + RightVector * n3)
            local v72 = CFrameUtil.rotateCframeLocalDegrees(clone.HumanoidRootPart.CFrame, (Vector3.new(-180, 0, 0)))

            CFrameUtil.setCframePositionWithoutChangingRotation(v72, v71)

            local v73 = Workspace:Blockcast(CFrame.new(v71, v71 + LookVector), Vector3.new(0.5, 10, 0.1), LookVector * 20, v5)
            local v74 = if v73 then v71 + LookVector * (v73.Distance - 0.03) else Vector3.new(0, 0, 0)

            if v62 ~= nil then
                local _ = (v62 - (v66 or Vector3.new(0, 0, 0))).Magnitude
            end

            if v70 ~= nil then
                v70 = (v70 - (v74 or Vector3.new(0, 0, 0))).Magnitude
            end

            if v70 == nil then
                v70 = 0
            end

            local v75 = if v62 == nil then v62 else v62 + LookVector * (v70 / 2)

            if v75 == nil then
                v75 = Vector3.new(0, 0, 0)
            end

            if v62 ~= nil then
                v62 += v7 * (v70 / 2)
            end

            if v62 == nil then
                v62 = Vector3.new(0, 0, 0)
            end

            local v78 = if v66 == nil then v66 else v66 + LookVector * (v70 / 2)

            if v78 == nil then
                v78 = Vector3.new(0, 0, 0)
            end

            if v66 ~= nil then
                v66 += v7 * (v70 / 2)
            end

            if v66 == nil then
                v66 = Vector3.new(0, 0, 0)
            end

            if v75 ~= Vector3.new(0, 0, 0) then
                table.insert(t5, v75)
            end

            if v62 ~= Vector3.new(0, 0, 0) then
                table.insert(t5, v62)
            end

            if v66 ~= Vector3.new(0, 0, 0) then
                table.insert(t5, v66)
            end

            if v78 ~= Vector3.new(0, 0, 0) then
                table.insert(t5, v78)
            end

            n3 += 0.5
        end

        local v81 = false
        local n4 = 0

        while true do
            if v81 then
                n4 += 1
            else
                v81 = true
            end

            if not (n4 < #t5) then
                break
            end

            local v82 = t5[n4 + 1]
            local v83 = t5[n4 + 1 + 1]

            if v82 ~= nil and v83 ~= nil then
                local v84 = CFrame.new(v82, v83)
                local v86 = make("Part", {
                    Name = "MummyKillEffect_Part",
                    Size = Vector3.new(0.1, 0.1, 0.1),
                    Anchored = true,
                    CanCollide = false,
                    CanTouch = false,
                    CanQuery = false,
                    Transparency = 1,
                    CFrame = CFrameUtil.rotateCframeLocalDegrees(v84, (Vector3.new(0, 0, 90))),
                    Parent = v4
                })

                v3:GiveTask(v86)

                local clone = v86:Clone()

                clone.Parent = v4
                v3:GiveTask(clone)

                local v87 = make("Attachment", {
                    Parent = v86
                })

                v3:GiveTask(v87)

                local v88 = make("Attachment", {
                    Parent = clone
                })

                v3:GiveTask(v88)
                v3:GiveTask((make("Beam", {
                    Name = "MummyKillEffect_BandageBeam",
                    Width0 = 0.75,
                    Width1 = 0.75,
                    FaceCamera = false,
                    Segments = 2,
                    TextureSpeed = 0,
                    Attachment0 = v87,
                    Attachment1 = v88,
                    Transparency = NumberSequence.new(0),
                    Color = v13,
                    Texture = BedwarsImageId.MUMMY_BANDAGE_TEXTURE,
                    Parent = v4
                })))

                local v91 = default((v82 - v83).Magnitude / 60, InQuad, function(p8) -- line: 663
                    -- upvalues: v82 (copy), v83 (copy), clone (copy)
                    clone.Position = v82:Lerp(v83, p8)
                end, 0, 1)

                v3:GiveTask(function() -- line: 666
                    -- upvalues: v91 (copy)
                    return v91:Cancel()
                end)
                v91:Play():Wait()
            end
        end

        v11 = true
    end)

    v3:GiveTask(function() -- line: 674
        -- upvalues: v56 (copy)
        return v56:cancel()
    end)
    task.delay(10, function() -- line: 677
        -- upvalues: v3 (copy)
        v3:DoCleaning()
    end)

    return v3
end

return self
