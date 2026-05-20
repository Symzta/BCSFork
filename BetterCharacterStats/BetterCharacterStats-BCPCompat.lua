-- BetterCharacterStats visual handoff for BetterCharacterPanel
-- BCP reads BCS stat values and renders them on its right-side panel.
-- This hides BCS' original middle PaperDoll stat block to keep the model area clear.

local BCS_BCP_Hider = CreateFrame("Frame")
BCS_BCP_Hider:RegisterEvent("PLAYER_LOGIN")
BCS_BCP_Hider:RegisterEvent("VARIABLES_LOADED")

local function BCS_HideOriginalStatsForBCP()
  if not (IsAddOnLoaded and IsAddOnLoaded("BetterCharacterPanel")) then
    return
  end

  if BetterCharacterAttributesFrame then
    BetterCharacterAttributesFrame:Hide()
    BetterCharacterAttributesFrame:SetScript("OnShow", function()
      this:Hide()
    end)
  end

  if BCSFrame then
    BCSFrame:Hide()
    BCSFrame:SetScript("OnShow", function()
      this:Hide()
    end)
  end
end

BCS_BCP_Hider:SetScript("OnEvent", BCS_HideOriginalStatsForBCP)

local BCS_BCP_HookPaperDollFrame_OnShow = PaperDollFrame_OnShow
function PaperDollFrame_OnShow()
  if BCS_BCP_HookPaperDollFrame_OnShow then
    BCS_BCP_HookPaperDollFrame_OnShow()
  end
  BCS_HideOriginalStatsForBCP()
end
