--[[
    ╔═══════════════════════════════════════════════════════════════════════════╗
    ║                                                                           ║
    ║     ███████╗██╗  ██╗███████╗██╗     ███████╗██╗  ██╗                     ║
    ║     ██╔════╝╚██╗██╔╝██╔════╝██║     ██╔════╝╚██╗██╔╝                     ║
    ║     █████╗   ╚███╔╝ █████╗  ██║     █████╗   ╚███╔╝                      ║
    ║     ██╔══╝   ██╔██╗ ██╔══╝  ██║     ██╔══╝   ██╔██╗                      ║
    ║     ██║     ██╔╝ ██╗███████╗███████╗███████╗██╔╝ ██╗                     ║
    ║     ╚═╝     ╚═╝  ╚═╝╚══════╝╚══════╝╚══════╝╚═╝  ╚═╝                     ║
    ║                                                                           ║
    ║              ███╗   ███╗███████╗ ██████╗  █████╗                          ║
    ║              ████╗ ████║██╔════╝██╔════╝ ██╔══██╗                         ║
    ║              ██╔████╔██║█████╗  ██║  ███╗███████║                         ║
    ║              ██║╚██╔╝██║██╔══╝  ██║   ██║██╔══██║                         ║
    ║              ██║ ╚═╝ ██║███████╗╚██████╔╝██║  ██║                         ║
    ║              ╚═╝     ╚═╝╚══════╝ ╚═════╝ ╚═╝  ╚═╝                         ║
    ║                                                                           ║
    ║              XELIX PREMIUM MOBILE HUB v3.1                                ║
    ║              АДАПТИРОВАНО ДЛЯ 6.67" ДИСПЛЕЯ                               ║
    ║              FLY + FLING | ПРОФЕССИОНАЛЬНАЯ ВЕРСИЯ                        ║
    ║                                                                           ║
    ╚═══════════════════════════════════════════════════════════════════════════╝
    
    🔥 ОПТИМИЗИРОВАНО ДЛЯ 6.67" (2400x1080, 20:9)
    ✅ ПЕРЕМЕЩАЕМОЕ МЕНЮ
    ✅ ВИРТУАЛЬНЫЙ ДЖОЙСТИК
    ✅ ПЛАВНЫЕ АНИМАЦИИ
--]]

-- ═══════════════════════════════════════════════════════════════════════════
-- НАСТРОЙКИ
-- ═══════════════════════════════════════════════════════════════════════════
local Settings = {
    FlySpeed = 75,
    FlingRadius = 35,
    FlingPower = 200,
    ThemeColor = Color3.fromRGB(0, 200, 255),
    AccentColor = Color3.fromRGB(255, 80, 120),
}

-- ═══════════════════════════════════════════════════════════════════════════
-- ПОЛУЧЕНИЕ РАЗМЕРОВ ЭКРАНА
-- ═══════════════════════════════════════════════════════════════════════════
local screenSize = game:GetService("CoreGui").AbsoluteSize
local isTablet = screenSize.X > 1000

-- Адаптивные коэффициенты для 6.67" экрана
local scale = {
    menuWidth = 420,        -- Ширина меню
    menuHeight = 620,       -- Высота меню
    buttonSize = 80,        -- Размер плавающей кнопки
    joystickSize = 150,     -- Размер джойстика
    knobSize = 65,          -- Размер ручки джойстика
    cardHeight = 150,       -- Высота карточки
    flingCardHeight = 200,  -- Высота карточки флинга
    fontSize = {},          -- Будет заполнено позже
}

-- Корректировка под экран
if screenSize.X > 0 then
    scale.menuWidth = math.min(450, screenSize.X - 40)
    scale.menuHeight = math.min(680, screenSize.Y - 80)
    scale.buttonSize = math.min(85, screenSize.X * 0.08)
    scale.joystickSize = math.min(160, screenSize.X * 0.15)
    scale.knobSize = math.min(70, scale.joystickSize * 0.45)
end

-- ═══════════════════════════════════════════════════════════════════════════
-- СОЗДАНИЕ ОСНОВНОГО GUI
-- ═══════════════════════════════════════════════════════════════════════════
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "XelixPremiumHub"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = game:GetService("CoreGui")

-- ═══════════════════════════════════════════════════════════════════════════
-- ПЛАВАЮЩАЯ КНОПКА МЕНЮ (АДАПТИВНАЯ)
-- ═══════════════════════════════════════════════════════════════════════════
local menuButton = Instance.new("ImageButton")
menuButton.Name = "FloatingMenuButton"
menuButton.Size = UDim2.new(0, scale.buttonSize, 0, scale.buttonSize)
menuButton.Position = UDim2.new(0.03, 0, 0.85, 0)
menuButton.BackgroundColor3 = Color3.fromRGB(25, 25, 45)
menuButton.BackgroundTransparency = 0.15
menuButton.BorderSizePixel = 0
menuButton.Image = "rbxassetid://3926305904"
menuButton.ImageColor3 = Color3.fromRGB(0, 200, 255)
menuButton.ImageTransparency = 0.15
menuButton.Parent = screenGui

