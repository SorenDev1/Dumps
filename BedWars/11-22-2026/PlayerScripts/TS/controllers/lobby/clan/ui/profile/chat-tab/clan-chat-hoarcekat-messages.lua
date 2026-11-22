-- https://lua.expert

local OfflinePlayerUtil = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").OfflinePlayerUtil
local t1 = {}

for v1, v2 in OfflinePlayerUtil.Dummy.Asen do
    t1[v1] = v2
end

t1.message = "1 hi"
t1.time = os.time()

local t2 = {}

for v3, v4 in OfflinePlayerUtil.Dummy.Asen do
    t2[v3] = v4
end

t2.message = "2 hi my name is asen. And i'm a pro at modeling!"
t2.time = os.time()

local t3 = {}

for v5, v6 in OfflinePlayerUtil.Dummy.Asen do
    t3[v5] = v6
end

t3.message = "3 hi"
t3.time = os.time()

local t4 = {}

for v7, v8 in OfflinePlayerUtil.Dummy.Asen do
    t4[v7] = v8
end

t4.message = "4 hi"
t4.time = os.time()

local t5 = {}

for v9, v10 in OfflinePlayerUtil.Dummy.Asen do
    t5[v9] = v10
end

t5.message = "5 hi"
t5.time = os.time()

local t6 = {}

for v11, v12 in OfflinePlayerUtil.Dummy.Asen do
    t6[v11] = v12
end

t6.message = "6 hi"
t6.time = os.time()

local t7 = {}

for v13, v14 in OfflinePlayerUtil.Dummy.Asen do
    t7[v13] = v14
end

t7.message = "7 hi"
t7.time = os.time()

local t8 = {}

for v15, v16 in OfflinePlayerUtil.Dummy.Asen do
    t8[v15] = v16
end

t8.message = "8 hi"
t8.time = os.time()

local t9 = {}

for v17, v18 in OfflinePlayerUtil.Dummy.Asen do
    t9[v17] = v18
end

t9.message = "9 hi"
t9.time = os.time()

local t10 = {}

for v19, v20 in OfflinePlayerUtil.Dummy.SnickTrix do
    t10[v19] = v20
end

t10.message = "10 hi"
t10.time = os.time()

local t11 = {}

for v21, v22 in OfflinePlayerUtil.Dummy.Chase do
    t11[v21] = v22
end

t11.message = "11 last message"
t11.time = os.time()

local t12 = {}

for v23, v24 in OfflinePlayerUtil.Dummy.oiogy do
    t12[v23] = v24
end

t12.message = "12 last last message"
t12.time = os.time()

return {
    ClanChatHoarcekatMessages = {
        t1,
        t2,
        t3,
        t4,
        t5,
        t6,
        t7,
        t8,
        t9,
        t10,
        t11,
        t12
    }
}
