-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local PartEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "part-effect-util").PartEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "SummonerKitSkinController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SummonerKitSkinController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: WatchCharacter (copy), KnitClient2 (copy), KnitController (copy), PartEffectUtil (copy)
    KnitController.KnitStart(p2)
    WatchCharacter(function(p3, p4, p5) -- line: 34
        -- upvalues: p2 (copy), KnitClient2 (copy), PartEffectUtil (copy)
        if not KnitClient2.Controllers.KitSkinController:isUsingKitSkinModel(p3) then
            return nil
        end

        if p2:isPrismaticSkin(p3) then
            local v3 = p2:getPrismaticParts(p4)

            if #v3 == 0 then
                return nil
            end

            p5:GiveTask(PartEffectUtil.applyRGB(v3))

            return
        end

        p5:GiveTask(p4:GetAttributeChangedSignal("KitSkin"):Connect(function(_) -- line: 39
            -- upvalues: p3 (copy), p4 (copy), p2 (copy), PartEffectUtil (copy)
            if not p2:isPrismaticSkin(p3) then
                return
            end

            local v4 = p2:getPrismaticParts(p4)

            if #v4 == 0 then
                return nil
            end

            PartEffectUtil.applyRGB(v4)
        end))

        return nil
    end)
end

function self.getPrismaticParts(_, p8) -- line: 57
    local v5 = p8:WaitForChild("3DClothing", 3)

    if not v5 then
        return {}
    end

    local v6 = v5:WaitForChild("Head", 5)
    local v7 = v5:WaitForChild("LeftLowerArm", 5)
    local v8 = v5:WaitForChild("LowerTorso", 5)
    local v9 = v5:WaitForChild("UpperTorso", 5)

    if not (v6 and v7 and v8 and v9) then
        return {}
    end

    local v10 = v6:WaitForChild("hair", 3)
    local v11 = v6:WaitForChild("eye", 3)
    local v12 = v7:WaitForChild("detail", 3)
    local v13 = v7:WaitForChild("transparent", 3)
    local v14 = v8:WaitForChild("purple", 3)
    local v15 = v9:WaitForChild("purple", 3)
    local v16 = not (if v10 == nil then v10 else v10:IsA("BasePart"))
    local v17

    if v16 then
        v17 = v16
    else
        local v18 = not (if v11 == nil then v11 else v11:IsA("BasePart"))

        if v18 then
            v17 = v18
        else
            local v19 = not (if v12 == nil then v12 else v12:IsA("BasePart"))

            if v19 then
                v17 = v19
            else
                local v20 = not (if v13 == nil then v13 else v13:IsA("BasePart"))

                if v20 then
                    v17 = v20
                else
                    local v21 = not (if v14 == nil then v14 else v14:IsA("BasePart"))

                    v17 = v21 or not (if v15 == nil then v15 else v15:IsA("BasePart"))
                end
            end
        end
    end

    if v17 then
        return {}
    end

    local v22 = v13:WaitForChild("ParticleEmitter", 3)
    local v23 = v13:WaitForChild("ParticleEmitter2", 3)
    local v24 = not (if v22 == nil then v22 else v22:IsA("ParticleEmitter"))

    if not v24 then
        v24 = not (if v23 == nil then v23 else v23:IsA("ParticleEmitter"))
    end

    if v24 then
        return {}
    end

    return { v10, v11, v12, v13, v22, v23, v14, v15 }
end

function self.isPrismaticSkin(_, p10) -- line: 138
    -- upvalues: KnitClient (copy), BedwarsKitSkin (copy), BedwarsKit (copy), isUsingKit (copy)
    local Character = p10.Character

    if not Character then
        return false
    end

    local v25 = KnitClient.Controllers.KitController:getKitSkin(Character)

    KnitClient.Controllers.KitController:getActiveKits(p10)

    return isUsingKit(p10, BedwarsKit.SUMMONER) and v25 == BedwarsKitSkin.PRISMATIC_KAIDA
end

