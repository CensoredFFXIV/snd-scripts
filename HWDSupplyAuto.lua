--[=====[
[[SND Metadata]]
author: Censored
version: 0.1.0
description: >-
  Automates turn in of crafted collectables for the Ishgardian Restoration.

  Change the `25` to whatever amount you want to turn in.
  It needs YesAlready or any other auto select for collectables.

[[End Metadata]]
--]=====]

for i = 1, 25 do
    yield("/callback HWDSupply true 1 0")
    yield("/wait 1")
end