-- Градиент для кнопки
local menuGradient = Instance.new("UIGradient")
menuGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 200, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(150, 50, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 200, 255))
})
menuGradient.Rotation = 45
menuGradient.Parent = menuButton

local menuCorner = Instance.new("UICorner")
menuCorner.CornerRadius = UDim.new(1, 0)
menuCorner.Parent = menuButton

local menuGlow = Instance.new("UIStroke")
menuGlow.Color = Color3.fromRGB(0, 200, 255)
menuGlow.Thickness = 2
menuGlow.Transparency = 0.5
menuGlow.Parent = menuButton

local menuText = Instance.new("TextLabel")
menuText.Size = UDim2.new(1, 0, 1, 0)
menuText.BackgroundTransparency = 1
menuText.Text = "⚡"
menuText.TextColor3 = Color3.new(1, 1, 1)
menuText.TextScaled = true
menuText.Font = Enum.Font.GothamBold
menuText.Parent = menuButton

-- Пульсирующее кольцо
local pulseRing = Instance.new("ImageLabel")
pulseRing.Size = UDim2.new(1.3, 0, 1.3, 0)
pulseRing.Position = UDim2.new(-0.15, 0, -0.15, 0)
pulseRing.BackgroundTransparency = 1
pulseRing.Image = "rbxassetid://3926305904"
pulseRing.ImageColor3 = Color3.fromRGB(0, 200, 255)
pulseRing.ImageTransparency = 0.8
pulseRing.Parent = menuButton

-- ═══════════════════════════════════════════════════════════════════════════
-- ПРЕМИУМ МЕНЮ (АДАПТИВНЫЕ РАЗМЕРЫ)
-- ═══════════════════════════════════════════════════════════════════════════
local menuPanel = Instance.new("Frame")
menuPanel.Name = "PremiumMenuPanel"
menuPanel.Size = UDim2.new(0, scale.menuWidth, 0, scale.menuHeight)
menuPanel.Position = UDim2.new(0.5, -scale.menuWidth/2, 0.5, -scale.menuHeight/2)
menuPanel.BackgroundColor3 = Color3.fromRGB(18, 18, 32)
menuPanel.BackgroundTransparency = 0.08
menuPanel.BorderSizePixel = 0
menuPanel.Visible = false
menuPanel.Parent = screenGui

-- Стеклоэффект
local glassEffect = Instance.new("Frame")
glassEffect.Size = UDim2.new(1, 0, 1, 0)
glassEffect.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
glassEffect.BackgroundTransparency = 0.95
glassEffect.BorderSizePixel = 0
glassEffect.Parent = menuPanel

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 28)
panelCorner.Parent = menuPanel

local panelStroke = Instance.new("UIStroke")
panelStroke.Color = Color3.fromRGB(0, 200, 255)
panelStroke.Thickness = 2
panelStroke.Transparency = 0.4
panelStroke.Parent = menuPanel

local panelShadow = Instance.new("UIShadow")
panelShadow.Color = Color3.fromRGB(0, 0, 0)
panelShadow.Transparency = 0.7
panelShadow.Radius = 25
panelShadow.Parent = menuPanel

-- ═══════════════════════════════════════════════════════════════════════════
-- ЗАГОЛОВОК МЕНЮ
-- ═══════════════════════════════════════════════════════════════════════════
local headerHeight = 85
local headerFrame = Instance.new("Frame")
headerFrame.Size = UDim2.new(1, 0, 0, headerHeight)
headerFrame.Position = UDim2.new(0, 0, 0, 0)
headerFrame.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
headerFrame.BackgroundTransparency = 0.85
headerFrame.BorderSizePixel = 0
headerFrame.Parent = menuPanel

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 28)
headerCorner.Parent = headerFrame

-- Полоска для перетаскивания
local dragHandle = Instance.new("Frame")
dragHandle.Size = UDim2.new(0, 70, 0, 6)
dragHandle.Position = UDim2.new(0.5, -35, 0, 14)
dragHandle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
dragHandle.BackgroundTransparency = 0.5
dragHandle.BorderSizePixel = 0
dragHandle.Parent = headerFrame

local dragCorner = Instance.new("UICorner")
dragCorner.CornerRadius = UDim.new(1, 0)
dragCorner.Parent = dragHandle

-- Логотип
local logoIcon = Instance.new("TextLabel")
logoIcon.Size = UDim2.new(0, 55, 0, 55)
logoIcon.Position = UDim2.new(0.03, 0, 0.18, 0)
logoIcon.BackgroundTransparency = 1
logoIcon.Text = "✨"
logoIcon.TextColor3 = Color3.new(1, 1, 1)
logoIcon.TextScaled = true
logoIcon.Font = Enum.Font.GothamBold
logoIcon.Parent = headerFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(0.55, 0, 0, 38)
titleLabel.Position = UDim2.new(0.18, 0, 0.2, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "XELIX PREMIUM"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextScaled = true
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Parent = headerFrame

local subTitleLabel = Instance.new("TextLabel")
subTitleLabel.Size = UDim2.new(0.6, 0, 0, 22)
subTitleLabel.Position = UDim2.new(0.18, 0, 0.6, 0)
subTitleLabel.BackgroundTransparency = 1
subTitleLabel.Text = "FLY + FLING | 6.67\" EDITION"
subTitleLabel.TextColor3 = Color3.fromRGB(200, 200, 255)
subTitleLabel.TextScaled = true
subTitleLabel.TextXAlignment = Enum.TextXAlignment.Left
subTitleLabel.Font = Enum.Font.Gotham
subTitleLabel.Parent = headerFrame

-- Кнопка закрытия
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 42, 0, 42)
closeButton.Position = UDim2.new(1, -54, 0, 22)
closeButton.BackgroundColor3 = Color3.fromRGB(255, 60, 80)
closeButton.BackgroundTransparency = 0.2
closeButton.Text = "✕"
closeButton.TextColor3 = Color3.new(1, 1, 1)
closeButton.TextScaled = true
closeButton.Font = Enum.Font.GothamBold
closeButton.Parent = headerFrame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(1, 0)
closeCorner.Parent = closeButton

