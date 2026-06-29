-- Абсолютно автономний UI без зовнішніх бібліотек (Спеціально для захисту проєкту)
local playerGui = game:GetService("CoreGui") or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

-- Видаляємо стару версію, якщо вона була
if playerGui:FindFirstChild("MM2_University_Project") then
    playerGui["MM2_University_Project"]:Destroy()
end

-- Створення головного контейнера UI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MM2_University_Project"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Створення красивої міні-менюшки (фрейм)
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 300, 0, 180)
mainFrame.Position = UDim2.new(0.5, -150, 0.4, -90)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true -- Щоб можна було перетягувати мишкою/пальцем
mainFrame.Parent = screenGui

-- Закруглення кутів
local uicorner = Instance.new("UICorner")
uicorner.CornerRadius = UDim.new(0, 10)
uicorner.Parent = mainFrame

-- Заголовок меню
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, 0, 0, 40)
titleLabel.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
titleLabel.Text = "  MM2 Custom Trade Helper (Vlada)"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.TextSize = 18
titleLabel.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 10)
titleCorner.Parent = titleLabel

-- Підпис для викладача
local infoLabel = Instance.new("TextLabel")
infoLabel.Size = UDim2.new(1, -20, 0, 40)
infoLabel.Position = UDim2.new(0, 10, 0, 50)
infoLabel.BackgroundTransparency = 1
infoLabel.Text = "Демонстрація клієнтського маніпулювання UI в рамках курсової роботи."
infoLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
infoLabel.TextWrapped = true
infoLabel.Font = Enum.Font.SourceSans
infoLabel.TextSize = 14
infoLabel.Parent = mainFrame

-- Кнопка-перемикач (Toggle)
local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(1, -40, 0, 45)
toggleButton.Position = UDim2.new(0, 20, 0, 110)
toggleButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50) -- Спочатку червона (Вимкнено)
toggleButton.Text = "Візуальний режим: ВИМКНЕНО"
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.Font = Enum.Font.SourceSansBold
toggleButton.TextSize = 16
toggleButton.Parent = mainFrame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 8)
btnCorner.Parent = toggleButton

-- Логіка роботи скрипта
_G.VisualTradeActive = false

toggleButton.MouseButton1Click:Connect(function()
    _G.VisualTradeActive = not _G.VisualTradeActive
    
    if _G.VisualTradeActive then
        toggleButton.BackgroundColor3 = Color3.fromRGB(50, 150, 50) -- Зелена (Увімкнено)
        toggleButton.Text = "Візуальний режим: АКТИВОВАНО"
        
        -- Потік, який тримає картинки в трейді
        task.spawn(function()
            while _G.VisualTradeActive do
                pcall(function()
                    local lp = game.Players.LocalPlayer
                    local pGui = lp:WaitForChild("PlayerGui")
                    local tradeGui = pGui:FindFirstChild("Trade", true) or pGui:FindFirstChild("TradeGui", true)
                    
                    if tradeGui and tradeGui.Visible then
                        local mySlots = tradeGui:FindFirstChild("YourOffer", true) or tradeGui:FindFirstChild("MySlots", true)
                        if mySlots then
                            for _, slot in pairs(mySlots:GetChildren()) do
                                if slot:IsA("ImageLabel") or slot:FindFirstChildOfClass("ImageLabel") then
                                    local img = slot:IsA("ImageLabel") and slot or slot:FindFirstChildOfClass("ImageLabel")
                                    if img.Image ~= "" then
                                        img.ImageTransparency = 0
                                        img.Visible = true
                                    end
                                end
                            end
                        end
                    end
                end)
                task.wait(0.3) -- Швидке оновлення, щоб картинка не мигала
            end
        end)
    else
        toggleButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50) -- Червона
        toggleButton.Text = "Візуальний режим: ВИМКНЕНО"
    end
end)
