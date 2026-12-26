-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "ResolvedNativeScriptEditValue"
    end
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4, p5) -- line: 23
    p1.previousText = p2
    p1.nextText = p3
    p1.descriptor = p4
    p1.operation = p5
    p1.resolvedNativeScriptEditBrand = true
end

function self.isForTexts(p6, p7, p8) -- line: 30
    return p6.resolvedNativeScriptEditBrand and p6.previousText == p7 and p6.nextText == p8
end

local function v3(p9, p10, p11) -- line: 38
    local v4 = if p11 == nil then #p9 else p11

    if v4 <= p10 then
        return ""
    end

    return (string.sub(p9, p10 + 1, v4))
end

local function v6(p12, p13) -- line: 44
    if p12 == p12 and p12 ~= 1e999 and p12 ~= (-1e999) and p12 == math.floor(p12) and p12 >= 0 then
        return p12 <= p13
    end

    return false
end

local function v7(p14, p15) -- line: 47
    local v8 = #p14

    if p15 == p15 and p15 ~= 1e999 and p15 ~= (-1e999) and p15 == math.floor(p15) and p15 >= 0 and p15 <= v8 and p15 ~= 0 and p15 ~= #p14 then
        local v11 = string.byte(p14, p15 + 1)
        local v9 = v11 == nil or v11 < 128 or v11 > 191

        return v9
    end

    local v12 = #p14

    if p15 == p15 and p15 ~= 1e999 and p15 ~= (-1e999) and p15 == math.floor(p15) and p15 >= 0 then
        return p15 <= v12
    end

    return false
end

local function v13(p16, p17, p18, p19, p20) -- line: 54
    local n1 = 0
    local v14 = false

    repeat
        if v14 then
            n1 += 1
        else
            v14 = true
        end

        if not (n1 < p20) then
            return true
        end
    until string.byte(p16, p17 + n1 + 1) ~= string.byte(p18, p19 + n1 + 1)

    return false
end

