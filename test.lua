warn("กำลังโหลดหน้าต่าง UI...")

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local CONFIG = {
	Title = "My Script Hub",
	FirstTabName = "Fram",
	BannerImageId = "rbxassetid://1234567890",
	CircleSize = 52,
	CircleText = "UI",
	FruitList = {
		"Apple",
		"Banana",
		"Strawberry",
		"Grapes",
		"Blackberry",
		"Pear",
		"Mango",
		"Pepper",
		"Pineapple",
		"Watermelon",
		"Dragonfruit",
		"GoldenApple",
		"GoldenPepper",
		"Starfruit",
		"Durian"
	},
	ExtraKeywords = { "dargonfruit", "fruit", "berry", "ผล", "ผลไม้" },
	IgnoreKeywords = {
		"prop", "props", "decor", "decoration", "bush", "shrub", "grass",
		"fence", "wall", "floor", "ground", "terrain", "map", "island",
		"shop", "stand", "stall", "cart", "crate", "box", "barrel",
		"lamp", "light", "rock", "stone", "cloud", "sky", "spawn", "npc",
		"base", "egg", "upgrade", "sign", "ui", "hud"
	}
}

local guiName = "MyCustomHubUI"
local existing = CoreGui:FindFirstChild(guiName) or playerGui:FindFirstChild(guiName)
if existing then
	existing:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = guiName
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder = 999
screenGui.Parent = playerGui

pcall(function()
	screenGui.Parent = CoreGui
end)

-- ==========================================
-- 1. ปุ่มวงกลมตอนย่อ UI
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
circleBtn.ZIndex = 30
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
mainWindow.Size = UDim2.new(0, 520, 0, 445)
mainWindow.Position = UDim2.new(0.5, -260, 0.5, -222)
mainWindow.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
mainWindow.BorderSizePixel = 0
mainWindow.Active = true
mainWindow.ZIndex = 10
mainWindow.Parent = screenGui

local windowCorner = Instance.new("UICorner")
windowCorner.CornerRadius = UDim.new(0, 10)
windowCorner.Parent = mainWindow

local windowStroke = Instance.new("UIStroke")
windowStroke.Color = Color3.fromRGB(60, 65, 80)
windowStroke.Thickness = 1
windowStroke.Parent = mainWindow

-- TopBar
local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 38)
topBar.BackgroundColor3 = Color3.fromRGB(32, 35, 43)
topBar.BorderSizePixel = 0
topBar.Active = true
topBar.ZIndex = 11
topBar.Parent = mainWindow

local topBarCorner = Instance.new("UICorner")
topBarCorner.CornerRadius = UDim.new(0, 10)
topBarCorner.Parent = topBar

local topBarCover = Instance.new("Frame")
topBarCover.Size = UDim2.new(1, 0, 0, 10)
topBarCover.Position = UDim2.new(0, 0, 1, -10)
topBarCover.BackgroundColor3 = Color3.fromRGB(32, 35, 43)
topBarCover.BorderSizePixel = 0
topBarCover.ZIndex = 11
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
titleLabel.ZIndex = 12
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
minimizeBtn.ZIndex = 20
minimizeBtn.Parent = topBar

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 6)
minCorner.Parent = minimizeBtn

-- Sidebar
local sidebar = Instance.new("Frame")
sidebar.Name = "Sidebar"
sidebar.Size = UDim2.new(0, 115, 1, -38)
sidebar.Position = UDim2.new(0, 0, 0, 38)
sidebar.BackgroundColor3 = Color3.fromRGB(28, 31, 38)
sidebar.BorderSizePixel = 0
sidebar.ZIndex = 11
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
framTabBtn.ZIndex = 12
framTabBtn.Parent = sidebar

local framTabCorner = Instance.new("UICorner")
framTabCorner.CornerRadius = UDim.new(0, 6)
framTabCorner.Parent = framTabBtn

-- ContentArea & framPage
local contentArea = Instance.new("Frame")
contentArea.Name = "ContentArea"
contentArea.Size = UDim2.new(1, -115, 1, -38)
contentArea.Position = UDim2.new(0, 115, 0, 38)
contentArea.BackgroundTransparency = 1
contentArea.ZIndex = 11
contentArea.Parent = mainWindow

