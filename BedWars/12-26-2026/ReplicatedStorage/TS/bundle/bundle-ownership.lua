-- https://lua.expert

return {
    getOwnedBundleRewards = function(p1, p2, p3, p4) -- getOwnedBundleRewards | line: 2
        local rewards = p1.rewards

        local function v1(p5) -- line: 4
            -- upvalues: p2 (copy), p3 (copy), p4 (copy)
            if p5.kit then
                local kit = p5.kit

                return table.find(p2, kit) ~= nil
            end

            if p5.kitSkin then
                local kitSkin = p5.kitSkin

                return table.find(p3, kitSkin) ~= nil
            end

            if p5.bedSkin then
                local bedSkins = p4.bedSkins

                if bedSkins ~= nil then
                    local bedSkin = p5.bedSkin

                    bedSkins = table.find(bedSkins, bedSkin) ~= nil
                end

                return bedSkins
            end

            if p5.itemSkin then
                local itemSkins = p4.itemSkins

                if itemSkins ~= nil then
                    local itemSkin = p5.itemSkin

                    itemSkins = table.find(itemSkins, itemSkin) ~= nil
                end

                if itemSkins then
                    return itemSkins
                end

                local bedSkins = p4.bedSkins

                if bedSkins ~= nil then
                    local itemSkin = p5.itemSkin

                    bedSkins = table.find(bedSkins, itemSkin) ~= nil
                end

                return bedSkins
            end

            if p5.emote then
                local emotes = p4.emotes

                if emotes ~= nil then
                    local emote = p5.emote

                    emotes = table.find(emotes, emote) ~= nil
                end

                return emotes
            end

            if p5.title then
                local titles = p4.titles

                if titles ~= nil then
                    local title = p5.title

                    titles = table.find(titles, title) ~= nil
                end

                return titles
            end

            if p5.killEffect then
                local killEffects = p4.killEffects

                if killEffects ~= nil then
                    local killEffect = p5.killEffect

                    killEffects = table.find(killEffects, killEffect) ~= nil
                end

                return killEffects
            end

            if p5.winEffect then
                local winEffects = p4.winEffects

                if winEffects ~= nil then
                    local winEffect = p5.winEffect

                    winEffects = table.find(winEffects, winEffect) ~= nil
                end

                return winEffects
            end

            if p5.bedBreakEffect then
                local breakBedEffects = p4.breakBedEffects

                if breakBedEffects ~= nil then
                    local bedBreakEffect = p5.bedBreakEffect

                    breakBedEffects = table.find(breakBedEffects, bedBreakEffect) ~= nil
                end

                return breakBedEffects
            end

            if not p5.lobbyGadget then
                return false
            end

            local lobbyGadgets = p4.lobbyGadgets

            if lobbyGadgets ~= nil then
                local lobbyGadget = p5.lobbyGadget

                lobbyGadgets = table.find(lobbyGadgets, lobbyGadget) ~= nil
            end

            return lobbyGadgets
        end

        local t1 = {}
        local n1 = 0

        for v2, v3 in rewards do
            if v1(v3, v2 - 1, rewards) == true then
                n1 += 1
                t1[n1] = v3
            end
        end

        return t1
    end
}
