warn("กำลังโหลดสคริปต์ใหม่...")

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
	IgnoreKeywords = {
		"prop", "props", "decor", "decoration", "bush", "shrub", "grass",
		"fence", "wall", "floor", "ground", "terrain", "map", "island",
		"shop", "stand", "stall", "cart", "crate", "box", "barrel",
		"lamp", "light", "rock", "stone", "cloud", "sky", "spawn", "npc",
		"base", "egg", "upgrade", "sign", "ui", "hud"
	}
}

local guiName = "MyFramHubUI_V2"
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

local autoEggBtn = Instance.new("TextButton")
autoEggBtn.LayoutOrder = 6
autoEggBtn.Size = UDim2.new(1, 0, 0, 28)
autoEggBtn.BackgroundColor3 = Color3.fromRGB(44, 49, 60)
autoEggBtn.Text = "🥚 Auto Egg อัตโนมัติ: ปิด (OFF)"
autoEggBtn.TextColor3 = Color3.fromRGB(240, 244, 248)
autoEggBtn.TextSize = 11
autoEggBtn.Font = Enum.Font.GothamBold
autoEggBtn.Parent = framPage

local autoEggCorner = Instance.new("UICorner")
autoEggCorner.CornerRadius = UDim.new(0, 6)
autoEggCorner.Parent = autoEggBtn

local autoFarmBtn = Instance.new("TextButton")
autoFarmBtn.LayoutOrder = 7
autoFarmBtn.Size = UDim2.new(1, 0, 0, 32)
autoFarmBtn.BackgroundColor3 = Color3.fromRGB(44, 49, 60)
autoFarmBtn.Text = "🪓 Auto เก็บผลไม้ & ตัดต้น (กลับ Base): ปิด (OFF)"
autoFarmBtn.TextColor3 = Color3.fromRGB(240, 244, 248)
autoFarmBtn.TextSize = 11
autoFarmBtn.Font = Enum.Font.GothamBold
autoFarmBtn.Parent = framPage

local autoFarmCorner = Instance.new("UICorner")
autoFarmCorner.CornerRadius = UDim.new(0, 6)
autoFarmCorner.Parent = autoFarmBtn

local statusLabel = Instance.new("TextLabel")
statusLabel.LayoutOrder = 8
statusLabel.Size = UDim2.new(1, 0, 0, 20)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "สถานะ: พร้อมใช้งาน"
statusLabel.TextColor3 = Color3.fromRGB(160, 170, 185)
statusLabel.TextSize = 11
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Parent = framPage

-- ==========================================
-- 4. ฟังก์ชันช่วยค้นหา / ถือ Axe + Auto Swing / Auto Egg
-- ==========================================
local function getKeywords()
	if collectAllFruits then
		local t = {}
		for _, v in ipairs(CONFIG.FruitList) do table.insert(t, v) end
		for _, v in ipairs(CONFIG.ExtraKeywords) do table.insert(t, v) end
		return t
	end
	local t = {}
	for k, active in pairs(selectedPresets) do
		if active then
			table.insert(t, k)
			if string.lower(k) == "dragonfruit" then
				table.insert(t, "dargonfruit")
			end
		end
	end
	for part in string.gmatch(customBox.Text or "", "[^,]+") do
		local clean = string.match(part, "^%s*(.-)%s*$")
		if clean and clean ~= "" then table.insert(t, clean) end
	end
	return (#t > 0) and t or CONFIG.FruitList
end

local function matchKeyword(str, list)
	local s = string.lower(str or "")
	for _, kw in ipairs(list) do
		if string.find(s, string.lower(kw), 1, true) then
			return true
		end
	end
	return false
end

local function isIgnored(obj)
	local cur = obj
	for _ = 1, 6 do
		if not cur or cur == workspace then break end
		if matchKeyword(cur.Name, CONFIG.IgnoreKeywords) then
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

-- หยิบขวาน Axe ขึ้นมาถือ
local function holdAxe(char)
	if not char then return nil end
	local current = char:FindFirstChildOfClass("Tool")
	if current and string.find(string.lower(current.Name), "axe", 1, true) then
		return current
	end
	local bp = player:FindFirstChild("Backpack")
	if bp then
		for _, item in ipairs(bp:GetChildren()) do
			if item:IsA("Tool") and string.find(string.lower(item.Name), "axe", 1, true) then
				item.Parent = char
				task.wait(0.08)
				return item
			end
		end
		for _, item in ipairs(bp:GetChildren()) do
			if item:IsA("Tool") then
				item.Parent = char
				task.wait(0.08)
				return item
			end
		end
	end
	return current
end

-- Auto Swing ตอนถือขวาน
local function doAutoSwing(char)
	local tool = holdAxe(char)
	if tool then
		pcall(function() tool:Activate() end)
	end
	pcall(function()
		local cam = workspace.CurrentCamera
		local x = cam and (cam.ViewportSize.X * 0.5) or 500
		local y = cam and (cam.ViewportSize.Y * 0.5) or 300
		VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 0)
		task.wait(0.04)
		VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 0)
	end)