local framPage = Instance.new("Frame")
framPage.Name = "FramPage"
framPage.Size = UDim2.new(1, -16, 1, -16)
framPage.Position = UDim2.new(0, 8, 0, 8)
framPage.BackgroundColor3 = Color3.fromRGB(32, 35, 43)
framPage.BorderSizePixel = 0
framPage.ZIndex = 12
framPage.Parent = contentArea

local framPageCorner = Instance.new("UICorner")
framPageCorner.CornerRadius = UDim.new(0, 8)
framPageCorner.Parent = framPage

local framLayout = Instance.new("UIListLayout")
framLayout.Padding = UDim.new(0, 6)
framLayout.SortOrder = Enum.SortOrder.LayoutOrder
framLayout.Parent = framPage

local framPadding = Instance.new("UIPadding")
framPadding.PaddingTop = UDim.new(0, 8)
framPadding.PaddingLeft = UDim.new(0, 8)
framPadding.PaddingRight = UDim.new(0, 8)
framPadding.PaddingBottom = UDim.new(0, 8)
framPadding.Parent = framPage

-- 1. กรอบรูปภาพ
local framImage = Instance.new("ImageLabel")
framImage.Name = "FramBanner"
framImage.LayoutOrder = 1
framImage.Size = UDim2.new(1, 0, 0, 40)
framImage.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
framImage.BorderSizePixel = 0
framImage.Image = CONFIG.BannerImageId
framImage.ScaleType = Enum.ScaleType.Crop
framImage.ZIndex = 13
framImage.Parent = framPage

local imgCorner = Instance.new("UICorner")
imgCorner.CornerRadius = UDim.new(0, 6)
imgCorner.Parent = framImage

-- 2. หัวข้อหมวด
local framHeader = Instance.new("TextLabel")
framHeader.Name = "FramHeader"
framHeader.LayoutOrder = 2
framHeader.Size = UDim2.new(1, 0, 0, 18)
framHeader.BackgroundTransparency = 1
framHeader.Text = CONFIG.FirstTabName .. " — เลือกผลไม้ที่ต้องการเก็บ"
framHeader.TextColor3 = Color3.fromRGB(220, 226, 235)
framHeader.TextSize = 12
framHeader.Font = Enum.Font.GothamBold
framHeader.TextXAlignment = Enum.TextXAlignment.Left
framHeader.ZIndex = 13
framHeader.Parent = framPage

-- 3. กล่องเลื่อนเลือกผลไม้
local collectAllFruits = true
local selectedPresets = {}

local presetScroll = Instance.new("ScrollingFrame")
presetScroll.Name = "PresetScroll"
presetScroll.LayoutOrder = 3
presetScroll.Size = UDim2.new(1, 0, 0, 102)
presetScroll.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
presetScroll.BorderSizePixel = 0
presetScroll.ScrollBarThickness = 4
presetScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
presetScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
presetScroll.ZIndex = 13
presetScroll.Parent = framPage

local presetCorner = Instance.new("UICorner")
presetCorner.CornerRadius = UDim.new(0, 6)
presetCorner.Parent = presetScroll

local presetGrid = Instance.new("UIGridLayout")
presetGrid.CellSize = UDim2.new(0.315, 0, 0, 22)
presetGrid.CellPadding = UDim2.new(0.02, 0, 0, 4)
presetGrid.SortOrder = Enum.SortOrder.LayoutOrder
presetGrid.Parent = presetScroll

local presetPad = Instance.new("UIPadding")
presetPad.PaddingTop = UDim.new(0, 5)
presetPad.PaddingLeft = UDim.new(0, 5)
presetPad.PaddingRight = UDim.new(0, 8)
presetPad.PaddingBottom = UDim.new(0, 5)
presetPad.Parent = presetScroll

local presetButtons = {}

