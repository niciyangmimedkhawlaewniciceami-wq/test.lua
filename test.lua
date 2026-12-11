warn("กำลังโหลดหน้าต่าง UI...")

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ตั้งค่าเบื้องต้น
local CONFIG = {
	Title = "My Script Hub",
	FirstTabName = "Fram",
	BannerImageId = "rbxassetid://1234567890", -- เปลี่ยนตัวเลขเป็น Asset ID รูปของคุณ
	CircleSize = 52,
	CircleText = "UI",
	-- รายชื่อผลไม้ทั้งหมดที่รู้จัก (ใช้เมื่อเลือกโหมด "เก็บทั้งหมด")
	AllFruitKeywords = {
		"fruit", "berry", "apple", "banana", "orange", "mango", "melon",
		"grape", "lemon", "peach", "cherry", "pineapple", "coconut",
		"strawberry", "watermelon", "kiwi", "pear", "plum", "ผล", "ผลไม้"
	},
	-- ปุ่มตัวเลือกด่วนในหน้า UI
	PresetFruits = { "Apple", "Banana", "Orange", "Mango", "Melon", "Berry", "Grape", "Pineapple" },
	-- คำที่บ่งบอกว่าเป็นพรอบ / ของตกแต่ง / ฉาก
	IgnoreKeywords = {
		"prop", "props", "decor", "decoration", "tree", "bush", "shrub",
		"plant", "foliage", "grass", "leaf", "leaves", "statue", "sign",
		"fence", "wall", "floor", "ground", "terrain", "map", "island",
		"shop", "stand", "stall", "cart", "crate", "box", "barrel",
		"lamp", "light", "rock", "stone", "cloud", "sky", "spawn", "npc",
		"base", "egg"
	}
}

-- ป้องกันการสร้างหน้าต่างซ้ำ
local guiName = "MyCustomHubUI"
local existing = CoreGui:FindFirstChild(guiName) or playerGui:FindFirstChild(guiName)
if existing then
	existing:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = guiName
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

pcall(function()
	screenGui.Parent = CoreGui
end)

-- ==========================================
-- 1. ปุ่มวงกลมตอนย่อ UI (ลากย้ายได้ + กดเพื่อขยาย)
-- ==========================================
local circleBtn = Instance.new("TextButton")
circleBtn.Name = "MinimizedCircle"
circleBtn.Size = UDim2.new(0, CONFIG.CircleSize, 0, CONFIG.CircleSize)
circleBtn.Position = UDim2.new(0, 24, 0.5, -CONFIG.CircleSize / 2)
circleBtn.BackgroundColor3 = Color3.fromRGB(32, 35, 43)
circleBtn.Text = CONFIG.CircleText
circleBtn.TextColor3 = Color3.fromRGB(240, 244, 248)
circleBtn.TextSize = 15
circleBtn.Font = Enum.Font.GothamBold
circleBtn.Visible = false
circleBtn.Active = true
circleBtn.Parent = screenGui

local circleCorner = Instance.new("UICorner")
circleCorner.CornerRadius = UDim.new(1, 0)
circleCorner.Parent = circleBtn

local circleStroke = Instance.new("UIStroke")
circleStroke.Color = Color3.fromRGB(58, 120, 220)
circleStroke.Thickness = 2
circleStroke.Parent = circleBtn

-- ==========================================
-- 2. หน้าต่างหลัก (MainWindow)
-- ==========================================
local mainWindow = Instance.new("Frame")
mainWindow.Name = "MainWindow"
mainWindow.Size = UDim2.new(0, 490, 0, 380)
mainWindow.Position = UDim2.new(0.5, -245, 0.5, -190)
mainWindow.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
mainWindow.BorderSizePixel = 0
mainWindow.Active = true
mainWindow.Parent = screenGui

local windowCorner = Instance.new("UICorner")
windowCorner.CornerRadius = UDim.new(0, 10)
windowCorner.Parent = mainWindow

local windowStroke = Instance.new("UIStroke")
windowStroke.Color = Color3.fromRGB(60, 65, 80)
windowStroke.Thickness = 1
windowStroke.Parent = mainWindow

-- แถบหัวหน้าต่าง (TopBar)
local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 38)
topBar.BackgroundColor3 = Color3.fromRGB(32, 35, 43)
topBar.BorderSizePixel = 0
topBar.Parent = mainWindow

local topBarCorner = Instance.new("UICorner")
topBarCorner.CornerRadius = UDim.new(0, 10)
topBarCorner.Parent = topBar

local topBarCover = Instance.new("Frame")
topBarCover.Size = UDim2.new(1, 0, 0, 10)
topBarCover.Position = UDim2.new(0, 0, 1, -10)
topBarCover.BackgroundColor3 = Color3.fromRGB(32, 35, 43)
topBarCover.BorderSizePixel = 0
topBarCover.Parent = topBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, -80, 1, 0)
titleLabel.Position = UDim2.new(0, 14, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = CONFIG.Title
titleLabel.TextColor3 = Color3.fromRGB(240, 244, 248)
titleLabel.TextSize = 15
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = topBar

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Name = "MinimizeBtn"
minimizeBtn.Size = UDim2.new(0, 28, 0, 24)
minimizeBtn.Position = UDim2.new(1, -36, 0.5, -12)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(48, 53, 65)
minimizeBtn.Text = "-"
minimizeBtn.TextColor3 = Color3.fromRGB(240, 244, 248)
minimizeBtn.TextSize = 16
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.Parent = topBar

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 6)
minCorner.Parent = minimizeBtn

