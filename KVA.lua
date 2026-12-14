-- Bag Steward draws the badges itself on current versions. The code below
-- supports players who update this companion first.
if BagSteward.UseDaylightBadges then
    BagSteward.UseDaylightBadges()
    return
end

local mod = DaylightUI:GetModule("Bags")
local bags = mod and mod.ns
if not (bags and bags.ItemTree and bags.ItemTree.Paint and bags.ItemTree.Facts
    and bags.Items and bags.Items.Parts and bags.Setting and bags.Saved and bags.Saved.Is) then return end

local colors = {
    K = { 0.55, 0.95, 0.55 },
    V = { 1, 0.82, 0.25 },
    A = { 0.40, 0.86, 1 },
    B = { 0.78, 0.64, 1 },
    D = { 0.88, 0.45, 1 },
    X = { 1, 0.50, 0.35 },
    M = { 1, 1, 1 },
}

local function letterFor(facts, info, bag, slot)
    return BagSteward.BadgeLetter(facts, info, bag, slot, true)
end

-- Daylight calls this painter on every slot fill and when ItemTree revises a
-- verdict. Its Facts reader supplies the same cached result and excludes alts.
-- Hooking the dot here also covers the bank and slots recycled for other items.
local badges = setmetatable({}, { __mode = "k" })
local records = setmetatable({}, { __mode = "k" })
local function paint(button, info, bag)
    records[button] = {info=info,bag=bag}
    local parts = bags.Items.Parts(button)
    if not parts then return end
    -- Daylight also accepts Bag Steward's Baganator corner widget. This
    -- companion owns the route letter on these slots; real Baganator is
    -- unaffected, and its account-wide badge preference stays enabled.
    local plugins = bags.Plugins
    local duplicate = plugins and plugins.Widget and plugins.Widget(button, "bagsteward_route")
    if duplicate then duplicate:Hide() end
    local letter,split
    if info and not bags.Saved.Is(bag) and bags.Setting("itemTreeMarks") ~= false then
        letter,split = letterFor(bags.ItemTree.Facts(info.itemID, info.hyperlink, bag), info, bag, button:GetID())
    end

    -- Only the built-in ItemTree dot is replaced. Its separate protection in
    -- Daylight's junk seller and other plugins' corner widgets use other paths.
    if parts.itDot then parts.itDot:Hide() end
    if parts.itGlow then parts.itGlow:Hide() end
    local badge = badges[button]
    if not letter then
        if badge then badge:Hide() end
        return
    end
    if not badge then
        badge = CreateFrame("Frame", nil, button)
        badges[button] = badge
        badge:SetSize(13, 13)
        badge:SetFrameLevel(button:GetFrameLevel() + 3)
        badge:EnableMouse(false)
        local back = badge:CreateTexture(nil, "BACKGROUND")
        back:SetAllPoints()
        back:SetColorTexture(0.035, 0.045, 0.055, 0.9)
        badge.text = badge:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        badge.text:SetPoint("CENTER", badge, "CENTER")
        badge.text:SetFont(STANDARD_TEXT_FONT, 11, "OUTLINE")
    end
    local occupied = (parts.lock and parts.lock:IsShown()) or (parts.set and parts.set:IsShown()) or false
    if badge.occupied ~= occupied then
        badge.occupied = occupied
        badge:ClearAllPoints()
        if occupied then
            badge:SetPoint("RIGHT", button, "RIGHT", -2, 0)
        else
            badge:SetPoint("TOPRIGHT", button, "TOPRIGHT", -2, -2)
        end
    end
    if badge.letter ~= letter or badge.split ~= split then
        badge.letter,badge.split = letter,split
        local symbol = BagSteward.BadgeSymbol and BagSteward.BadgeSymbol(letter) or letter
        badge.text:SetText(symbol..(split and "+" or ""))
        badge:SetWidth(math.max(13, math.ceil(badge.text:GetStringWidth()) + 4))
        badge.text:SetTextColor(unpack(colors[letter] or colors.M))
    end
    badge:Show()
end
hooksecurefunc(bags.ItemTree, "Paint", paint)
-- Corner-widget-only refreshes can otherwise reveal the duplicate again
-- without running ItemTree.Paint. Repaint from the supplied current slot.
if bags.Plugins and bags.Plugins.Paint then hooksecurefunc(bags.Plugins, "Paint", paint) end
BagSteward.OnDecisionsChanged(function()
    for button, record in pairs(records) do
        if button:IsShown() then paint(button,record.info,record.bag) end
    end
end)