local allBtn = Instance.new("TextButton")
allBtn.Name = "AllFruitsBtn"
allBtn.LayoutOrder = 1
allBtn.BackgroundColor3 = Color3.fromRGB(46, 160, 95)
allBtn.Text = "ทั้งหมด (All)"
allBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
allBtn.TextSize = 11
allBtn.Font = Enum.Font.GothamBold
allBtn.ZIndex = 14
allBtn.Parent = presetScroll

local allBtnCorner = Instance.new("UICorner")
allBtnCorner.CornerRadius = UDim.new(0, 4)
allBtnCorner.Parent = allBtn

-- 4. ช่องพิมพ์ชื่อผลไม้เพิ่ม
local customFruitBox = Instance.new("TextBox")
customFruitBox.Name = "CustomFruitBox"
customFruitBox.LayoutOrder = 4
customFruitBox.Size = UDim2.new(1, 0, 0, 26)
customFruitBox.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
customFruitBox.BorderSizePixel = 0
customFruitBox.PlaceholderText = "พิมพ์ชื่อผลไม้เพิ่ม (คั่นด้วย ,) เช่น Dragonfruit, Durian"
customFruitBox.PlaceholderColor3 = Color3.fromRGB(125, 135, 150)
customFruitBox.Text = ""
customFruitBox.TextColor3 = Color3.fromRGB(240, 244, 248)
customFruitBox.TextSize = 11
customFruitBox.Font = Enum.Font.Gotham
customFruitBox.ClearTextOnFocus = false
customFruitBox.TextXAlignment = Enum.TextXAlignment.Left
customFruitBox.ZIndex = 13
customFruitBox.Parent = framPage

local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0, 6)
boxCorner.Parent = customFruitBox

local boxPad = Instance.new("UIPadding")
boxPad.PaddingLeft = UDim.new(0, 8)
boxPad.PaddingRight = UDim.new(0, 8)
boxPad.Parent = customFruitBox

local function refreshPresetVisuals()
	allBtn.BackgroundColor3 = collectAllFruits and Color3.fromRGB(46, 160, 95) or Color3.fromRGB(48, 53, 65)
	for name, btn in pairs(presetButtons) do
		if not collectAllFruits and selectedPresets[name] then
			btn.BackgroundColor3 = Color3.fromRGB(58, 120, 220)
		else
			btn.BackgroundColor3 = Color3.fromRGB(44, 49, 60)
		end
	end
end

allBtn.MouseButton1Click:Connect(function()
	collectAllFruits = true
	for k in pairs(selectedPresets) do selectedPresets[k] = false end
	customFruitBox.Text = ""
	refreshPresetVisuals()
end)

for idx, fruitName in ipairs(CONFIG.FruitList) do
	local btn = Instance.new("TextButton")
	btn.Name = fruitName .. "Btn"
	btn.LayoutOrder = idx + 1
	btn.BackgroundColor3 = Color3.fromRGB(44, 49, 60)
	btn.Text = fruitName
	btn.TextColor3 = Color3.fromRGB(240, 244, 248)
	btn.TextSize = 10
	btn.Font = Enum.Font.GothamBold
	btn.ZIndex = 14
	btn.Parent = presetScroll

	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, 4)
	c.Parent = btn

	presetButtons[fruitName] = btn

	btn.MouseButton1Click:Connect(function()
		collectAllFruits = false
		selectedPresets[fruitName] = not selectedPresets[fruitName]

		local anySelected = false
		for _, v in pairs(selectedPresets) do
			if v then anySelected = true break end
		end
		if not anySelected and string.gsub(customFruitBox.Text, "%s+", "") == "" then
			collectAllFruits = true
		end
		refreshPresetVisuals()
	end)
end

customFruitBox:GetPropertyChangedSignal("Text"):Connect(function()
	local trimmed = string.gsub(customFruitBox.Text, "%s+", "")
	if trimmed ~= "" then
		collectAllFruits = false
	else
		local anySelected = false
		for _, v in pairs(selectedPresets) do
			if v then anySelected = true break end
		end
		if not anySelected then
			collectAllFruits = true
		end
	end
	refreshPresetVisuals()
end)

