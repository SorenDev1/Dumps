-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.INACTIVE = "inactive"
t1.inactive = "INACTIVE"
self.INCOMING = "incoming"
t1.incoming = "INCOMING"
self.CAGED = "caged"
t1.caged = "CAGED"
self.RISING = "rising"
t1.rising = "RISING"
self.AT_CENTER = "at_center"
t1.at_center = "AT_CENTER"
self.HELD = "held"
t1.held = "HELD"
self.ON_GROUND = "on_ground"
t1.on_ground = "ON_GROUND"
self.RETURNING = "returning"
t1.returning = "RETURNING"
self.ENDED = "ended"
t1.ended = "ENDED"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.WINTER_CROWN_STATE = "WinterCrownState"
t4.WinterCrownState = "WINTER_CROWN_STATE"
self2.WINTER_CROWN_STATE_CHANGED_AT = "WinterCrownStateChangedAt"
t4.WinterCrownStateChangedAt = "WINTER_CROWN_STATE_CHANGED_AT"
self2.WINTER_CROWN_ARRIVAL_TIME = "WinterCrownArrivalTime"
t4.WinterCrownArrivalTime = "WINTER_CROWN_ARRIVAL_TIME"
self2.WINTER_CROWN_WARNING_TIME = "WinterCrownWarningTime"
t4.WinterCrownWarningTime = "WINTER_CROWN_WARNING_TIME"
self2.WINTER_CROWN_COUNTDOWN_TIME = "WinterCrownCountdownTime"
t4.WinterCrownCountdownTime = "WINTER_CROWN_COUNTDOWN_TIME"
self2.WINTER_CROWN_CENTER = "WinterCrownCenter"
t4.WinterCrownCenter = "WINTER_CROWN_CENTER"
self2.WINTER_CROWN_FLOOR = "WinterCrownFloor"
t4.WinterCrownFloor = "WINTER_CROWN_FLOOR"
self2.WINTER_CROWN_POSITION = "WinterCrownPosition"
t4.WinterCrownPosition = "WINTER_CROWN_POSITION"
self2.WINTER_CROWN_FLIGHT_FROM = "WinterCrownFlightFrom"
t4.WinterCrownFlightFrom = "WINTER_CROWN_FLIGHT_FROM"
self2.WINTER_CROWN_FLIGHT_START = "WinterCrownFlightStart"
t4.WinterCrownFlightStart = "WINTER_CROWN_FLIGHT_START"
self2.WINTER_CROWN_FLIGHT_END = "WinterCrownFlightEnd"
t4.WinterCrownFlightEnd = "WINTER_CROWN_FLIGHT_END"
self2.WINTER_CROWN_CLAIMABLE_AT = "WinterCrownClaimableAt"
t4.WinterCrownClaimableAt = "WINTER_CROWN_CLAIMABLE_AT"
self2.WINTER_CROWN_HOLDER = "WinterCrownHolder"
t4.WinterCrownHolder = "WINTER_CROWN_HOLDER"
self2.WINTER_CROWN_HOLDER_TEAM = "WinterCrownHolderTeam"
t4.WinterCrownHolderTeam = "WINTER_CROWN_HOLDER_TEAM"
self2.WINTER_CROWN_REIGN_START = "WinterCrownReignStart"
t4.WinterCrownReignStart = "WINTER_CROWN_REIGN_START"
self2.WINTER_CROWN_KING_LAST_HIT_AT = "WinterCrownKingLastHitAt"
t4.WinterCrownKingLastHitAt = "WINTER_CROWN_KING_LAST_HIT_AT"
self2.WINTER_CROWN_CAGE_HEALTH = "WinterCrownCageHealth"
t4.WinterCrownCageHealth = "WINTER_CROWN_CAGE_HEALTH"
self2.WINTER_CROWN_CAGE_MAX_HEALTH = "WinterCrownCageMaxHealth"
t4.WinterCrownCageMaxHealth = "WINTER_CROWN_CAGE_MAX_HEALTH"
self2.WINTER_CROWN_RING_CENTER = "WinterCrownRingCenter"
t4.WinterCrownRingCenter = "WINTER_CROWN_RING_CENTER"
self2.WINTER_CROWN_RING_RADIUS = "WinterCrownRingRadius"
t4.WinterCrownRingRadius = "WINTER_CROWN_RING_RADIUS"
self2.WINTER_CROWN_CLAIM_TEAM = "WinterCrownClaimTeam"
t4.WinterCrownClaimTeam = "WINTER_CROWN_CLAIM_TEAM"
self2.WINTER_CROWN_CLAIM_PROGRESS = "WinterCrownClaimProgress"
t4.WinterCrownClaimProgress = "WINTER_CROWN_CLAIM_PROGRESS"
self2.WINTER_CROWN_CLAIM_CONTESTED = "WinterCrownClaimContested"
t4.WinterCrownClaimContested = "WINTER_CROWN_CLAIM_CONTESTED"
self2.WINTER_CROWN_CLAIMANT = "WinterCrownClaimant"
t4.WinterCrownClaimant = "WINTER_CROWN_CLAIMANT"
self2.WINTER_CROWN_CLAIM_COUNT = "WinterCrownClaimCount"
t4.WinterCrownClaimCount = "WINTER_CROWN_CLAIM_COUNT"
self2.WINTER_CROWN_CLAIM_PROTECTED_UNTIL = "WinterCrownClaimProtectedUntil"
t4.WinterCrownClaimProtectedUntil = "WINTER_CROWN_CLAIM_PROTECTED_UNTIL"
self2.WINTER_CROWN_BLIZZARD_ACTIVE_FROM = "WinterCrownBlizzardActiveFrom"
t4.WinterCrownBlizzardActiveFrom = "WINTER_CROWN_BLIZZARD_ACTIVE_FROM"
self2.WINTER_CROWN_ICE_WALL_READY_AT = "WinterCrownIceWallReadyAt"
t4.WinterCrownIceWallReadyAt = "WINTER_CROWN_ICE_WALL_READY_AT"

