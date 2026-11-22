-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local MountType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mount", "mount-type").MountType
local t1 = {
    [MountType.DODO_BIRD] = {
        model = "dodo_bird",
        displayName = "Dodo Bird",
        animations = {
            jump = AnimationType.DODO_BIRD_FLUTTER,
            fall = AnimationType.DODO_BIRD_FALL,
            walk = AnimationType.DODO_BIRD_WALK,
            idle = AnimationType.DODO_BIRD_IDLE
        },
        controlBoneCallback = function(p1) -- controlBoneCallback | line: 15
            return p1.RootPart.master.torso["torso.001"]
        end
    },
    [MountType.DINO] = {
        model = "dino",
        displayName = "Dino",
        animations = {
            jump = AnimationType.DINO_JUMP,
            fall = AnimationType.DINO_FALLING,
            walk = AnimationType.DINO_WALKING,
            idle = AnimationType.DINO_IDLE
        },
        controlBoneCallback = function(p2) -- controlBoneCallback | line: 29
            return p2.HumanoidRootPart.master_bone.torso["torso.001"]
        end
    },
    [MountType.ELK] = {
        model = "elk",
        displayName = "Elk",
        disableSwordSwing = true,
        mountHipYOffset = 2,
        playerMountOffset = Vector3.new(0, -1.75, 1),
        animations = {
            jump = AnimationType.ELK_JUMP,
            fall = AnimationType.ELK_FALLING,
            walk = AnimationType.ELK_WALKING,
            idle = AnimationType.ELK_IDLE
        },
        controlBoneCallback = function(p3) -- controlBoneCallback | line: 44
            return p3.RootPart["master bone"].root.spine1
        end
    },
    [MountType.TINKER] = {
        model = "tinker",
        displayName = "Tinker",
        mountHipYOffset = 0.5,
        animations = {
            jump = AnimationType.TINKER_JUMP,
            fall = AnimationType.TINKER_FALL,
            walk = AnimationType.TINKER_RUN,
            idle = AnimationType.TINKER_IDLE
        },
        controlBoneCallback = function(p4) -- controlBoneCallback | line: 60
            return p4.RootPart.root.torso.seat
        end
    },
    [MountType.IRON_TINKER] = {
        model = "iron_tinker",
        displayName = "Tinker",
        mountHipYOffset = 0.5,
        animations = {
            jump = AnimationType.TINKER_JUMP,
            fall = AnimationType.TINKER_FALL,
            walk = AnimationType.TINKER_RUN,
            idle = AnimationType.TINKER_IDLE
        },
        controlBoneCallback = function(p5) -- controlBoneCallback | line: 75
            return p5.RootPart.root.torso.seat
        end
    },
    [MountType.DIAMOND_TINKER] = {
        model = "diamond_tinker",
        displayName = "Tinker",
        mountHipYOffset = 0.5,
        animations = {
            jump = AnimationType.TINKER_JUMP,
            fall = AnimationType.TINKER_FALL,
            walk = AnimationType.TINKER_RUN,
            idle = AnimationType.TINKER_IDLE
        },
        controlBoneCallback = function(p6) -- controlBoneCallback | line: 90
            return p6.RootPart.root.torso.seat
        end
    },
    [MountType.EMERALD_TINKER] = {
        model = "emerald_tinker",
        displayName = "Tinker",
        mountHipYOffset = 0.5,
        animations = {
            jump = AnimationType.TINKER_JUMP,
            fall = AnimationType.TINKER_FALL,
            walk = AnimationType.TINKER_RUN,
            idle = AnimationType.TINKER_IDLE
        },
        controlBoneCallback = function(p7) -- controlBoneCallback | line: 105
            return p7.RootPart.root.torso.seat
        end
    },
    [MountType.VOID_TINKER] = {
        model = "void_tinker",
        displayName = "Tinker",
        mountHipYOffset = 0.5,
        animations = {
            jump = AnimationType.TINKER_JUMP,
            fall = AnimationType.TINKER_FALL,
            walk = AnimationType.TINKER_RUN,
            idle = AnimationType.TINKER_IDLE
        },
        controlBoneCallback = function(p8) -- controlBoneCallback | line: 120
            return p8.RootPart.root.torso.seat
        end
    },
    [MountType.FISH_TANK_TINKER] = {
        model = "fish_tank_tinker",
        displayName = "Tinker",
        mountHipYOffset = 0.5,
        animations = {
            jump = AnimationType.TINKER_JUMP,
            fall = AnimationType.TINKER_FALL,
            walk = AnimationType.TINKER_RUN,
            idle = AnimationType.TINKER_IDLE
        },
        controlBoneCallback = function(p9) -- controlBoneCallback | line: 135
            return p9.RootPart.root.torso.seat
        end
    },
    [MountType.FISH_TANK_IRON_TINKER] = {
        model = "fish_tank_iron_tinker",
        displayName = "Tinker",
        mountHipYOffset = 0.5,
        animations = {
            jump = AnimationType.TINKER_JUMP,
            fall = AnimationType.TINKER_FALL,
            walk = AnimationType.TINKER_RUN,
            idle = AnimationType.TINKER_IDLE
        },
        controlBoneCallback = function(p10) -- controlBoneCallback | line: 150
            return p10.RootPart.root.torso.seat
        end
    },
    [MountType.FISH_TANK_DIAMOND_TINKER] = {
        model = "fish_tank_diamond_tinker",
        displayName = "Tinker",
        mountHipYOffset = 0.5,
        animations = {
            jump = AnimationType.TINKER_JUMP,
            fall = AnimationType.TINKER_FALL,
            walk = AnimationType.TINKER_RUN,
            idle = AnimationType.TINKER_IDLE
        },
        controlBoneCallback = function(p11) -- controlBoneCallback | line: 165
            return p11.RootPart.root.torso.seat
        end
    },
    [MountType.FISH_TANK_EMERALD_TINKER] = {
        model = "fish_tank_emerald_tinker",
        displayName = "Tinker",
        mountHipYOffset = 0.5,
        animations = {
            jump = AnimationType.TINKER_JUMP,
            fall = AnimationType.TINKER_FALL,
            walk = AnimationType.TINKER_RUN,
            idle = AnimationType.TINKER_IDLE
        },
        controlBoneCallback = function(p12) -- controlBoneCallback | line: 180
            return p12.RootPart.root.torso.seat
        end
    },
    [MountType.FISH_TANK_VOID_TINKER] = {
        model = "fish_tank_void_tinker",
        displayName = "Tinker",
        mountHipYOffset = 0.5,
        animations = {
            jump = AnimationType.TINKER_JUMP,
            fall = AnimationType.TINKER_FALL,
            walk = AnimationType.TINKER_RUN,
            idle = AnimationType.TINKER_IDLE
        },
        controlBoneCallback = function(p13) -- controlBoneCallback | line: 195
            return p13.RootPart.root.torso.seat
        end
    },
    [MountType.CHAMELEON] = {
        model = "chameleon",
        displayName = "Chameleon",
        playerMountOffset = Vector3.new(0, -2.2, 0),
        playerMountRotationOffsetDegrees = Vector3.new(-80, 0, 0),
        animations = {
            jump = AnimationType.DINO_JUMP,
            fall = AnimationType.DINO_FALLING,
            walk = AnimationType.CHAMELEON_WALK,
            idle = AnimationType.CHAMELEON_IDLE
        },
        controlBoneCallback = function(p14) -- controlBoneCallback | line: 210
            return p14.body.master_bone.torso
        end
    },
    [MountType.TURKEY] = {
        model = "turkey",
        displayName = "Big Turkey",
        playerMountOffset = Vector3.new(0, -1.5, -0.5),
        playerMountRotationOffsetDegrees = Vector3.new(-65, 0, 0),
        animations = {
            jump = AnimationType.TURKEY_MOUNT_JUMP,
            fall = AnimationType.TURKEY_WALK,
            walk = AnimationType.TURKEY_MOUNT_RUN,
            idle = AnimationType.TURKEY_IDLE
        },
        controlBoneCallback = function(p15) -- controlBoneCallback | line: 226
            return p15.TurkeyMesh.Root.torsoBone
        end
    }
}

return {
    getMountMeta = function(p16) -- getMountMeta | line: 234
        -- upvalues: t1 (copy)
        return t1[p16]
    end,
    MountMeta = t1
}
