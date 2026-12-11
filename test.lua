warn("กำลังโหลดสคริปต์ V4...")

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local CONFIG = {
	Title = "My Script Hub",
	TabName = "Fram",
	BannerImageId = "rbxassetid://1234567890",
	CircleSize = 54,
	CircleText = "UI",
	FruitList = {
		"Apple", "Banana", "Strawberry", "Grapes", "Blackberry",
		"Pear", "Mango", "Pepper", "Pineapple", "Watermelon",
		"Dragonfruit", "GoldenApple", "GoldenPepper", "Starfruit", "Durian"
	},
	ExtraKeywords = { "dargonfruit", "fruit", "berry", "ผล", "ผลไม้" },
	WeaponKeywords = { "axe", "bat", "sword", "club", "hammer", "pickaxe", "tool" },
	IgnoreKeywords = {
		"prop", "props", "decor", "decoration", "bush", "shrub", "grass",
		"fence", "wall", "floor", "ground", "terrain", "map", "island",
		"shop", "stand", "stall", "cart", "crate", "box", "barrel",
		"lamp", "light", "rock", "stone", "cloud", "sky", "spawn", "npc",
		"base", "egg", "upgrade", "sign", "ui", "hud", "bat"
	}
}

local guiName = "MyFramHubUI_V4"
local old1 = CoreGui:FindFirstChild(guiName)
if old1 then old1:Destroy() end
local old2 = playerGui:FindFirstChild(guiName)
if old2 then old2:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = guiName
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder = 1000
screenGui.Parent = playerGui

pcall(function()
	screenGui.Parent = CoreGui
end)

-- ==========================================
-- 1. ปุ่มวงกลมตอนย่อ UI (54x54)
-- ==========================================
local circleBtn = Instance.new("TextButton")
circleBtn.Name = "CircleToggle"
circleBtn.Size = UDim2.new(0, CONFIG.CircleSize, 0, CONFIG.CircleSize)
circleBtn.Position = UDim2.new(0, 24, 0.5, -CONFIG.CircleSize / 2)
circleBtn.BackgroundColor3 = Color3.fromRGB(32, 35, 43)
circleBtn.Text = CONFIG.CircleText
circleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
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
-- 2. หน้าต่างหลัก
-- ==========================================
local mainWindow = Instance.new("Frame")
mainWindow.Name = "MainWindow"
mainWindow.Size = UDim2.new(0, 520, 0, 445)
mainWindow.Position = UDim2.new(0.5, -260, 0.5, -222)
mainWindow.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
mainWindow.BorderSizePixel = 0
mainWindow.Active = true
mainWindow.Parent = screenGui

local winCorner = Instance.new("UICorner")
winCorner.CornerRadius = UDim.new(0, 10)
winCorner.Parent = mainWindow

local winStroke = Instance.new("UIStroke")
winStroke.Color = Color3.fromRGB(60, 65, 80)
winStroke.Thickness = 1
winStroke.Parent = mainWindow

-- TopBar
local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 38)
topBar.BackgroundColor3 = Color3.fromRGB(32, 35, 43)
topBar.BorderSizePixel = 0
topBar.Active = true
topBar.Parent = mainWindow

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 10)
topCorner.Parent = topBar

local titleLabel = Instance.new("TextLabel")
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
minimizeBtn.Size = UDim2.new(0, 32, 0, 26)
minimizeBtn.Position = UDim2.new(1, -40, 0.5, -13)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(65, 75, 95)
minimizeBtn.Text = "-"
minimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeBtn.TextSize = 18
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.Active = true
minimizeBtn.Parent = topBar

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 6)
minCorner.Parent = minimizeBtn

-- Sidebar
local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 115, 1, -38)
sidebar.Position = UDim2.new(0, 0, 0, 38)
sidebar.BackgroundColor3 = Color3.fromRGB(28, 31, 38)
sidebar.BorderSizePixel = 0
sidebar.Parent = mainWindow

local framTabBtn = Instance.new("TextButton")
framTabBtn.Size = UDim2.new(1, -16, 0, 34)
framTabBtn.Position = UDim2.new(0, 8, 0, 10)
framTabBtn.BackgroundColor3 = Color3.fromRGB(58, 120, 220)
framTabBtn.Text = CONFIG.TabName
framTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
framTabBtn.TextSize = 14
framTabBtn.Font = Enum.Font.GothamBold
framTabBtn.Parent = sidebar

