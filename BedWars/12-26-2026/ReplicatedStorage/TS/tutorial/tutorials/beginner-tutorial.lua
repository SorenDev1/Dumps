-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local TutorialTheme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tutorial", "tutorial-theme").TutorialTheme
local t1 = {
    name = "Introduction",
    dialogue = {
        start = {
            "Welcome to <font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(97, 222, 254)) .. "\"><b>Bed</b></font><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 84, 98)) .. "\"><b>Wars</b></font>!",
            "Your goal is to protect your bed and destroy the other team's bed."
        }
    }
}
local t2 = {
    name = "Generator",
    prevSection = "introduction",
    tasks = {
        collect_iron = {
            totalProgress = 5,
            description = "Collect <font color=\"" .. TutorialTheme.iron .. "\">iron</font>."
        }
    },
    dialogue = {
        start = { "Collect <font color=\"" .. TutorialTheme.iron .. "\">iron</font> from your base <font color=\"" .. TutorialTheme.highlightBlue .. "\">generator</font>." },
        ["end"] = { "Great job!" }
    }
}
local t3 = {
    name = "Shop",
    prevSection = "generator",
    tasks = {
        buy_blocks = {
            totalProgress = 8,
            description = "Use <font color=\"" .. TutorialTheme.iron .. "\">iron</font> to buy <font color=\"" .. TutorialTheme.item .. "\">Wool Blocks</font>."
        },
        buy_armor = {
            totalProgress = 1,
            description = "Use <font color=\"" .. TutorialTheme.iron .. "\">iron</font> to buy some <font color=\"" .. TutorialTheme.item .. "\">Leather Armor</font>."
        },
        buy_sword = {
            totalProgress = 1,
            description = "Use <font color=\"" .. TutorialTheme.iron .. "\">iron</font> to buy a <font color=\"" .. TutorialTheme.item .. "\">Stone Sword</font>."
        }
    },
    dialogue = {
        start = { "Talk to the shopkeeper and buy <font color=\"" .. TutorialTheme.item .. "\">wool blocks</font>, <font color=\"" .. TutorialTheme.item .. "\">armor</font>, and a <font color=\"" .. TutorialTheme.item .. "\">sword</font>." },
        ["end"] = { "Now you're ready to build!" }
    }
}
local t4 = {
    name = "Selecting Blocks",
    prevSection = "shop",
    tasks = {
        select_blocks = {
            totalProgress = 1,
            description = "Select the <font color=\"" .. TutorialTheme.woolBlue .. "\">wool blocks</font> in your inventory."
        }
    },
    dialogue = {
        start = { "Select the <font color=\"" .. TutorialTheme.woolBlue .. "\">wool blocks</font> in your inventory. Tap the inventory slot or press 3 on your keyboard." }
    }
}
local t5 = {
    name = "Place Block",
    prevSection = "block",
    tasks = {
        place_block = {
            totalProgress = 1,
            description = "Place a <font color=\"" .. TutorialTheme.woolBlue .. "\">wool block</font>."
        }
    },
    dialogue = {
        start = { "Place a <font color=\"" .. TutorialTheme.woolBlue .. "\">wool block</font> in the highlighted space." },
        ["end"] = { "Great job! You've placed a <font color=\"" .. TutorialTheme.woolBlue .. "\">block</font>!" }
    }
}
local t6 = {
    name = "Equip Pickaxe",
    prevSection = "place_block",
    tasks = {
        equip_pickaxe = {
            totalProgress = 1,
            description = "Select the <font color=\"" .. TutorialTheme.item .. "\">pickaxe</font> in your inventory."
        }
    },
    dialogue = {
        start = { "Equip the <font color=\"" .. TutorialTheme.item .. "\">pickaxe</font> in your inventory. Tap the inventory slot or press 2 on your keyboard." }
    }
}
local t7 = {
    name = "Break Block",
    prevSection = "equip_pickaxe",
    tasks = {
        break_block = {
            totalProgress = 1,
            description = "Break the <font color=\"" .. TutorialTheme.woolBlue .. "\">block</font>."
        }
    },
    dialogue = {
        start = { "Break the <font color=\"" .. TutorialTheme.woolBlue .. "\">block</font> you just placed." },
        ["end"] = { "Great job! Now you know how to place and break blocks." }
    }
}
local t8 = {
    name = "Bed Protection",
    prevSection = "break_block",
    tasks = {
        place_bed_blocks = {
            totalProgress = 8,
            description = "Place <font color=\"" .. TutorialTheme.woolBlue .. "\">wool blocks</font> around your <font color=\"" .. TutorialTheme.bed .. "\">bed</font>."
        }
    },
    dialogue = {
        start = {
            "Your <font color=\"" .. TutorialTheme.bed .. "\">bed</font> is the most important thing to protect.",
            "Place down the <font color=\"" .. TutorialTheme.woolBlue .. "\">wool</font> so that it covers up your <font color=\"" .. TutorialTheme.bed .. "\">bed</font>."
        },
        ["end"] = { "This makes it harder for the enemy team to break your bed." }
    }
}