-- ==========================================
-- 5. ระบบแยก: Auto Egg / ตั้งจุด Base / ลูปตัดและเก็บผลไม้
-- ==========================================
local savedBaseCFrame = nil
local autoFruitEnabled = false
local autoEggEnabled = false -- แยก Auto Egg ออกมาเป็นสวิตช์อิสระ
local ignoredObjects = {}

-- ปุ่มตั้งจุด Base (หน้าแท่น Egg)
local setBaseBtn = Instance.new("TextButton")
setBaseBtn.Name = "SetBaseBtn"
setBaseBtn.LayoutOrder = 5
setBaseBtn.Size = UDim2.new(1, 0, 0, 28)
setBaseBtn.BackgroundColor3 = Color3.fromRGB(58, 120, 220)
setBaseBtn.Text = "📍 ตั้งจุด Base (ยังไม่ตั้ง)"
setBaseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
setBaseBtn.TextSize = 11
setBaseBtn.Font = Enum.Font.GothamBold
setBaseBtn.ZIndex = 13
setBaseBtn.Parent = framPage

local setBaseCorner = Instance.new("UICorner")
setBaseCorner.CornerRadius = UDim.new(0, 6)
setBaseCorner.Parent = setBaseBtn

-- ปุ่มแยก: Auto Egg อัตโนมัติ (ทำงานอิสระได้)
local autoEggBtn = Instance.new("TextButton")
autoEggBtn.Name = "AutoEggBtn"
autoEggBtn.LayoutOrder = 6
autoEggBtn.Size = UDim2.new(1, 0, 0, 28)
autoEggBtn.BackgroundColor3 = Color3.fromRGB(44, 49, 60)
autoEggBtn.Text = "🥚 Auto Egg อัตโนมัติ: ปิด (OFF)"
autoEggBtn.TextColor3 = Color3.fromRGB(240, 244, 248)
autoEggBtn.TextSize = 11
autoEggBtn.Font = Enum.Font.GothamBold
autoEggBtn.ZIndex = 13
autoEggBtn.Parent = framPage

local autoEggCorner = Instance.new("UICorner")
autoEggCorner.CornerRadius = UDim.new(0, 6)
autoEggBtn.Parent = autoEggBtn

-- ปุ่มลูปฟาร์ม: เก็บผลร่วงก่อน -> ถ้าไม่มีค่อยวาปไปถือ Axe + Auto Swing ตัดต้น -> กลับ Base
local autoFruitBtn = Instance.new("TextButton")
autoFruitBtn.Name = "AutoFruitBtn"
autoFruitBtn.LayoutOrder = 7
autoFruitBtn.Size = UDim2.new(1, 0, 0, 30)
autoFruitBtn.BackgroundColor3 = Color3.fromRGB(44, 49, 60)
autoFruitBtn.Text = "🪓 Auto Farm ผลไม้ & กลับ Base: ปิด (OFF)"
autoFruitBtn.TextColor3 = Color3.fromRGB(240, 244, 248)
autoFruitBtn.TextSize = 11
autoFruitBtn.Font = Enum.Font.GothamBold
autoFruitBtn.ZIndex = 13
autoFruitBtn.Parent = framPage

local autoFruitCorner = Instance.new("UICorner")
autoFruitCorner.CornerRadius = UDim.new(0, 6)
autoFruitCorner.Parent = autoFruitBtn

local statusLabel = Instance.new("TextLabel")
statusLabel.Name = "StatusLabel"
statusLabel.LayoutOrder = 8
statusLabel.Size = UDim2.new(1, 0, 0, 20)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "สถานะ: พร้อมใช้งาน"
statusLabel.TextColor3 = Color3.fromRGB(160, 170, 185)
statusLabel.TextSize = 11
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.ZIndex = 13
statusLabel.Parent = framPage