local tabCorner = Instance.new("UICorner")
tabCorner.CornerRadius = UDim.new(0, 6)
tabCorner.Parent = framTabBtn

-- Content Page
local framPage = Instance.new("Frame")
framPage.Name = "FramPage"
framPage.Size = UDim2.new(1, -131, 1, -54)
framPage.Position = UDim2.new(0, 123, 0, 46)
framPage.BackgroundColor3 = Color3.fromRGB(32, 35, 43)
framPage.BorderSizePixel = 0
framPage.Parent = mainWindow

local pageCorner = Instance.new("UICorner")
pageCorner.CornerRadius = UDim.new(0, 8)
pageCorner.Parent = framPage

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 6)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = framPage

local pagePad = Instance.new("UIPadding")
pagePad.PaddingTop = UDim.new(0, 8)
pagePad.PaddingLeft = UDim.new(0, 8)
pagePad.PaddingRight = UDim.new(0, 8)
pagePad.PaddingBottom = UDim.new(0, 8)
pagePad.Parent = framPage

-- กรอบรูปภาพ
local bannerImg = Instance.new("ImageLabel")
bannerImg.LayoutOrder = 1
bannerImg.Size = UDim2.new(1, 0, 0, 38)
bannerImg.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
bannerImg.BorderSizePixel = 0
bannerImg.Image = CONFIG.BannerImageId
bannerImg.ScaleType = Enum.ScaleType.Crop
bannerImg.Parent = framPage

local bannerCorner = Instance.new("UICorner")
bannerCorner.CornerRadius = UDim.new(0, 6)
bannerCorner.Parent = bannerImg

-- หัวข้อเลือกผลไม้
local selectLabel = Instance.new("TextLabel")
selectLabel.LayoutOrder = 2
selectLabel.Size = UDim2.new(1, 0, 0, 16)
selectLabel.BackgroundTransparency = 1
selectLabel.Text = "เลือกผลไม้ที่ต้องการเก็บ (กดเลือกได้หลายอัน หรือปล่อย All):"
selectLabel.TextColor3 = Color3.fromRGB(220, 226, 235)
selectLabel.TextSize = 11
selectLabel.Font = Enum.Font.GothamBold
selectLabel.TextXAlignment = Enum.TextXAlignment.Left
selectLabel.Parent = framPage

-- กล่องเลื่อนเลือกผลไม้
local collectAllFruits = true
local selectedPresets = {}

local fruitScroll = Instance.new("ScrollingFrame")
fruitScroll.LayoutOrder = 3
fruitScroll.Size = UDim2.new(1, 0, 0, 102)
fruitScroll.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
fruitScroll.BorderSizePixel = 0
fruitScroll.ScrollBarThickness = 4
fruitScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
fruitScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
fruitScroll.Parent = framPage

local scrollCorner = Instance.new("UICorner")
scrollCorner.CornerRadius = UDim.new(0, 6)
scrollCorner.Parent = fruitScroll

local gridLayout = Instance.new("UIGridLayout")
gridLayout.CellSize = UDim2.new(0.315, 0, 0, 22)
gridLayout.CellPadding = UDim2.new(0.02, 0, 0, 4)
gridLayout.SortOrder = Enum.SortOrder.LayoutOrder
gridLayout.Parent = fruitScroll

local gridPad = Instance.new("UIPadding")
gridPad.PaddingTop = UDim.new(0, 5)
gridPad.PaddingLeft = UDim.new(0, 5)
gridPad.PaddingRight = UDim.new(0, 8)
gridPad.PaddingBottom = UDim.new(0, 5)
gridPad.Parent = fruitScroll

local fruitButtons = {}

local allBtn = Instance.new("TextButton")
allBtn.LayoutOrder = 1
allBtn.BackgroundColor3 = Color3.fromRGB(46, 160, 95)
allBtn.Text = "ทั้งหมด (All)"
allBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
allBtn.TextSize = 11
allBtn.Font = Enum.Font.GothamBold
allBtn.Parent = fruitScroll

local allCorner = Instance.new("UICorner")
allCorner.CornerRadius = UDim.new(0, 4)
allCorner.Parent = allBtn

