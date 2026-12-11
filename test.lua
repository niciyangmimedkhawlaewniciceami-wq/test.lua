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
	CircleSize = 52, -- ขนาดวงกลมตอนย่อ
	CircleText = "UI", -- ตัวอักษรบนวงกลมตอนย่อ
	FruitKeywords = { "fruit", "berry", "apple", "banana", "orange", "mango", "melon", "grape", "lemon", "peach", "cherry", "pineapple", "coconut", "strawberry", "ผล", "ผลไม้" }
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
mainWindow.Size = UDim2.new(0, 480, 0, 350)
mainWindow.Position = UDim2.new(0.5, -240, 0.5, -175)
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
sidebar.Size = UDim2.new(0, 130, 1, -38)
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
contentArea.Size = UDim2.new(1, -130, 1, -38)
contentArea.Position = UDim2.new(0, 130, 0, 38)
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
framImage.Size = UDim2.new(1, 0, 0, 75)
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
framHeader.Text = CONFIG.FirstTabName .. " — ฟาร์มผลไม้ & ใส่ Egg"
framHeader.TextColor3 = Color3.fromRGB(220, 226, 235)
framHeader.TextSize = 13
framHeader.Font = Enum.Font.GothamBold
framHeader.TextXAlignment = Enum.TextXAlignment.Left
framHeader.Parent = framPage

-- ==========================================
-- 3. ระบบตั้งจุด Base / Egg + ลูปเก็บผลไม้กลับ Base
-- ==========================================
local savedBaseCFrame = nil
local autoFruitEnabled = false
local autoFeedEggEnabled = true

-- ปุ่มที่ 1: บันทึกตำแหน่งหน้าแท่น Egg (Base)
local setBaseBtn = Instance.new("TextButton")
setBaseBtn.Name = "SetBaseBtn"
setBaseBtn.Size = UDim2.new(1, 0, 0, 34)
setBaseBtn.BackgroundColor3 = Color3.fromRGB(58, 120, 220)
setBaseBtn.Text = "📍 ตั้งจุด Base / หน้าแท่น Egg (ยังไม่ตั้ง)"
setBaseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
setBaseBtn.TextSize = 12
setBaseBtn.Font = Enum.Font.GothamBold
setBaseBtn.Parent = framPage

local setBaseCorner = Instance.new("UICorner")
setBaseCorner.CornerRadius = UDim.new(0, 6)
setBaseCorner.Parent = setBaseBtn

-- ปุ่มที่ 2: เปิด/ปิด ป้อนผลไม้เข้า Egg อัตโนมัติเมื่อกลับถึง Base
local autoFeedBtn = Instance.new("TextButton")
autoFeedBtn.Name = "AutoFeedBtn"
autoFeedBtn.Size = UDim2.new(1, 0, 0, 34)
autoFeedBtn.BackgroundColor3 = Color3.fromRGB(46, 160, 95)
autoFeedBtn.Text = "🥚 กลับ Base แล้วป้อน Egg เอง: เปิด (ON)"
autoFeedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
autoFeedBtn.TextSize = 12
autoFeedBtn.Font = Enum.Font.GothamBold
autoFeedBtn.Parent = framPage

local autoFeedCorner = Instance.new("UICorner")
autoFeedCorner.CornerRadius = UDim.new(0, 6)
autoFeedCorner.Parent = autoFeedBtn

-- ปุ่มที่ 3: เปิด/ปิด ลูปวาปเก็บผลไม้ -> กลับ Base
local autoFruitBtn = Instance.new("TextButton")
autoFruitBtn.Name = "AutoFruitBtn"
autoFruitBtn.Size = UDim2.new(1, 0, 0, 36)
autoFruitBtn.BackgroundColor3 = Color3.fromRGB(44, 49, 60)
autoFruitBtn.Text = "🍎 ลูปวาปเก็บผลไม้ -> กลับ Base: ปิด (OFF)"
autoFruitBtn.TextColor3 = Color3.fromRGB(240, 244, 248)
autoFruitBtn.TextSize = 12
autoFruitBtn.Font = Enum.Font.GothamBold
autoFruitBtn.Parent = framPage

local autoFruitCorner = Instance.new("UICorner")
autoFruitCorner.CornerRadius = UDim.new(0, 6)
autoFruitCorner.Parent = autoFruitBtn