local function getActiveTargetKeywords()
	if collectAllFruits then
		local combined = {}
		for _, f in ipairs(CONFIG.FruitList) do table.insert(combined, f) end
		for _, e in ipairs(CONFIG.ExtraKeywords) do table.insert(combined, e) end
		return combined
	end
	local list = {}
	for name, isOn in pairs(selectedPresets) do
		if isOn then
			table.insert(list, name)
			if string.lower(name) == "dragonfruit" then
				table.insert(list, "dargonfruit")
			end
		end
	end
	for token in string.gmatch(customFruitBox.Text or "", "[^,]+") do
		local clean = string.match(token, "^%s*(.-)%s*$")
		if clean and clean ~= "" then table.insert(list, clean) end
	end
	return (#list > 0) and list or CONFIG.FruitList
end

local function hasAnyKeyword(text, list)
	local lower = string.lower(text or "")
	for _, kw in ipairs(list) do
		if string.find(lower, string.lower(kw), 1, true) then
			return true
		end
	end
	return false
end

local function isIgnoredScene(obj)
	local cur = obj
	for _ = 1, 6 do
		if not cur or cur == workspace then break end
		if hasAnyKeyword(cur.Name, CONFIG.IgnoreKeywords) then
			return true
		end
		cur = cur.Parent
	end
	return false
end

local function isTempIgnored(obj)
	local exp = ignoredObjects[obj]
	if exp then
		if os.clock() < exp then return true end
		ignoredObjects[obj] = nil
	end
	return false
end

-- หยิบขวาน (Axe) ขึ้นมาถือโดยเฉพาะก่อน
local function equipAxe(char)
	local equipped = char:FindFirstChildOfClass("Tool")
	if equipped and string.find(string.lower(equipped.Name), "axe", 1, true) then
		return equipped
	end

	local backpack = player:FindFirstChild("Backpack")
	if backpack then
		-- หา Tool ที่มีคำว่า axe ก่อน
		for _, item in ipairs(backpack:GetChildren()) do
			if item:IsA("Tool") and string.find(string.lower(item.Name), "axe", 1, true) then
				item.Parent = char
				task.wait(0.1)
				return item
			end
		end
		-- ถ้าไม่มีคำว่า axe ให้หยิบ Tool แรกในกระเป๋าแทน
		for _, item in ipairs(backpack:GetChildren()) do
			if item:IsA("Tool") then
				item.Parent = char
				task.wait(0.1)
				return item
			end
		end
	end
	return equipped
end

-- Auto Swing ขณะถือขวาน
local function swingAxeOnce(char)
	local tool = equipAxe(char)
	if tool then
		pcall(function() tool:Activate() end)
	end
	pcall(function()
		local cam = workspace.CurrentCamera
		local cx = cam and (cam.ViewportSize.X * 0.5) or 500
		local cy = cam and (cam.ViewportSize.Y * 0.5) or 300
		VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 0)
		task.wait(0.05)
		VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 0)
	end)
end

-- ค้นหาผลไม้ที่ "ร่วงอยู่บนพื้น" ก่อน (รวมผลไม้ที่มีคนตัดไว้แล้วด้วย)
local function findDroppedFruit(hrpPos)
	local bestPart = nil
	local bestDist = math.huge
	local targetKeywords = getActiveTargetKeywords()

	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") and obj.Parent and not obj:IsDescendantOf(player.Character) then
			if isTempIgnored(obj) then continue end
			if savedBaseCFrame and (obj.Position - savedBaseCFrame.Position).Magnitude < 12 then continue end
			if isIgnoredScene(obj) then continue end

			local parentName = obj.Parent.Name
			local match = hasAnyKeyword(obj.Name, targetKeywords) or hasAnyKeyword(parentName, targetKeywords)
			if match then
				local isTrunkOrBranch = string.find(string.lower(obj.Name), "trunk", 1, true)
					or string.find(string.lower(obj.Name), "branch", 1, true)
					or string.find(string.lower(obj.Name), "log", 1, true)
					or string.find(string.lower(obj.Name), "tree", 1, true)
					or (obj.Size.Y > 8 and obj.Size.X > 6)

				if not isTrunkOrBranch then
					local hasCollectCue = obj:FindFirstChildOfClass("ProximityPrompt")
						or obj:FindFirstChildOfClass("TouchTransmitter")
						or (obj.Parent:FindFirstChildOfClass("ProximityPrompt") ~= nil)
						or (obj.Parent:FindFirstChildOfClass("BillboardGui") ~= nil)
						or (obj:FindFirstChildOfClass("BillboardGui") ~= nil)
						or (obj.Parent:IsA("Tool") and not obj.Parent:IsDescendantOf(player))

					if hasCollectCue then
						local dist = (obj.Position - hrpPos).Magnitude
						if dist < bestDist then
							bestDist = dist
							bestPart = obj
						end
					end
				end
			end
		end
	end

	return bestPart