local function v18(p21, p22, p23, p24, p25) -- line: 74
    -- upvalues: v13 (copy)
    local v19 = math.min(32, p23)

    if not v13(p21, p23 - v19, p22, p23 - v19, v19) then
        return false
    end

    return (v13(p21, p24, p22, p25, (math.min(32, #p21 - p24, #p22 - p25))))
end

local function deriveNativeScriptEditDescriptor(p26, p27, p28, p29, p30, p31) -- line: 90
    -- upvalues: v13 (copy)
    if p26 == p27 or p30 ~= p31 then
        return nil
    end

    local v23 = #p26
    local v24 = p28 == p28 and p28 ~= 1e999 and p28 ~= (-1e999) and p28 == math.floor(p28) and p28 >= 0 and p28 <= v23
    local v25

    if v24 and p28 ~= 0 and p28 ~= #p26 then
        local v27 = string.byte(p26, p28 + 1)

        v25 = v27 == nil or v27 < 128 or v27 > 191
    else
        local v28 = #p26

        v25 = p28 == p28 and p28 ~= 1e999 and p28 ~= (-1e999) and p28 == math.floor(p28) and p28 >= 0 and p28 <= v28
    end

    if v25 then
        local v29 = #p26
        local v30 = p29 == p29 and p29 ~= 1e999 and p29 ~= (-1e999) and p29 == math.floor(p29) and p29 >= 0 and p29 <= v29
        local v31

        if v30 and p29 ~= 0 and p29 ~= #p26 then
            local v33 = string.byte(p26, p29 + 1)

            v31 = v33 == nil or v33 < 128 or v33 > 191
        else
            local v34 = #p26

            v31 = p29 == p29 and p29 ~= 1e999 and p29 ~= (-1e999) and p29 == math.floor(p29) and p29 >= 0 and p29 <= v34
        end

        if v31 then
            local v35 = #p27
            local v36 = p30 == p30 and p30 ~= 1e999 and p30 ~= (-1e999) and p30 == math.floor(p30) and p30 >= 0 and p30 <= v35
            local v37

            if v36 and p30 ~= 0 and p30 ~= #p27 then
                local v39 = string.byte(p27, p30 + 1)

                v37 = v39 == nil or v39 < 128 or v39 > 191
            else
                local v40 = #p27

                v37 = p30 == p30 and p30 ~= 1e999 and p30 ~= (-1e999) and p30 == math.floor(p30) and p30 >= 0 and p30 <= v40
            end

            if v37 then
                local v41 = math.min(p28, p29)
                local v42 = math.max(p28, p29)

                if v41 == v42 then
                    local v43 = #p27 - #p26

                    if not (v43 > 0) or p30 ~= v41 + v43 then
                        if not (v43 < 0) or p30 ~= v41 + v43 then
                            if not (v43 < 0) or p30 ~= v41 then
                                return nil
                            end

                            v42 = v41 - v43
                        else
                            v41 = p30
                        end
                    end
                else
                    local v44 = #p27 - (#p26 - (v42 - v41))

                    if v44 < 0 or p30 ~= v41 + v44 then
                        return nil
                    end
                end

                local v45 = #p26
                local v46

                if v41 == v41 and v41 ~= 1e999 and v41 ~= (-1e999) and v41 == math.floor(v41) and v41 >= 0 and v41 <= v45 and v41 ~= 0 and v41 ~= #p26 then
                    local v48 = string.byte(p26, v41 + 1)

                    v46 = v48 == nil or v48 < 128 or v48 > 191
                else
                    local v49 = #p26

                    v46 = v41 == v41 and v41 ~= 1e999 and v41 ~= (-1e999) and v41 == math.floor(v41) and v41 >= 0 and v41 <= v49
                end

                if v46 then
                    local v50 = #p26
                    local v51 = v42 == v42 and v42 ~= 1e999 and v42 ~= (-1e999) and v42 == math.floor(v42) and v42 >= 0 and v42 <= v50
                    local v52

                    if v51 and v42 ~= 0 and v42 ~= #p26 then
                        local v54 = string.byte(p26, v42 + 1)

                        v52 = v54 == nil or v54 < 128 or v54 > 191
                    else
                        local v55 = #p26

                        v52 = v42 == v42 and v42 ~= 1e999 and v42 ~= (-1e999) and v42 == math.floor(v42) and v42 >= 0 and v42 <= v55
                    end

                    if v52 then
                        local v56 = #p27
                        local v57 = v41 == v41 and v41 ~= 1e999 and v41 ~= (-1e999) and v41 == math.floor(v41) and v41 >= 0 and v41 <= v56
                        local v58

                        if v57 and v41 ~= 0 and v41 ~= #p27 then
                            local v60 = string.byte(p27, v41 + 1)

                            v58 = v60 == nil or v60 < 128 or v60 > 191
                        else
                            local v61 = #p27

                            v58 = v41 == v41 and v41 ~= 1e999 and v41 ~= (-1e999) and v41 == math.floor(v41) and v41 >= 0 and v41 <= v61
                        end

                        if v58 then
                            local v62 = #p27
                            local v63 = p30 == p30 and p30 ~= 1e999 and p30 ~= (-1e999) and p30 == math.floor(p30) and p30 >= 0 and p30 <= v62
                            local v64

                            if v63 and p30 ~= 0 and p30 ~= #p27 then
                                local v66 = string.byte(p27, p30 + 1)

                                v64 = v66 == nil or v66 < 128 or v66 > 191
                            else
                                local v67 = #p27

                                v64 = p30 == p30 and p30 ~= 1e999 and p30 ~= (-1e999) and p30 == math.floor(p30) and p30 >= 0 and p30 <= v67
                            end

                            if v64 and not (p30 < v41) and #p26 - (v42 - v41) + (p30 - v41) == #p27 then
                                local v69 = math.min(32, v41)

                                if v13(p26, v41 - v69, p27, v41 - v69, v69) and v13(p26, v42, p27, p30, (math.min(32, #p26 - v42, #p27 - p30))) then
                                    local t4 = {
                                        oldStartOffset = v41,
                                        oldEndOffset = v42
                                    }
                                    local v73 = if p30 == nil then #p27 else p30

                                    t4.insertedText = if v73 <= v41 then "" else string.sub(p27, v41 + 1, v73)
                                    t4.newEndOffset = p30

                                    return t4
                                end
                            end
                        end
                    end
                end

                return nil
            end
        end
    end

    return nil
end

local function doesNativeScriptEditDescriptorMatchTexts(p32, p33, p34) -- line: 134
    -- upvalues: v13 (copy)
    local oldStartOffset, oldEndOffset, insertedText, newEndOffset = p34.oldStartOffset, p34.oldEndOffset, p34.insertedText, p34.newEndOffset
    local v75 = #p32
    local v76

    if oldStartOffset == oldStartOffset and oldStartOffset ~= 1e999 and oldStartOffset ~= (-1e999) and oldStartOffset == math.floor(oldStartOffset) and oldStartOffset >= 0 and oldStartOffset <= v75 and oldStartOffset ~= 0 and oldStartOffset ~= #p32 then
        local v78 = string.byte(p32, oldStartOffset + 1)

        v76 = v78 == nil or v78 < 128 or v78 > 191
    else
        local v79 = #p32

        v76 = oldStartOffset == oldStartOffset and oldStartOffset ~= 1e999 and oldStartOffset ~= (-1e999) and oldStartOffset == math.floor(oldStartOffset) and oldStartOffset >= 0 and oldStartOffset <= v79
    end

    if v76 then
        local v80 = #p32
        local v81 = oldEndOffset == oldEndOffset and oldEndOffset ~= 1e999 and oldEndOffset ~= (-1e999) and oldEndOffset == math.floor(oldEndOffset) and oldEndOffset >= 0 and oldEndOffset <= v80
        local v82

        if v81 and oldEndOffset ~= 0 and oldEndOffset ~= #p32 then
            local v84 = string.byte(p32, oldEndOffset + 1)

            v82 = v84 == nil or v84 < 128 or v84 > 191
        else
            local v85 = #p32

            v82 = oldEndOffset == oldEndOffset and oldEndOffset ~= 1e999 and oldEndOffset ~= (-1e999) and oldEndOffset == math.floor(oldEndOffset) and oldEndOffset >= 0 and oldEndOffset <= v85
        end

        if v82 then
            local v86 = #p33
            local v87 = oldStartOffset == oldStartOffset and oldStartOffset ~= 1e999 and oldStartOffset ~= (-1e999) and oldStartOffset == math.floor(oldStartOffset) and oldStartOffset >= 0 and oldStartOffset <= v86
            local v88

            if v87 and oldStartOffset ~= 0 and oldStartOffset ~= #p33 then
                local v90 = string.byte(p33, oldStartOffset + 1)

                v88 = v90 == nil or v90 < 128 or v90 > 191
            else
                local v91 = #p33

                v88 = oldStartOffset == oldStartOffset and oldStartOffset ~= 1e999 and oldStartOffset ~= (-1e999) and oldStartOffset == math.floor(oldStartOffset) and oldStartOffset >= 0 and oldStartOffset <= v91
            end

            if v88 then
                local v92 = #p33
                local v93 = newEndOffset == newEndOffset and newEndOffset ~= 1e999 and newEndOffset ~= (-1e999) and newEndOffset == math.floor(newEndOffset) and newEndOffset >= 0 and newEndOffset <= v92
                local v94

                if v93 and newEndOffset ~= 0 and newEndOffset ~= #p33 then
                    local v96 = string.byte(p33, newEndOffset + 1)

                    v94 = v96 == nil or v96 < 128 or v96 > 191
                else
                    local v97 = #p33

                    v94 = newEndOffset == newEndOffset and newEndOffset ~= 1e999 and newEndOffset ~= (-1e999) and newEndOffset == math.floor(newEndOffset) and newEndOffset >= 0 and newEndOffset <= v97
                end

                if v94 and not (oldEndOffset < oldStartOffset) and newEndOffset == oldStartOffset + #insertedText and #p32 - (oldEndOffset - oldStartOffset) + #insertedText == #p33 then
                    local v98 = if newEndOffset ~= nil then newEndOffset else #p33

                    if (if v98 <= oldStartOffset then "" else string.sub(p33, oldStartOffset + 1, v98)) == insertedText then
                        return v13(p32, 0, p33, 0, oldStartOffset) and v13(p32, oldEndOffset, p33, newEndOffset, #p32 - oldEndOffset)
                    end
                end
            end
        end
    end

    return false
end

local function v101(p35, p36, p37, p38) -- line: 145
    if p35 ~= p36 and p37 == p38 then
        local v103 = #p36
        local v102 = p37 == p37 and p37 ~= 1e999 and p37 ~= (-1e999) and p37 == math.floor(p37) and p37 >= 0 and p37 <= v103
        local v104

        if v102 and p37 ~= 0 and p37 ~= #p36 then
            local v106 = string.byte(p36, p37 + 1)

            v104 = v106 == nil or v106 < 128 or v106 > 191
        else
            local v107 = #p36

            v104 = p37 == p37 and p37 ~= 1e999 and p37 ~= (-1e999) and p37 == math.floor(p37) and p37 >= 0 and p37 <= v107
        end

        if v104 then
            local n2 = 0

            while true and n2 < #p35 and n2 < #p36 and string.byte(p35, n2 + 1) == string.byte(p36, n2 + 1) do
                n2 += 1
            end

            while n2 > 0 do
                local v111 = #p35
                local v112

                if n2 == n2 and n2 ~= 1e999 and n2 ~= (-1e999) and n2 == math.floor(n2) and n2 >= 0 and n2 <= v111 and n2 ~= 0 and n2 ~= #p35 then
                    local v114 = string.byte(p35, n2 + 1)

                    v112 = v114 == nil or v114 < 128 or v114 > 191
                else
                    local v115 = #p35

                    v112 = n2 == n2 and n2 ~= 1e999 and n2 ~= (-1e999) and n2 == math.floor(n2) and n2 >= 0 and n2 <= v115
                end

                local v116 = false
                local v117 = false
                local v118 = false
                local v119 = false
                local v120 = false
                local v121 = false

                if v112 then
                    v116 = true
                end

                local v122, v123

                if v116 then
                    v122 = #p36

                    if n2 == n2 then
                        v117 = true
                    else
                        v123 = false
                        v118 = true
                    end
                end

                v116 = false

                if v117 then
                    if n2 == 1e999 then
                        v123 = false
                        v118 = true
                    else
                        v116 = true
                    end
                end

                v117 = false

                if v116 then
                    if n2 == (-1e999) then
                        v123 = false
                        v118 = true
                    else
                        v117 = true
                    end
                end

                v116 = false

                if v117 then
                    if n2 == math.floor(n2) then
                        v116 = true
                    else
                        v123 = false
                        v118 = true
                    end
                end

                v117 = false

                if v116 then
                    if n2 >= 0 then
                        v117 = true
                    else
                        v123 = false
                        v118 = true
                    end
                end

                v116 = false

                if v117 then
                    if n2 <= v122 then
                        v119 = true
                    else
                        v116 = true
                    end
                end

                v117 = false

                if v116 then
                    v123 = false
                    v118 = true
                end

                v116 = false

                if v119 then
                    v123 = true
                    v118 = true
                end

                v119 = false

                if v118 then
                    if v123 then
                        v119 = true
                    else
                        v116 = true
                    end
                end

                v118 = false

                if v119 then
                    if n2 == 0 then
                        v116 = true
                    else
                        v118 = true
                    end
                end

                v119 = false

                if v118 then
                    if n2 == #p36 then
                        v116 = true
                    else
                        v119 = true
                    end
                end

                v118 = false

                local v124, v125

                if v119 then
                    v124 = string.byte(p36, n2 + 1)

                    if v124 ~= nil then
                        v118 = true
                    else
                        v125 = true
                        v117 = true
                    end
                end

                v119 = false

                if v118 then
                    if v124 < 128 then
                        v125 = true
                        v117 = true
                    else
                        v119 = true
                    end
                end

                v118 = false

                if v119 then
                    if v124 > 191 then
                        v120 = true
                    else
                        v118 = true
                    end
                end

                if v118 then
                    v125 = false
                    v117 = true
                end

                v118 = false

                if v120 then
                    v125 = true
                    v117 = true
                end

                v120 = false

                local v127

                if v116 then
                    v127 = #p36

                    if n2 == n2 then
                        v120 = true
                    else
                        v125 = false
                        v117 = true
                    end
                end

                v116 = false

                if v120 then
                    if n2 == 1e999 then
                        v125 = false
                        v117 = true
                    else
                        v116 = true
                    end
                end

                v120 = false

                if v116 then
                    if n2 == (-1e999) then
                        v125 = false
                        v117 = true
                    else
                        v120 = true
                    end
                end

                v116 = false

                if v120 then
                    if n2 == math.floor(n2) then
                        v116 = true
                    else
                        v125 = false
                        v117 = true
                    end
                end

                v120 = false

                if v116 then
                    if n2 >= 0 then
                        v120 = true
                    else
                        v125 = false
                        v117 = true
                    end
                end

                v116 = false

                if v120 then
                    if n2 <= v127 then
                        v118 = true
                    else
                        v116 = true
                    end
                end

                if v116 then
                    v125 = false
                    v117 = true
                end

                if v118 then
                    v125 = true
                    v117 = true
                end

                if v117 then
                    v121 = not not v125
                end

                if v121 then
                    break
                end

                n2 -= 1
            end

            local n3 = 0

            while true and n3 < #p35 - n2 and n3 < #p36 - n2 and string.byte(p35, #p35 - n3) == string.byte(p36, #p36 - n3) do
                n3 += 1
            end

            local v131 = #p35 - n3
            local v132 = #p36 - n3

            while n3 > 0 do
                local v133 = #p35
                local v134

                if v131 == v131 and v131 ~= 1e999 and v131 ~= (-1e999) and v131 == math.floor(v131) and v131 >= 0 and v131 <= v133 and v131 ~= 0 and v131 ~= #p35 then
                    local v136 = string.byte(p35, v131 + 1)

                    v134 = v136 == nil or v136 < 128 or v136 > 191
                else
                    local v137 = #p35

                    v134 = v131 == v131 and v131 ~= 1e999 and v131 ~= (-1e999) and v131 == math.floor(v131) and v131 >= 0 and v131 <= v137
                end

                local v138 = false
                local v139 = false
                local v140 = false
                local v141 = false
                local v142 = false
                local v143 = false

                if v134 then
                    v138 = true
                end

                local v144, v145

                if v138 then
                    v144 = #p36

                    if v132 == v132 then
                        v139 = true
                    else
                        v145 = false
                        v140 = true
                    end
                end

                v138 = false

                if v139 then
                    if v132 == 1e999 then
                        v145 = false
                        v140 = true
                    else
                        v138 = true
                    end
                end

                v139 = false

                if v138 then
                    if v132 == (-1e999) then
                        v145 = false
                        v140 = true
                    else
                        v139 = true
                    end
                end

                v138 = false

                if v139 then
                    if v132 == math.floor(v132) then
                        v138 = true
                    else
                        v145 = false
                        v140 = true
                    end
                end

                v139 = false

                if v138 then
                    if v132 >= 0 then
                        v139 = true
                    else
                        v145 = false
                        v140 = true
                    end
                end

                v138 = false

                if v139 then
                    if v132 <= v144 then
                        v141 = true
                    else
                        v138 = true
                    end
                end

                v139 = false

                if v138 then
                    v145 = false
                    v140 = true
                end

                v138 = false

                if v141 then
                    v145 = true
                    v140 = true
                end

                v141 = false

                if v140 then
                    if v145 then
                        v141 = true
                    else
                        v138 = true
                    end
                end

                v140 = false

                if v141 then
                    if v132 == 0 then
                        v138 = true
                    else
                        v140 = true
                    end
                end

                v141 = false

                if v140 then
                    if v132 == #p36 then
                        v138 = true
                    else
                        v141 = true
                    end
                end

                v140 = false

                local v146, v147

                if v141 then
                    v146 = string.byte(p36, v132 + 1)

                    if v146 ~= nil then
                        v140 = true
                    else
                        v147 = true
                        v139 = true
                    end
                end

                v141 = false

                if v140 then
                    if v146 < 128 then
                        v147 = true
                        v139 = true
                    else
                        v141 = true
                    end
                end

                v140 = false

                if v141 then
                    if v146 > 191 then
                        v142 = true
                    else
                        v140 = true
                    end
                end

                if v140 then
                    v147 = false
                    v139 = true
                end

                v140 = false

                if v142 then
                    v147 = true
                    v139 = true
                end

                v142 = false

                local v149

                if v138 then
                    v149 = #p36

                    if v132 == v132 then
                        v142 = true
                    else
                        v147 = false
                        v139 = true
                    end
                end

                v138 = false

                if v142 then
                    if v132 == 1e999 then
                        v147 = false
                        v139 = true
                    else
                        v138 = true
                    end
                end

                v142 = false

                if v138 then
                    if v132 == (-1e999) then
                        v147 = false
                        v139 = true
                    else
                        v142 = true
                    end
                end

                v138 = false

                if v142 then
                    if v132 == math.floor(v132) then
                        v138 = true
                    else
                        v147 = false
                        v139 = true
                    end
                end

                v142 = false

                if v138 then
                    if v132 >= 0 then
                        v142 = true
                    else
                        v147 = false
                        v139 = true
                    end
                end

                v138 = false

                if v142 then
                    if v132 <= v149 then
                        v140 = true
                    else
                        v138 = true
                    end
                end

                if v138 then
                    v147 = false
                    v139 = true
                end

                if v140 then
                    v147 = true
                    v139 = true
                end

                if v139 then
                    v143 = not not v147
                end

                if v143 then
                    break
                end

                n3 -= 1
                v131 += 1
                v132 += 1
            end

            local t5 = {
                oldStartOffset = n2,
                oldEndOffset = v131
            }
            local v150 = if v132 == nil then #p36 else v132

            t5.insertedText = if v150 <= n2 then "" else string.sub(p36, n2 + 1, v150)
            t5.newEndOffset = v132

            return t5
        end
    end

    return nil
end

local function createScriptTextOperationFromNativeEdit(p39, p40) -- line: 175
    local oldStartOffset, oldEndOffset, insertedText = p40.oldStartOffset, p40.oldEndOffset, p40.insertedText
    local v152 = #p39
    local v153

    if oldStartOffset == oldStartOffset and oldStartOffset ~= 1e999 and oldStartOffset ~= (-1e999) and oldStartOffset == math.floor(oldStartOffset) and oldStartOffset >= 0 and oldStartOffset <= v152 and oldStartOffset ~= 0 and oldStartOffset ~= #p39 then
        local v155 = string.byte(p39, oldStartOffset + 1)

        v153 = v155 == nil or v155 < 128 or v155 > 191
    else
        local v156 = #p39

        v153 = oldStartOffset == oldStartOffset and oldStartOffset ~= 1e999 and oldStartOffset ~= (-1e999) and oldStartOffset == math.floor(oldStartOffset) and oldStartOffset >= 0 and oldStartOffset <= v156
    end

    if v153 then
        local v157 = #p39
        local v158 = oldEndOffset == oldEndOffset and oldEndOffset ~= 1e999 and oldEndOffset ~= (-1e999) and oldEndOffset == math.floor(oldEndOffset) and oldEndOffset >= 0 and oldEndOffset <= v157
        local v159

        if v158 and oldEndOffset ~= 0 and oldEndOffset ~= #p39 then
            local v161 = string.byte(p39, oldEndOffset + 1)

            v159 = v161 == nil or v161 < 128 or v161 > 191
        else
            local v162 = #p39

            v159 = oldEndOffset == oldEndOffset and oldEndOffset ~= 1e999 and oldEndOffset ~= (-1e999) and oldEndOffset == math.floor(oldEndOffset) and oldEndOffset >= 0 and oldEndOffset <= v162
        end

        if v159 and not (oldEndOffset < oldStartOffset) and p40.newEndOffset == oldStartOffset + #insertedText then
            local t6 = {}

            if oldStartOffset > 0 then
                table.insert(t6, {
                    kind = "retain",
                    count = oldStartOffset
                })
            end

            if oldStartOffset < oldEndOffset then
                table.insert(t6, {
                    kind = "delete",
                    count = oldEndOffset - oldStartOffset
                })
            end

            if insertedText ~= "" then
                table.insert(t6, {
                    kind = "insert",
                    text = insertedText
                })
            end

            local v163 = #p39 - oldEndOffset

            if v163 > 0 then
                table.insert(t6, {
                    kind = "retain",
                    count = v163
                })
            end

            return t6
        end
    end

    return nil
end

local function v164(p41, p42, p43, p44, p45) -- line: 215
    if p43 ~= p44 then
        return false
    end

    if p42.insertedText == "" then
        if p42.oldEndOffset <= p42.oldStartOffset then
            return false
        end

        local oldStartOffset, oldEndOffset = p42.oldStartOffset, p42.oldEndOffset

        if oldEndOffset == nil then
            oldEndOffset = #p41
        end

        local v165 = if oldEndOffset <= oldStartOffset then "" else string.sub(p41, oldStartOffset + 1, oldEndOffset)

        if utf8.len(v165) ~= 1 then
            return false
        end

        if p45 == "backspace-key" and p42.oldEndOffset == p43 then
            return true
        end

        if p45 == "delete-key" then
            return p42.oldStartOffset == p43
        end

        return false
    end

    local v167 = string.byte(p42.insertedText, 1)

    if p45 ~= "text-key" or p42.oldStartOffset ~= p43 or p42.oldEndOffset ~= p43 or #p42.insertedText ~= 1 or v167 == nil then
        return false
    end

    return v167 <= 127
end

return {
    resolveNativeScriptEdit = function(p46, p47, p48, p49, p50, p51, p52) -- resolveNativeScriptEdit | line: 238
        -- upvalues: self (copy), deriveNativeScriptEditDescriptor (copy), doesNativeScriptEditDescriptorMatchTexts (copy), v101 (copy), createScriptTextOperationFromNativeEdit (copy), v164 (copy)
        local v168 = if p52 == nil then "other" else p52
        local v169 = deriveNativeScriptEditDescriptor(p46, p47, p48, p49, p50, p51)
        local v170 = v169 ~= nil and v164(p46, v169, p48, p49, v168)
        local v171

        if v169 ~= nil and (v170 or doesNativeScriptEditDescriptorMatchTexts(p46, p47, v169)) then
            v171 = createScriptTextOperationFromNativeEdit(p46, v169)

            if v171 == nil then
                return nil
            end

            return self.new(p46, p47, v169, v171)
        end

        v169 = v101(p46, p47, p50, p51)

        if v169 == nil then
            return nil
        end

        v171 = createScriptTextOperationFromNativeEdit(p46, v169)

        if v171 == nil then
            return nil
        end

        return self.new(p46, p47, v169, v171)
    end,
    liftResolvedNativeScriptEdit = function(p53, p54, p55, p56) -- liftResolvedNativeScriptEdit | line: 262
        -- upvalues: self (copy), createScriptTextOperationFromNativeEdit (copy)
        if p53:isForTexts(p54, p55) then
            return p53
        end

        local v172 = #p54 - p56 - #p53.previousText

        if p56 < 0 or v172 < 0 or #p55 ~= p56 + #p53.nextText + v172 then
            return nil
        end

        local t11 = {
            oldStartOffset = p53.descriptor.oldStartOffset + p56,
            oldEndOffset = p53.descriptor.oldEndOffset + p56,
            insertedText = p53.descriptor.insertedText,
            newEndOffset = p53.descriptor.newEndOffset + p56
        }
        local v173 = createScriptTextOperationFromNativeEdit(p54, t11)

        if v173 == nil then
            return nil
        end

        return self.new(p54, p55, t11, v173)
    end,
    widenResolvedNativeScriptEdit = function(p57, p58, p59) -- widenResolvedNativeScriptEdit | line: 288
        -- upvalues: self (copy), createScriptTextOperationFromNativeEdit (copy)
        local previousText, descriptor = p57.previousText, p57.descriptor
        local v174 = math.min(p58, p59)
        local v175 = math.max(p58, p59)

        if v174 == v175 or p58 < descriptor.oldStartOffset or descriptor.oldEndOffset < p58 then
            return nil
        end

        local t12 = {
            oldStartOffset = v174,
            oldEndOffset = v175,
            insertedText = descriptor.insertedText,
            newEndOffset = v174 + #descriptor.insertedText
        }
        local v176 = createScriptTextOperationFromNativeEdit(previousText, t12)

        if v176 == nil then
            return nil
        end

        local new = self.new
        local v177 = if v174 == nil then #previousText else v174
        local v178 = if v177 <= 0 then "" else string.sub(previousText, 1, v177)
        local insertedText = descriptor.insertedText
        local v179 = #previousText

        return new(previousText, v178 .. insertedText .. (if v179 <= v175 then "" else string.sub(previousText, v175 + 1, v179)), t12, v176)
    end,
    isResolvedNativeScriptEditForTexts = function(p60, p61, p62) -- line: 34
        -- upvalues: RuntimeLib (copy), self (copy)
        return RuntimeLib.instanceof(p60, self) and p60:isForTexts(p61, p62)
    end
}
