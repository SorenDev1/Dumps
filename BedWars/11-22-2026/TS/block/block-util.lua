-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local CollectableEntityBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "collectable-entity-balance").CollectableEntityBalance
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "surface-block-cache")
local findRandomSurfaceBlock, getSurfaceBlockCount = v1.findRandomSurfaceBlock, v1.getSurfaceBlockCount
local v2 = RuntimeLib.async(function(p1, p2, p3, p4) -- line: 21
    -- upvalues: BlockEngine (copy), findRandomSurfaceBlock (copy)
    if if p2 == nil then p2 else #p2 == 0 then
        error("Could not find any map blocks matching the requested block types")
    end

    local v3 = if p1 then BlockEngine:getHandlerRegistry():getHandler(p1) else nil
    local v4 = findRandomSurfaceBlock(function(p5, p6) -- line: 30
        -- upvalues: p2 (copy), p3 (copy), p4 (copy), v3 (copy), BlockEngine (copy)
        local v5 = p5:getBlockAt(p6)
        local v6 = p6 + Vector3.new(0, 1, 0)
        local v7

        if not v5 or p5:getBlockAt(v6) then
            return false
        else
            v7 = p2

            if p2 then
                local Name = v5.Name

                v7 = table.find(p2, Name) == nil
            end
        end

        if v7 then
            return false
        end

        local v9 = p3 and v5:GetAttribute("PlacedByUserId")

        if v9 ~= 0 and v9 == v9 and v9 then
            return false
        end

        if v3 then
            for _, v10 in v3:getPlacementPositions(v6, 0) do
                if p5:getBlockAt(v10) then
                    return false
                end
            end
        end

        if p4 then
            return (p4(BlockEngine:getWorldPosition(v6)))
        end

        return true
    end)

    if not v4 then
        error("Could not find a valid position above the available map blocks")
    end

    return BlockEngine:getWorldPosition(v4 + Vector3.new(0, 1, 0))
end)

local function getKitSurfaceMapBlockMultiplier() -- line: 68
    -- upvalues: CollectableEntityBalance (copy), getSurfaceBlockCount (copy)
    return (math.clamp(math.sqrt(getSurfaceBlockCount() / CollectableEntityBalance.REFERENCE_SURFACE_BLOCK_COUNT), CollectableEntityBalance.MIN_MAP_SPAWN_MULTIPLIER, CollectableEntityBalance.MAX_MAP_SPAWN_MULTIPLIER))
end

local function getAllMapBlocks(p7, p8) -- line: 72
    -- upvalues: KnitServer (copy)
    local v13 = KnitServer.Services.MapService:getWorldsFolder()

    if not v13 then
        return {}
    end

    local Children = v13:GetChildren()

    local function v14(p9, p10) -- line: 78
        -- upvalues: p7 (copy), p8 (copy)
        local v15

        if p7 then
            local Name = p10.Name

            v15 = table.find(p7, Name) == nil
        else
            v15 = p7
        end

        if not v15 then
            local function v16(p11) -- line: 88
                -- upvalues: p9 (copy), p8 (copy)
                local v17 = p8 ~= nil

                if v17 then
                    local Name = p11.Name

                    v17 = table.find(p8, Name) == nil
                end

                if v17 then
                    return nil
                end

                table.insert(p9, p11)
            end

            for v18, child in (p10.Blocks:GetChildren()) do
                local _ = v18 - 1
                local v19 = p8 ~= nil

                if v19 then
                    local Name = child.Name

                    v19 = table.find(p8, Name) == nil
                end

                if not v19 then
                    table.insert(p9, child)
                end
            end

            for v20, child in (p10.BreakableBlocks:GetChildren()) do
                local _ = v20 - 1
                local v21 = p8 ~= nil

                if v21 then
                    local Name = child.Name

                    v21 = table.find(p8, Name) == nil
                end

                if not v21 then
                    table.insert(p9, child)
                end
            end
        end

        return p9
    end

    local v22 = {}

    for i = 1, #Children do
        v22 = v14(v22, Children[i], i - 1, Children)
    end

    return v22
end

