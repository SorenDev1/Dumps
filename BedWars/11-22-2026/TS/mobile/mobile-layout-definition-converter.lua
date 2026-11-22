-- https://lua.expert

local Action = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Action
local t1 = {}
local toOptionalMobileLayoutProperties, toMobileLayoutProperty

local function fromMobileButtonLayouts(p1) -- line: 15
    -- upvalues: toOptionalMobileLayoutProperties (ref), toMobileLayoutProperty (ref)
    local function v1(p2) -- line: 18
        return p2.buttonType == "SwordSwing"
    end

    local v2

    for v3, v4 in p1 do
        local _ = v3 - 1

        if v4.buttonType == "SwordSwing" == true then
            v2 = v4
            break
        end

        v2 = nil
    end

    local function v5(p3) -- line: 32
        return p3.buttonType == "Sprint"
    end

    local v6

    for v7, v8 in p1 do
        local _ = v7 - 1

        if v8.buttonType == "Sprint" == true then
            v6 = v8
            break
        end

        v6 = nil
    end

    local function v9(p4) -- line: 46
        return p4.buttonType == "Jump"
    end

    local v10

    for v11, v12 in p1 do
        local _ = v11 - 1

        if v12.buttonType == "Jump" == true then
            v10 = v12
            break
        end

        v10 = nil
    end

    local function v13(p5) -- line: 60
        return p5.buttonType == "Ping"
    end

    local v14

    for v15, v16 in p1 do
        local _ = v15 - 1

        if v16.buttonType == "Ping" == true then
            v14 = v16
            break
        end

        v14 = nil
    end

    local function v17(p6) -- line: 74
        return p6.buttonType == "MoveMountUp"
    end

    local v18

    for v19, v20 in p1 do
        local _ = v19 - 1

        if v20.buttonType == "MoveMountUp" == true then
            v18 = v20
            break
        end

        v18 = nil
    end

    local function v21(p7) -- line: 88
        return p7.buttonType == "MoveMountDown"
    end

    local v22

    for v23, v24 in p1 do
        local _ = v23 - 1

        if v24.buttonType == "MoveMountDown" == true then
            v22 = v24
            break
        end

        v22 = nil
    end

    local function v25(p8) -- line: 102
        return p8.buttonType == "DropItem"
    end

    local v26

    for v27, v28 in p1 do
        local _ = v27 - 1

        if v28.buttonType == "DropItem" == true then
            v26 = v28
            break
        end

        v26 = nil
    end

    local function v29(p9) -- line: 116
        return p9.buttonType == "KitPrimary"
    end

    local v30

    for v31, v32 in p1 do
        local _ = v31 - 1

        if v32.buttonType == "KitPrimary" == true then
            v30 = v32
            break
        end

        v30 = nil
    end

    local function v33(p10) -- line: 130
        return p10.buttonType == "KitSecondary"
    end

    local v34

    for v35, v36 in p1 do
        local _ = v35 - 1

        if v36.buttonType == "KitSecondary" == true then
            v34 = v36
            break
        end

        v34 = nil
    end

    local function v37(p11) -- line: 144
        return p11.buttonType == "KitTertiary"
    end

    local v38

    for v39, v40 in p1 do
        local _ = v39 - 1

        if v40.buttonType == "KitTertiary" == true then
            v38 = v40
            break
        end

        v38 = nil
    end

    local function v41(p12) -- line: 158
        return p12.buttonType == "ItemPrimary"
    end

    local v42

    for v43, v44 in p1 do
        local _ = v43 - 1

        if v44.buttonType == "ItemPrimary" == true then
            v42 = v44
            break
        end

        v42 = nil
    end

    local function v45(p13) -- line: 172
        return p13.buttonType == "ItemSecondary"
    end

    local v46

    for v47, v48 in p1 do
        local _ = v47 - 1

        if v48.buttonType == "ItemSecondary" == true then
            v46 = v48
            break
        end

        v46 = nil
    end

    local function v49(p14) -- line: 186
        return p14.buttonType == "MiscPrimary"
    end

    local v50

    for v51, v52 in p1 do
        local _ = v51 - 1

        if v52.buttonType == "MiscPrimary" == true then
            v50 = v52
            break
        end

        v50 = nil
    end

    local function v53(p15) -- line: 200
        return p15.buttonType == "MiscSecondary"
    end

    local v54

    for v55, v56 in p1 do
        local _ = v55 - 1

        if v56.buttonType == "MiscSecondary" == true then
            v54 = v56
            break
        end

        v54 = nil
    end

    local function v57(p16) -- line: 214
        return p16.buttonType == "Recall"
    end

    local v58

    for v59, v60 in p1 do
        local _ = v59 - 1

        if v60.buttonType == "Recall" == true then
            v58 = v60
            break
        end

        v58 = nil
    end

    local function v61(p17) -- line: 229
        return p17.buttonType == "Consume"
    end

    local v62

    for v63, v64 in p1 do
        local _ = v63 - 1

        if v64.buttonType == "Consume" == true then
            v62 = v64
            break
        end

        v62 = nil
    end

    local v65 = toOptionalMobileLayoutProperties(v62)

    local function v66(p18) -- line: 243
        return p18.buttonType == "BlockBreak"
    end

    local v67

    for v68, v69 in p1 do
        local _ = v68 - 1

        if v69.buttonType == "BlockBreak" == true then
            v67 = v69
            break
        end

        v67 = nil
    end

    local v70 = toOptionalMobileLayoutProperties(v67)

    local function v71(p19) -- line: 257
        return p19.buttonType == "AutoBridge"
    end

    local v72

    for v73, v74 in p1 do
        local _ = v73 - 1

        if v74.buttonType == "AutoBridge" == true then
            v72 = v74
            break
        end

        v72 = nil
    end

    local v75 = toOptionalMobileLayoutProperties(v72)

    local function v76(p20) -- line: 271
        return p20.buttonType == "Interact"
    end

    local v77

    for v78, v79 in p1 do
        local _ = v78 - 1

        if v79.buttonType == "Interact" == true then
            v77 = v79
            break
        end

        v77 = nil
    end

    local v80 = toOptionalMobileLayoutProperties(v77)

    local function v81(p21) -- line: 285
        return p21.buttonType == "FireProjectile"
    end

    local v82

    for v83, v84 in p1 do
        local _ = v83 - 1

        if v84.buttonType == "FireProjectile" == true then
            v82 = v84
            break
        end

        v82 = nil
    end

    local v85 = toOptionalMobileLayoutProperties(v82)

    return {
        SwordSwing = toMobileLayoutProperty(v2),
        Sprint = toMobileLayoutProperty(v6),
        Jump = toMobileLayoutProperty(v10),
        Ping = toMobileLayoutProperty(v14),
        MoveMountUp = toMobileLayoutProperty(v18),
        MoveMountDown = toMobileLayoutProperty(v22),
        DropItem = toMobileLayoutProperty(v26),
        KitPrimary = toMobileLayoutProperty(v30),
        KitSecondary = toMobileLayoutProperty(v34),
        KitTertiary = toMobileLayoutProperty(v38),
        ItemPrimary = toMobileLayoutProperty(v42),
        ItemSecondary = toMobileLayoutProperty(v46),
        MiscPrimary = toMobileLayoutProperty(v50),
        MiscSecondary = toMobileLayoutProperty(v54),
        Recall = toMobileLayoutProperty(v58),
        AutoBridge = v75,
        BlockBreak = v70,
        Consume = v65,
        FireProjectile = v85,
        Interact = v80
    }
