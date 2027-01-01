--     ____                _       __
--    / __ )____  _____   | |     / /___ ___________
--   / __  / __ \/ ___/   | | /| / / __ `/ ___/ ___/
--  / /_/ / /_/ (__  )    | |/ |/ / /_/ / /  (__  )
-- /_____/\____/____/     |__/|__/\__,_/_/  /____/
--
--       A futuristic real-time strategy game.
--          This file is part of Bos Wars.
--
--	boswars.lua	-	Main configuration file of Bos Wars.
--
--	(c) Copyright 1998-2007 by Crestez Leonard and Francois Beerten
--
--      This program is free software; you can redistribute it and/or modify
--      it under the terms of the GNU General Public License as published by
--      the Free Software Foundation; either version 2 of the License, or
--      (at your option) any later version.
--
--      This program is distributed in the hope that it will be useful,
--      but WITHOUT ANY WARRANTY; without even the implied warranty of
--      MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
--      GNU General Public License for more details.
--
--      You should have received a copy of the GNU General Public License
--      along with this program; if not, write to the Free Software
--      Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA
--


if (CompileFeature("DEBUG")) then
  DebugPrint = print
else
  function DebugPrint(x) end
end


DebugPrint("Bos Wars default config file loading ...\n")

-------------------------------------------------------------------------------
--	Config-Part
-------------------------------------------------------------------------------

--	Enter your default title screen.

SetTitleScreens({
  Image = "intro/logo_boswars.png",
  StretchImage = false,
  Timeout = 2,
  --Image = "intro/boswars_intro.ogg",
})


-------------------------------------------------------------------------------
--	Music play list -	Insert your titles here
-------------------------------------------------------------------------------
playlist = {}
local musiclist = ListFilesInDirectory("music/")
for i,f in ipairs(musiclist) do
  if(string.find(f, ".ogg$") or string.find(f, ".wav$") or string.find(f, ".mp3$")) then
    DebugPrint("Added music file:" .. f)
    playlist[i] = 'music/' .. f
  end
end

Preference.ShowSightRange = false
Preference.ShowAttackRange = false
Preference.ShowReactionRange = false
Preference.ShowOrders = 2

-- Charge and Health sprites
DefineSprites({Name = "sprite-charge", File = "general/mana2.png",
  Offset = {0, -1}, Size = {31, 4}})
DefineSprites({Name = "sprite-health", File = "general/health2.png",
  Offset = {0, -4}, Size = {31, 4}})

-- HealthDot
DefineDecorations({Index = "HitPoints", HideNeutral = true, CenterX = true,
  OffsetPercent = {50, 100}, Method = {"sprite", {"sprite-health"}},
  ShowWhenMax = false})

-- ChargeDot
DefineDecorations({Index = "Charge", HideNeutral = true, CenterX = true,
  OffsetPercent = {50, 100},Method = {"sprite", {"sprite-charge"}},
  ShowWhenMax = false})
DefineDecorations({Index = "Transport", HideNeutral = true, CenterX = true,
  OffsetPercent = {50, 100},Method = {"sprite", {"sprite-charge"}},
  ShowWhenMax = false})
DefineDecorations({Index = "Training", HideNeutral = true, CenterX = true,
  OffsetPercent = {50, 100},Method = {"sprite", {"sprite-charge"}},
  ShowWhenMax = false})

-------------------------------------------------------------------------------
--	Game modification
-------------------------------------------------------------------------------

--  Fighters move by default.
RightButtonMoves();

--	Set the name of the missile to use when clicking (move order)
SetClickMissile("missile-green-cross")

--	Set the name of the missile to use when displaying damage
SetDamageMissile("missile-hit")

--	Enable stopping scrolling on mouse leave.
SetLeaveStops(true)

--	Enable mouse and keyboard scrolling.
SetMouseScroll(true)
SetKeyScroll(true)
SetMouseScrollSpeedDefault(4)
SetMouseScrollSpeedControl(15)

SetDoubleClickDelay(300)
SetHoldClickDelay(1000)

--	Enable minimap terrain by default.
SetMinimapTerrain(true)

-------------------------------------------------------------------------------
--	Define default resources
-------------------------------------------------------------------------------

DefineDefaultResourceNames("energy", "magma")
DefineDefaultDisplayResourceNames(_("Energy"), _("Magma"))

DefinePlayerColorIndex(208, 4)

DefinePlayerColors({
  "red", {{164, 0, 0}, {124, 0, 0}, {92, 4, 0}, {68, 4, 0}},
  "blue", {{12, 72, 204}, {4, 40, 160}, {0, 20, 116}, {0, 4, 76}},
  "violet", {{152, 72, 176}, {116, 44, 132}, {80, 24, 88}, {44, 8, 44}},
  "orange", {{248, 140, 20}, {200, 96, 16}, {152, 60, 16}, {108, 32, 12}},
  "black", {{40, 40, 60}, {28, 28, 44}, {20, 20, 32}, {12, 12, 20}},
  "white", {{224, 224, 224}, {152, 152, 180}, {84, 84, 128}, {36, 40, 76}},
  "yellow", {{252, 252, 72}, {228, 204, 40}, {204, 160, 16}, {180, 116, 0}},
  "green", {{44, 180, 148}, {20, 132, 92}, {4, 84, 44}, {0, 40, 12}},
  "neutral", {{96, 96, 96}, {72, 72, 72}, {48, 48, 48}, {24, 24, 24}},
})

function InitGameVariables()
  SetSpeeds(1)
  ClearAiState()
end

--  Pathfinder
AStarFixedUnitCrossingCost = 1000
AStarMovingUnitCrossingCost = 4
AStarKnowUnseenTerrain = false
AStarUnknownTerrainCost = 2

--	Maximum number of selectable units
SetMaxSelectable(24)

--	All player unit limit
SetAllPlayersUnitLimit(200)
--	All player building limit
SetAllPlayersBuildingLimit(200)
--	All player total unit limit
SetAllPlayersTotalUnitLimit(400)

-------------------------------------------------------------------------------
--  Music control

-- Buildings whose selection starts the normal music
UnitProducerIdents = {
  "unit-vault",
  "unit-camp",
  "unit-vfac",
  "unit-aircraftfactory",
  "unit-shipyard",
}

MusicStarted = false        -- true once the normal random music was started
MenuMusicFile = nil         -- music looped outside of the game (options menu)
NextFallbackMusicTicks = 0  -- wall-clock time at which the fallback music may play again

FallbackMusicFile = "music/special/bruder_jakob.ogg"
FallbackMusicFirstDelay = 30 * 1000
FallbackMusicRepeatDelay = 80 * 1000

function IsUnitProducerIdent(ident)
  for i, v in ipairs(UnitProducerIdents) do
    if (v == ident) then
      return true
    end
  end
  return false
end

function AnyUnitProducerSelected()
  local selected = GetSelectedUnits()
  for i, slot in ipairs(selected) do
    local ident = GetUnitIdent(slot)
    if (ident ~= nil and IsUnitProducerIdent(ident)) then
      return true
    end
  end
  return false
end

function StartRandomMusic()
  MusicStarted = true
  if (table.getn(playlist) ~= 0) then
    PlayMusic(playlist[math.random(table.getn(playlist))])
  end
end

-------------------------------------------------------------------------------
--  Default triggers for single player

function SinglePlayerTriggers()
  AddTrigger(
    function() return ThisPlayer.TotalNumUnits == 0 end,
    function() return StopGame(GameDefeat) end)

  AddTrigger(
    function() return GetNumOpponents(ThisPlayer.Index) == 0 end,
    function() return StopGame(GameVictory) end)
end

function SinglePlayerMusicTriggers()
  -- Start the normal random music when a unit producing building is selected
  MusicStarted = false
  local now = GetTicks()
  NextFallbackMusicTicks = now + FallbackMusicFirstDelay
  AddTrigger(
    function() return not MusicStarted and AnyUnitProducerSelected() end,
    function() StartRandomMusic() end)

  -- If no unit producing building was ever selected, play the fallback
  -- music once every FallbackMusicRepeatDelay milliseconds
  AddTrigger(
    function() return not MusicStarted and GetTicks() >= NextFallbackMusicTicks end,
    function()
      local now = GetTicks()
      NextFallbackMusicTicks = now + FallbackMusicRepeatDelay
      print("AUDIO fallback music ticks=" .. now .. " next=" .. NextFallbackMusicTicks .. " file=" .. FallbackMusicFile)
      PlayMusic(FallbackMusicFile)
      return true
    end)
  print("AUDIO music triggers initialized ticks=" .. now .. " next=" .. NextFallbackMusicTicks)
end

-------------------------------------------------------------------------------
--	Tables-Part
-------------------------------------------------------------------------------
SetFogOfWarGraphics("general/fog.png")

Load("preferences.lua")
progress = nil
if (FileExists("progress.lua") and LoadBuffer("progress.lua") ~= nil) then
  Load("progress.lua")
end

-- Available resolutions (must match the list in menus/options.lua).
local AvailableResolutions = {
  { 640, 480 }, { 800, 600 }, { 1024, 768 }, { 1280, 1024 }, { 1600, 1200 },
  { 1024, 600 }, { 1280, 720 }, { 1366, 768 }, { 1440, 900 }, { 1680, 1050 },
  { 1920, 1080 }, { 1920, 1200 },
  { 1066, 480 }, { 1333, 600 },
}

-- Pick a default resolution from AvailableResolutions that fits within the
-- screen. The device class is derived from the aspect ratio alone, so no
-- DPI query is needed (SDL_GetDisplayDPI often returns 0 on phones):
-- very narrow screens (~20:9) are phones and get 1066x480, everything else
-- (4:3, 16:10, 16:9 tablets/desktops) gets 1024x768. If the preferred mode
-- does not fit the screen, take the best mode that fits instead.
function DefaultVideoResolution()
  local dw, dh = GetDisplayResolution()
  if dw == 0 or dh == 0 then
    return 800, 600
  end
  -- Always landscape: use the larger dimension as width.
  local sw, sh = dw, dh
  if sw < sh then sw, sh = sh, sw end
  local screenRatio = sw / sh

  -- Preferred default by device class (aspect ratio only).
  local prefW, prefH
  if screenRatio >= 2.0 then
    prefW, prefH = 1066, 480   -- phone (about 20:9)
  else
    prefW, prefH = 1024, 768   -- tablet / desktop (4:3, 16:10, 16:9)
  end

  -- Use the preferred mode if it fits on the screen.
  if prefW <= sw and prefH <= sh then
    return prefW, prefH
  end

  -- Otherwise pick the fitting mode with the closest aspect ratio,
  -- tie-broken toward the larger area.
  local bestW, bestH = 800, 600
  local bestScore = -1
  for _, mode in ipairs(AvailableResolutions) do
    local mw, mh = mode[1], mode[2]
    -- Must fit within the screen.
    if mw <= sw and mh <= sh then
      local aspectDiff = math.abs(mw / mh - screenRatio)
      local score = (1000 - aspectDiff * 500) * 10000 + mw * mh
      if score > bestScore then
        bestScore = score
        bestW, bestH = mw, mh
      end
    end
  end
  return bestW, bestH
end

if (preferences == nil) then
  local vw, vh = DefaultVideoResolution()
  preferences = {
    VideoWidth = vw,
    VideoHeight = vh,
    VideoFullScreen = true,
    PlayerName = nil,
    FogOfWar = true,
    ShowCommandKey = true,
    GameSpeed = 30,
    EffectsEnabled = true,
    EffectsVolume = 128,
    MusicEnabled = true,
    MusicVolume = 128,
    StratagusTranslation = "",
    GameTranslation = "",
    TipNumber = 0,
    ShowTips = true,
    GrabMouse = false,
    GameButtons = { true, true, true, false, true, true },
  }
end

if (type(progress) ~= "table") then
  progress = {}
end

-- TODO: Drop support for the old preferences.lua progress format in a later version.
do
  local legacyMapVictories = preferences.MapVictories
  local legacyCampaignProgress = preferences.CampaignProgress
  local hasLegacyProgress = legacyMapVictories ~= nil or legacyCampaignProgress ~= nil

  if (next(progress) == nil and hasLegacyProgress) then
    progress.MapVictories = legacyMapVictories
    progress.CampaignProgress = legacyCampaignProgress
    SaveProgress()
  end

  if (hasLegacyProgress) then
    preferences.MapVictories = nil
    preferences.CampaignProgress = nil
    SavePreferences()
  end
end

-- If PlayerName is not in the preferences, then use
-- whatever default the engine has chosen.
if preferences.PlayerName ~= nil then
  SetLocalPlayerName(preferences.PlayerName)
end

SetVideoResolution(preferences.VideoWidth, preferences.VideoHeight)
SetVideoFullScreen(preferences.VideoFullScreen)
SetFogOfWar(preferences.FogOfWar)
UI.ButtonPanel.ShowCommandKey = preferences.ShowCommandKey
if GetGameSpeed() < 0 then
  SetGameSpeed(preferences.GameSpeed)
end
SetEffectsEnabled(preferences.EffectsEnabled)
SetEffectsVolume(preferences.EffectsVolume)
SetMusicEnabled(preferences.MusicEnabled)
SetMusicVolume(preferences.MusicVolume)
SetTranslationsFiles(preferences.StratagusTranslation, preferences.GameTranslation)
SetGrabMouse(preferences.GrabMouse)
-- Touch overlay buttons: find idle peon, track unit, hide/unhide
-- terrain, next viewport, game menu, message (order matches the
-- engine enum OverlayButtonId).
if preferences.GameButtons ~= nil then
  for i = 1, 6 do
    SetOverlayButtonVisible(i - 1, preferences.GameButtons[i] == true)
  end
end

InitVideo()

-- Under Lomiri the fullscreen flag set during InitVideo may not take effect
-- immediately. Force it on after the video system is fully initialized.
if Video.FullScreen then
  SetFullScreen(true)
end

--; Uses Stratagus Library path!
Load("scripts/icons.lua")
Load("scripts/sound.lua")
Load("scripts/explosions.lua")
Load("scripts/missiles.lua")
Load("scripts/spells.lua")
Load("scripts/units.lua")
Load("scripts/fonts.lua")
Load("scripts/ui.lua")
Load("scripts/buttons.lua")
Load("scripts/ai.lua")
Load("scripts/commands.lua")
Load("scripts/cheats.lua")
Load("scripts/patches.lua")


default_objectives = {_("Eliminate your enemies.")}

DebugPrint("... ready!")