-- ═══════════════════════════════════════════════════════════════════════════
-- FLY КАРТОЧКА
-- ═══════════════════════════════════════════════════════════════════════════
local flyCardY = headerHeight + 15
local flyCard = Instance.new("Frame")
flyCard.Size = UDim2.new(0.93, 0, 0, 148)
flyCard.Position = UDim2.new(0.035, 0, 0, flyCardY)
flyCard.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
flyCard.BackgroundTransparency = 0.5
flyCard.BorderSizePixel = 0
flyCard.Parent = menuPanel

local flyCardCorner = Instance.new("UICorner")
flyCardCorner.CornerRadius = UDim.new(0, 18)
flyCardCorner.Parent = flyCard

local flyCardStroke = Instance.new("UIStroke")
flyCardStroke.Color = Color3.fromRGB(0, 200, 255)
flyCardStroke.Thickness = 1.5
flyCardStroke.Transparency = 0.6
flyCardStroke.Parent = flyCard

local flyIcon = Instance.new("TextLabel")
flyIcon.Size = UDim2.new(0, 55, 0, 55)
flyIcon.Position = UDim2.new(0.04, 0, 0.12, 0)
flyIcon.BackgroundTransparency = 1
flyIcon.Text = "✈️"
flyIcon.TextColor3 = Color3.fromRGB(0, 200, 255)
flyIcon.TextScaled = true
flyIcon.Font = Enum.Font.GothamBold
flyIcon.Parent = flyCard

local flyTitle = Instance.new("TextLabel")
flyTitle.Size = UDim2.new(0.5, 0, 0, 32)
flyTitle.Position = UDim2.new(0.24, 0, 0.1, 0)
flyTitle.BackgroundTransparency = 1
flyTitle.Text = "РЕЖИМ ПОЛЁТА"
flyTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
flyTitle.TextScaled = true
flyTitle.TextXAlignment = Enum.TextXAlignment.Left
flyTitle.Font = Enum.Font.GothamBold
flyTitle.Parent = flyCard

local flySub = Instance.new("TextLabel")
flySub.Size = UDim2.new(0.5, 0, 0, 24)
flySub.Position = UDim2.new(0.24, 0, 0.45, 0)
flySub.BackgroundTransparency = 1
flySub.Text = "Виртуальный джойстик"
flySub.TextColor3 = Color3.fromRGB(150, 150, 200)
flySub.TextScaled = true
flySub.TextXAlignment = Enum.TextXAlignment.Left
flySub.Font = Enum.Font.Gotham
flySub.Parent = flyCard

local flyButton = Instance.new("TextButton")
flyButton.Size = UDim2.new(0.27, 0, 0, 48)
flyButton.Position = UDim2.new(0.69, 0, 0.32, 0)
flyButton.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
flyButton.BackgroundTransparency = 0.2
flyButton.Text = "ВЫКЛ"
flyButton.TextColor3 = Color3.new(1, 1, 1)
flyButton.TextScaled = true
flyButton.Font = Enum.Font.GothamBold
flyButton.Parent = flyCard

local flyButtonCorner = Instance.new("UICorner")
flyButtonCorner.CornerRadius = UDim.new(0, 14)
flyButtonCorner.Parent = flyButton

-- Слайдер скорости
local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0.5, 0, 0, 26)
speedLabel.Position = UDim2.new(0.04, 0, 0.67, 0)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "⚡ СКОРОСТЬ: 75"
speedLabel.TextColor3 = Color3.fromRGB(200, 200, 255)
speedLabel.TextScaled = true
speedLabel.TextXAlignment = Enum.TextXAlignment.Left
speedLabel.Font = Enum.Font.Gotham
speedLabel.Parent = flyCard

local speedSliderTrack = Instance.new("Frame")
speedSliderTrack.Size = UDim2.new(0.92, 0, 0, 5)
speedSliderTrack.Position = UDim2.new(0.04, 0, 0.86, 0)
speedSliderTrack.BackgroundColor3 = Color3.fromRGB(60, 60, 90)
speedSliderTrack.BorderSizePixel = 0
speedSliderTrack.Parent = flyCard