-- แถบหมวดหมู่ด้านซ้าย (Sidebar)
local sidebar = Instance.new("Frame")
sidebar.Name = "Sidebar"
sidebar.Size = UDim2.new(0, 125, 1, -38)
sidebar.Position = UDim2.new(0, 0, 0, 38)
sidebar.BackgroundColor3 = Color3.fromRGB(28, 31, 38)
sidebar.BorderSizePixel = 0
sidebar.Parent = mainWindow

local sidebarList = Instance.new("UIListLayout")
sidebarList.Padding = UDim.new(0, 6)
sidebarList.Parent = sidebar

local sidebarPadding = Instance.new("UIPadding")
sidebarPadding.PaddingTop = UDim.new(0, 10)
sidebarPadding.PaddingLeft = UDim.new(0, 8)
sidebarPadding.PaddingRight = UDim.new(0, 8)
sidebarPadding.Parent = sidebar

local framTabBtn = Instance.new("TextButton")
framTabBtn.Name = "FramTab"
framTabBtn.Size = UDim2.new(1, 0, 0, 34)
framTabBtn.BackgroundColor3 = Color3.fromRGB(58, 120, 220)
framTabBtn.Text = CONFIG.FirstTabName
framTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
framTabBtn.TextSize = 14
framTabBtn.Font = Enum.Font.GothamBold
framTabBtn.Parent = sidebar

local framTabCorner = Instance.new("UICorner")
framTabCorner.CornerRadius = UDim.new(0, 6)
framTabCorner.Parent = framTabBtn

-- พื้นที่เนื้อหาด้านขวา (ContentArea)
local contentArea = Instance.new("Frame")
contentArea.Name = "ContentArea"
contentArea.Size = UDim2.new(1, -125, 1, -38)
contentArea.Position = UDim2.new(0, 125, 0, 38)
contentArea.BackgroundTransparency = 1
contentArea.Parent = mainWindow

local framPage = Instance.new("ScrollingFrame")
framPage.Name = "FramPage"
framPage.Size = UDim2.new(1, -20, 1, -20)
framPage.Position = UDim2.new(0, 10, 0, 10)
framPage.BackgroundColor3 = Color3.fromRGB(32, 35, 43)
framPage.BorderSizePixel = 0
framPage.ScrollBarThickness = 4
framPage.CanvasSize = UDim2.new(0, 0, 0, 0)
framPage.AutomaticCanvasSize = Enum.AutomaticSize.Y
framPage.Parent = contentArea

local framPageCorner = Instance.new("UICorner")
framPageCorner.CornerRadius = UDim.new(0, 8)
framPageCorner.Parent = framPage

local framLayout = Instance.new("UIListLayout")
framLayout.Padding = UDim.new(0, 8)
framLayout.Parent = framPage

local framPadding = Instance.new("UIPadding")
framPadding.PaddingTop = UDim.new(0, 10)
framPadding.PaddingLeft = UDim.new(0, 10)
framPadding.PaddingRight = UDim.new(0, 10)
framPadding.PaddingBottom = UDim.new(0, 10)
framPadding.Parent = framPage

-- กรอบรูปภาพ
local framImage = Instance.new("ImageLabel")
framImage.Name = "FramBanner"
framImage.Size = UDim2.new(1, 0, 0, 65)
framImage.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
framImage.BorderSizePixel = 0
framImage.Image = CONFIG.BannerImageId
framImage.ScaleType = Enum.ScaleType.Crop
framImage.Parent = framPage

local imgCorner = Instance.new("UICorner")
imgCorner.CornerRadius = UDim.new(0, 6)
imgCorner.Parent = framImage

local imgStroke = Instance.new("UIStroke")
imgStroke.Color = Color3.fromRGB(55, 60, 74)
imgStroke.Thickness = 1
imgStroke.Parent = framImage

-- หัวข้อในหมวดหมู่ Fram
local framHeader = Instance.new("TextLabel")
framHeader.Name = "FramHeader"
framHeader.Size = UDim2.new(1, 0, 0, 20)
framHeader.BackgroundTransparency = 1
framHeader.Text = CONFIG.FirstTabName .. " — เลือกผลไม้ & ฟาร์มใส่ Egg"
framHeader.TextColor3 = Color3.fromRGB(220, 226, 235)
framHeader.TextSize = 13
framHeader.Font = Enum.Font.GothamBold
framHeader.TextXAlignment = Enum.TextXAlignment.Left
framHeader.Parent = framPage

-- ==========================================
-- 3. ส่วนเลือกชนิดผลไม้ที่จะเก็บ
-- ==========================================
local collectAllFruits = true
local selectedPresets = {} -- [fruit