end

-- ค้นหาต้นผลไม้ (เมื่อไม่มีผลไม้ร่วงบนพื้น)
local function findFruitTree(hrpPos)
	local bestPart = nil
	local bestDist = math.huge
	local targetKeywords = getActiveTargetKeywords()

	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") and obj.Parent and not obj:IsDescendantOf(player.Character) then
			if isTempIgnored(obj) then continue end
			if savedBaseCFrame and (obj.Position - savedBaseCFrame.Position).Magnitude < 10 then continue end
			if isIgnoredScene(obj) then continue end

			local match = hasAnyKeyword(obj.Name, targetKeywords)
				or hasAnyKeyword(obj.Parent.Name, targetKeywords)
				or (obj.Parent.Parent and hasAnyKeyword(obj.Parent.Parent.Name, targetKeywords))

			if match then
				local dist = (obj.Position - hrpPos).Magnitude
				if dist < bestDist then
					bestDist = dist
					bestPart = obj
				end
			end
		end
	end

	return bestPart
end

local function countTools()
	local total = 0
	local bp = player:FindFirstChild("Backpack")
	if bp then
		for _, it in ipairs(bp:GetChildren()) do
			if it:IsA("Tool") then total += 1 end
		end
	end
	if player.Character then
		for _, it in ipairs(player.Character:GetChildren()) do
			if it:IsA("Tool") then total += 1 end
		end
	end
	return total
end

-- ฟังก์ชันของระบบ Auto Egg แยกต่างหาก
local function runAutoEggStep(char, hrp)
	local bp = player:FindFirstChild("Backpack")
	if bp then
		for _, tool in ipairs(bp:GetChildren()) do
			if tool:IsA("Tool") and not string.find(string.lower(tool.Name), "axe", 1, true) then
				tool.Parent = char
				task.wait(0.08)
				pcall(function() tool:Activate() end)
			end
		end
	end

	for _, desc in ipairs(workspace:GetDescendants()) do
		if desc:IsA("ProximityPrompt") and desc.Enabled then
			local pPart = desc.Parent:IsA("BasePart") and desc.Parent or desc.Parent:FindFirstChildWhichIsA("BasePart", true)
			if pPart and (pPart.Position - hrp.Position).Magnitude <= 16 then
				local act = string.lower(desc.ActionText or "")
				local objT = string.lower(desc.ObjectText or "")
				if not string.find(act, "take", 1, true) and not string.find(objT, "take", 1, true) then
					pcall(function() fireproximityprompt(desc) end)
				end
			end
		end
	end
end

-- ลูปแยกสำหรับ Auto Egg (ทำงานเมื่อเปิด Auto Egg)
task.spawn(function()
	while task.wait(0.4) do
		if autoEggEnabled then
			local char = player.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if hrp then
				runAutoEggStep(char, hrp)
			end
		end
	end
end)