local speedSliderFill = Instance.new("Frame")
speedSliderFill.Size = UDim2.new(0.5, 0, 1, 0)
speedSliderFill.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
speedSliderFill.BorderSizePixel = 0
speedSliderFill.Parent = speedSliderTrack

local speedSliderCorner = Instance.new("UICorner")
speedSliderCorner.CornerRadius = UDim.new(1, 0)
speedSliderCorner.Parent = speedSliderTrack

local speedValue = 75

-- ═══════════════════════════════════════════════════════════════════════════
-- FLING КАРТОЧКА
-- ═══════════════════════════════════════════════════════════════════════════
local flingCardY = flyCardY + 155
local flingCard = Instance.new("Frame")
flingCard.Size = UDim2.new(0.93, 0, 0, 200)
flingCard.Position = UDim2.new(0.035, 0, 0, flingCardY)
flingCard.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
flingCard.BackgroundTransparency = 0.5
flingCard.BorderSizePixel = 0
flingCard.Parent = menuPanel

local flingCardCorner = Instance.new("UICorner")
flingCardCorner.CornerRadius = UDim.new(0, 18)
flingCardCorner.Parent = flingCard

local flingCardStroke = Instance.new("UIStroke")
flingCardStroke.Color = Color3.fromRGB(255, 80, 120)
flingCardStroke.Thickness = 1.5
flingCardStroke.Transparency = 0.6
flingCardStroke.Parent = flingCard

local flingIcon = Instance.new("TextLabel")
flingIcon.Size = UDim2.new(0, 55, 0, 55)
flingIcon.Position = UDim2.new(0.04, 0, 0.08, 0)
flingIcon.BackgroundTransparency = 1
flingIcon.Text = "💥"
flingIcon.TextColor3 = Color3.fromRGB(255, 80, 120)
flingIcon.TextScaled = true
flingIcon.Font = Enum.Font.GothamBold
flingIcon.Parent = flingCard

local flingTitle = Instance.new("TextLabel")
flingTitle.Size = UDim2.new(0.5, 0, 0, 32)
flingTitle.Position = UDim2.new(0.24, 0, 0.06, 0)
flingTitle.BackgroundTransparency = 1
flingTitle.Text = "РЕЖИМ ФЛИНГА"
flingTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
flingTitle.TextScaled = true
flingTitle.TextXAlignment = Enum.TextXAlignment.Left
flingTitle.Font = Enum.Font.GothamBold
flingTitle.Parent = flingCard

local flingSub = Instance.new("TextLabel")
flingSub.Size = UDim2.new(0.5, 0, 0, 24)
flingSub.Position = UDim2.new(0.24, 0, 0.38, 0)
flingSub.BackgroundTransparency = 1
flingSub.Text = "Отбрасывает игроков"
flingSub.TextColor3 = Color3.fromRGB(150, 150, 200)
flingSub.TextScaled = true
flingSub.TextXAlignment = Enum.TextXAlignment.Left
flingSub.Font = Enum.Font.Gotham
flingSub.Parent = flingCard

local flingButton = Instance.new("TextButton")
flingButton.Size = UDim2.new(0.27, 0, 0, 48)
flingButton.Position = UDim2.new(0.69, 0, 0.25, 0)
flingButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
flingButton.BackgroundTransparency = 0.2
flingButton.Text = "ВЫКЛ"
flingButton.TextColor3 = Color3.new(1, 1, 1)
flingButton.TextScaled = true
flingButton.Font = Enum.Font.GothamBold
flingButton.Parent = flingCard

local flingButtonCorner = Instance.new("UICorner")
flingButtonCorner.CornerRadius = UDim.new(0, 14)
flingButtonCorner.Parent = flingButton

-- Слайдер силы
local powerLabel = Instance.new("TextLabel")
powerLabel.Size = UDim2.new(0.5, 0, 0, 26)
powerLabel.Position = UDim2.new(0.04, 0, 0.55, 0)
powerLabel.BackgroundTransparency = 1
powerLabel.Text = "💪 СИЛА: 200"
powerLabel.TextColor3 = Color3.fromRGB(200, 200, 255)
powerLabel.TextScaled = true
powerLabel.TextXAlignment = Enum.TextXAlignment.Left
powerLabel.Font = Enum.Font.Gotham
powerLabel.Parent = flingCard

local powerSliderTrack = Instance.new("Frame")
powerSliderTrack.Size = UDim2.new(0.92, 0, 0, 5)
powerSliderTrack.Position = UDim2.new(0.04, 0, 0.68, 0)
powerSliderTrack.BackgroundColor3 = Color3.fromRGB(60, 60, 90)
powerSliderTrack.BorderSizePixel = 0
powerSliderTrack.Parent = flingCard

local powerSliderFill = Instance.new("Frame")
powerSliderFill.Size = UDim2.new(0.5, 0, 1, 0)
powerSliderFill.BackgroundColor3 = Color3.fromRGB(255, 80, 120)
powerSliderFill.BorderSizePixel = 0
powerSliderFill.Parent = powerSliderTrack

local powerSliderCorner = Instance.new("UICorner")
powerSliderCorner.CornerRadius = UDim.new(1, 0)
powerSliderCorner.Parent = powerSliderTrack