-- ข้อความบอกสถานะ
local statusLabel = Instance.new("TextLabel")
statusLabel.Name = "StatusLabel"
statusLabel.Size = UDim2.new(1, 0, 0, 20)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "สถานะ: ยืนหน้าแท่น Egg แล้วกดตั้งจุด Base ก่อนเริ่ม"
statusLabel.TextColor3 = Color3.fromRGB(160, 170, 185)
statusLabel.TextSize = 11
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Parent = framPage

-- เช็กชื่อผลไม้
local function isFruitName(name)
	local lower = string.lower(name)
	for _, kw in ipairs(CONFIG.FruitKeywords) do
		if string.find(lower, string.lower(kw), 1, true) then
			return true
		end
	end
	return false
end

-- ค้นหาผลไม้ที่ใกล้ที่สุด (ไม่เก็บของที่อยู่ใกล้แท่น Egg ของเราเองเกิน 12 studs)
local function findNearestFruit(hrpPos)
	local nearestTarget = nil
	local nearestPrompt = nil
	local shortestDist = math.huge

	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") and obj.Parent and not obj:IsDescendantOf(player.Character) then
			-- ข้ามวัตถุที่อยู่บนแท่น Base ของเรา
			if savedBaseCFrame and (obj.Position - savedBaseCFrame.Position).Magnitude < 12 then
				continue
			end

			local match = isFruitName(obj.Name) or isFruitName(obj.Parent.Name)
			local prompt = obj:FindFirstChildOfClass("ProximityPrompt") or obj.Parent:FindFirstChildOfClass("ProximityPrompt")
			local touch = obj:FindFirstChildOfClass("TouchTransmitter")

			if match and (prompt or touch or obj.Parent:IsA("Tool") or obj.Parent:IsA("Model")) then
				local dist = (obj.Position - hrpPos).Magnitude
				if dist < shortestDist then
					shortestDist = dist
					nearestTarget = obj
					nearestPrompt = prompt
				end
			end
		end
	end

	return nearestTarget, nearestPrompt
end

-- ฟังก์ชันป้อนผลไม้เข้า Egg ที่จุด Base (ถือผลไม้ใน Backpack + กด ProximityPrompt รอบแท่น Egg ยกเว้นคำว่า Take egg)
local function feedEggAtBase(char, hrp)
	if not savedBaseCFrame then return end

	-- 1. ถือ Tool ผลไม้จากกระเป๋า (Backpack) ขึ้นมาในมือ เผื่อแมพต้องถือผลไม้ก่อนกดใส่ Egg
	local backpack = player:FindFirstChild("Backpack")
	if backpack then
		for _, tool in ipairs(backpack:GetChildren()) do
			if tool:IsA("Tool") then
				tool.Parent = char
				task.wait(0.1)
				pcall(function()
					tool:Activate()
				end)
			end
		end
	end

	-- 2. ค้นหา ProximityPrompt รอบๆ แท่น Egg (ระยะ 15 studs) แล้วกดให้ (หลีกเลี่ยงปุ่ม "Take egg" เพื่อไม่ให้เก็บไข่ขึ้นมือ)
	for _, desc in ipairs(workspace:GetDescendants()) do
		if desc:IsA("ProximityPrompt") and desc.Enabled then
			local parentPart = desc.Parent:IsA("BasePart") and desc.Parent or desc.Parent:FindFirstChildWhichIsA("BasePart", true)
			if parentPart and (parentPart.Position - savedBaseCFrame.Position).Magnitude <= 15 then
				local action = string.lower(desc.ActionText or "")
				local objText = string.lower(desc.ObjectText or "")
				-- ไม่กดปุ่ม Take egg แต่กดปุ่ม Feed / Put / Add / Insert
				if not string.find(action, "take", 1, true) and not string.find(objText, "take", 1, true) then
					pcall(function()
						fireproximityprompt(desc)
					end)
				end
			end
		end
	end
end

