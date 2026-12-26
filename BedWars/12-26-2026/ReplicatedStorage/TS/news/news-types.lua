-- https://lua.expert

local images = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.WIZARD_INTRO = "wizard_intro"
t1.wizard_intro = "WIZARD_INTRO"
self.THE_COVEN = "the_coven"
t1.the_coven = "THE_COVEN"
self.LNY_DRAGON_KIT = "lny_dragon_kit"
t1.lny_dragon_kit = "LNY_DRAGON_KIT"
self.NEWSPAPER_ISSUE_1 = "newspaper_issue_1"
t1.newspaper_issue_1 = "NEWSPAPER_ISSUE_1"
self.NEWSPAPER_ISSUE_2 = "newspaper_issue_2"
t1.newspaper_issue_2 = "NEWSPAPER_ISSUE_2"

return {
    News = self,
    SELECTED_NEWS = self.NEWSPAPER_ISSUE_2,
    NewsMeta = {
        [self.WIZARD_INTRO] = {
            title = "Zeno The Wizard",
            coverArt = images.news.zeno_the_wizard.zeno_the_wizard_cover_art,
            pageAssetIds = {
                images.news.zeno_the_wizard.zeno_the_wizard_cover_art,
                images.news.zeno_the_wizard.zeno_the_wizard_page_asset_2,
                images.news.zeno_the_wizard.zeno_the_wizard_page_asset
            }
        },
        [self.THE_COVEN] = {
            title = "The Coven",
            coverArt = images.news.the_coven.the_coven_cover_art,
            pageAssetIds = {
                images.news.the_coven.the_coven_cover_art,
                images.news.the_coven.the_coven_page_asset
            }
        },
        [self.LNY_DRAGON_KIT] = {
            title = "Night Market Dragon",
            coverArt = images.news.night_market_dragon.night_market_dragon_cover_art,
            pageAssetIds = {
                images.news.night_market_dragon.night_market_dragon_cover_art,
                images.news.night_market_dragon.night_market_dragon_page_asset_2,
                images.news.night_market_dragon.night_market_dragon_page_asset_1
            }
        },
        [self.NEWSPAPER_ISSUE_1] = {
            title = "BedWars Times - Issue 1",
            disabled = true,
            coverArt = images.news.bedwars_times.issue_1.bears_times_issue_1_cover_art,
            pageAssetIds = {
                images.news.bedwars_times.issue_1.bears_times_issue_1_cover_art,
                images.news.bedwars_times.issue_1.bears_times_issue_1_page_asset
            }
        },
        [self.NEWSPAPER_ISSUE_2] = {
            title = "BedWars Times - Issue 3",
            coverArt = images.news.bedwars_times.issue_3.bears_times_issue_3_cover_art,
            pageAssetIds = {
                images.news.bedwars_times.issue_3.bears_times_issue_3_cover_art,
                images.news.bedwars_times.issue_3.bears_times_issue_3_page_asset
            }
        }
    }
}