-- Слайдер радиуса
local radiusLabel = Instance.new("TextLabel")
radiusLabel.Size = UDim2.new(0.5, 0, 0, 26)
radiusLabel.Position = UDim2.new(0.04, 0, 0.78, 0)
radiusLabel.BackgroundTransparency = 1
radiusLabel.Text = "📍 РАДИУС: 35"
radiusLabel.TextColor3 = Color3.fromRGB(200, 200, 255)
radiusLabel.TextScaled = true
radiusLabel.TextXAlignment = Enum.TextXAlignment.Left
radiusLabel.Font = Enum.Font.Gotham
radiusLabel.Parent = flingCard

local radiusSliderTrack = Instance.new("Frame")
radiusSliderTrack.Size = UDim2.new(0.92, 0, 0, 5)
radiusSliderTrack.Position = UDim2.new(0.04, 0, 0.91, 0)
radiusSliderTrack.BackgroundColor3 = Color3.fromRGB(60, 60, 90)
radiusSliderTrack.BorderSizePixel = 0
radiusSliderTrack.Parent = flingCard

local radiusSliderFill = Instance.new("Frame")
radiusSliderFill.Size = UDim2.new(0.5, 0, 1, 0)
radiusSliderFill.BackgroundColor3 = Color3.fromRGB(255, 200, 80)
radiusSliderFill.BorderSizePixel = 0
radiusSliderFill.Parent = radiusSliderTrack

local radiusSliderCorner = Instance.new("UICorner")
radiusSliderCorner.CornerRadius = UDim.new(1, 0)
radiusSliderCorner.Parent = radiusSliderTrack

local flingPower = 200
local flingRadius = 35

-- ═══════════════════════════════════════════════════════════════════════════
-- НИЖНИЙ КОЛОНТИТУЛ
-- ═══════════════════════════════════════════════════════════════════════════
local footerFrame = Instance.new("Frame")
footerFrame.Size = UDim2.new(1, 0, 0, 42)
footerFrame.Position = UDim2.new(0, 0, 1, -42)
footerFrame.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
footerFrame.BackgroundTransparency = 0.85
footerFrame.BorderSizePixel = 0
footerFrame.Parent = menuPanel

local footerCorner = Instance.new("UICorner")
footerCorner.CornerRadius = UDim.new(0, 28)
footerCorner.Parent = footerFrame

local footerText = Instance.new("TextLabel")
footerText.Size = UDim2.new(1, 0, 1, 0)
footerText.BackgroundTransparency = 1
footerText.Text = "XELIX PREMIUM • 6.67\" OPTIMIZED • v3.1"
footerText.TextColor3 = Color3.fromRGB(200, 200, 255)
footerText.TextScaled = true
footerText.Font = Enum.Font.Gotham
footerText.Parent = footerFrame

-- ═══════════════════════════════════════════════════════════════════════════
-- ВИРТУАЛЬНЫЙ ДЖОЙСТИК (АДАПТИВНЫЙ)
-- ═══════════════════════════════════════════════════════════════════════════
local joystickActive = false
local joystickCenter = nil
local joystickDirection = Vector2.new(0, 0)
local joystickRadius = scale.joystickSize / 2

local joystickBackground = Instance.new("ImageButton")
joystickBackground.Size = UDim2.new(0, scale.joystickSize, 0, scale.joystickSize)
joystickBackground.Position = UDim2.new(0.1, 0, 0.75, 0)
joystickBackground.BackgroundColor3 = Color3.fromRGB(30, 30, 60)
joystickBackground.BackgroundTransparency = 0.6
joystickBackground.BorderSizePixel = 0
joystickBackground.Image = "rbxassetid://3926305904"
joystickBackground.ImageTransparency = 0.85
joystickBackground.Visible = false
joystickBackground.Parent = screenGui

local joystickBgCorner = Instance.new("UICorner")
joystickBgCorner.CornerRadius = UDim.new(1, 0)
joystickBgCorner.Parent = joystickBackground

local joystickBgStroke = Instance.new("UIStroke")
joystickBgStroke.Color = Color3.fromRGB(0, 200, 255)
joystickBgStroke.Thickness = 2
joystickBgStroke.Transparency = 0.6
joystickBgStroke.Parent = joystickBackground

local joystickKnob = Instance.new("ImageButton")
joystickKnob.Size = UDim2.new(0, scale.knobSize, 0, scale.knobSize)
joystickKnob.Position = UDim2.new(0.5, -scale.knobSize/2, 0.5, -scale.knobSize/2)
joystickKnob.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
joystickKnob.BackgroundTransparency = 0.3
joystickKnob.BorderSizePixel = 0
joystickKnob.Image = "rbxassetid://3926305904"
joystickKnob.ImageColor3 = Color3.new(1, 1, 1)
joystickKnob.ImageTransparency = 0.4
joystickKnob.Parent = joystickBackground

local joystickKnobCorner = Instance.new("UICorner")
joystickKnobCorner.CornerRadius = UDim.new(1, 0)
joystickKnobCorner.Parent = joystickKnob