function self.applyClawRGB(_, p12) -- line: 147
    -- upvalues: Maid (copy), PartEffectUtil (copy)
    local v26 = p12:WaitForChild("dragon_claw_mesh", 3)
    local v27 = p12:WaitForChild("Portal2", 3)

    if not (if v26 == nil then v26 else v26:IsA("BasePart")) or not v27 then
        return Maid.new()
    end

    local v28 = v27:WaitForChild("Ring1", 3)
    local v29 = v27:WaitForChild("Ring2", 3)
    local v30 = v27:WaitForChild("Ring3", 3)

    if not (v28 and v29 and v30) then
        return Maid.new()
    end

    local v31 = v28:WaitForChild("UI", 3)
    local v32 = v29:WaitForChild("UI", 3)
    local v33 = v30:WaitForChild("UI", 3)

    if not (v31 and v32 and v33) then
        return Maid.new()
    end

    local v34 = v31:WaitForChild("Logo", 3)
    local v35 = v32:WaitForChild("Logo", 3)
    local v36 = v33:WaitForChild("Logo", 3)
    local v37 = not (if v34 == nil then v34 else v34:IsA("ImageLabel"))
    local v38

    if v37 then
        v38 = v37
    else
        local v39 = not (if v35 == nil then v35 else v35:IsA("ImageLabel"))

        v38 = v39 or not (if v36 == nil then v36 else v36:IsA("ImageLabel"))
    end

    if v38 then
        return Maid.new()
    end

    local t4 = {
        v26,
        v34,
        v35,
        v36
    }
    local Portal1 = p12:FindFirstChild("Portal1")

    if Portal1 ~= nil then
        Portal1 = Portal1:WaitForChild("Ring1", 3)

        if Portal1 ~= nil then
            Portal1 = Portal1:WaitForChild("UI", 3)

            if Portal1 ~= nil then
                Portal1 = Portal1:WaitForChild("Logo", 3)
            end
        end
    end

    local Portal1_2 = p12:FindFirstChild("Portal1")

    if Portal1_2 ~= nil then
        Portal1_2 = Portal1_2:WaitForChild("Ring2", 3)

        if Portal1_2 ~= nil then
            Portal1_2 = Portal1_2:WaitForChild("UI", 3)

            if Portal1_2 ~= nil then
                Portal1_2 = Portal1_2:WaitForChild("Logo", 3)
            end
        end
    end

    local Portal1_3 = p12:FindFirstChild("Portal1")

    if Portal1_3 ~= nil then
        Portal1_3 = Portal1_3:WaitForChild("Ring3", 3)

        if Portal1_3 ~= nil then
            Portal1_3 = Portal1_3:WaitForChild("UI", 3)

            if Portal1_3 ~= nil then
                Portal1_3 = Portal1_3:WaitForChild("Logo", 3)
            end
        end
    end

    local Portal1_4 = p12:FindFirstChild("Portal1")

    if Portal1_4 ~= nil then
        Portal1_4 = Portal1_4:WaitForChild("PortalBottom", 3)

        if Portal1_4 ~= nil then
            Portal1_4 = Portal1_4:WaitForChild("UI", 3)

            if Portal1_4 ~= nil then
                Portal1_4 = Portal1_4:WaitForChild("Logo", 3)
            end
        end
    end

    local Portal1_5 = p12:FindFirstChild("Portal1")

    if Portal1_5 ~= nil then
        Portal1_5 = Portal1_5:WaitForChild("PortalTop", 3)

        if Portal1_5 ~= nil then
            Portal1_5 = Portal1_5:WaitForChild("PortalWhite", 3)

            if Portal1_5 ~= nil then
                Portal1_5 = Portal1_5:WaitForChild("UI", 3)

                if Portal1_5 ~= nil then
                    Portal1_5 = Portal1_5:WaitForChild("Logo", 3)
                end
            end
        end
    end

    local Portal1_6 = p12:FindFirstChild("Portal1")

    if Portal1_6 ~= nil then
        Portal1_6 = Portal1_6:WaitForChild("PortalTop", 3)

        if Portal1_6 ~= nil then
            Portal1_6 = Portal1_6:WaitForChild("UI", 3)

            if Portal1_6 ~= nil then
                Portal1_6 = Portal1_6:WaitForChild("Logo", 3)
            end
        end
    end

    local PortalBottom = v27:FindFirstChild("PortalBottom")

    if PortalBottom ~= nil then
        PortalBottom = PortalBottom:WaitForChild("UI", 3)

        if PortalBottom ~= nil then
            PortalBottom = PortalBottom:WaitForChild("Logo", 3)
        end
    end

    local PortalTop = v27:FindFirstChild("PortalTop")

    if PortalTop ~= nil then
        PortalTop = PortalTop:WaitForChild("PortalWhite", 3)

        if PortalTop ~= nil then
            PortalTop = PortalTop:WaitForChild("UI", 3)

            if PortalTop ~= nil then
                PortalTop = PortalTop:WaitForChild("Logo", 3)
            end
        end
    end

    local PortalTop2 = v27:FindFirstChild("PortalTop")

    if PortalTop2 ~= nil then
        PortalTop2 = PortalTop2:WaitForChild("UI", 3)

        if PortalTop2 ~= nil then
            PortalTop2 = PortalTop2:WaitForChild("Logo", 3)
        end
    end

    for _, v40 in {
            Portal1,
            Portal1_2,
            Portal1_3,
            Portal1_4,
            Portal1_5,
            Portal1_6,
            PortalBottom,
            PortalTop,
            PortalTop2
        } do
        if if v40 == nil then v40 else v40:IsA("ImageLabel") then
            table.insert(t4, v40)
        end
    end

    return PartEffectUtil.applyRGB(t4, nil, {
        randomizeOrder = true
    })