local v23 = RuntimeLib.async(function(p12, p13, p14, p15, p16, p17) -- line: 139
    -- upvalues: BlockEngine (copy), RunService (copy), v2 (copy)
    local v24 = if p14 == nil then 3 else p14
    local n1 = 0
    local v25

    while v25 == nil do
        if v24 <= n1 then
            if p17 then
                return v2()
            end

            error("Could not find a block nearby")
        end

        n1 += 1
        debug.profilebegin("getNearbyAboveRandomBlock")

        local v26 = if p15 == nil then p15 else p15.X
        local v27 = if v26 ~= 0 and v26 == v26 and v26 then math.random(-p15.X, p15.X) else math.random(-p13, p13)
        local v28 = if p15 == nil then p15 else p15.Y
        local v29 = if v28 ~= 0 and v28 == v28 and v28 then math.random(-p15.Y, p15.Y) else math.random(-p13, p13)
        local v30 = if p15 == nil then p15 else p15.Z
        local v32 = p12 + Vector3.new(v27, v29, if v30 ~= 0 and v30 == v30 and v30 then math.random(-p15.Z, p15.Z) else math.random(-p13, p13))
        local v33

        if BlockEngine:getStore():getBlockAt(v32) then
            local v34 = v32 + Vector3.new(0, 1, 0)

            if BlockEngine:getStore():getBlockAt(v34) ~= nil then
                v34 = v25
            end

            if p16 == 0 or p16 ~= p16 or not p16 or not ((p12 - v32).Magnitude <= p16) then
                v33 = v34
            end
        else
            v33 = v25
        end

        debug.profileend()

        if v33 ~= nil then
            return BlockEngine:getWorldPosition(v33)
        end

        v25 = v33
        RunService.Heartbeat:Wait()
    end

    if p17 then
        return v2()
    end

    error("Could not find a block nearby")
end)

local function isSurfaceBlock(p18) -- line: 201
    -- upvalues: BlockEngine (copy)
    local v35 = p18 - Vector3.new(0, 1, 0)
    local v36 = BlockEngine:getStore():getBlockAt(p18)
    local v37 = BlockEngine:getStore():getBlockAt(v35)

    if v36 == nil then
        return v37 ~= nil
    end

    return false
end

local function findSurfacePosition(p19, p20, p21, p22, p23) -- line: 222
    -- upvalues: BlockEngine (copy)
    local v38 = p23
    local v39 = if p20 == nil then 10 else p20

    if p23 == nil then
        v38 = 1
    end

    local function v40(p24) -- line: 229
        -- upvalues: v38 (ref), p19 (copy), BlockEngine (copy)
        local v41 = -v38
        local v42 = false

        while true do
            if v42 then
                v41 += 1
            else
                v42 = true
            end

            if not (v41 <= v38) then
                return nil
            end

            local v43 = -v38
            local v44 = false

            while true do
                if v44 then
                    v43 += 1
                else
                    v44 = true
                end

                if v43 <= v38 then
                    local v47 = p19 + Vector3.new(v41, p24 * 3, v43)
                    local v48 = BlockEngine:getBlockPosition(v47)
                    local v49 = BlockEngine:getWorldPosition(v48).Y - 1.5
                    local v50 = v48 - Vector3.new(0, 1, 0)
                    local v51 = BlockEngine:getStore():getBlockAt(v48)
                    local v52 = BlockEngine:getStore():getBlockAt(v50)

                    if v51 == nil and v52 ~= nil then
                        return (Vector3.new(v47.X, v49, v47.Z))
                    end

                    continue
                end

                break
            end
        end
    end

    local v53 = v40(0)

    if v53 then
        return v53
    end

    local n2 = 1
    local v54 = false
    local v55

    while true do
        if v54 then
            n2 += 1
        else
            v54 = true
        end

        if not (n2 <= v39) then
            return nil
        end

        local v56 = if p22 == nil then v39 else p22
        local v57

        if n2 <= v56 then
            v55 = v40(-n2)

            if v55 then
                break
            else
                v57 = if p21 ~= nil then p21 else v39
            end
        else
            v57 = if p21 ~= nil then p21 else v39
        end

        local v58 = n2 <= v57
        local v59 = if v58 then v40(n2) else nil

        if v58 and v59 then
            return v59
        end
    end

    return v55
end