local joystickKnobStroke = Instance.new("UIStroke")
joystickKnobStroke.Color = Color3.fromRGB(255, 255, 255)
joystickKnobStroke.Thickness = 2
joystickKnobStroke.Transparency = 0.5
joystickKnobStroke.Parent = joystickKnob

local joystickHint = Instance.new("TextLabel")
joystickHint.Size = UDim2.new(0, 200, 0, 40)
joystickHint.Position = UDim2.new(0.5, -100, 1.1, 0)
joystickHint.BackgroundTransparency = 1
joystickHint.Text = "🎮 ПЕРЕМЕЩАЙ ПАЛЕЦ 🎮"
joystickHint.TextColor3 = Color3.fromRGB(0, 200, 255)
joystickHint.TextScaled = true
joystickHint.Font = Enum.Font.GothamBold
joystickHint.Visible = false
joystickHint.Parent = joystickBackground

-- Анимация появления джойстика
local function showJoystick(show)
    joystickBackground.Visible = show
    joystickHint.Visible = show
    if show then
        joystickBackground.BackgroundTransparency = 0.6
        joystickKnob.BackgroundTransparency = 0.3
        for i = 1, 3 do
            joystickBackground.Size = UDim2.new(0, scale.joystickSize + i*5, 0, scale.joystickSize + i*5)
            joystickBackground.Position = UDim2.new(0.1, -i*2.5, 0.75, -i*2.5)
            task.wait(0.02)
        end
        joystickBackground.Size = UDim2.new(0, scale.joystickSize, 0, scale.joystickSize)
        joystickBackground.Position = UDim2.new(0.1, 0, 0.75, 0)
    end
end

-- Логика джойстика
joystickBackground.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        joystickActive = true
        joystickCenter = Vector2.new(joystickBackground.AbsolutePosition.X + scale.joystickSize/2, 
                                      joystickBackground.AbsolutePosition.Y + scale.joystickSize/2)
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if joystickActive and input.UserInputType == Enum.UserInputType.Touch then
        local touchPos = Vector2.new(input.Position.X, input.Position.Y)
        local delta = touchPos - joystickCenter
        local distance = math.min(delta.Magnitude, joystickRadius)
        local direction = delta.Unit
        
        joystickDirection = direction * (distance / joystickRadius)
        
        local knobOffset = joystickDirection * joystickRadius
        joystickKnob.Position = UDim2.new(0.5, knobOffset.X - scale.knobSize/2, 0.5, knobOffset.Y - scale.knobSize/2)
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        joystickActive = false
        joystickDirection = Vector2.new(0, 0)
        joystickKnob:TweenPosition(UDim2.new(0.5, -scale.knobSize/2, 0.5, -scale.knobSize/2), "Out", "Quad", 0.1, true)
    end
end)

-- ═══════════════════════════════════════════════════════════════════════════
-- ПЕРЕТАСКИВАНИЕ МЕНЮ
-- ═══════════════════════════════════════════════════════════════════════════
local draggingMenu = false
local dragMenuStart = nil
local menuStartPos = nil

dragHandle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        draggingMenu = true
        dragMenuStart = input.Position
        menuStartPos = menuPanel.Position
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if draggingMenu and input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - dragMenuStart
        local newX = math.clamp(menuStartPos.X.Scale, 0.02, 0.9)
        local newXOffset = menuStartPos.X.Offset + delta.X
        local newYOffset = menuStartPos.Y.Offset + delta.Y
        
        newXOffset = math.clamp(newXOffset, 10, screenGui.AbsoluteSize.X - scale.menuWidth - 10)
        newYOffset = math.clamp(newYOffset, 30, screenGui.AbsoluteSize.Y - scale.menuHeight - 30)
        
        menuPanel.Position = UDim2.new(newX, newXOffset, newYOffset / 100, newYOffset)
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        draggingMenu = false
    end
end)

-- Пульсация кнопки
local pulseConnection
local function startPulse()
    pulseConnection = game:GetService("RunService").Heartbeat:Connect(function()
        local scaleVal = 1 + math.sin(tick() * 5) * 0.03
        pulseRing.Size = UDim2.new(1.3 * scaleVal, 0, 1.3 * scaleVal, 0)
        pulseRing.Position = UDim2.new(-0.15 * scaleVal, 0, -0.15 * scaleVal, 0)
    end)
end
startPulse()

-- ═══════════════════════════════════════════════════════════════════════════
-- ОСНОВНАЯ ЛОГИКА FLY И FLING
-- ═══════════════════════════════════════════════════════════════════════════
local flying = false
local flinging = false
local player = game.Players.LocalPlayer
local character = nil
local humanoid = nil
local rootPart = nil
local flyConnection = nil
local flingConnection = nil
local bodyVelocity = nil
local noclipConnection = nil
local flingCooldown = {}

local function getCharacter()
    character = player.Character
    if not character or not character.Parent then return false end
    humanoid = character:FindFirstChild("Humanoid")
    rootPart = character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not rootPart or humanoid.Health <= 0 then return false end
    return true
end