return {
    BeginnerTutorialSections = {
        introduction = t1,
        generator = t2,
        block = t4,
        place_block = t5,
        equip_pickaxe = t6,
        break_block = t7,
        shop = t3,
        sprint = {
            name = "Sprinting",
            prevSection = "bed",
            tasks = {
                sprint = {
                    totalProgress = 5,
                    description = "Sprint for a total of <font color=\"" .. TutorialTheme.highlightBlue .. "\">5 seconds</font>."
                }
            },
            dialogue = {
                start = {
                    "Now it's time to teach you how to <font color=\"" .. TutorialTheme.highlightBlue .. "\">sprint</font>.",
                    {
                        mobileText = "Press the highlighted button on the right side of the screen to toggle sprinting.",
                        gamepadText = "Press down on the left stick to toggle sprinting.",
                        text = "Hold the <font color=\"" .. TutorialTheme.highlightBlue .. "\">Left Shift</font> key while moving to sprint."
                    }
                }
            }
        },
        bed = t8,
        path_to_diamond_emerald_gen = {
            name = "Go to the Diamond and Emerald Generators",
            prevSection = "sprint",
            tasks = {
                path_to_diamond_emerald_gen = {
                    totalProgress = 1,
                    description = "Use blocks to build a bridge to the <font color=\"" .. TutorialTheme.diamond .. "\">diamond</font> and <font color=\"" .. TutorialTheme.emerald .. "\">emerald</font> generators."
                }
            },
            dialogue = {
                start = {
                    "<font color=\"" .. TutorialTheme.diamond .. "\">Diamonds</font> and <font color=\"" .. TutorialTheme.emerald .. "\">emeralds</font> spawn from generators on the map.",
                    "Use blocks to build a bridge to the <font color=\"" .. TutorialTheme.diamond .. "\">diamond</font> and <font color=\"" .. TutorialTheme.emerald .. "\">emerald</font> generators."
                }
            }
        },
        diamond_emerald_gen = {
            name = "Diamond and Emerald Generators",
            prevSection = "path_to_diamond_emerald_gen",
            tasks = {
                collect_diamonds = {
                    totalProgress = 1,
                    description = "Gather <font color=\"" .. TutorialTheme.diamond .. "\">diamonds</font>."
                },
                collect_emeralds = {
                    totalProgress = 1,
                    description = "Gather <font color=\"" .. TutorialTheme.emerald .. "\">emeralds</font>."
                }
            },
            dialogue = {
                start = { "Let's try collecting some <font color=\"" .. TutorialTheme.diamond .. "\">diamonds</font> and <font color=\"" .. TutorialTheme.emerald .. "\">emeralds</font> from the generators." }
            }
        },
        recall = {
            name = "Recall",
            prevSection = "diamond_emerald_gen",
            tasks = {
                recall = {
                    totalProgress = 1,
                    description = "<font color=\"" .. TutorialTheme.recall .. "\">Recall</font> to base."
                }
            },
            dialogue = {
                start = {
                    "Now that we have our <font color=\"" .. TutorialTheme.diamond .. "\">diamonds</font> and <font color=\"" .. TutorialTheme.emerald .. "\">emeralds</font>, let's head back to base!",
                    "Press the <font color=\"" .. TutorialTheme.recall .. "\">recall</font> button to teleport back to your base. Tap the button or press the C key on your keyboard."
                },
                ["end"] = { "You've returned to your team's base." }
            }
        },
        team_upgrades = {
            name = "Team Upgrades",
            prevSection = "recall",
            tasks = {
                team_upgrade = {
                    totalProgress = 1,
                    description = "Talk to the <font color=\"" .. TutorialTheme.upgrade .. "\">team upgrade</font> shopkeeper."
                }
            },
            dialogue = {
                start = { "Let's use the <font color=\"" .. TutorialTheme.diamond .. "\">diamonds</font> we just collected to purchase an <font color=\"" .. TutorialTheme.upgrade .. "\">upgrade</font> for your team." }
            }
        },
        purchase_upgrade = {
            name = "Purchase Upgrade",
            prevSection = "team_upgrades",
            tasks = {
                purchase_upgrade = {
                    totalProgress = 1,
                    description = "Purchase a <font color=\"" .. TutorialTheme.upgrade .. "\">Team Upgrade</font>."
                }
            },
            dialogue = {
                start = {
                    "Your can use diamonds to purchase different upgrades for your team.",
                    "You can increase your damage and armor strength or improve your team generator.",
                    "Try purchasing any of these <font color=\"" .. TutorialTheme.upgrade .. "\">Team Upgrades</font> using the <font color=\"" .. TutorialTheme.diamond .. "\">diamonds</font> you just collected."
                },
                ["end"] = { "Great job! Diamonds help you and your team grow stronger!" }
            }
        },
        basic_combat = {
            name = "Basic Combat",
            prevSection = "purchase_upgrade",
            tasks = {
                kill_enemy = {
                    totalProgress = 1,
                    description = "Kill the <font color=\"" .. TutorialTheme.enemy .. "\">enemy player</font>."
                }
            },
            dialogue = {
                start = {
                    "Oh no! An <font color=\"" .. TutorialTheme.enemy .. "\">enemy</font> is attacking!",
                    "Attack the <font color=\"" .. TutorialTheme.enemy .. "\">enemy</font> with your sword to defeat them."
                },
                ["end"] = { "Great job! The <font color=\"" .. TutorialTheme.enemy .. "\">enemy</font> is now on a respawn timer." }
            }
        },
        path_to_enemy_bed = {
            name = "Go to the Enemy Bed",
            prevSection = "basic_combat",
            tasks = {
                path_to_enemy_bed = {
                    totalProgress = 1,
                    description = "Use blocks to build a bridge to the <font color=\"" .. TutorialTheme.enemy .. "\">enemy's bed</font>."
                }
            },
            dialogue = {
                start = {
                    "The <font color=\"" .. TutorialTheme.enemy .. "\">enemy</font> can't defend their bed while they are respawning.",
                    "Let's build a bridge to the enemy bed!"
                },
                ["end"] = { "You've reached the enemy bed." }
            }
        },
        equip_axe = {
            name = "Equip Axe",
            prevSection = "path_to_enemy_bed",
            tasks = {
                equip_axe = {
                    totalProgress = 1,
                    description = "Select the <font color=\"" .. TutorialTheme.item .. "\">axe</font> in your inventory."
                }
            },
            dialogue = {
                start = {
                    "You can use an <font color=\"" .. TutorialTheme.item .. "\">axe</font> to break beds faster than a pickaxe.",
                    "Equip the <font color=\"" .. TutorialTheme.item .. "\">axe</font> in your inventory."
                }
            }
        },
        break_bed = {
            name = "Break Bed",
            prevSection = "equip_axe",
            tasks = {
                break_bed = {
                    totalProgress = 1,
                    description = "Break the <font color=\"" .. TutorialTheme.enemy .. "\">enemy's bed</font> with your <font color=\"" .. TutorialTheme.item .. "\">axe</font>."
                }
            },
            dialogue = {
                start = { "Now we can quickly break the <font color=\"" .. TutorialTheme.enemy .. "\">enemy's bed</font>." },
                ["end"] = { "Great job! When a player's bed is destroyed, they cannot respawn after dying." }
            }
        },
        final_kill = {
            name = "Final Kill",
            prevSection = "break_bed",
            tasks = {
                final_kill = {
                    totalProgress = 1,
                    description = "Defeat the <font color=\"" .. TutorialTheme.enemy .. "\">enemy</font> to win the game."
                }
            },
            dialogue = {
                start = {
                    "The <font color=\"" .. TutorialTheme.enemy .. "\">enemy player</font> is back! But they don't have a bed anymore.",
                    "Defeat the <font color=\"" .. TutorialTheme.enemy .. "\">enemy</font> to win the game!"
                },
                ["end"] = { "Congratulations on your first victory!" }
            }
        }
    }
}
