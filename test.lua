local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local CONFIG = {
	Title = "My Script Hub",
	TabName = "Fram",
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

local guiName = "MyFramHubUI_Final"
for _, parent in ipairs({ CoreGui, playerGui }) do
	local old = parent:FindFirstChild(guiName)
	if old then old:Destroy() end
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = guiName
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder = 1000
screenGui.Parent = playerGui
pcall(function() screenGui.Parent = CoreGui end)

local function addCorner(obj, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r)
	c.Parent = obj
	return c
end

local function makeBtn(parent, text, bg, order, height)
	local b = Instance.new("TextButton")
	if order then b.LayoutOrder = order end
	if height then b.Size = UDim2.new(1, 0, 0, height) end
	b.BackgroundColor3 = bg
	b.Text = text
	b.TextColor3 = Color3.fromRGB(245, 248, 255)
	b.TextSize = 11
	b.Font = Enum.Font.GothamBold
	b.Parent = parent
	addCorner(b, 6)
	return b
end

-- 1. ปุ่มวงกลมตอนย่อ (54x54)
local circleBtn = Instance.new("TextButton")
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
addCorner(circleBtn, 999)

local circleStroke = Instance.new("UIStroke")
circleStroke.Color = Color3.fromRGB(58, 120, 220)
circleStroke.Thickness = 2
circleStroke.Parent = circleBtn

-- 2. หน้าต่างหลัก
local mainWindow = Instance.new("Frame")
mainWindow.Size = UDim2.new(0, 510, 0, 415)
mainWindow.Position = UDim2.new(0.5, -255, 0.5, -207)
mainWindow.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
mainWindow.BorderSizePixel = 0
mainWindow.Active = true
mainWindow.Parent = screenGui
addCorner(mainWindow, 10)

local winStroke = Instance.new("UIStroke")
winStroke.Color = Color3.fromRGB(60, 65, 80)
winStroke.Thickness = 1
winStroke.Parent = mainWindow

local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 38)
topBar.BackgroundColor3 = Color3.fromRGB(32, 35, 43)
topBar.BorderSizePixel = 0
topBar.Active = true
topBar.Parent = mainWindow
addCorner(topBar, 10)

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
minimizeBtn.Size = UDim2.new(0, 32, 0, 26)
minimizeBtn.Position = UDim2.new(1, -40, 0.5, -13)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(65, 75, 95)
minimizeBtn.Text = "-"
minimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeBtn.TextSize = 18
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.Parent = topBar
addCorner(minimizeBtn, 6)

local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 110, 1, -38)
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
addCorner(framTabBtn, 6)

local framPage = Instance.new("Frame")
framPage.Size = UDim2.new(1, -126, 1, -54)
framPage.Position = UDim2.new(0, 118, 0, 46)
framPage.BackgroundColor3 = Color3.fromRGB(32, 35, 43)
framPage.BorderSizePixel = 0
framPage.Parent = mainWindow
addCorner(framPage, 8)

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

local selectLabel = Instance.new("TextLabel")
selectLabel.LayoutOrder = 1
selectLabel.Size = UDim2.new(1, 0, 0, 16)
selectLabel.BackgroundTransparency = 1
selectLabel.Text = "เลือกผลไม้ที่ต้องการเก็บ (กดเลือกได้หลายชนิด หรือปล่อย All):"
selectLabel.TextColor3 = Color3.fromRGB(220, 226, 235)
selectLabel.TextSize = 11
selectLabel.Font = Enum.Font.GothamBold
selectLabel.TextXAlignment = Enum.TextXAlignment.Left
selectLabel.Parent = framPage

-- กล่องเลือกผลไม้
local collectAllFruits = true
local selectedPresets = {}
local fruitButtons = {}

local fruitScroll = Instance.new("ScrollingFrame")
fruitScroll.LayoutOrder = 2
fruitScroll.Size = UDim2.new(1, 0, 0, 114)
fruitScroll.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
fruitScroll.BorderSizePixel = 0
fruitScroll.ScrollBarThickness = 4
fruitScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
fruitScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
fruitScroll.Parent = framPage
addCorner(fruitScroll, 6)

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

local allBtn = makeBtn(fruitScroll, "ทั้งหมด (All)", Color3.fromRGB(46, 160, 95), 1, nil)

local customBox = Instance.new("TextBox")
customBox.LayoutOrder = 3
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
addCorner(customBox, 6)

local boxPad = Instance.new("UIPadding")
boxPad.PaddingLeft = UDim.new(0, 8)
boxPad.PaddingRight = UDim.new(0, 8)
boxPad.Parent = customBox

local function refreshFruitButtons()
	allBtn.BackgroundColor3 = collectAllFruits and Color3.fromRGB(46, 160, 95) or Color3.fromRGB(48, 53, 65)
	for fName, b in pairs(fruitButtons) do
		b.BackgroundColor3 = (not collectAllFruits and selectedPresets[fName])
			and Color3.fromRGB(58, 120, 220)
			or Color3.fromRGB(44, 49, 60)
	end
end

allBtn.MouseButton1Click:Connect(function()
	collectAllFruits = true
	for k in pairs(selectedPresets) do selectedPresets[k] = false end
	customBox.Text = ""
	refreshFruitButtons()
end)

for idx, fruitName in ipairs(CONFIG.FruitList) do
	local b = makeBtn(fruitScroll, fruitName, Color3.fromRGB(44, 49, 60), idx + 1, nil)
	b.TextSize = 10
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

-- ปุ่มควบคุมหลัก
local savedBaseCFrame = nil
local autoEggEnabled = false
local autoFarmEnabled = false
local ignoredObjects = {}

local setBaseBtn = makeBtn(framPage, "📍 ตั้งจุด Base (ยังไม่ตั้ง)", Color3.fromRGB(58, 120, 220), 4, 28)
local autoEggBtn = makeBtn(framPage, "🥚 Auto Egg (หยิบผลไม้ใส่ไข่): ปิด (OFF)", Color3.fromRGB(44, 49, 60), 5, 28)
local autoFarmBtn = makeBtn(framPage, "🪓 Auto เก็บผลไม้ & ตัดต้น (กลับ Base): ปิด (OFF)", Color3.fromRGB(44, 49, 60), 6, 32)

local statusLabel = Instance.new("TextLabel")
statusLabel.LayoutOrder = 7
statusLabel.Size = UDim2.new(1, 0, 0, 20)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "สถานะ: พร้อมใช้งาน"
statusLabel.TextColor3 = Color3.fromRGB(160, 170, 185)
statusLabel.TextSize = 11
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextXAlignment = Enum.