local function setNoclip(state)
    if noclipConnection then noclipConnection:Disconnect() end
    if state then
        noclipConnection = game:GetService("RunService").Heartbeat:Connect(function()
            if not getCharacter() then return end
            for _, part in pairs(character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end)
    end
end

local function enableFly()
    if not getCharacter() then return false end
    local states = {Enum.HumanoidStateType.Jumping, Enum.HumanoidStateType.FallingDown, Enum.HumanoidStateType.Climbing, 
                    Enum.HumanoidStateType.GettingUp, Enum.HumanoidStateType.Landed, Enum.HumanoidStateType.Physics, 
                    Enum.HumanoidStateType.PlatformStanding, Enum.HumanoidStateType.Ragdoll, Enum.HumanoidStateType.Running, 
                    Enum.HumanoidStateType.Seated, Enum.HumanoidStateType.StrafingNoPhysics, Enum.HumanoidStateType.Swimming}
    for _, state in pairs(states) do humanoid:SetStateEnabled(state, false) end
    humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    humanoid.PlatformStand = true
    if bodyVelocity then bodyVelocity:Destroy() end
    bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.MaxForce = Vector3.new(1e8, 1e8, 1e8)
    bodyVelocity.Parent = rootPart
    setNoclip(true)
    rootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
    return true
end

local function disableFly()
    setNoclip(false)
    if bodyVelocity then bodyVelocity:Destroy() end
    if not getCharacter() then return end
    local states = {Enum.HumanoidStateType.Jumping, Enum.HumanoidStateType.FallingDown, Enum.HumanoidStateType.Climbing, 
                    Enum.HumanoidStateType.GettingUp, Enum.HumanoidStateType.Landed, Enum.HumanoidStateType.Physics, 
                    Enum.HumanoidStateType.PlatformStanding, Enum.HumanoidStateType.Ragdoll, Enum.HumanoidStateType.Running, 
                    Enum.HumanoidStateType.Seated, Enum.HumanoidStateType.StrafingNoPhysics, Enum.HumanoidStateType.Swimming}
    for _, state in pairs(states) do humanoid:SetStateEnabled(state, true) end
    humanoid:ChangeState(Enum.HumanoidStateType.Landed)
    humanoid.PlatformStand = false
end

local function startFlyLoop()
    if flyConnection then flyConnection:Disconnect() end
    flyConnection = game:GetService("RunService").Heartbeat:Connect(function()
        if not flying then return end
        if not getCharacter() then
            disableFly()
            flying = false
            flyButton.Text = "ВЫКЛ"
            flyButton.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
            showJoystick(false)
            return
        end
        if (not bodyVelocity or bodyVelocity.Parent == nil) and rootPart then
            bodyVelocity = Instance.new("BodyVelocity")
            bodyVelocity.MaxForce = Vector3.new(1e8, 1e8, 1e8)
            bodyVelocity.Parent = rootPart
        end
        local camera = workspace.CurrentCamera
        if camera and rootPart then
            local moveVector = Vector3.new(joystickDirection.X * speedValue, joystickDirection.Y * speedValue, 0)
            local finalMove = (camera.CFrame.RightVector * moveVector.X + camera.CFrame.UpVector * -moveVector.Y)
            if bodyVelocity then bodyVelocity.Velocity = finalMove end
        end
        if rootPart then rootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0) end
    end)
end

local function flingObject(targetPlayer)
    local targetChar = targetPlayer.Character
    if not targetChar or not targetChar.Parent then return false end
    local targetHumanoid = targetChar:FindFirstChild("Humanoid")
    if not targetHumanoid or targetHumanoid.Health <= 0 then return false end
    local targetRoot = targetChar:FindFirstChild("HumanoidRootPart") or targetChar:FindFirstChild("UpperTorso")
    if not targetRoot then return false end
    if not getCharacter() or not rootPart then return false end
    if flingCooldown[targetPlayer] and tick() - flingCooldown[targetPlayer] < 0.3 then return false end
    local distance = (targetRoot.Position - rootPart.Position).Magnitude
    if distance > flingRadius then return false end
    flingCooldown[targetPlayer] = tick()
    local direction = (targetRoot.Position - rootPart.Position).Unit
    direction = direction + Vector3.new(math.random(-20, 20)/100, math.random(50, 120)/100, math.random(-20, 20)/100)
    direction = direction.Unit
    local velocity = direction * flingPower
    for _, v in pairs(targetRoot:GetChildren()) do
        if v:IsA("BodyVelocity") or v:IsA("BodyForce") then v:Destroy() end
    end
    local bodyVel = Instance.new("BodyVelocity")
    bodyVel.MaxForce = Vector3.new(1e9, 1e9, 1e9)
    bodyVel.Velocity = velocity
    bodyVel.Parent = targetRoot
    targetRoot.Velocity = velocity
    targetRoot.AssemblyLinearVelocity = velocity
    targetRoot.AssemblyAngularVelocity = Vector3.new(math.random(-15, 15), math.random(-15, 15), math.random(-15, 15))
    task.delay(0.4, function() if bodyVel and bodyVel.Parent then bodyVel:Destroy() end end)
    return true
end

