-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local EmoteDisplayType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteDisplayType
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local LobbyGadgetMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-meta").LobbyGadgetMeta
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local LockerTab = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-tab").LockerTab
local t1 = {
    FolderName = "LockerKitSkinPreview",
    ModelName = "ReplicatedKitSkinPreview"
}
local t2 = {
    LOCKER_PREVIEW_FULLSCREEN_APP_ID = "LockerPreviewFullscreen",
    LOCKER_PREVIEW_PLAIN_BACKGROUND_APP_ID = "LockerPreviewPlainBackground"
}

local function lockerElementToPreviewItem(p1, p2) -- line: 23
    -- upvalues: LockerTab (copy)
    if not p1 or p1.itemEnum == "random" then
        return nil
    end

    if p2 == LockerTab.KILL_EFFECTS then
        return {
            killEffect = p1.itemEnum
        }
    end

    if p2 == LockerTab.BREAK_BED_EFFECTS then
        return {
            bedBreakEffect = p1.itemEnum
        }
    end

    if p2 == LockerTab.BED_SKIN then
        return if p1.itemEnum ~= "none" then {
            bedSkin = p1.itemEnum
        } else nil
    end

    if p2 == LockerTab.LOBBY_GADGETS or p2 == LockerTab.PETS then
        return {
            lobbyGadget = p1.itemEnum
        }
    end

    if p2 == LockerTab.EMOTES then
        return {
            emote = p1.itemEnum
        }
    end
end

t2.lockerElementToPreviewItem = lockerElementToPreviewItem

function t2.rewardToPreviewItem(p3) -- line: 61
    return {
        killEffect = p3.killEffect,
        bedBreakEffect = p3.bedBreakEffect,
        bedSkin = p3.bedSkin,
        lobbyGadget = p3.lobbyGadget,
        emote = p3.emote,
        itemSkin = p3.itemSkin
    }
end

local canPreview

function t2.canPreviewLockerElement(p4, p5) -- line: 74
    -- upvalues: lockerElementToPreviewItem (copy), canPreview (ref)
    local v1 = lockerElementToPreviewItem(p4, p5)

    if v1 then
        return canPreview(v1)
    end

    return false
end

function t2.canPreviewReward(p6) -- line: 83
    -- upvalues: canPreview (ref)
    return canPreview({
        killEffect = p6.killEffect,
        bedBreakEffect = p6.bedBreakEffect,
        bedSkin = p6.bedSkin,
        lobbyGadget = p6.lobbyGadget,
        emote = p6.emote,
        itemSkin = p6.itemSkin
    })
end

function canPreview(p7) -- line: 88
    -- upvalues: BedBreakEffectType (copy), EmoteMeta (copy), EmoteDisplayType (copy), KillEffectType (copy), LobbyGadgetMeta (copy), LobbyGadgetType (copy)
    if p7.bedBreakEffect and p7.bedBreakEffect ~= BedBreakEffectType.NONE or p7.killEffect and p7.killEffect ~= KillEffectType.NONE or p7.bedSkin then
        return true
    end

    if p7.emote then
        local v2 = EmoteMeta[p7.emote]
        local preview

        if v2 ~= nil then
            preview = v2.preview

            if preview ~= nil then
                preview = preview.disabled
            end
        else
            preview = v2
        end

        if preview then
            return false
        end

        local v3 = (if v2 == nil then v2 else v2.animation) ~= nil

        if not v3 then
            v3 = (if v2 == nil then v2 else v2.emoteDisplayType) ~= EmoteDisplayType.IMAGE_DEFAULT
        end

        if v3 then
            return true
        end
    end

    local v4, v5

    if not p7.lobbyGadget then
        v5 = true

        return not v5 and not v4
    end

    if p7.lobbyGadget == LobbyGadgetType.NONE then
        v5 = true
    else
        v4 = LobbyGadgetMeta[p7.lobbyGadget]

        if v4 ~= nil then
            v4 = v4.preview

            if v4 ~= nil then
                v4 = v4.hidden
            end
        end

        v5 = false
    end

    return not v5 and not v4
end

t2.canPreview = canPreview

function t2.canReplay(p8) -- line: 144
    if p8.killEffect == nil and p8.bedBreakEffect == nil then
        return p8.emote ~= nil
    end

    return true
end

return {
    LockerKitSkinPreviewGui = t1,
    LockerPreviewUtil = t2
}
