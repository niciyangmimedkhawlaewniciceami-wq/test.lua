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

local guiName = "MyFramHubUI_Clean"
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

-- ปุ่มวงกลมตอนย่อ (54x54)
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

-- หน้าต่างหลัก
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
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Parent = framPage

local function getAllFruitKeywords()
	local t = {}
	for _, v in ipairs(CONFIG.FruitList) do table.insert(t, v) end
	for _, v in ipairs(CONFIG.ExtraKeywords) do table.insert(t, v) end
	for part in string.gmatch(customBox.Text or "", "[^,]+") do
		local clean = string.match(part, "^%s*(.-)%s*$")
		if clean and clean ~= "" then table.insert(t, clean) end
	end
	return t
end

local function getKeywords()
	if collectAllFruits then return getAllFruitKeywords() end
	local t = {}
	for k, active in pairs(selectedPresets) do
		if active then
			table.insert(t, k)
			if string.lower(k) == "dragonfruit" then table.insert(t, "dargonfruit") end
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
		if string.find(s, string.lower(kw), 1, true) then return true end
	end
	return false
end

local function isFruitTool(tool)
	if not tool or not tool:IsA("Tool") then return false end
	if matchKeyword(tool.Name, CONFIG.WeaponKeywords) then return false end
	return matchKeyword(tool.Name, getAllFruitKeywords())
end

local function isIgnored(obj)
	local cur = obj
	for _ = 1, 6 do
		if not cur or cur == workspace then break end
		if matchKeyword(cur.Name, CONFIG.IgnoreKeywords) then return true end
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

local function holdAxeOnly(char)
	if not char then return nil end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local current = char:FindFirstChildOfClass("Tool")
	if current and string.find(string.lower(current.Name), "axe", 1, true) then
		return current
	end
	local bp = player:FindFirstChild("Backpack")
	if bp then
		for _, item in ipairs(bp:GetChildren()) do
			if item:IsA("Tool") and string.find(string.lower(item.Name), "axe", 1, true) then
				if hum then pcall(function() hum:EquipTool(item) end) end
				if item.Parent ~= char then item.Parent = char end
				task.wait(0.1)
				return item
			end
		end
	end
	return current
end

local function triggerAutoSwing(char)
	local axe = holdAxeOnly(char)
	if axe then pcall(function() axe:Activate() end) end
	pcall(function()
		local cam = workspace.CurrentCamera
		local x = cam and (cam.ViewportSize.X * 0.5) or 500
		local y = cam and (cam.ViewportSize.Y * 0.5) or 300
		VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 0)
		task.wait(0.04)
		VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 0)
	end)
end

local function findDroppedFruit(hrpPos)
	local best, bestDist = nil, math.huge
	local kws = getKeywords()
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") and obj.Parent and not obj:IsDescendantOf(player.Character) then
			if isTempIgnored(obj) or isIgnored(obj) then continue end
			if savedBaseCFrame and (obj.Position - savedBaseCFrame.Position).Magnitude < 12 then continue end
			if matchKeyword(obj.Name, kws) or matchKeyword(obj.Parent.Name, kws) then
				local low = string.lower(obj.Name)
				local isTrunk = string.find(low, "trunk", 1, true) or string.find(low, "tree", 1, true) or string.find(low, "log", 1, true) or (obj.Size.Y > 8 and obj.Size.X > 6)
				if not isTrunk then
					local d = (obj.Position - hrpPos).Magnitude
					if d < bestDist then bestDist = d best = obj end
				end
			end
		end
	end
	return best
end

local function findFruitTree(hrpPos)
	local best, bestDist = nil, math.huge
	local kws = getKeywords()
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") and obj.Parent and not obj:IsDescendantOf(player.Character) then
			if isTempIgnored(obj) or isIgnored(obj) then continue end
			if savedBaseCFrame and (obj.Position - savedBaseCFrame.Position).Magnitude < 10 then continue end
			if matchKeyword(obj.Name, kws) or matchKeyword(obj.Parent.Name, kws) or (obj.Parent.Parent and matchKeyword(obj.Parent.Parent.Name, kws)) then
				local d = (obj.Position - hrpPos).Magnitude
				if d < bestDist then bestDist = d best = obj end
			end
		end
	end
	return best
end

local function collectDroppedUntilDone(hrp, part)
	if not part or not part.Parent then return false end
	for _ = 1, 8 do
		if not autoFarmEnabled or not part or not part.Parent or not part:IsDescendantOf(workspace) then return true end
		hrp.CFrame = part.CFrame + Vector3.new(0, 1.5, 0)
		local prompt = part:FindFirstChildOfClass("ProximityPrompt") or part.Parent:FindFirstChildOfClass("ProximityPrompt")
		if prompt and prompt.Enabled and fireproximityprompt then pcall(function() fireproximityprompt(prompt) end) end
		if firetouchinterest then
			pcall(function()
				firetouchinterest(hrp, part, 0)
				task.wait(0.05)
				firetouchinterest(hrp, part, 1)
			end)
		end
		task.wait(0.25)
	end
	return not (part and part.Parent and part:IsDescendantOf(workspace))