local function getClosestBlockReferenceBelowWorldPosition(p25, p26) -- line: 312
    -- upvalues: BlockEngine (copy)
    local v60 = BlockEngine:getBlockPosition(p25)
    local n3 = 0
    local v61 = false
    local v62

    repeat
        if v61 then
            n3 += 1
        else
            v61 = true
        end

        if not (n3 < p26) then
            return nil
        end

        v62 = Vector3.new(v60.X, v60.Y - n3, v60.Z)
    until BlockEngine:getStore():getBlockAt(v62) ~= nil

    return {
        blockPosition = v62
    }
end

local function getClosestBlockAboveWorldPosition(p27, p28) -- line: 337
    -- upvalues: BlockEngine (copy)
    local v64 = BlockEngine:getBlockPosition(p27)
    local n4 = 0
    local v65 = false
    local v66

    repeat
        if v65 then
            n4 += 1
        else
            v65 = true
        end

        if not (n4 < p28) then
            return nil
        end

        local v68 = Vector3.new(v64.X, v64.Y + n4, v64.Z)

        v66 = BlockEngine:getStore():getBlockAt(v68)
    until v66 ~= nil

    return v66
end

local function getClosestBlockSurfacePointBelowWorldPosition(p29, p30) -- line: 360
    -- upvalues: BlockEngine (copy)
    local v69 = BlockEngine:getBlockPosition(p29)
    local n5 = 0
    local v70 = false
    local v71

    repeat
        if v70 then
            n5 += 1
        else
            v70 = true
        end

        if not (n5 < p30) then
            return nil
        end

        local v73 = Vector3.new(v69.X, v69.Y - n5 + 1, v69.Z)

        v71 = BlockEngine:getStore():getBlockAt(v73)
    until v71 ~= nil

    local v75 = BlockEngine:getWorldPosition((Vector3.new(v69.X, v69.Y - n5 + 1, v69.Z))).Y + v71.Size.Y / 2

    return (Vector3.new(p29.X, v75, p29.Z))
end

local function getBlockInstanceFromBlockRef(p31) -- line: 386
    -- upvalues: BlockEngine (copy)
    return BlockEngine:getStore():getBlockAt(p31.blockPosition)
end

local function getBlockReferenceFromBlockInstance(p32) -- line: 389
    -- upvalues: BlockEngine (copy)
    return {
        blockPosition = BlockEngine:getBlockPosition(p32.Position)
    }
end

