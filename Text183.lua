-- ===============================
-- ESP NPCs (WORKSPACE.BOTS) + TOGGLE INVISIBLE
-- ===============================

if not game:IsLoaded() then game.Loaded:Wait() end

local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")

local BotsFolder = Workspace:WaitForChild("Bots")

-- TOGGLE GLOBAL
_G.NPC_ESP = not _G.NPC_ESP

-- CONFIG
local FILL_COLOR = Color3.fromRGB(255, 255, 0)
local OUTLINE_COLOR = Color3.fromRGB(255, 255, 0)

local FILL_ON = 0.5  -- relleno visible semi-transparente
local FILL_OFF = 1   -- invisible
local OUTLINE_ON = 0
local OUTLINE_OFF = 1

local ESPTable = {}

-- Aplicar ESP a un NPC
local function aplicarESP(npc)
    if not npc:IsA("Model") then return end
    if ESPTable[npc] then return end
    if not npc:FindFirstChildWhichIsA("Humanoid") then return end

    local highlight = Instance.new("Highlight")
    highlight.Adornee = npc
    highlight.FillColor = FILL_COLOR
    highlight.OutlineColor = OUTLINE_COLOR
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

    -- Estado según toggle
    highlight.FillTransparency = _G.NPC_ESP and FILL_ON or FILL_OFF
    highlight.OutlineTransparency = _G.NPC_ESP and OUTLINE_ON or OUTLINE_OFF

    highlight.Parent = CoreGui
    ESPTable[npc] = highlight
end

-- Actualizar visibilidad (sin destruir)
local function actualizarESP()
    for _, hl in pairs(ESPTable) do
        hl.FillTransparency = _G.NPC_ESP and FILL_ON or FILL_OFF
        hl.OutlineTransparency = _G.NPC_ESP and OUTLINE_ON or OUTLINE_OFF
    end
end

-- NPCs actuales
for _, npc in pairs(BotsFolder:GetChildren()) do
    aplicarESP(npc)
end

-- NPCs nuevos
BotsFolder.ChildAdded:Connect(function(npc)
    task.wait(0.1)
    aplicarESP(npc)
end)

-- NPCs eliminados
BotsFolder.ChildRemoved:Connect(function(npc)
    if ESPTable[npc] then
        ESPTable[npc]:Destroy()
        ESPTable[npc] = nil
    end
end)

-- Aplicar toggle actual
actualizarESP()

-- Función opcional para togglear manual
function ToggleNPCESP()
    _G.NPC_ESP = not _G.NPC_ESP
    actualizarESP()
end

-- EJEMPLO:
-- ToggleNPCESP()
