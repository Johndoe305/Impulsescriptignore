local player = game.Players.LocalPlayer
local camera = workspace.CurrentCamera

-- Cria a UI
local gui = Instance.new("ScreenGui")
gui.Name = "EmpurraoSpam"
gui.Parent = player:WaitForChild("PlayerGui")

-- Botão principal
local botao = Instance.new("TextButton")
botao.Size = UDim2.new(0, 100, 0, 100)
botao.Position = UDim2.new(0.5, -50, 0.5, -50)
botao.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
botao.BorderColor3 = Color3.new(0.3, 1, 0.3)
botao.BorderSizePixel = 3
botao.Text = "🚀"
botao.TextColor3 = Color3.new(1, 1, 1)
botao.Font = Enum.Font.SourceSansBold
botao.TextSize = 30
botao.AutoButtonColor = false
botao.Parent = gui

-- Canto arredondado
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 50)
corner.Parent = botao

-- Variáveis
local FORCA = 0.83
local arrastando = false
local posInicio = nil
local posBotao = nil
local podeClicar = true  -- ⬅️ Controle de delay

-- Função que pega direção da câmera e empurra
local function empurrarNaDirecao()
    pcall(function()
        local char = player.Character
        if not char then return end
        
        local lookVector = camera.CFrame.LookVector
        
        local empurrao = Vector3.new(
            lookVector.X * FORCA,
            0.3,
            lookVector.Z * FORCA
        )
        
        local Event = game:GetService("ReplicatedStorage").Added
        firesignal(Event.OnClientEvent, empurrao)
    end)
end

-- Sistema de DRAG
botao.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        arrastando = true
        posInicio = input.Position
        posBotao = botao.Position
    end
end)

botao.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        local delta = (input.Position - posInicio).Magnitude
        
        -- Só executa se for clique E pode clicar
        if delta < 5 and podeClicar then
            podeClicar = false  -- ⬅️ Bloqueia
            
            empurrarNaDirecao()
            
            botao.Text = "💥"
            botao.BackgroundColor3 = Color3.new(0.3, 1, 0.3)
            task.wait(0.40)  -- ⬅️ Delay de 0.10s
            botao.Text = "🚀"
            botao.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
            
            podeClicar = true  -- ⬅️ Libera
        end
        
        arrastando = false
    end
end)

botao.InputChanged:Connect(function(input)
    if arrastando and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - posInicio
        botao.Position = UDim2.new(
            posBotao.X.Scale, posBotao.X.Offset + delta.X,
            posBotao.Y.Scale, posBotao.Y.Offset + delta.Y
        )
    end
end)

print("🐌 Empurrão suave 0.7 ATIVO!")
