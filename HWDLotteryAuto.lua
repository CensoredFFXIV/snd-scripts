--[=====[
[[SND Metadata]]
author: Censored
version: 0.1.0
description: >-
  Automated Kupo of Fortune.

  Change the `8` to your amount of tickets avaible/you wanna use.
  It needs the bother from YesAlready for the `HWDLottery`.
  Setting to the right will allow to get the achievement for this.

[[End Metadata]]
--]=====]

for i = 1, 8 do
    yield("/target Lizbeth")
    yield("/interact")

    repeat
        yield("/wait 0.1")
    until Addons.GetAddon("SelectYesno").Ready

    yield("/wait 0.5")
    yield("/callback SelectYesno true 0")
    yield("/wait 2")
end
