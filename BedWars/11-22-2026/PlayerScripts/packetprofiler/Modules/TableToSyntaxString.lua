-- https://lua.expert

local ParentParent = script.Parent.Parent
local Modules, Components = ParentParent.Modules, ParentParent.Components
local Packages = require(Modules.Packages)
local PacketSizeCounter = require(Packages.Directory.PacketSizeCounter)
local StudioSettings = require(Components.StudioSettings)
local t1 = {
    ["\007"] = "\\a",
    ["\008"] = "\\b",
    ["\012"] = "\\f",
    ["\n"] = "\\n",
    ["\r"] = "\\r",
    ["\t"] = "\\t",
    ["\011"] = "\\v",
    ["\000"] = "\\0"
}
local t2 = {
    ["and"] = true,
    ["break"] = true,
    ["do"] = true,
    ["else"] = true,
    ["elseif"] = true,
    ["end"] = true,
    ["false"] = true,
    ["for"] = true,
    ["function"] = true,
    ["if"] = true,
    ["in"] = true,
    ["local"] = true,
    ["nil"] = true,
    ["not"] = true,
    ["or"] = true,
    ["repeat"] = true,
    ["return"] = true,
    ["then"] = true,
    ["true"] = true,
    ["until"] = true,
    ["while"] = true,
    continue = true
}
local t3 = {
    ["&"] = "&amp;",
    ["<"] = "&lt;",
    [">"] = "&gt;",
    ["\""] = "&quot;",
    ["'"] = "&apos;"
}

local function GetByteSize(p1) -- line: 18
    -- upvalues: PacketSizeCounter (copy)
    local v1 = PacketSizeCounter.GetDataByteSize(p1)

    if v1 < 1000 then
        return (("%* bytes"):format(v1))
    end

    return string.format("%.3f kilobytes", v1 / 1000)
end

local t4 = {
    string = "ScriptString",
    number = "ScriptNumber",
    operator = "ScriptOperator",
    keyword = "ScriptKeyword",
    boolean = "ScriptKeyword",
    builtin = "ScriptBuiltInFunction",
    funcname = "ScriptFunctionName",
    text = "ScriptText",
    ["nil"] = "ScriptKeyword",
    bytesize = "ScriptComment",
    bracket = "ScriptBracket"
}
local t5 = {}

local function UpdateStyleGuideColors() -- line: 42
    -- upvalues: StudioSettings (copy), t4 (copy), t5 (copy)
    local Theme = StudioSettings.Theme

    for v2, v3 in t4 do
        t5[v2] = ("#%*"):format((Theme:GetColor(v3):ToHex()))
    end
end

UpdateStyleGuideColors()
StudioSettings.ThemeChanged:Connect(UpdateStyleGuideColors)

local function Syntax(p2, p3) -- line: 52
    -- upvalues: t5 (copy)
    return string.format("<font color=\"%s\">%s</font>", t5[p3] or t5.text, p2)
end

local t6 = {
    ["."] = string.format("<font color=\"%s\">%s</font>", t5.operator or t5.text, "."),
    [","] = string.format("<font color=\"%s\">%s</font>", t5.text or t5.text, ","),
    ["="] = string.format("<font color=\"%s\">%s</font>", t5.operator or t5.text, "="),
    ["("] = string.format("<font color=\"%s\">%s</font>", t5.bracket or t5.text, "("),
    [")"] = string.format("<font color=\"%s\">%s</font>", t5.bracket or t5.text, ")"),
    ["{"] = string.format("<font color=\"%s\">%s</font>", t5.bracket or t5.text, "{"),
    ["}"] = string.format("<font color=\"%s\">%s</font>", t5.bracket or t5.text, "}"),
    ["["] = string.format("<font color=\"%s\">%s</font>", t5.bracket or t5.text, "["),
    ["]"] = string.format("<font color=\"%s\">%s</font>", t5.bracket or t5.text, "]")
}

local function CleanupString(p4) -- line: 68
    -- upvalues: t1 (copy), t3 (copy)
    local v4 = string.gsub(p4, "[%c%z]", t1)

    return (string.gsub(v4, "[%&%<%>%\"%']", t3))
end

local function GetHierarchy(p5) -- line: 74
    -- upvalues: t1 (copy), t2 (copy), t3 (copy), t5 (copy), t6 (copy)
    local v6 = ""
    local v7 = true

    while v7 do
        local Parent = p5.Parent

        v7 = Parent and Parent.Parent and Parent ~= game

        local Name = p5.Name
        local v8 = string.gsub(Name, "[%c%z]", t1)
        local v9 = string.gsub(v8, "[%&%<%>%\"%']", t3)
        local v10, v11, format, _string, v12

        if t2[v9] then
            v10 = t6["["]
            v11 = ("&quot;%*&quot;"):format(v9)
            format = string.format
            _string = t5.string or t5.text
            v12 = false
        elseif string.match(v9, "^[_%a][_%w]*$") then
            v12 = true
        else
            v10 = t6["["]
            v11 = ("&quot;%*&quot;"):format(v9)
            format = string.format
            _string = t5.string or t5.text
            v12 = false
        end

        local v13

        if v12 then
            local v14 = if v7 then t6["."] else nil

            v13 = ("%*%*"):format(if not v7 or not v14 then "" else v14, (string.format("<font color=\"%s\">%s</font>", t5.text or t5.text, v9)))
        else
            v13 = ("%*%*%*"):format(v10, format("<font color=\"%s\">%s</font>", _string, v11), t6["]"])
        end

        p5 = Parent
        v6 = v13 .. v6
    end

    return v6