local function findNearbyPlayers()
    if not getCharacter() or not rootPart then return {} end
    local targets = {}
    local playerPos = rootPart.Position
    for _, otherPlayer in pairs(game:GetService("Players"):GetPlayers()) do
        if otherPlayer ~= player then
            local char = otherPlayer.Character
            if char and char.Parent then
                local hum = char:FindFirstChild("Humanoid")
                local rp = char:FindFirstChild("HumanoidRootPart")
                if hum and hum.Health > 0 and rp then
                    if (rp.Position - playerPos).Magnitude <= flingRadius then
                        table.insert(targets, otherPlayer)
                    end
                end
            end
        end
    end
    return targets
end

local function startFlingLoop()
    if flingConnection then flingConnection:Disconnect() end
    flingConnection = game:GetService("RunService").Heartbeat:Connect(function()
        if not flinging then return end
        if not getCharacter() then
            flinging = false
            flingButton.Text = "ВЫКЛ"
            flingButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
            return
        end
        local targets = findNearbyPlayers()
        for _, target in pairs(targets) do pcall(flingObject, target) end
    end)
end

local function stopFling()
    if flingConnection then flingConnection:Disconnect() end
    flingCooldown = {}
end

-- ═══════════════════════════════════════════════════════════════════════════
-- UI ОБРАБОТЧИКИ
-- ═══════════════════════════════════════════════════════════════════════════
local menuOpen = false

menuButton.MouseButton1Click:Connect(function()
    menuOpen = not menuOpen
    menuPanel.Visible = menuOpen
    if menuOpen then
        menuButton:TweenSize(UDim2.new(0, scale.buttonSize + 5, 0, scale.buttonSize + 5), "Out", "Bounce", 0.2)
        task.wait(0.1)
        menuButton:TweenSize(UDim2.new(0, scale.buttonSize, 0, scale.buttonSize), "Out", "Bounce", 0.2)
    end
end)

closeButton.MouseButton1Click:Connect(function()
    menuOpen = false
    menuPanel.Visible = false
end)

flyButton.MouseButton1Click:Connect(function()
    flying = not flying
    if flying then
        if enableFly() then
            flyButton.Text = "ВКЛ"
            flyButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
            startFlyLoop()
            showJoystick(true)
        else
            flying = false
        end
    else
        disableFly()
        flyButton.Text = "ВЫКЛ"
        flyButton.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
        if flyConnection then flyConnection:Disconnect() end
        showJoystick(false)
    end
end)

flingButton.MouseButton1Click:Connect(function()
    flinging = not flinging
    if flinging then
        flingButton.Text = "ВКЛ"
        flingButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        startFlingLoop()
    else
        flingButton.Text = "ВЫКЛ"
        flingButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        stopFling()
    end
end)

-- Универсальная функция для слайдеров
local function setupSlider(track, fill, label, minVal, maxVal, callback)
    local function update(inputPos)
        local percent = math.clamp((inputPos.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
        local value = math.floor(minVal + (maxVal - minVal) * percent)
        fill.Size = UDim2.new(percent, 0, 1, 0)
        local text = label.Text:gsub("%d+", tostring(value))
        label.Text = text
        callback(value)
    end
    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then update(input) end
    end)
    track.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then update(input) end
    end)
end

setupSlider(speedSliderTrack, speedSliderFill, speedLabel, 20, 200, function(v) speedValue = v end)
setupSlider(powerSliderTrack, powerSliderFill, powerLabel, 80, 400, function(v) flingPower = v end)
setupSlider(radiusSliderTrack, radiusSliderFill, radiusLabel, 10, 70, function(v) flingRadius = v end)

-- Перетаскивание плавающей кнопки
local draggingBtn = false
local dragBtnStart = nil
local btnStartPos = nil

menuButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        draggingBtn = true
        dragBtnStart = input.Position
        btnStartPos = menuButton.Position
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if draggingBtn and input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - dragBtnStart
        local newX = math.clamp(btnStartPos.X.Offset + delta.X, 5, screenGui.AbsoluteSize.X - scale.buttonSize - 5)
        local newY = math.clamp(btnStartPos.Y.Offset + delta.Y, 50, screenGui.AbsoluteSize.Y - scale.buttonSize - 50)
        menuButton.Position = UDim2.new(0, newX, 0, newY)
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        draggingBtn = false
    end
end)

-- Респавн
player.CharacterAdded:Connect(function()
    task.wait(0.5)
    if flying then
        enableFly()
        startFlyLoop()
        showJoystick(true)
    end
end)

-- Загрузочное сообщение
print("╔═══════════════════════════════════════════════════════════════════════════╗")
print("║     XELIX PREMIUM MOBILE HUB v3.1 ЗАГРУЖЕН!                               ║")
print("║     🔥 АДАПТИРОВАНО ДЛЯ 6.67\" ДИСПЛЕЯ (2400x1080)                         ║")
print("║     📱 ПЕРЕМЕЩАЙ МЕНЮ ПАЛЬЦЕМ ЗА БЕЛУЮ ПОЛОСКУ                            ║")
print("║     🎮 ДЛЯ ПОЛЁТА: ВКЛЮЧИ FLY → ДЖОЙСТИК                                  ║")
print("║     💥 FLING ОТКИДЫВАЕТ ТОЛЬКО ИГРОКОВ                                    ║")
print("╚═══════════════════════════════════════════════════════════════════════════╝")
