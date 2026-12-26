-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, StringUtil = out.ColorUtil, out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 8
    -- upvalues: RuntimeLib (copy), ColorUtil (copy), StringUtil (copy), src (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState("")

    local function v4() -- line: 12
        -- upvalues: p1 (copy), StringUtil (copy)
        local v6 = math.max(0, p1.EndTime - os.time())

        return StringUtil.formatCountdownTime(v6, {
            hours = true,
            days = true,
            seperator = " : "
        })
    end

    useEffect(function() -- line: 20
        -- upvalues: v3 (copy), v4 (copy), RuntimeLib (copy)
        local v7 = true

        RuntimeLib.Promise.defer(function() -- line: 22
            -- upvalues: v7 (ref), v3 (copy), v4 (copy)
            while true do
                local v8 = task.wait(0.2)

                if v8 ~= 0 and v8 == v8 then
                    v8 = v8 and v7
                end

                if v8 ~= 0 and v8 == v8 and v8 then
                    v3(v4())
                    continue
                end

                break
            end
        end)

        return function() -- line: 34
            -- upvalues: v7 (ref)
            v7 = false

            return v7
        end
    end, {})

    return src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextTransparency = 0.3,
        RichText = true,
        TextSize = 18,
        AnchorPoint = p1.AnchorPoint,
        Position = p1.Position,
        Size = UDim2.fromScale(0, 1),
        AutomaticSize = Enum.AutomaticSize.X,
        Text = "<b>Expires in " .. v2 .. "</b>",
        TextXAlignment = Enum.TextXAlignment.Right,
        TextColor3 = ColorUtil.WHITE,
        Font = Enum.Font.Roboto
    })
end

return {
    MissionsListTimer = src2.new(src)(v1)
}