end

t1.fromMobileButtonLayouts = fromMobileButtonLayouts

function t1.fromProfileLayoutData(p22) -- line: 322
    -- upvalues: Action (copy), fromMobileButtonLayouts (copy)
    local AllMobileActions = Action.AllMobileActions

    local function v86(p23) -- line: 324
        -- upvalues: p22 (copy)
        local v87 = p22[p23]

        return if v87 then {
            buttonType = p23,
            size = UDim2.new(v87.sizeScale, v87.sizeOffset, v87.sizeScale, v87.sizeOffset),
            position = UDim2.new(v87.positionXScale, v87.positionXOffset, v87.positionYScale, v87.positionYOffset)
        } else nil
    end

    local t2 = {}
    local n1 = 0

    for v88, v89 in AllMobileActions do
        local v90 = v86(v89, v88 - 1, AllMobileActions)

        if v90 ~= nil then
            n1 += 1
            t2[n1] = v90
        end
    end

    return (fromMobileButtonLayouts(t2))
end

function t1.toProfileData(p24) -- line: 352
    -- upvalues: Action (copy)
    local t3 = {}
    local AllMobileActions = Action.AllMobileActions

    local function v91(p25) -- line: 355
        -- upvalues: p24 (copy), t3 (copy)
        local v92 = p24[p25]

        if v92 then
            t3[p25] = {
                sizeOffset = v92.size.X.Offset,
                sizeScale = v92.size.X.Scale,
                positionXOffset = v92.position.X.Offset,
                positionYOffset = v92.position.Y.Offset,
                positionXScale = v92.position.X.Scale,
                positionYScale = v92.position.Y.Scale
            }
        end
    end

    for v93, v94 in AllMobileActions do
        v91(v94, v93 - 1, AllMobileActions)
    end

    return t3
end

function toMobileLayoutProperty(p26) -- line: 376
    return {
        size = p26.size,
        position = p26.position
    }
end

t1.toMobileLayoutProperty = toMobileLayoutProperty

function toOptionalMobileLayoutProperties(p27) -- line: 383
    -- upvalues: toMobileLayoutProperty (ref)
    return if p27 then toMobileLayoutProperty(p27) else nil
end

return {
    MobileLayoutDefinitionConverter = t1
}