end

local function ReadBuffer(p6) -- line: 95
    local v15 = buffer.len(p6)
    local v16 = table.create(v15)

    for i = 0, v15 - 1 do
        table.insert(v16, (buffer.readu8(p6, i)))
    end

    return table.concat(v16, " ")
end

local function SerializeType(p7, p8) -- line: 105
    -- upvalues: t1 (copy), t3 (copy), t5 (copy), Syntax (copy), t6 (copy), GetHierarchy (copy), ReadBuffer (copy)
    if p8 == "string" then
        local format = string.format
        local v18 = string.gsub(p7, "[%c%z]", t1)

        return Syntax(format("&quot;%s&quot;", (string.gsub(v18, "[%&%<%>%\"%']", t3))), "string")
    end

    if p8 == "Instance" then
        return (GetHierarchy(p7))
    end

    if p8 == "buffer" then
        local buffer = string.format("<font color=\"%s\">%s</font>", t5.builtin or t5.text, "buffer")
        local v19 = t6["."]
        local new = string.format("<font color=\"%s\">%s</font>", t5.builtin or t5.text, "new")
        local v20 = t6["("]
        local v21 = ReadBuffer(p7)

        return (("%*%*%*%*%*%*"):format(buffer, v19, new, v20, string.format("<font color=\"%s\">%s</font>", t5.number or t5.text, v21), t6[")"]))
    end

    if type(p7) == p8 then
        return Syntax(tostring(p7), p8)
    end

    local v22 = string.format("<font color=\"%s\">%s</font>", t5.builtin or t5.text, p8)
    local v23 = t6["."]
    local new = string.format("<font color=\"%s\">%s</font>", t5.builtin or t5.text, "new")
    local v24 = t6["("]
    local v25 = tostring(p7)

    return (("%*%*%*%*%*%*"):format(v22, v23, new, v24, string.format("<font color=\"%s\">%s</font>", t5.number or t5.text, v25), t6[")"]))
end

local function TableToSyntaxString(p9, p10, p11, p12) -- line: 119
    -- upvalues: PacketSizeCounter (copy), t1 (copy), t2 (copy), t3 (copy), t5 (copy), Syntax (copy), t6 (copy), SerializeType (copy), TableToSyntaxString (copy)
    p11 = p11 or {}

    if p11[p9] then
        return Syntax("&quot;[Cyclic reference]&quot;", "string")
    end

    p11[p9] = true

    local v27 = not p10
    local v28 = (p12 or 0) + 1
    local v29 = string.rep("    ", v28 - 1)
    local v30 = string.rep("    ", v28 - 2)
    local t7 = {
        v28 ~= 1 and t6["{"] or ""
    }
    local v31 = next(p9) == nil
    local v32 = true
    local n1 = 1

    for v33, v34 in p9 do
        if n1 ~= v33 then
            v32 = false
        end

        local v35 = typeof(v33)
        local v36 = typeof(v34)
        local v37 = ""

        if v35 == "table" then
            v37 = ""
        elseif v27 then
            local v38 = PacketSizeCounter.GetDataByteSize(v33)
            local v39 = if v38 < 1000 then ("%* bytes"):format(v38) else string.format("%.3f kilobytes", v38 / 1000)

            v37 = (": %* "):format((string.format("<font color=\"%s\">%s</font>", t5.bytesize or t5.text, v39)))
        end

        local v40 = ""

        if v36 == "table" then
            v40 = ""
        elseif v27 then
            local v41 = PacketSizeCounter.GetDataByteSize(v34)
            local v42 = if v41 < 1000 then ("%* bytes"):format(v41) else string.format("%.3f kilobytes", v41 / 1000)

            v40 = (": %*"):format((string.format("<font color=\"%s\">%s</font>", t5.bytesize or t5.text, v42)))
        end

        local v43

        if v35 == "string" then
            local v44 = string.gsub(v33, "[%c%z]", t1)

            v43 = string.gsub(v44, "[%&%<%>%\"%']", t3)

            if t2[v43] or not string.match(v43, "^[_%a][_%w]*$") then
                v43 = string.format(("%*%*%*"):format(t6["["], string.format("<font color=\"%s\">%s</font>", t5.string or t5.text, "&quot;%s&quot;"), t6["]"]), v43)
            end
        else
            local v45 = if v35 == "table" then TableToSyntaxString(v33, p10, p11, 1) else SerializeType(v33, v35)

            v43 = ("%*%*%*"):format(t6["["], v45, t6["]"])
        end

        local v46 = if v36 == "table" then TableToSyntaxString(v34, p10, p11, v28) else SerializeType(v34, v36)
        local v47 = if n1 == 1 and v29 then v29 else ("\n%*"):format(v29)

        if not (v32 and v46) then
            v46 = ("%*%* %* %*"):format(v43, v37, t6["="], v46)
        end

        t7[n1] = ("%*%*%*%*"):format(v47, v46, v40, t6[","])
        n1 += 1
    end

    if v28 == 1 then
        if v31 then
            return ""
        end

        return (table.concat(t7, ""))
    end

    if v31 then
        return (("%*%*"):format(t6["{"], t6["}"]))
    end

    return (("%*\n%*\n%*%*"):format(t6["{"], table.concat(t7, ""), v30, t6["}"]))
end

return TableToSyntaxString
