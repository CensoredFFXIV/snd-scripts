--[=====[
[[SND Metadata]]
author: Censored
version: 0.1.0
description: Automates infusing materia into the scroll

[[End Metadata]]
--]=====]

local statIndex = { dh = 0, sks = 1, crit = 2, pie = 3, det = 4, sps = 5, ten = 6 }
local needed = {
    id = 7875,
    values = {
        { key = "det", value = 44 },
        { key = "ten", value = 31 },
    }
}

while true do
    repeat
        yield("/wait 0.1")
    until Player.Available and not Player.IsBusy

    Inventory.GetInventoryItem(needed.id):Use()

    repeat
        yield("/wait 0.1")
    until Addons.GetAddon("RelicSphereScroll").Ready

    yield("/wait 0.25")

    local number = -1

    for i, stat in ipairs(needed.values) do
        local text = Addons.GetAddon("RelicSphereScroll"):GetNode(1, 15, 15 + i, 3).Text
        local current = tonumber(string.match(text, "%+(%d+)/")) or 0

        if current < stat.value then
            local tier = math.floor(current / 11) + 1

            number = statIndex[stat.key] * 4 + tier - 1

            break
        end
    end

    if number == -1 then
        yield("/callback RelicSphereScroll true -2")

        break
    end

    yield("/callback RelicSphereScroll true 0 " .. number)
    yield("/wait 0.25")

    local percentage = tonumber(string.match(Addons.GetAddon("RelicSphereScroll"):GetNode(1, 27, 44, 48, 49).Text, "([%d%.]+)%%"))

    yield("/wait 0.25")
    yield("/callback RelicSphereScroll true 2")

    if percentage < 100 then
        repeat
            yield("/wait 0.1")
        until Addons.GetAddon("SelectYesno").Ready

        yield("/wait 0.25")
        yield("/callback SelectYesno true 0")
        yield("/wait 0.25")
    end

    yield("/callback RelicSphereScroll true -2")
    yield("/wait 1")
end

yield("/echo done")
