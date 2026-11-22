-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TitleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-meta").TitleMeta
local LobbyTitle = RuntimeLib.import(script, script.Parent, "lobby-title").LobbyTitle

local function v1(p1, p2) -- line: 7
    -- upvalues: src (copy), TitleMeta (copy), LobbyTitle (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(nil)
    local v4, v5 = useState(nil)

    useEffect(function() -- line: 12
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), TitleMeta (copy)
        local TitleType = p1.Player:GetAttribute("TitleType")

        if TitleType then
            v3(TitleType)

            if TitleMeta[TitleType].statsTracking then
                local TitleSuffix = p1.Player:GetAttribute("TitleSuffix")

                if TitleSuffix ~= "" and TitleSuffix then
                    v5(TitleSuffix)
                end
            end
        end

        local connection = p1.Player:GetAttributeChangedSignal("TitleType"):Connect(function() -- line: 24
            -- upvalues: p1 (copy), v3 (copy), v5 (copy), TitleMeta (copy)
            local TitleType = p1.Player:GetAttribute("TitleType")

            v3(TitleType)

            if TitleType then
                if TitleMeta[TitleType].statsTracking then
                    local TitleSuffix = p1.Player:GetAttribute("TitleSuffix")

                    if TitleSuffix ~= "" and TitleSuffix then
                        v5(TitleSuffix)
                    end
                else
                    v5(nil)
                end
            end
        end)

        return function() -- line: 39
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})

    if v2 then
        return src.createElement(LobbyTitle, {
            TitleType = v2,
            TextLabelProps = p1.TextLabelProps,
            suffix = v4
        })
    end

    return src.createFragment()
end

return {
    PlayerLobbyTitle = src2.new(src)(v1)
}
