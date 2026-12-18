--[[ Script by Vinh_Not_Real and some help from psych ward discord server
   ____  _____ __  ____                                  ___
  / __ \/ ___// / / / /_____________  ________     _   _<  /
 / / / /\__ \/ / / / / ___/ ___/ __ \/ ___/ _ \   | | / / /
/ /_/ /___/ / /_/ /_(__  ) /__/ /_/ / /  /  __/   | |/ / /
\____//____/\____(_)____/\___/\____/_/   \___/    |___/_/.lua
OPTIMIZED -- I'm finaly fix that
]]--

-- var
local SickAll = true
local score = 0
local Hited = 0
local CURRENT_VERSION = "0.2.4"
local VERSION_URL = "https://raw.githubusercontent.com/vinh-not-real/Psych-Custom-Scoring/refs/heads/main/version-osuv1.txt"
-- function

function onCreate()
    setProperty("showCombo", false)
	setProperty("showComboNum", false)
	setProperty("showRating", false)
    checkVersion()
    --CreateJudgmentText()
end

function checkVersion()
	addHaxeLibrary('Http', 'sys')
    runHaxeCode([[
		import sys.Http;
        var http = new Http("]] .. VERSION_URL .. [[");
        http.onData = function(data:String) {
            var onlineVersion = StringTools.trim(data.split("\n")[0]);
            var current = "]] .. CURRENT_VERSION .. [[";
            if (onlineVersion != current) {
                setVar("hasNewVersion", true);
                setVar("onlineVersion", onlineVersion);
            } else {
                setVar("hasNewVersion", false);
            }
        };
        http.onError = function(error) {
            setVar("hasNewVersion", false);
        };
        http.request();
    ]])
end

function onStartCountdown()
    if getVar("hasNewVersion") == true then
        local onlineVer = getVar("onlineVersion") or "?"
        debugPrint("Script outdated! Current: " .. CURRENT_VERSION .. " | Latest: " .. onlineVer)
        debugPrint("Download at GitHub or discord")
        setVar("hasNewVersion", false)
    end
end
--[[
local function CreateJudgmentText()
    makeLuaText()
end
]]
function goodNoteHit(id, noteData, noteType, isSustainNote)
  if isSustainNote then
    ItSustain = true
    score = score + (50 * (1 + combo/25))
    setScore(score)
    ItSustain = false
    return
  end

  local Time = getPropertyFromGroup('notes', id, 'strumTime')
  local HitTime = math.abs(getSongPosition() - Time)
  if HitTime < 45 then
    score = score + (350 * (1 + combo/25))
    Hited = Hited + 1
  elseif HitTime < 90 then
    score = score + (300 * (1 + combo/25))
    Hited = Hited + 1
    SickAll = false
  elseif HitTime < 135 then
    score = score + (100 * (1 + combo/25))
    Hited = Hited + 0.75
    SickAll = false
  elseif HitTime < 166 then
    score = score + (50 * (1 + combo/25))
    Hited = Hited + 0.5
    SickAll = false
  end
	setScore(score)
end
function onRecalculateRating()
    local RatingPercent = (Hited / totalPlayed)
    setRatingPercent(RatingPercent)
	local rattingName = '?'
    if totalPlayed == 0 then return end
    if RatingPercent == 1 then
      rattingName = SickAll and 'SS+' or 'SS'
    elseif RatingPercent >= 0.95 then
      rattingName = 's'
    elseif RatingPercent >= 0.9 then
      rattingName = 'A'
    elseif RatingPercent >= 0.8 then
      rattingName = 'B'
    elseif RatingPercent >= 0.75 then
      rattingName = 'C'
    else
      rattingName = 'D'
    end
	setRatingName(rattingName)
    return Function_Stop
end
