-- Serviços básicos do Roblox
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Liga/Desliga o Farm (Mude para false se quiser parar)
_G.AutoMoonFarm = true

-- Função principal de busca e coleta
function farmEventSeeds()
    while _G.AutoMoonFarm do
        task.wait(0.1) -- Loop rápido para coletar antes dos outros
        
        -- Varre o Workspace procurando as sementes raras das luas
        for _, objeto in pairs(Workspace:GetChildren()) do
            
            -- Filtra apenas pelos nomes das sementes de evento
            if objeto.Name:find("Gold") or objeto.Name:find("Mega") or objeto.Name:find("Rainbow") then
                
                -- Verifica se o seu personagem está vivo e carregado
                local character = LocalPlayer.Character
                if character and character:FindFirstChild("HumanoidRootPart") then
                    
                    -- 1. TELEPORTE: Vai direto para a semente
                    local posicaoSemente = objeto:IsA("Model") and objeto:GetModelCFrame() or objeto.CFrame
                    character.HumanoidRootPart.CFrame = posicaoSemente
                    task.wait(0.1) -- Pequena pausa para o servidor registrar sua posição
                    
                    -- 2. COLETA AUTOMÁTICA (Simula o clique no botão "E" do Mobile)
                    -- Procura pelo ProximityPrompt (gatilho de interação do Roblox Mobile)
                    local prompt = objeto:FindFirstChildOfClass("ProximityPrompt") or objeto:FindFirstChild("ProximityPrompt", true)
                    
                    if prompt then
                        -- Dispara o botão instantaneamente por código
                        prompt:InputHoldBegin()
                        task.wait(prompt.HoldDuration) -- Respeita o tempo de segurar do botão (se houver)
                        prompt:InputHoldEnd()
                    end
                end
            end
        end
    end
end

-- Roda o script em segundo plano para não travar o seu jogo
task.spawn(farmEventSeeds)