-- ลูปหลัก: เก็บผลไม้ -> กลับ Base -> ใส่ Egg -> วนลูป
task.spawn(function()
	while task.wait(0.25) do
		if autoFruitEnabled then
			local char = player.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if hrp then
				-- ถ้ายังไม่ตั้ง Base ให้จำตำแหน่งปัจจุบันเป็น Base อัตโนมัติ
				if not savedBaseCFrame then
					savedBaseCFrame = hrp.CFrame
					setBaseBtn.Text = "📍 ตั้งจุด Base / หน้าแท่น Egg (บันทึกอัตโนมัติแล้ว)"
					setBaseBtn.BackgroundColor3 = Color3.fromRGB(46, 160, 95)
				end

				local target, prompt = findNearestFruit(hrp.Position)
				if target and target.Parent then
					-- ขั้นที่ 1: วาปไปเก็บผลไม้
					statusLabel.Text = "สถานะ: วาปไปเก็บ " .. target.Parent.Name
					hrp.CFrame = target.CFrame + Vector3.new(0, 2.5, 0)
					task.wait(0.18)

					if prompt and prompt.Parent then
						pcall(function()
							fireproximityprompt(prompt)
						end)
					end
					pcall(function()
						firetouchinterest(hrp, target, 0)
						task.wait(0.05)
						firetouchinterest(hrp, target, 1)
					end)

					task.wait(0.15)

					-- ขั้นที่ 2: วาปกลับมาที่ Base / หน้าแท่น Egg
					statusLabel.Text = "สถานะ: กลับ Base" .. (autoFeedEggEnabled and " & ป้อนเข้า Egg..." or "...")
					hrp.CFrame = savedBaseCFrame
					task.wait(0.22)

					-- ขั้นที่ 3: ใส่ Egg อัตโนมัติ (ถ้าเปิดไว้)
					if autoFeedEggEnabled then
						feedEggAtBase(char, hrp)
						task.wait(0.2)
					end
				else
					-- ถ้ายังไม่มีผลไม้เกิด ให้ยืนรออยู่ที่ Base
					if (hrp.Position - savedBaseCFrame.Position).Magnitude > 6 then
						hrp.CFrame = savedBaseCFrame
					end
					statusLabel.Text = "สถานะ: รอผลไม้เกิดอยู่ที่ Base..."
				end
			end
		end
	end
end)

-- ปุ่มกดตั้งจุด Base
setBaseBtn.MouseButton1Click:Connect(function()
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if hrp then
		savedBaseCFrame = hrp.CFrame
		setBaseBtn.Text = "📍 ตั้งจุด Base / หน้าแท่น Egg (บันทึกแล้ว!)"
		setBaseBtn.BackgroundColor3 = Color3.fromRGB(46, 160, 95)
		statusLabel.Text = "สถานะ: บันทึกตำแหน่งหน้าแท่น Egg เรียบร้อย"
	end
end)

-- ปุ่มเปิด-ปิด ป้อน Egg
autoFeedBtn.MouseButton1Click:Connect(function()
	autoFeedEggEnabled = not autoFeedEggEnabled
	if autoFeedEggEnabled then
		autoFeedBtn.BackgroundColor3 = Color3.fromRGB(46, 160, 95)
		autoFeedBtn.Text = "🥚 กลับ Base แล้วป้อน Egg เอง: เปิด (ON)"
	else
		autoFeedBtn.BackgroundColor3 = Color3.fromRGB(44, 49, 60)
		autoFeedBtn.Text = "🥚 กลับ Base แล้วป้อน Egg เอง: ปิด (OFF - กลับเฉยๆ)"
	end
end)

-- ปุ่มเปิด-ปิด ลูปฟาร์มผลไม้
autoFruitBtn.MouseButton1Click:Connect(function()
	autoFruitEnabled = not autoFruitEnabled
	if autoFruitEnabled then
		autoFruitBtn.BackgroundColor3 = Color3.fromRGB(46, 160, 95)
		autoFruitBtn.Text = "🍎 ลูปวาปเก็บผลไม้ -> กลับ Base: เปิด (ON)"
		statusLabel.Text = "สถานะ: เริ่มวนลูปเก็บผลไม้..."
	else
		autoFruitBtn.BackgroundColor3 = Color3.fromRGB(44, 49, 60)
		autoFruitBtn.Text = "🍎 ลูปวาปเก็บผลไม้ -> กลับ Base: ปิด (OFF)"
		statusLabel.Text = "สถานะ: ปิดการทำงานแล้ว"
	end
end)

-- ==========================================
-- 4. ระบบลากย้ายหน้าต่าง & ลากวงกลม & ย่อ/ขยาย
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
			if delta.Magnitude > 5 then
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

minimizeBtn.MouseButton1Click:Connect(function()
	mainWindow.Visible = false
	circleBtn.Visible = true
end)

circleBtn.MouseButton1Click:Connect(function()
	if not circleMoved then
		circleBtn.Visible = false
		mainWindow.Visible = true
	end
end)

framTabBtn.MouseButton1Click:Connect(function()
	framPage.Visible = true
end)

warn("โหลด UI + ตั้งจุด Base + ลูปเก็บผลไม้ใส่ Egg สำเร็จแล้ว!")