end

-- หาผลไม้ที่ร่วงบนพื้นก่อน (รวมที่มีคนตัดไว้แล้วด้วย)
local function findDroppedFruit(hrpPos)
	local best, bestDist = nil, math.huge
	local kws = getKeywords()
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") and obj.Parent and not obj:IsDescendantOf(player.Character) then
			if isTempIgnored(obj) or isIgnored(obj) then continue end
			if savedBaseCFrame and (obj.Position - savedBaseCFrame.Position).Magnitude < 12 then continue end

			if matchKeyword(obj.Name, kws) or matchKeyword(obj.Parent.Name, kws) then
				local isTrunk = string.find(string.lower(obj.Name), "trunk", 1, true)
					or string.find(string.lower(obj.Name), "tree", 1, true)
					or string.find(string.lower(obj.Name), "log", 1, true)
					or (obj.Size.Y > 8 and obj.Size.X > 6)

				if not isTrunk then
					local d = (obj.Position - hrpPos).Magnitude
					if d < bestDist then
						bestDist = d
						best = obj
					end
				end
			end
		end
	end
	return best
end

-- หาต้นผลไม้เมื่อไม่มีผลร่วง
local function findFruitTree(hrpPos)
	local best, bestDist = nil, math.huge
	local kws = getKeywords()
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") and obj.Parent and not obj:IsDescendantOf(player.Character) then
			if isTempIgnored(obj) or isIgnored(obj) then continue end
			if savedBaseCFrame and (obj.Position - savedBaseCFrame.Position).Magnitude < 10 then continue end

			if matchKeyword(obj.Name, kws)
				or matchKeyword(obj.Parent.Name, kws)
				or (obj.Parent.Parent and matchKeyword(obj.Parent.Parent.Name, kws)) then
				local d = (obj.Position - hrpPos).Magnitude
				if d < bestDist then
					bestDist = d
					best = obj
				end
			end
		end
	end
	return best
end

local function countAllTools()
	local n = 0
	local bp = player:FindFirstChild("Backpack")
	if bp then
		for _, it in ipairs(bp:GetChildren()) do
			if it:IsA("Tool") then n += 1 end
		end
	end
	if player.Character then
		for _, it in ipairs(player.Character:GetChildren()) do
			if it:IsA("Tool") then n += 1 end
		end
	end
	return n
end

-- ลูปแยกของ Auto Egg
task.spawn(function()
	while task.wait(0.45) do
		if autoEggEnabled then
			local char = player.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if hrp then
				local bp = player:FindFirstChild("Backpack")
				if bp then
					for _, tool in ipairs(bp:GetChildren()) do
						if tool:IsA("Tool") and not string.find(string.lower(tool.Name), "axe", 1, true) then
							tool.Parent = char
							task.wait(0.06)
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
		end
	end
end)