local t7 = {}
local self3 = setmetatable({}, {
    __index = t7
})

self3.WINTER_CROWN_KING = "WinterCrownKing"
t7.WinterCrownKing = "WINTER_CROWN_KING"
self3.WINTER_CROWN_LOCKED_UNTIL = "WinterCrownLockedUntil"
t7.WinterCrownLockedUntil = "WINTER_CROWN_LOCKED_UNTIL"

local t10 = {}
local self4 = setmetatable({}, {
    __index = t10
})

self4.WINTER_CROWN_FROSTBITE = "WinterCrownFrostbite"
t10.WinterCrownFrostbite = "WINTER_CROWN_FROSTBITE"
self4.WINTER_CROWN_FROSTBITE_SPEED = "WinterCrownFrostbiteSpeed"
t10.WinterCrownFrostbiteSpeed = "WINTER_CROWN_FROSTBITE_SPEED"
self4.WINTER_CROWN_STORM_SPEED = "WinterCrownStormSpeed"
t10.WinterCrownStormSpeed = "WINTER_CROWN_STORM_SPEED"
self4.WINTER_CROWN_WARD_UNTIL = "WinterCrownWardUntil"
t10.WinterCrownWardUntil = "WINTER_CROWN_WARD_UNTIL"

local t13 = {}
local self5 = setmetatable({}, {
    __index = t13
})

self5.KILLED = "killed"
t13.killed = "KILLED"
self5.UNEARNED_DEATH = "unearned_death"
t13.unearned_death = "UNEARNED_DEATH"
self5.DROPPED = "dropped"
t13.dropped = "DROPPED"
self5.LEFT_CREDITED = "left_credited"
t13.left_credited = "LEFT_CREDITED"
self5.LEFT = "left"
t13.left = "LEFT"
self5.MATCH_END = "match_end"
t13.match_end = "MATCH_END"
self5.TEARDOWN = "teardown"
t13.teardown = "TEARDOWN"

local t16 = {}
local self6 = setmetatable({}, {
    __index = t16
})

self6.ICE = "ice"
t16.ice = "ICE"
self6.CENTER = "center"
t16.center = "CENTER"
self6.GROUND = "ground"
t16.ground = "GROUND"

local t19 = {}
local self7 = setmetatable({}, {
    __index = t19
})

self7.LANDING = "landing"
t19.landing = "LANDING"
self7.CAGE_CRACK = "cage_crack"
t19.cage_crack = "CAGE_CRACK"
self7.CAGE_SHATTER = "cage_shatter"
t19.cage_shatter = "CAGE_SHATTER"
self7.CORONATION = "coronation"
t19.coronation = "CORONATION"
self7.FREEZING_STACK = "freezing_stack"
t19.freezing_stack = "FREEZING_STACK"
self7.BRITTLE = "brittle"
t19.brittle = "BRITTLE"
self7.SHATTER = "shatter"
t19.shatter = "SHATTER"
self7.SHIELD = "shield"
t19.shield = "SHIELD"
self7.FROSTBITE_STAGE = "frostbite_stage"
t19.frostbite_stage = "FROSTBITE_STAGE"
self7.DETHRONED = "dethroned"
t19.dethroned = "DETHRONED"
self7.CROWN_DROPPED = "crown_dropped"
t19.crown_dropped = "CROWN_DROPPED"
self7.CROWN_RETURNED = "crown_returned"
t19.crown_returned = "CROWN_RETURNED"
self7.RESOLVE = "resolve"
t19.resolve = "RESOLVE"
self7.ICE_WALL = "ice_wall"
t19.ice_wall = "ICE_WALL"

return {
    WINTER_CROWN_ANCHOR_TAG = "WINTER_CROWN_ANCHOR",
    WINTER_CROWN_ANCHOR_NAME = "WinterCrownAnchor",
    WINTER_CROWN_CAGE_BLOCK_TAG = "WINTER_CROWN_CAGE_BLOCK",
    WINTER_CROWN_RUNTIME_BLOCK_ATTRIBUTE = "WinterCrownRuntimeBlock",
    WinterCrownState = self,
    WinterCrownAttribute = self2,
    WinterCrownPlayerAttribute = self3,
    WinterCrownCharacterAttribute = self4,
    WinterCrownLossReason = self5,
    WinterCrownClaimSource = self6,
    WinterCrownEffectType = self7
}