-- ลูปหลักของ Auto Farm ผลไม้:
-- 1) เก็บผลร่วงก่อน (ถ้ามีคนตัดไว้แล้วก็เก็บเลย ไม่ต้องตัด)
-- 2) ถ้าไม่มีผลร่วง -> วาปไปต้นไม้ -> ถือ Axe + Auto Swing จนผลร่วง -> เก็บผลร่วง
-- 3) วาปกลับ Base แล้ววนลูปใหม่ (ลดการวาปถี่เพื่อไม่ให้แลค)
task.spawn(function()
	while task.wait(0.45) do
		if autoFruitEnabled then
			local char = player.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if hrp then
				if not savedBaseCFrame then
					savedBaseCFrame = hrp.CFrame
					setBaseBtn.Text = "📍 ตั้งจุด Base (บันทึกอัตโนมัติแล้ว)"
					setBaseBtn.BackgroundColor3 = Color3.fromRGB(46, 160, 95)
				end

				-- ลำดับ 1: เช็กผลไม้ที่ร่วงอยู่บนพื้นก่อน (รวมที่คนอื่นตัดไว้แล้ว)
				local dropped = findDroppedFruit(hrp.Position)
				if dropped and dropped.Parent then
					local beforeCount = countTools()
					local dName = ((dropped.Parent:IsA("Model") or dropped.Parent:IsA("Tool")) and dropped.Parent.Name) or dropped.Name
					statusLabel.Text = "สถานะ: เก็บผลร่วง " .. dName

					-- วาปไปจุดผลร่วงครั้งเดียวแล้วลองเก็บ
					hrp.CFrame = dropped.CFrame + Vector3.new(0, 2, 0)
					local prompt = dropped:FindFirstChildOfClass("ProximityPrompt") or dropped.Parent:FindFirstChildOfClass("ProximityPrompt")
					if prompt and prompt.Enabled then
						pcall(function() fireproximityprompt(prompt) end)
					end
					pcall(function()
						firetouchinterest(hrp, dropped, 0)
						task.wait(0.05)
						firetouchinterest(hrp, dropped, 1)
					end)
					task.wait(0.25)

					if dropped and dropped.Parent and dropped:IsDescendantOf(workspace) and countTools() <= beforeCount then
						ignoredObjects[dropped] = os.clock() + 12
					end

					-- เก็บเสร็จแล้วกลับ Base
					if autoFruitEnabled and savedBaseCFrame then
						statusLabel.Text = "สถานะ: กลับ Base"
						hrp.CFrame = savedBaseCFrame
						task.wait(0.35)
					end
				else
					-- ลำดับ 2: ไม่มีผลร่วง -> วาปไปหาต้นผลไม้ -> ถือ Axe + Auto Swing
					local treePart = findFruitTree(hrp.Position)
					if treePart and treePart.Parent then
						local tName = ((treePart.Parent:IsA("Model") or treePart.Parent:IsA("Tool")) and treePart.Parent.Name) or treePart.Name
						statusLabel.Text = "สถานะ: ถือ Axe & Auto Swing ตัด " .. tName

						equipAxe(char)
						-- วาปไปยืนข้างต้นครั้งเดียว แล้ว Swing ต่อเนื่องไม่ต้องวาปย้ำถี่ๆ
						hrp.CFrame = treePart.CFrame * CFrame.new(0, 0, 4.5) + Vector3.new(0, 1.5, 0)

						for _ = 1, 8 do
							if not autoFruitEnabled or not treePart or not treePart.Parent then break end
							swingAxeOnce(char)
							task.wait(0.22)
							if findDroppedFruit(hrp.Position) then
								break
							end
						end

						-- ถ้ามีผลร่วงลงมาแล้ว ให้เก็บทันทีแล้วกลับ Base
						local fallen = findDroppedFruit(hrp.Position)
						if fallen and fallen.Parent and autoFruitEnabled then
							statusLabel.Text = "สถานะ: เก็บผลที่ตัดร่วง..."
							hrp.CFrame = fallen.CFrame + Vector3.new(0, 2, 0)
							local prompt = fallen:FindFirstChildOfClass("ProximityPrompt") or fallen.Parent:FindFirstChildOfClass("ProximityPrompt")
							if prompt and prompt.Enabled then
								pcall(function() fireproximityprompt(prompt) end)
							end
							pcall(function()
								firetouchinterest(hrp, fallen, 0)
								task.wait(0.05)
								firetouchinterest(hrp, fallen, 1)
							end)
							task.wait(0.25)

							if autoFruitEnabled and savedBaseCFrame then
								statusLabel.Text = "สถานะ: กลับ Base"
								hrp.CFrame = savedBaseCFrame
								task.wait(0.35)
							end
						end
					else
						if (hrp.Position - savedBaseCFrame.Position).Magnitude > 6 then
							hrp.CFrame = savedBaseCFrame
						end
						statusLabel.Text = "สถานะ: รอผลร่วงหรือต้นผลไม้..."
					end
				end
			end
		end
	end
end)

