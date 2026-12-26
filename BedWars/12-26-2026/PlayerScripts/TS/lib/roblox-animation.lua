-- https://lua.expert

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local function setupAnims(p1, p2) -- line: 6
    -- upvalues: Players (copy), Workspace (copy)
    local v1 = p1:WaitForChild("Humanoid", 5)

    if v1 ~= nil then
        local v2 = "Standing"
        local ScaleDampeningPercent = p2:FindFirstChild("ScaleDampeningPercent")
        local v3 = ""
        local v4, track, v5
        local n1 = 1
        local track2, v6
        local t1 = {}
        local t2 = {}
        local t3 = {
            idle = {
                {
                    id = "http://www.roblox.com/asset/?id=507766666",
                    weight = 1
                },
                {
                    id = "http://www.roblox.com/asset/?id=507766951",
                    weight = 1
                },
                {
                    id = "http://www.roblox.com/asset/?id=507766388",
                    weight = 9
                }
            },
            walk = {
                {
                    id = "http://www.roblox.com/asset/?id=507777826",
                    weight = 10
                }
            },
            run = {
                {
                    id = "http://www.roblox.com/asset/?id=507767714",
                    weight = 10
                }
            },
            swim = {
                {
                    id = "http://www.roblox.com/asset/?id=507784897",
                    weight = 10
                }
            },
            swimidle = {
                {
                    id = "http://www.roblox.com/asset/?id=507785072",
                    weight = 10
                }
            },
            jump = {
                {
                    id = "http://www.roblox.com/asset/?id=507765000",
                    weight = 10
                }
            },
            fall = {
                {
                    id = "http://www.roblox.com/asset/?id=507767968",
                    weight = 10
                }
            },
            climb = {
                {
                    id = "http://www.roblox.com/asset/?id=507765644",
                    weight = 10
                }
            },
            sit = {
                {
                    id = "http://www.roblox.com/asset/?id=2506281703",
                    weight = 10
                }
            },
            toolnone = {
                {
                    id = "http://www.roblox.com/asset/?id=507768375",
                    weight = 10
                }
            },
            toolslash = {
                {
                    id = "http://www.roblox.com/asset/?id=522635514",
                    weight = 10
                }
            },
            toollunge = {
                {
                    id = "http://www.roblox.com/asset/?id=522638767",
                    weight = 10
                }
            },
            wave = {
                {
                    id = "http://www.roblox.com/asset/?id=507770239",
                    weight = 10
                }
            },
            point = {
                {
                    id = "http://www.roblox.com/asset/?id=507770453",
                    weight = 10
                }
            },
            dance = {
                {
                    id = "http://www.roblox.com/asset/?id=507771019",
                    weight = 10
                },
                {
                    id = "http://www.roblox.com/asset/?id=507771955",
                    weight = 10
                },
                {
                    id = "http://www.roblox.com/asset/?id=507772104",
                    weight = 10
                }
            },
            dance2 = {
                {
                    id = "http://www.roblox.com/asset/?id=507776043",
                    weight = 10
                },
                {
                    id = "http://www.roblox.com/asset/?id=507776720",
                    weight = 10
                },
                {
                    id = "http://www.roblox.com/asset/?id=507776879",
                    weight = 10
                }
            },
            dance3 = {
                {
                    id = "http://www.roblox.com/asset/?id=507777268",
                    weight = 10
                },
                {
                    id = "http://www.roblox.com/asset/?id=507777451",
                    weight = 10
                },
                {
                    id = "http://www.roblox.com/asset/?id=507777623",
                    weight = 10
                }
            },
            laugh = {
                {
                    id = "http://www.roblox.com/asset/?id=507770818",
                    weight = 10
                }
            },
            cheer = {
                {
                    id = "http://www.roblox.com/asset/?id=507770677",
                    weight = 10
                }
            }
        }
        local t4 = {
            wave = false,
            point = false,
            dance = true,
            dance2 = true,
            dance3 = true,
            laugh = false,
            cheer = false
        }

        math.randomseed(tick())

        function findExistingAnimationInSet(p3, p4) -- line: 121
            if p3 == nil or p4 == nil then
                return 0
            end

            for i = 1, p3.count do
                if p3[i].anim.AnimationId == p4.AnimationId then
                    return i
                end
            end

            return 0
        end

        function configureAnimationSet(p5, p6) -- line: 135
            -- upvalues: p2 (copy), v1 (copy), t1 (copy), t2 (copy)
            if t2[p5] ~= nil then
                for _, v7 in pairs(t2[p5].connections) do
                    v7:disconnect()
                end
            end

            t2[p5] = {}
            t2[p5].count = 0
            t2[p5].totalWeight = 0
            t2[p5].connections = {}

            local v8 = true

            local function v9() -- line: 148
                -- upvalues: v8 (ref)
                v8 = game:GetService("StarterPlayer").AllowCustomAnimations
            end

            if not pcall(v9) then
                v8 = true
            end

            local v10 = p2:FindFirstChild(p5)

            if v8 and v10 ~= nil then
                table.insert(t2[p5].connections, v10.ChildAdded:connect(function(_) -- line: 156
                    -- upvalues: p5 (copy), p6 (copy)
                    configureAnimationSet(p5, p6)
                end))
                table.insert(t2[p5].connections, v10.ChildRemoved:connect(function(_) -- line: 157
                    -- upvalues: p5 (copy), p6 (copy)
                    configureAnimationSet(p5, p6)
                end))

                for _, child in pairs(v10:GetChildren()) do
                    if child:IsA("Animation") then
                        local Weight = child:FindFirstChild("Weight")
                        local v13 = if Weight == nil then 1 else Weight.Value

                        t2[p5].count = t2[p5].count + 1

                        local count = t2[p5].count

                        t2[p5][count] = {}
                        t2[p5][count].anim = child
                        t2[p5][count].weight = v13
                        t2[p5].totalWeight = t2[p5].totalWeight + t2[p5][count].weight
                        table.insert(t2[p5].connections, child.Changed:connect(function(_) -- line: 173
                            -- upvalues: p5 (copy), p6 (copy)
                            configureAnimationSet(p5, p6)
                        end))
                        table.insert(t2[p5].connections, child.ChildAdded:connect(function(_) -- line: 174
                            -- upvalues: p5 (copy), p6 (copy)
                            configureAnimationSet(p5, p6)
                        end))
                        table.insert(t2[p5].connections, child.ChildRemoved:connect(function(_) -- line: 175
                            -- upvalues: p5 (copy), p6 (copy)
                            configureAnimationSet(p5, p6)
                        end))
                    end
                end
            end

            if t2[p5].count <= 0 then
                for v17, v18 in pairs(p6) do
                    t2[p5][v17] = {}
                    t2[p5][v17].anim = Instance.new("Animation")
                    t2[p5][v17].anim.Name = p5
                    t2[p5][v17].anim.AnimationId = v18.id
                    t2[p5][v17].weight = v18.weight
                    t2[p5].count = t2[p5].count + 1
                    t2[p5].totalWeight = t2[p5].totalWeight + v18.weight
                end
            end

            for _, v19 in pairs(t2) do
                for i = 1, v19.count do
                    if t1[v19[i].anim.AnimationId] == nil then
                        v1:LoadAnimation(v19[i].anim)
                        t1[v19[i].anim.AnimationId] = true
                    end
                end
            end
        end

        function configureAnimationSetOld(p12, p13) -- line: 206
            -- upvalues: p2 (copy), v1 (copy), t2 (copy)
            if t2[p12] ~= nil then
                for _, v20 in pairs(t2[p12].connections) do
                    v20:disconnect()
                end
            end

            t2[p12] = {}
            t2[p12].count = 0
            t2[p12].totalWeight = 0
            t2[p12].connections = {}

            local v21 = true

            local function v22() -- line: 219
                -- upvalues: v21 (ref)
                v21 = game:GetService("StarterPlayer").AllowCustomAnimations
            end

            if not pcall(v22) then
                v21 = true
            end

            local v23 = p2:FindFirstChild(p12)

            if v21 and v23 ~= nil then
                table.insert(t2[p12].connections, v23.ChildAdded:connect(function(_) -- line: 227
                    -- upvalues: p12 (copy), p13 (copy)
                    configureAnimationSet(p12, p13)
                end))
                table.insert(t2[p12].connections, v23.ChildRemoved:connect(function(_) -- line: 228
                    -- upvalues: p12 (copy), p13 (copy)
                    configureAnimationSet(p12, p13)
                end))

                local n2 = 1

                for _, child in pairs(v23:GetChildren()) do
                    if child:IsA("Animation") then
                        table.insert(t2[p12].connections, child.Changed:connect(function(_) -- line: 232
                            -- upvalues: p12 (copy), p13 (copy)
                            configureAnimationSet(p12, p13)
                        end))
                        t2[p12][n2] = {}
                        t2[p12][n2].anim = child

                        local Weight = child:FindFirstChild("Weight")

                        if Weight ~= nil then
                            t2[p12][n2].weight = Weight.Value
                        else
                            t2[p12][n2].weight = 1
                        end

                        t2[p12].count = t2[p12].count + 1
                        t2[p12].totalWeight = t2[p12].totalWeight + t2[p12][n2].weight
                        n2 += 1
                    end
                end
            end

            if t2[p12].count <= 0 then
                for v27, v28 in pairs(p13) do
                    t2[p12][v27] = {}
                    t2[p12][v27].anim = Instance.new("Animation")
                    t2[p12][v27].anim.Name = p12
                    t2[p12][v27].anim.AnimationId = v28.id
                    t2[p12][v27].weight = v28.weight
                    t2[p12].count = t2[p12].count + 1
                    t2[p12].totalWeight = t2[p12].totalWeight + v28.weight
                end
            end

            for _, v29 in pairs(t2) do
                for i = 1, v29.count do
                    v1:LoadAnimation(v29[i].anim)
                end
            end
        end

        function scriptChildModified(p17) -- line: 271
            -- upvalues: t3 (copy)
            local v30 = t3[p17.Name]

            if v30 ~= nil then
                configureAnimationSet(p17.Name, v30)
            end
        end

        p2.ChildAdded:connect(scriptChildModified)
        p2.ChildRemoved:connect(scriptChildModified)

        for v31, v32 in pairs(t3) do
            configureAnimationSet(v31, v32)
        end

        local v33 = "None"
        local n3 = 0
        local n4 = 0
        local v34 = false

        function stopAllAnimations() -- line: 302
            -- upvalues: v3 (ref), v4 (ref), track (ref), v5 (ref), track2 (ref), v6 (ref), t4 (copy)
            local v35 = v3

            if t4[v35] ~= nil and t4[v35] == false then
                v35 = "idle"
            end

            v3 = ""
            v4 = nil

            if v5 ~= nil then
                v5:disconnect()
            end

            if track ~= nil then
                track:Stop()
                track:Destroy()
                track = nil
            end

            if v6 ~= nil then
                v6:disconnect()
            end

            if track2 ~= nil then
                track2:Stop()
                track2:Destroy()
                track2 = nil
            end

            return v35
        end

        function getHeightScale() -- line: 341
            -- upvalues: p2 (copy), v1 (copy), ScaleDampeningPercent (ref)
            if not v1 or not v1.AutomaticScalingEnabled then
                return 1
            end

            local v36 = v1.HipHeight / 2

            if ScaleDampeningPercent == nil then
                ScaleDampeningPercent = p2:FindFirstChild("ScaleDampeningPercent")
            end

            if ScaleDampeningPercent ~= nil then
                v36 = 1 + (v1.HipHeight - 2) * ScaleDampeningPercent.Value / 2
            end

            return v36
        end

        local function rootMotionCompensation(p18) -- line: 359
            return p18 * 1.25 / getHeightScale()
        end

        local function setRunSpeed(p19) -- line: 367
            -- upvalues: track (ref), track2 (ref)
            local v37 = p19 * 1.25 / getHeightScale()
            local v38 = v37 / 0.5
            local v39 = v37 / 1
            local v40, v41

            if v37 <= 0.5 then
                v40 = 1
                v41 = 1E-04
            elseif v37 < 1 then
                v41 = (v37 - 0.5) / 0.5
                v40 = 1 - v41
                v38 = 1
                v39 = 1
            else
                v40 = 1E-04
                v41 = 1
            end

            track:AdjustWeight(v40)
            track2:AdjustWeight(v41)
            track:AdjustSpeed(v38)
            track2:AdjustSpeed(v39)
        end

        function setAnimationSpeed(p20) -- line: 394
            -- upvalues: v3 (ref), track (ref), n1 (ref), setRunSpeed (copy)
            if v3 == "walk" then
                setRunSpeed(p20)
            elseif p20 ~= n1 then
                n1 = p20
                track:AdjustSpeed(n1)
            end
        end

        function keyFrameReachedFunc(p21) -- line: 405
            -- upvalues: v1 (copy), v3 (ref), track (ref), n1 (ref), track2 (ref), t4 (copy)
            if p21 ~= "End" then
                return
            end

            if v3 == "walk" then
                track2.TimePosition = 0
                track.TimePosition = 0
            else
                local v43 = v3

                if t4[v43] ~= nil and t4[v43] == false then
                    v43 = "idle"
                end

                local v44 = n1

                playAnimation(v43, 0.15, v1)
                setAnimationSpeed(v44)
            end
        end

        function rollAnimation(p22) -- line: 443
            -- upvalues: t2 (copy)
            local v45 = math.random(1, t2[p22].totalWeight)
            local n5 = 1

            while t2[p22][n5].weight < v45 do
                v45 -= t2[p22][n5].weight
                n5 += 1
            end

            return n5
        end

        local function switchToAnim(p23, p24, p25, p26) -- line: 454
            -- upvalues: v3 (ref), v4 (ref), track (ref), v5 (ref), n1 (ref), track2 (ref), v6 (ref), t2 (copy)
            if p23 == v4 then
                return
            end

            if track ~= nil then
                track:Stop(p25)
                track:Destroy()
            end

            if track2 ~= nil then
                track2:Stop(p25)
                track2:Destroy()
            end

            n1 = 1
            track = p26:LoadAnimation(p23)

            local track3 = track

            track3.Priority = Enum.AnimationPriority.Core
            track:Play(p25)
            v3 = p24
            v4 = p23

            if v5 ~= nil then
                v5:disconnect()
            end

            v5 = track.KeyframeReached:connect(keyFrameReachedFunc)

            if p24 ~= "walk" then
                return
            end

            local run = rollAnimation("run")

            track2 = p26:LoadAnimation(t2.run[run].anim)

            local track4 = track2

            track4.Priority = Enum.AnimationPriority.Core
            track2:Play(p25)

            if v6 ~= nil then
                v6:disconnect()
            end

            v6 = track2.KeyframeReached:connect(keyFrameReachedFunc)
        end

        function playAnimation(p27, p28, p29) -- line: 505
            -- upvalues: t2 (copy), v34 (ref), switchToAnim (copy)
            local v46 = rollAnimation(p27)

            switchToAnim(t2[p27][v46].anim, p27, p28, p29)
            v34 = false
        end

        function playEmote(p30, p31, p32) -- line: 513
            -- upvalues: v34 (ref), switchToAnim (copy)
            switchToAnim(p30, p30.Name, p31, p32)
            v34 = true
        end

        local v47 = ""
        local track3, anim, v48

        function toolKeyFrameReachedFunc(p33) -- line: 526
            -- upvalues: v1 (copy), v47 (ref)
            if p33 == "End" then
                playToolAnimation(v47, 0, v1)
            end
        end

        function playToolAnimation(p34, p35, p36, p37) -- line: 533
            -- upvalues: t2 (copy), v47 (ref), track3 (ref), anim (ref), v48 (ref)
            local v49 = rollAnimation(p34)
            local anim2 = t2[p34][v49].anim

            if anim == anim2 then
                return
            end

            local v50

            if track3 ~= nil then
                track3:Stop()
                v50 = 0
                track3:Destroy()
            else
                v50 = p35
            end

            track3 = p36:LoadAnimation(anim2)

            if p37 then
                track3.Priority = p37
            end

            track3:Play(v50)
            v47 = p34
            anim = anim2
            v48 = track3.KeyframeReached:connect(toolKeyFrameReachedFunc)
        end

        function stopToolAnimations() -- line: 560
            -- upvalues: v47 (ref), track3 (ref), anim (ref), v48 (ref)
            local v51 = v47

            if v48 ~= nil then
                v48:disconnect()
            end

            v47 = ""
            anim = nil

            if track3 ~= nil then
                track3:Stop()
                track3:Destroy()
                track3 = nil
            end

            return v51
        end

        function onRunning(p38) -- line: 582
            -- upvalues: v1 (copy), v2 (ref), v3 (ref), t4 (copy), v34 (ref)
            if p38 > 0.75 then
                playAnimation("walk", 0.2, v1)
                setAnimationSpeed(p38 / 16)
                v2 = "Running"
            elseif t4[v3] == nil and not v34 then
                playAnimation("idle", 0.2, v1)
                v2 = "Standing"
            end
        end

        function onDied() -- line: 599
            -- upvalues: v2 (ref)
            v2 = "Dead"
        end

        function onJumping() -- line: 603
            -- upvalues: v1 (copy), v2 (ref), n4 (ref)
            playAnimation("jump", 0.1, v1)
            n4 = 0.31
            v2 = "Jumping"
        end

        function onClimbing(p39) -- line: 609
            -- upvalues: v1 (copy), v2 (ref)
            playAnimation("climb", 0.1, v1)
            setAnimationSpeed(p39 / 5)
            v2 = "Climbing"
        end

        function onGettingUp() -- line: 616
            -- upvalues: v2 (ref)
            v2 = "GettingUp"
        end

        function onFreeFall() -- line: 620
            -- upvalues: v1 (copy), v2 (ref), n4 (ref)
            if n4 <= 0 then
                playAnimation("fall", 0.2, v1)
            end

            v2 = "FreeFall"
        end

        function onFallingDown() -- line: 627
            -- upvalues: v2 (ref)
            v2 = "FallingDown"
        end

        function onSeated() -- line: 631
            -- upvalues: v2 (ref)
            v2 = "Seated"
        end

        function onPlatformStanding() -- line: 635
            -- upvalues: v2 (ref)
            v2 = "PlatformStanding"
        end

        function onSwimming(p40) -- line: 642
            -- upvalues: v1 (copy), v2 (ref)
            if not (p40 > 1) then
                playAnimation("swimidle", 0.4, v1)
                v2 = "Standing"

                return
            end

            playAnimation("swim", 0.4, v1)
            setAnimationSpeed(p40 / 10)
            v2 = "Swimming"
        end

        function animateTool() -- line: 654
            -- upvalues: v1 (copy), v33 (ref)
            if v33 == "None" then
                playToolAnimation("toolnone", 0.1, v1, Enum.AnimationPriority.Idle)
            elseif v33 == "Slash" then
                playToolAnimation("toolslash", 0, v1, Enum.AnimationPriority.Action)
            elseif v33 == "Lunge" then
                playToolAnimation("toollunge", 0, v1, Enum.AnimationPriority.Action)
            end
        end

        function getToolAnim(p41) -- line: 671
            for _, child in ipairs(p41:GetChildren()) do
                if child.Name == "toolanim" and child.className == "StringValue" then
                    return child
                end
            end

            return nil
        end

        local n6 = 0

        function stepAnimate(p42) -- line: 682
            -- upvalues: p1 (copy), v1 (copy), v2 (ref), v33 (ref), n3 (ref), n4 (ref), anim (ref), n6 (ref)
            local v52 = p42 - n6

            n6 = p42

            if n4 > 0 then
                n4 -= v52
            end

            if v2 == "FreeFall" and n4 <= 0 then
                playAnimation("fall", 0.2, v1)

                local Tool = p1:FindFirstChildOfClass("Tool")

                if Tool and Tool:FindFirstChild("Handle") then
                    local v53 = getToolAnim(Tool)

                    if v53 then
                        v33 = v53.Value
                        v53.Parent = nil
                        n3 = p42 + 0.3
                    end

                    if n3 < p42 then
                        n3 = 0
                        v33 = "None"
                    end

                    animateTool()
                else
                    stopToolAnimations()
                    v33 = "None"
                    anim = nil
                    n3 = 0
                end
            elseif v2 == "Seated" then
                playAnimation("sit", 0.5, v1)
            else
                if v2 == "Running" then
                    playAnimation("walk", 0.2, v1)
                elseif v2 == "Dead" or v2 == "GettingUp" or v2 == "FallingDown" or v2 == "Seated" or v2 == "PlatformStanding" then
                    stopAllAnimations()
                end

                local Tool = p1:FindFirstChildOfClass("Tool")

                if Tool and Tool:FindFirstChild("Handle") then
                    local v55 = getToolAnim(Tool)

                    if v55 then
                        v33 = v55.Value
                        v55.Parent = nil
                        n3 = p42 + 0.3
                    end

                    if n3 < p42 then
                        n3 = 0
                        v33 = "None"
                    end

                    animateTool()
                else
                    stopToolAnimations()
                    v33 = "None"
                    anim = nil
                    n3 = 0
                end
            end
        end

        local t5 = {}

        table.insert(t5, v1.Died:connect(onDied))
        table.insert(t5, v1.Running:connect(onRunning))
        table.insert(t5, v1.Jumping:connect(onJumping))
        playAnimation("idle", 0.1, v1)
        v2 = "Standing"

        local v57 = true

        task.defer(function() -- line: 759
            -- upvalues: p1 (copy), v57 (ref)
            while p1.Parent ~= nil and v57 == true do
                local _, v58 = wait(0.1)

                stepAnimate(v58)
            end
        end)

        return function() -- line: 766
            -- upvalues: t5 (copy), v57 (ref)
            v57 = false

            for _, v59 in pairs(t5) do
                v59:Disconnect()
            end
        end
    end

    local v60 = Players:GetPlayerFromCharacter(p1) or Players:FindFirstChild(p1.Name)

    if v60 and v60.Character ~= p1 then
        return
    end

    if p1:IsDescendantOf(Workspace) then
        warn(string.format("Timed out waiting for Humanoid under %s", p1:GetFullName()))
    end
end

return setupAnims