local function getDistanceFromWorldPositionToClosestBed(p33) -- line: 394
    -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy)
    local v76 = if RunService:IsServer() then KnitServer.Services.BedwarsService:getBeds() else KnitClient.Controllers.BedwarsController:getAllBeds()

    if #v76 == 0 then
        return nil
    end

    local Magnitude = (p33 - v76[1].Position).Magnitude

    if #v76 == 1 then
        return Magnitude
    end

    local n6 = 1
    local v77 = false

    while true do
        if v77 then
            n6 += 1
        else
            v77 = true
        end

        if not (n6 < #v76) then
            break
        end

        local Magnitude2 = (p33 - v76[n6 + 1].Position).Magnitude

        if not (Magnitude2 < Magnitude) then
            Magnitude2 = Magnitude
        end

        Magnitude = Magnitude2
    end

    return Magnitude
end

local function snapBlockRotation(p34) -- line: 436
    local v78 = p34 % 360

    if v78 < 0 then
        v78 += 360
    end

    local t1 = {
        0, 90, 180, 270, 360
    }
    local v79 = t1[1]
    local v81 = math.abs(v78 - v79)
    local n7 = 1
    local v82 = false

    while true do
        if v82 then
            n7 += 1
        else
            v82 = true
        end

        if not (n7 < #t1) then
            break
        end

        local v84 = math.abs(v78 - t1[n7 + 1])
        local v85

        if v84 < v81 then
            v85 = t1[n7 + 1]
        else
            v84 = v81
            v85 = v79
        end

        v81 = v84
        v79 = v85
    end

    return v79
end

local function getAllBlockReferencesBelowBlockPosition(p35, p36, p37, p38) -- line: 467
    -- upvalues: BlockEngine (copy)
    local v86 = if p36 == nil then 100 else p36
    local v87 = p38 == nil or p38
    local t2 = {}

    if p37 == nil then
        local n8 = 1
        local v88 = false

        while true do
            if v88 then
                n8 += 1
            else
                v88 = true
            end

            if not (n8 < v86) then
                return t2
            end

            local v89 = p35 - Vector3.new(0, n8, 0)

            if BlockEngine:getStore():getBlockAt(v89) ~= nil then
                table.insert(t2, {
                    blockPosition = v89
                })
            elseif not not v87 then
                break
            end
        end

        return t2
    end

    local n9 = 1
    local v90 = false

    while true do
        if v90 then
            n9 += 1
        else
            v90 = true
        end

        if n9 < v86 then
            local v91 = false
            local v92 = -p37
            local v93 = false

            while true do
                if v93 then
                    v92 += 1
                else
                    v93 = true
                end

                if v92 <= p37 then
                    local v94 = -p37
                    local v95 = false

                    while true do
                        if v95 then
                            v94 += 1
                        else
                            v95 = true
                        end

                        if not (v94 <= p37) then
                            break
                        end

                        local v96 = Vector3.new(v92, 0, v94)
                        local v97 = Vector3.new(0, n9, 0)
                        local v98 = p35 + v96 - v97

                        if BlockEngine:getStore():getBlockAt(v98) ~= nil then
                            local t4 = {
                                blockPosition = v98
                            }

                            v91 = true
                            table.insert(t2, t4)
                        end
                    end

                    continue
                end

                break
            end

            if v91 or not v87 then
                continue
            end
        end

        break
    end

    return t2
end

local function destroyAllBlocksBelowBlockPosition(p39, p40, p41) -- line: 568
    -- upvalues: BlockEngine (copy), getAllBlockReferencesBelowBlockPosition (copy)
    BlockEngine:bulkDestroyBlock((getAllBlockReferencesBelowBlockPosition(p39, if p40 == nil then 100 else p40, p41)))
end

local function getTopBlock(p42, p43) -- line: 575
    -- upvalues: BlockEngine (copy)
    local v101 = if p43 == nil then 5 else p43
    local n10 = 0
    local v102 = false

    while true do
        if v102 then
            n10 += 1
        else
            v102 = true
        end

        if not (n10 <= v101) then
            return nil
        end

        if BlockEngine:getStore():getBlockAt(p42) == nil then
            break
        end

        local _ = p42 + Vector3.new(0, 1, 0)
    end

    return p42
end

local function getBlockSpaceRegionContainingBlockPositions(p44) -- line: 602
    local n11 = 1e999
    local n12 = 1e999
    local n13 = 1e999
    local n14 = (-1e999)
    local n15 = (-1e999)
    local n16 = (-1e999)

    for _, v103 in p44 do
        n11 = math.min(n11, v103.X)
        n12 = math.min(n12, v103.Y)
        n13 = math.min(n13, v103.Z)
        n14 = math.max(n14, v103.X)
        n15 = math.max(n15, v103.Y)
        n16 = math.max(n16, v103.Z)
    end

    return {
        minX = n11,
        minY = n12,
        minZ = n13,
        maxX = n14,
        maxY = n15,
        maxZ = n16,
        center = Vector3.new((n11 + n14) / 2, (n12 + n15) / 2, (n13 + n16) / 2),
        size = Vector3.new(n14 - n11, n15 - n12, n16 - n13)
    }
end

local v111 = RuntimeLib.async(function(p45, p46, p47, p48, p49) -- line: 679
    -- upvalues: RuntimeLib (copy), BlockEngine (copy), Players (copy), v2 (copy)
    local v112 = if p47 == nil then 3 else p47
    local n17 = 0
    local v113 = false
    local v114

    while true do
        if v113 then
            n17 += 1
        else
            v113 = true
        end

        if n17 < v112 then
            local v115 = math.random(-p46, p46)
            local v116 = math.random(-p46, p46)
            local v117 = if p49 == 0 then p49 elseif p49 == p49 then p49 and v115 < p49 else p49

            if v117 ~= 0 and v117 == v117 and v117 then
                v115 = if not (v115 < 0) then p49 else -p49
            end

            local v118 = if p49 == 0 then p49 elseif p49 == p49 then p49 and v116 < p49 else p49

            if v118 ~= 0 and v118 == v118 and v118 then
                v116 = if not (v116 < 0) then p49 else -p49
            end

            local v119 = p45 + Vector3.new(v115, 0, v116)
            local v120 = RaycastParams.new()

            v120.CollisionGroup = "Blocks"
            v120.FilterType = Enum.RaycastFilterType.Exclude

            local Players2 = Players:GetPlayers()

            local function v121(p50) -- line: 726
                return p50.Character
            end

            local t5 = {}
            local n18 = 0

            for v122, player in Players2 do
                local _ = v122 - 1
                local Character = player.Character

                if Character ~= nil then
                    n18 += 1
                    t5[n18] = Character
                end
            end

            v120.FilterDescendantsInstances = t5

            local v123 = BlockEngine:serverRaycast(BlockEngine:getWorldPosition(v119), Vector3.new(0, 210, 0), v120) or BlockEngine:serverRaycast(BlockEngine:getWorldPosition(v119), Vector3.new(0, -210, 0), v120)

            if not v123 then
                continue
            end

            local v124 = 0

            v114 = BlockEngine:getBlockPosition(v123.Position)

            while true do
                local v125 = v114 - Vector3.new(0, 1, 0)
                local v126 = BlockEngine:getStore():getBlockAt(v114)
                local v127 = BlockEngine:getStore():getBlockAt(v125)

                if (v126 ~= nil or v127 == nil) and v124 < 50 then
                    v114 += Vector3.new(0, 1, 0)
                    v124 += 1
                    continue
                end

                break
            end

            break
        end

        if p48 then
            return BlockEngine:getBlockPosition(RuntimeLib.await(v2()))
        end

        return
    end

    return v114
end)

local function checkIfBlockIsInRaycast(p51, p52) -- line: 763
    -- upvalues: Workspace (copy)
    local v128 = RaycastParams.new()

    v128.CollisionGroup = "Blocks"
    v128.FilterDescendantsInstances = { Workspace.Map }
    v128.FilterType = Enum.RaycastFilterType.Include

    return not not Workspace:Raycast(p51, p52 - p51, v128)
end

local function isBlockInstanceAnImportantBlock(p53, p54, p55) -- line: 775
    local t6 = {
        "enchant-table",
        "bed",
        "squad-launcher",
        "chest",
        "altar-block",
        "broken-altar-block",
        "HealingFountain",
        "forge-block",
        "broken-enchant-table",
        "SnakeShrine"
    }

    if p54 ~= nil then
        table.clear(t6)

        local n19 = 0
        local v129 = false

        while true do
            if v129 then
                n19 += 1
            else
                v129 = true
            end

            if n19 < #p54 then
                table.insert(t6, p54[n19 + 1])
                continue
            end

            break
        end
    end

    if p55 ~= nil then
        local n20 = 0
        local v131 = false

        while true do
            if v131 then
                n20 += 1
            else
                v131 = true
            end

            if n20 < #p55 then
                table.insert(t6, p55[n20 + 1])
                continue
            end

            break
        end
    end

    local n21 = 0
    local v133 = false

    repeat
        if v133 then
            n21 += 1
        else
            v133 = true
        end

        if not (n21 < #t6) then
            return false
        end
    until p53:HasTag(t6[n21 + 1])

    return true
end

local function isPositionInWorld(p56) -- line: 833
    -- upvalues: BlockEngine (copy), KnitServer (copy), RunService (copy)
    if RunService:IsClient() then
        return true
    end

    local v134 = KnitServer.Services.MapService:getWorldDocFromPosition(p56)

    if v134 then
        local v135 = BlockEngine:getWorldPosition(v134:getMapMinCornerBlockSpace()) - Vector3.new(30, 0, 30)
        local v136 = BlockEngine:getWorldPosition(v134:getMapMaxCornerBlockSpace()) + Vector3.new(30, 0, 30)

        if not (p56.X < v135.X - 50) and not (p56.Z < v135.Z - 50) and not (p56.X > v136.X + 50) and not (p56.Z > v136.Z + 50) then
            return true
        end
    end

    return false
end

local function getBlockUUIDFromBlockPosition(p57) -- line: 852
    -- upvalues: BlockEngine (copy)
    local v137 = BlockEngine:getStore():getBlockAt(p57)

    if v137 then
        return v137:GetAttribute("BlockUUID")
    end

    return nil
end

local function getNearbyBlockPositionOffsets(p58) -- line: 859
    local t7 = {}
    local v138 = -p58
    local v139 = false

    while true do
        if v139 then
            v138 += 1
        else
            v139 = true
        end

        if v138 <= p58 then
            local v140 = -p58
            local v141 = false

            while true do
                if v141 then
                    v140 += 1
                else
                    v141 = true
                end

                if v140 <= p58 then
                    local v142 = -p58
                    local v143 = false

                    while true do
                        if v143 then
                            v142 += 1
                        else
                            v143 = true
                        end

                        if v142 <= p58 then
                            table.insert(t7, (Vector3.new(v138, v140, v142)))
                            continue
                        end

                        break
                    end

                    continue
                end

                break
            end

            continue
        end

        break
    end

    local function v145(p59, p60) -- line: 905
        local Magnitude = p59.Magnitude
        local Magnitude2 = p60.Magnitude

        if Magnitude ~= Magnitude2 then
            return Magnitude < Magnitude2
        end

        if p59.Y ~= p60.Y then
            return p59.Y < p60.Y
        end

        if p59.X == p60.X then
            return p59.Z < p60.Z
        end

        return p59.X < p60.X
    end

    table.sort(t7, v145)

    return t7
end

local function getNearbyBlockPositions(p61, p62) -- line: 922
    -- upvalues: getNearbyBlockPositionOffsets (copy)
    local v146 = getNearbyBlockPositionOffsets(p62)
    local v147 = table.create(#v146)

    for v148, v149 in v146 do
        local _ = v148 - 1

        v147[v148] = p61 + v149
    end

    return v147
end

local function getClosestBlockToWorldPosition(p63, p64) -- line: 938
    -- upvalues: BlockEngine (copy)
    local v150 = if p64 == nil then 500 else p64
    local v151 = BlockEngine:getStore()
    local v152 = BlockEngine:getBlockPosition(p63)
    local n22 = 0
    local v153 = false

    while true do
        if v153 then
            n22 += 1
        else
            v153 = true
        end

        if not (n22 <= v150) then
            return nil
        end

        local v154 = -n22
        local v155 = false

        while true do
            if v155 then
                v154 += 1
            else
                v155 = true
            end

            if v154 <= n22 then
                local v156 = -n22
                local v157 = false

                while true do
                    if v157 then
                        v156 += 1
                    else
                        v157 = true
                    end

                    if v156 <= n22 then
                        local v158 = -n22
                        local v159 = false

                        while true do
                            if v159 then
                                v158 += 1
                            else
                                v159 = true
                            end

                            if v158 <= n22 then
                                if math.abs(v154) == n22 or math.abs(v156) == n22 or math.abs(v158) == n22 then
                                    local v160 = v151:getBlockAt(v152 + Vector3.new(v154, v156, v158))

                                    if v160 then
                                        return v160
                                    end
                                end

                                continue
                            end

                            break
                        end

                        continue
                    end

                    break
                end

                continue
            end

            break
        end
    end
end

local function getBlocksInRegionAsync(p65, p66, p67) -- line: 1010
    -- upvalues: RuntimeLib (copy), BlockEngine (copy)
    local v161 = p67

    if p67 == nil then
        v161 = 50
    end

    return RuntimeLib.Promise.new(function(p68) -- line: 1014
        -- upvalues: v161 (ref), p65 (copy), p66 (copy), BlockEngine (copy)
        task.spawn(function() -- line: 1015
            -- upvalues: p68 (copy), v161 (ref), p65 (copy), p66 (copy), BlockEngine (copy)
            local t8 = {}
            local v162 = p66 - p65
            local v163 = math.abs(v162.X) + 1
            local v164 = math.abs(v162.Y) + 1
            local v165 = math.abs(v162.Z) + 1
            local v166 = if v162.Unit.X >= 0 then 1 else -1
            local v167 = if v162.Unit.Y >= 0 then 1 else -1
            local v168 = if v162.Unit.Z >= 0 then 1 else -1
            local n23 = 0
            local n24 = 0
            local v169 = false

            while true do
                if v169 then
                    n24 += 1
                else
                    v169 = true
                end

                if n24 < v163 then
                    local n25 = 0
                    local v170 = false

                    while true do
                        if v170 then
                            n25 += 1
                        else
                            v170 = true
                        end

                        if n25 < v165 then
                            local n26 = 0
                            local v171 = false

                            while true do
                                if v171 then
                                    n26 += 1
                                else
                                    v171 = true
                                end

                                if not (n26 < v164) then
                                    break
                                end

                                local v175 = BlockEngine:snapPosition((Vector3.new(if p65.X * v166 < 0 then p65.X - n24 else p65.X + n24, if p65.Y * v167 < 0 then p65.Y - n26 else p65.Y + n26, if p65.Z * v168 < 0 then p65.Z - n25 else p65.Z + n25)))
                                local v176 = BlockEngine:getStore():getBlockAt(v175)

                                if v176 then
                                    table.insert(t8, {
                                        blockType = v176.Name,
                                        blockPos = v175
                                    })
                                    n23 += 1

                                    if n23 % v161 == 0 then
                                        task.wait()
                                    end
                                end
                            end

                            continue
                        end

                        break
                    end

                    continue
                end

                break
            end

            p68(t8)
        end)
    end)
end

local function calculateBlockBounds(p69) -- line: 1088
    local n27 = 1e999
    local n28 = 1e999
    local n29 = 1e999
    local n30 = (-1e999)
    local n31 = (-1e999)
    local n32 = (-1e999)

    for _, v177 in p69 do
        local v178 = v177.blockPos or v177.position

        if v178 then
            n27 = math.min(n27, v178.X)
            n28 = math.min(n28, v178.Y)
            n29 = math.min(n29, v178.Z)
            n30 = math.max(n30, v178.X)
            n31 = math.max(n31, v178.Y)
            n32 = math.max(n32, v178.Z)
        end
    end

    return {
        min = Vector3.new(n27, n28, n29),
        max = Vector3.new(n30, n31, n32)
    }
end

return {
    getAboveRandomBlock = v2,
    getKitSurfaceMapBlockMultiplier = getKitSurfaceMapBlockMultiplier,
    getAllMapBlocks = getAllMapBlocks,
    getNearbyAboveRandomBlock = v23,
    isSurfaceBlock = isSurfaceBlock,
    findSurfacePosition = findSurfacePosition,
    getClosestBlockReferenceBelowWorldPosition = getClosestBlockReferenceBelowWorldPosition,
    getClosestBlockAboveWorldPosition = getClosestBlockAboveWorldPosition,
    getClosestBlockSurfacePointBelowWorldPosition = getClosestBlockSurfacePointBelowWorldPosition,
    getBlockInstanceFromBlockRef = getBlockInstanceFromBlockRef,
    getBlockReferenceFromBlockInstance = getBlockReferenceFromBlockInstance,
    getDistanceFromWorldPositionToClosestBed = getDistanceFromWorldPositionToClosestBed,
    snapBlockRotation = snapBlockRotation,
    getAllBlockReferencesBelowBlockPosition = getAllBlockReferencesBelowBlockPosition,
    destroyAllBlocksBelowBlockPosition = destroyAllBlocksBelowBlockPosition,
    getTopBlock = getTopBlock,
    getBlockSpaceRegionContainingBlockPositions = getBlockSpaceRegionContainingBlockPositions,
    getNearbyAboveBlockByXZ = v111,
    checkIfBlockIsInRaycast = checkIfBlockIsInRaycast,
    isBlockInstanceAnImportantBlock = isBlockInstanceAnImportantBlock,
    isPositionInWorld = isPositionInWorld,
    getBlockUUIDFromBlockPosition = getBlockUUIDFromBlockPosition,
    getNearbyBlockPositionOffsets = getNearbyBlockPositionOffsets,
    getNearbyBlockPositions = getNearbyBlockPositions,
    getClosestBlockToWorldPosition = getClosestBlockToWorldPosition,
    getBlocksInRegionAsync = getBlocksInRegionAsync,
    calculateBlockBounds = calculateBlockBounds
}