setBaseBtn.MouseButton1Click:Connect(function()
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if hrp then
		savedBaseCFrame = hrp.CFrame
		setBaseBtn.Text = "📍 ตั้งจุด Base (บันทึกแล้ว!)"
		setBaseBtn.BackgroundColor3 = Color3.fromRGB(46, 160, 95)
		statusLabel.Text = "สถานะ: บันทึกจุด Base เรียบร้อย"
	end
end)

autoEggBtn.MouseButton1Click:Connect(function()
	autoEggEnabled = not autoEggEnabled
	if autoEggEnabled then
		autoEggBtn.BackgroundColor3 = Color3.fromRGB(46, 160, 95)
		autoEggBtn.Text = "🥚 Auto Egg อัตโนมัติ: เปิด (ON)"
	else
		autoEggBtn.BackgroundColor3 = Color3.fromRGB(44, 49, 60)
		autoEggBtn.Text = "🥚 Auto Egg อัตโนมัติ: ปิด (OFF)"
	end
end)

autoFruitBtn.MouseButton1Click:Connect(function()
	autoFruitEnabled = not autoFruitEnabled
	if autoFruitEnabled then
		autoFruitBtn.BackgroundColor3 = Color3.fromRGB(46, 160, 95)
		autoFruitBtn.Text = "🪓 Auto Farm ผลไม้ & กลับ Base: เปิด (ON)"
		statusLabel.Text = "สถานะ: เริ่มลูปเก็บผลร่วง / ตัดต้น..."
	else
		autoFruitBtn.BackgroundColor3 = Color3.fromRGB(44, 49, 60)
		autoFruitBtn.Text = "🪓 Auto Farm ผลไม้ & กลับ Base: ปิด (OFF)"
		statusLabel.Text = "สถานะ: ปิดการทำงานแล้ว"
	end
end)

-- ==========================================
-- 6. ระบบลากย้าย & ย่อเป็นวงกลม
-- ==========================================
local draggingWin = false
local dragWinStart, startWinPos

topBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingWin = true
		dragWinStart = input.Position
		startWinPos = mainWindow.Position
	end
end)

local draggingCircle = false
local circleMoved = false
local dragCircleStart, startCirclePos

circleBtn.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingCircle = true
		circleMoved = false
		dragCircleStart = input.Position
		startCirclePos = circleBtn.Position
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		if draggingWin then
			local delta = input.Position - dragWinStart
			mainWindow.Position = UDim2.new(
				startWinPos.X.Scale,
				startWinPos.X.Offset + delta.X,
				startWinPos.Y.Scale,
				startWinPos.Y.Offset + delta.Y
			)
		elseif draggingCircle then
			local delta = input.Position - dragCircleStart
			if delta.Magnitude > 6 then
				circleMoved = true
			end
			circleBtn.Position = UDim2.new(
				startCirclePos.X.Scale,
				startCirclePos.X.Offset + delta.X,
				startCirclePos.Y.Scale,
				startCirclePos.Y.Offset + delta.Y
			)
		end
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingWin = false
		draggingCircle = false
	end
end)

local function minimizeToCircle()
	draggingWin = false
	mainWindow.Visible = false
	circleBtn.Visible = true
end

local function restoreFromCircle()
	if not circleMoved then
		draggingCircle = false
		circleBtn.Visible = false
		mainWindow.Visible = true
	end
end

minimizeBtn.MouseButton1Click:Connect(minimizeToCircle)
minimizeBtn.Activated:Connect(minimizeToCircle)

circleBtn.MouseButton1Click:Connect(restoreFromCircle)
circleBtn.Activated:Connect(restoreFromCircle)

framTabBtn.MouseButton1Click:Connect(function()
	framPage.Visible = true
end)

warn("โหลด UI แยก Auto Egg + ถือ Axe & Auto Swing + เก็บผลร่วงก่อนสำเร็จแล้ว!")