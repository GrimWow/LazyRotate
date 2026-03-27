local AMMO_MAP = {
    ["Enchanted Ammunition"]  = "Arcane Shot",
    ["Explosive Ammunition"]  = "Multi-Shot",
    ["Poisonous Ammunition"]  = "Serpent Sting",
}

local scanTip = CreateFrame("GameTooltip", "LazyRotateScanTip", nil, "GameTooltipTemplate")
scanTip:SetOwner(WorldFrame, "ANCHOR_NONE")

local function Print(msg)
    DEFAULT_CHAT_FRAME:AddMessage("|cff00ccff[LazyRotate]|r " .. tostring(msg))
end

local function FindAmmoDebuff()
    local i = 1
    while UnitDebuff("player", i) do
        scanTip:ClearLines()
        scanTip:SetUnitDebuff("player", i)
        local name = LazyRotateScanTipTextLeft1 and LazyRotateScanTipTextLeft1:GetText()
        if name then
            local spell = AMMO_MAP[name]
            if spell then
                return name, spell122
            end
        end
        i = i + 1
    end
    return nil, nil
end

function LazyRotate_Cast()
    local debuff, spell = FindAmmoDebuff()
    if not debuff then
        Print("No valid ammunition debuff found.")
        return
    end
    CastSpellByName(spell)
end

SLASH_LAZYROTATE1 = "/lazyrotate"
SlashCmdList["LAZYROTATE"] = function()
    local debuff, spell = FindAmmoDebuff()
    if debuff then
        Print("Detected: " .. debuff .. " -> " .. spell)
    else
        Print("No ammunition debuff active.")
    end
end