end

function self.applyCircleRGB(_, p14) -- line: 300
    -- upvalues: Maid (copy), PartEffectUtil (copy)
    local v41 = p14:WaitForChild("Pivot", 3)

    if not v41 then
        return Maid.new()
    end

    local v42 = v41:WaitForChild("Ring1", 3)
    local v43 = v41:WaitForChild("Ring2", 3)
    local v44 = v41:WaitForChild("Ring3", 3)
    local v45 = v41:WaitForChild("PortalBottom", 3)
    local v46 = v41:WaitForChild("PortalTop", 3)

    if not (v42 and v43 and v44 and v45 and v46) then
        return Maid.new()
    end

    local v47 = v46:WaitForChild("PortalWhite", 3)
    local v48 = v42:WaitForChild("UI", 3)
    local v49 = v43:WaitForChild("UI", 3)
    local v50 = v44:WaitForChild("UI", 3)
    local v51 = v45:WaitForChild("UI", 3)
    local v52 = v46:WaitForChild("UI", 3)
    local v53 = if v47 == nil then v47 else v47:WaitForChild("UI", 3)

    if not (v47 and v48 and v49 and v50 and v51 and v52 and v53) then
        return Maid.new()
    end

    local v54 = v48:WaitForChild("Logo", 3)
    local v55 = v49:WaitForChild("Logo", 3)
    local v56 = v50:WaitForChild("Logo", 3)
    local v57 = v51:WaitForChild("Logo", 3)
    local v58 = v52:WaitForChild("Logo", 3)
    local v59 = v53:WaitForChild("Logo", 3)
    local v60 = not (if v54 == nil then v54 else v54:IsA("ImageLabel"))
    local v61

    if v60 then
        v61 = v60
    else
        local v62 = not (if v55 == nil then v55 else v55:IsA("ImageLabel"))

        if v62 then
            v61 = v62
        else
            local v63 = not (if v56 == nil then v56 else v56:IsA("ImageLabel"))

            if v63 then
                v61 = v63
            else
                local v64 = not (if v57 == nil then v57 else v57:IsA("ImageLabel"))

                if v64 then
                    v61 = v64
                else
                    local v65 = not (if v58 == nil then v58 else v58:IsA("ImageLabel"))

                    v61 = v65 or not (if v59 == nil then v59 else v59:IsA("ImageLabel"))
                end
            end
        end
    end

    if v61 then
        return Maid.new()
    end

    local t5 = {
        v54,
        v55,
        v56,
        v57,
        v59,
        v58
    }

    return PartEffectUtil.applyRGB(t5, nil, {
        randomizeOrder = true
    })
end

function self.applyDragonHeadRGB(_, p16) -- line: 381
    -- upvalues: Maid (copy), PartEffectUtil (copy)
    local v66 = p16:WaitForChild("tendril_glow_mesh", 3)
    local v67 = p16:WaitForChild("tendril_hair_glow_mesh", 3)
    local v68 = p16:WaitForChild("eye_gem_mesh", 3)
    local v69 = p16:WaitForChild("eye_glow_mesh", 3)
    local v70 = not (if v66 == nil then v66 else v66:IsA("BasePart"))
    local v71

    if v70 then
        v71 = v70
    else
        local v72 = not (if v67 == nil then v67 else v67:IsA("BasePart"))

        if v72 then
            v71 = v72
        else
            local v73 = not (if v68 == nil then v68 else v68:IsA("BasePart"))

            v71 = v73 or not (if v69 == nil then v69 else v69:IsA("BasePart"))
        end
    end

    if v71 then
        return Maid.new()
    end

    local t6 = {
        v66,
        v67,
        v68,
        v69
    }

    return PartEffectUtil.applyRGB(t6, nil, {
        randomizeOrder = true
    })
end

KnitClient.CreateController(self.new())

return nil