-- ลูปหลัก: เก็บผลร่วงก่อน -> ถ้าไม่มีค่อยถือ Axe & Auto Swing ตัดต้น -> เก็บผลที่ร่วง -> กลับ Base (ลดการวาปถี่เพื่อไม่ให้แลค)
task.spawn(function()
	while task.wait(0.5) do
		if autoFarmEnabled then
			local char = player.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if hrp then
				if not savedBaseCFrame then
					savedBaseCFrame = hrp.CFrame
					setBaseBtn.Text = "📍 ตั้งจุด Base (บันทึกอัตโนมัติแล้ว)"
					setBaseBtn.BackgroundColor3 = Color3.fromRGB(46, 160, 95)
				end

				local dropped = findDroppedFruit(hrp.Position)
				if dropped and dropped.Parent then
					local beforeCount = countAllTools()
					local dName = ((dropped.Parent:IsA("Model") or dropped.Parent:IsA("Tool")) and dropped.Parent.Name) or dropped.Name
					statusLabel.Text = "สถานะ: เก็บผลร่วง " .. dName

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
					task.wait(0.35)

					if dropped and dropped.Parent and dropped:IsDescendantOf(workspace) and countAllTools() <= beforeCount then
						ignoredObjects[dropped] = os.clock() + 12
					end

					if autoFarmEnabled and savedBaseCFrame then
						statusLabel.Text = "สถานะ: กลับ Base"
						hrp.CFrame = savedBaseCFrame
						task.wait(0.5)
					end
				else
					local tree = findFruitTree(hrp.Position)
					if tree and tree.Parent then
						local tName = ((tree.Parent:IsA("Model") or tree.Parent:IsA("Tool")) and tree.Parent.Name) or tree.Name
						statusLabel.Text = "สถานะ: ถือ Axe & Auto Swing " .. tName

						holdAxe(char)
						hrp.CFrame = tree.CFrame * CFrame.new(0, 0, 4.5) + Vector3.new(0, 1.5, 0)

						for _ = 1, 8 do
							if not autoFarmEnabled or not tree or not tree.Parent then break end
							doAutoSwing(char)
							task.wait(0.25)
							if findDroppedFruit(hrp.Position) then
								break
							end
						end

						local afterFall = findDroppedFruit(hrp.Position)
						if afterFall and afterFall.Parent and autoFarmEnabled then
							statusLabel.Text = "สถานะ: เก็บผลที่ร่วง..."
							hrp.CFrame = afterFall.CFrame + Vector3.new(0, 2, 0)
							local prompt = afterFall:FindFirstChildOfClass("ProximityPrompt") or afterFall.Parent:FindFirstChildOfClass("ProximityPrompt")
							if prompt and prompt.Enabled then
								pcall(function() fireproximityprompt(prompt) end)
							end
							pcall(function()
								firetouchinterest(hrp, afterFall, 0)
								task.wait(0.05)
								firetouchinterest(hrp, afterFall, 1)
							end)
							task.wait(0.3)

							if autoFarmEnabled and savedBaseCFrame then
								statusLabel.Text = "สถานะ: กลับ Base"
								hrp.CFrame = savedBaseCFrame
								task.wait(0.5)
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

-- ==========================================
-- 5. ผูกปุ่มทั้งหมด
-- ==========================================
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
		statusLabel.Text = "สถานะ: เปิด Auto Egg แล้ว"
	else
		autoEggBtn.BackgroundColor3 = Color3.fromRGB(44, 49, 60)
		autoEggBtn.Text = "🥚 Auto Egg อัตโนมัติ: ปิด (OFF)"
		statusLabel.Text = "สถานะ: ปิด Auto Egg แล้ว"
	end
end)

autoFarmBtn.MouseButton1Click:Connect(function()
	autoFarmEnabled = not autoFarmEnabled
	if autoFarmEnabled then
		autoFarmBtn.BackgroundColor3 = Color3.fromRGB(46, 160, 95)
		autoFarmBtn.Text = "🪓 Auto เก็บผลไม้ & ตัดต้น (กลับ Base): เปิด (ON)"
		statusLabel.Text = "สถานะ: เริ่ม Auto เก็บผลไม้ & ตัดต้น"
	else
		autoFarmBtn.BackgroundColor3 = Color3.fromRGB(44, 49, 60)
		autoFarmBtn.Text = "🪓 Auto เก็บผลไม้ & ตัดต้น (กลับ Base): ปิด (OFF)"
		statusLabel.Text = "สถานะ: ปิด Auto เก็บผลไม้แล้ว"
	end
end)

-- ลากย้ายหน้าต่างและวงกลม
local draggingWin, dragWinStart, startWinPos = false, nil, nil
local draggingCircle, circleMoved, dragCircleStart, startCirclePos = false, false, nil, nil

topBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingWin = true
		dragWinStart = input.Position
		startWinPos = mainWindow.Position
	end
end)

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
			local d = input.Position - dragWinStart
			mainWindow.Position = UDim2.new(startWinPos.X.Scale, startWinPos.X.Offset + d.X, startWinPos.Y.Scale, startWinPos.Y.Offset + d.Y)
		elseif draggingCircle then
			local d = input.Position - dragCircleStart
			if d.Magnitude > 6 then circleMoved = true end
			circleBtn.Position = UDim2.new(startCirclePos.X.Scale, startCirclePos.X.Offset + d.X, startCirclePos.Y.Scale, startCirclePos.Y.Offset + d.Y)
		end
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingWin = false
		draggingCircle = false
	end
end)

minimizeBtn.MouseButton1Click:Connect(function()
	draggingWin = false
	mainWindow.Visible = false
	circleBtn.Visible = true
end)

circleBtn.MouseButton1Click:Connect(function()
	if not circleMoved then
		draggingCircle = false
		circleBtn.Visible = false
		mainWindow.Visible = true
	end
end)

framTabBtn.MouseButton1Click:Connect(function()
	framPage.Visible = true
end)

warn("โหลดสคริปต์ใหม่ V2 สำเร็จแล้ว!")