-- ช่องพิมพ์ชื่อผลไม้เพิ่ม
local customBox = Instance.new("TextBox")
customBox.LayoutOrder = 4
customBox.Size = UDim2.new(1, 0, 0, 26)
customBox.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
customBox.BorderSizePixel = 0
customBox.PlaceholderText = "พิมพ์ชื่อผลไม้เพิ่มได้ (คั่นด้วย ,)"
customBox.PlaceholderColor3 = Color3.fromRGB(125, 135, 150)
customBox.Text = ""
customBox.TextColor3 = Color3.fromRGB(240, 244, 248)
customBox.TextSize = 11
customBox.Font = Enum.Font.Gotham
customBox.ClearTextOnFocus = false
customBox.TextXAlignment = Enum.TextXAlignment.Left
customBox.Parent = framPage

local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0, 6)
boxCorner.Parent = customBox

local boxPad = Instance.new("UIPadding")
boxPad.PaddingLeft = UDim.new(0, 8)
boxPad.PaddingRight = UDim.new(0, 8)
boxPad.Parent = customBox

local function refreshFruitButtons()
	allBtn.BackgroundColor3 = collectAllFruits and Color3.fromRGB(46, 160, 95) or Color3.fromRGB(48, 53, 65)
	for fName, b in pairs(fruitButtons) do
		if not collectAllFruits and selectedPresets[fName] then
			b.BackgroundColor3 = Color3.fromRGB(58, 120, 220)
		else
			b.BackgroundColor3 = Color3.fromRGB(44, 49, 60)
		end
	end
end

allBtn.MouseButton1Click:Connect(function()
	collectAllFruits = true
	for k in pairs(selectedPresets) do selectedPresets[k] = false end
	customBox.Text = ""
	refreshFruitButtons()
end)

for idx, fruitName in ipairs(CONFIG.FruitList) do
	local b = Instance.new("TextButton")
	b.LayoutOrder = idx + 1
	b.BackgroundColor3 = Color3.fromRGB(44, 49, 60)
	b.Text = fruitName
	b.TextColor3 = Color3.fromRGB(240, 244, 248)
	b.TextSize = 10
	b.Font = Enum.Font.GothamBold
	b.Parent = fruitScroll

	local bc = Instance.new("UICorner")
	bc.CornerRadius = UDim.new(0, 4)
	bc.Parent = b

	fruitButtons[fruitName] = b

	b.MouseButton1Click:Connect(function()
		collectAllFruits = false
		selectedPresets[fruitName] = not selectedPresets[fruitName]
		local hasAny = false
		for _, v in pairs(selectedPresets) do
			if v then hasAny = true break end
		end
		if not hasAny and string.gsub(customBox.Text, "%s+", "") == "" then
			collectAllFruits = true
		end
		refreshFruitButtons()
	end)
end

customBox:GetPropertyChangedSignal("Text"):Connect(function()
	if string.gsub(customBox.Text, "%s+", "") ~= "" then
		collectAllFruits = false
	else
		local hasAny = false
		for _, v in pairs(selectedPresets) do
			if v then hasAny = true break end
		end
		if not hasAny then collectAllFruits = true end
	end
	refreshFruitButtons()
end)

-- ==========================================
-- 3. ปุ่มแยก: ตั้ง Base / Auto Egg / Auto เก็บผลไม้ & ตัดต้น
-- ==========================================
local savedBaseCFrame = nil
local autoEggEnabled = false
local autoFarmEnabled = false
local ignoredObjects = {}

local setBaseBtn = Instance.new("TextButton")
setBaseBtn.LayoutOrder = 5
setBaseBtn.Size = UDim2.new(1, 0, 0, 28)
setBaseBtn.BackgroundColor3 = Color3.fromRGB(58, 120, 220)
setBaseBtn.Text = "📍 ตั้งจุด Base (ยังไม่ตั้ง)"
setBaseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
setBaseBtn.TextSize = 11
setBaseBtn.Font = Enum.Font.GothamBold
setBaseBtn.Parent = framPage

local setBaseCorner = Instance.new("UICorner")
setBaseCorner.CornerRadius = UDim.new(0, 6)
setBaseCorner.Parent = setBaseBtn

local autoEggBtn = Instance.new("TextButton"