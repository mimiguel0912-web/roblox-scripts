-- Carrega a Biblioteca de Interface (Kavo Library)
local Kavo = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
-- Cria a janela principal do Menu
local Window = Kavo.CreateLib("Grow a Garden - Moon Farm", "DarkTheme")

-- Cria as abas principais no Menu
local TabFarm = Window:NewTab("Auto Farm")
local TabCreditos = Window:NewTab("Créditos")

-- Seções dentro das abas
local SectionFarm = TabFarm:NewSection("Sementes Raras (Eventos)")
local SectionCreditos = TabCreditos:NewSection("Criado por:")

-- Variável de controle do Farm
_G.AutoMoonFarm = false

-- Código do nosso Auto-Farm (O mesmo de antes, otimizado)
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

function farmEventSeeds()
    while _G.AutoMoonFarm do
        task.wait(0.1)
        for _, objeto in pairs(Workspace:GetChildren()) do
            if objeto.Name:find("Gold") or objeto.Name:find("Mega") or objeto.Name:find("Rainbow") then
                local character = LocalPlayer.Character
                if character and character:FindFirstChild("HumanoidRootPart") then
                    -- Teleporte
                    local posicaoSemente = objeto:IsA("Model") and objeto:GetModelCFrame() or objeto.CFrame
                    character.HumanoidRootPart.CFrame = posicaoSemente
                    task.wait(0.1)
                    
                    -- Coleta
                    local prompt = objeto:FindFirstChildOfClass("ProximityPrompt") or objeto:FindFirstChild("ProximityPrompt", true)
                    if prompt then
                        prompt:InputHoldBegin()
                        task.wait(prompt.HoldDuration)
                        prompt:InputHoldEnd()
                    end
                end
            end
        end
    end
end

-- ==========================================
-- CONFIGURAÇÃO DOS BOTÕES DO MENU (INTERFACE)
-- ==========================================

-- Botão de Ligar/Desligar (Toggle)
SectionFarm:NewToggle("Auto Farm Moons", "Teleporta e coleta sementes Golden, Mega e Rainbow", function(state)
    _G.AutoMoonFarm = state
    if state then
        -- Se ligou o botão, inicia o loop do farm
        task.spawn(farmEventSeeds)
    end
end)

-- Aba de Créditos (Dono do Script)
SectionCreditos:NewLabel("Script por: mimiguel0912-web")
SectionCreditos:NewLabel("Injetor utilizado: Delta Executor")
