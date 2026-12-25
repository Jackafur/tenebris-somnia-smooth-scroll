-- Smooth Scroll for Tenebris Somnia (UE4SS mod)
-- The game is locked to 60 frames a second. This lifts the lock so sideways scrolling is smoother.
-- F8 switches between the mod and the game's normal 60 while you play.
-- The top speed is the number in fps.txt next to the Scripts folder.

local TOGGLE_KEY = Key.F8
local DEFAULT_FPS = 360
local FPS_FILE = "ue4ss/Mods/SmoothScroll/fps.txt"

local on = true
local fps = DEFAULT_FPS
local original = nil
local lastError = nil

local function log(text) print("[SmoothScroll] " .. text .. "\n") end
local function valid(object) return object ~= nil and object:IsValid() end

local function readFps()
  local file = io.open(FPS_FILE, "r")
  if not file then return DEFAULT_FPS end
  local number = tonumber((file:read("*l") or ""):match("%d+"))
  file:close()
  if not number or number < 60 then return DEFAULT_FPS end
  return number
end

local function apply()
  local engine = FindFirstOf("GameEngine")
  local player = FindFirstOf("PlayerController")
  local system = StaticFindObject("/Script/Engine.Default__KismetSystemLibrary")
  if not valid(engine) or not valid(player) or not valid(system) then return end

  local locked = engine.bUseFixedFrameRate
  local limit = system:GetConsoleVariableFloatValue("t.MaxFPS")
  if not original then
    original = { locked = locked, limit = limit }
    log("the game's own setting: locked=" .. tostring(locked) .. " at " .. tostring(engine.FixedFrameRate))
  end

  local wantLocked, wantLimit = false, fps
  if not on then wantLocked, wantLimit = original.locked, original.limit end
  if limit ~= wantLimit then
    system:ExecuteConsoleCommand(player, "t.MaxFPS " .. math.floor(wantLimit), player)
  end
  if locked ~= wantLocked then
    engine.bUseFixedFrameRate = wantLocked
    log(on and ("on, up to " .. fps .. " fps") or "off, back to the game's normal 60")
  end
end

local function safeApply()
  local ok, message = pcall(apply)
  if not ok and message ~= lastError then
    lastError = message
    log("error: " .. tostring(message))
  end
end

fps = readFps()
RegisterKeyBind(TOGGLE_KEY, function()
  on = not on
  if on then fps = readFps() end
  ExecuteInGameThread(safeApply)
end)
LoopAsync(1000, function()
  ExecuteInGameThread(safeApply)
  return false
end)
log("loaded, F8 switches it on and off")