end

local function triggerEggPrompts(hrp)
	for _, desc in ipairs(workspace:GetDescendants()) do
		if desc:IsA("ProximityPrompt") and desc.Enabled then
			local pPart = desc.Parent:IsA("BasePart") and desc.Parent or desc.Parent:FindFirstChildWhichIsA("BasePart", true)
			if pPart and (pPart.Position - hrp.Position).Magnitude <= 16 then
				local act = string.lower(desc.ActionText or "")
				local objT = string.lower(desc.ObjectText or "")
				if not string.find(act, "take", 1, true) and not string.find(objT, "take", 1, true) then
					if fireproximityprompt then pcall(function() fireproximityprompt(desc) end) end
				end
			end
		end
	end
end

task.spawn(function()
	while task.wait(0.35) do
		if autoEggEnabled then
			local char = player.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if char and hrp then
				local holding = char:FindFirstChildOfClass("Tool")
				if holding and isFruitTool(holding) then
					triggerEggPrompts(hrp)
					pcall(function() holding:Activate() end)
				else
					local bp = player:FindFirstChild("Backpack")
					if bp then
						for _, item in ipairs(bp:GetChildren()) do
							if isFruitTool(item) then
								if hum then pcall(function() hum:EquipTool(item) end) end
								if item.Parent ~= char then item.Parent = char end
								task.wait(0.1)
								triggerEggPrompts(hrp)
								pcall(function() item:Activate() end)
								break
							end
						end
					end
				end
			end
		end
	end
end)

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
					local dName = ((dropped.Parent:IsA("Model") or dropped.Parent:IsA("Tool")) and dropped.Parent.Name) or dropped.Name
					statusLabel.Text = "สถานะ: เก็บผลร่วง " .. dName
					if not collectDroppedUntilDone(hrp, dropped) and dropped and dropped.Parent then
						ignoredObjects[dropped] = os.clock() + 12
					end
					if autoFarmEnabled and savedBaseCFrame then
						statusLabel.Text = "สถานะ: เก็บแล้ว -> กลับ Base"
						hrp.CFrame = savedBaseCFrame
						task.wait(0.6)
					end
				else
					local tree = findFruitTree(hrp.Position)
					if tree and tree.Parent then
						local tName = ((tree.Parent:IsA("Model") or tree.Parent:IsA("Tool")) and tree.Parent.Name) or tree.Name
						statusLabel.Text = "สถานะ: ถือ Axe & Auto Swing " .. tName
						hrp.CFrame = tree.CFrame * CFrame.new(0, 0, 4.5) + Vector3.new(0, 1.5, 0)
						holdAxeOnly(char)

						local fallen = nil
						for _ = 1, 14 do
							if not autoFarmEnabled or not tree or not tree.Parent then break end
							triggerAutoSwing(char)
							task.wait(0.3)
							fallen = findDroppedFruit(hrp.Position)
							if fallen then break end
						end

						if fallen and fallen.Parent and autoFarmEnabled then
							statusLabel.Text = "สถานะ: เก็บผลที่ร่วง..."
							collectDroppedUntilDone(hrp, fallen)
							if autoFarmEnabled and savedBaseCFrame then
								statusLabel.Text = "สถานะ: เก็บแล้ว -> กลับ Base"
								hrp.CFrame = savedBaseCFrame
								task.wait(0.6)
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
	autoEggBtn.BackgroundColor3 = autoEggEnabled and Color3.fromRGB(46, 160, 95) or Color3.fromRGB(44, 49, 60)
	autoEggBtn.Text = autoEggEnabled and "🥚 Auto Egg (หยิบผลไม้ใส่ไข่): เปิด (ON)" or "🥚 Auto Egg (หยิบผลไม้ใส่ไข่): ปิด (OFF)"
	statusLabel.Text = autoEggEnabled and "สถานะ: เปิด Auto Egg แล้ว" or "สถานะ: ปิด Auto Egg แล้ว"
end)

autoFarmBtn.MouseButton1Click:Connect(function()
	autoFarmEnabled = not autoFarmEnabled
	autoFarmBtn.BackgroundColor3 = autoFarmEnabled and Color3.fromRGB(46, 160, 95) or Color3.fromRGB(44, 49, 60)
	autoFarmBtn.Text = autoFarmEnabled and "🪓 Auto เก็บผลไม้ & ตัดต้น (กลับ Base): เปิด (ON)" or "🪓 Auto เก็บผลไม้ & ตัดต้น (กลับ Base): ปิด (OFF)"
	statusLabel.Text = autoFarmEnabled and "สถานะ: เริ่ม Auto เก็บผลไม้ & ตัดต้น" or "สถานะ: ปิด Auto เก็บผลไม้แล้ว"
end)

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

warn("โหลด My Script Hub สำเร็จแล้ว!")