-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GlobalTeamKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-types").GlobalTeamKey
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local PetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "pet", "pet-type").PetType

return {
    Summer2024EventConfig = {
        teamToPet = {
            [GlobalTeamKey.SUMMER_2024_CRAB] = {
                pet = PetType.CRAB,
                lobbyGadget = LobbyGadgetType.SUMMER_2024_CRAB
            },
            [GlobalTeamKey.SUMMER_2024_TURTLE] = {
                pet = PetType.TURTLE,
                lobbyGadget = LobbyGadgetType.SUMMER_2024_TURTLE
            }
        }
    }
}
