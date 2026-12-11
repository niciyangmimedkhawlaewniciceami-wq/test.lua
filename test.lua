local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ตั้งค่าเบื้องต้น (แก้ไขข้อความหรือรหัสรูปตรงนี้ได้เลย)
local CONFIG = {
	Title = "My Script Hub",
	FirstTabName = "Fram",
	BannerImageId = "rbxassetid://1234567890" -- เปลี่ยนตัวเลขเป็น Asset ID รูปของคุณ
}

-- ป้องกันการสร้างหน้าต่างซ้ำเวลาเทสต์รันหลายรอบ
local guiName = "MyCustomHubUI"
local existing = CoreGui:FindFirstChild(guiName) or playerGui:FindFirstChild(guiName)
if existing then
	existing:Destroy()
end

-- เลือก Parent (ลอง CoreGui ก่อน ถ้าไม่รองรับให้ตกมาที่ PlayerGui)
local parentTarget = playerGui
pcall(function()
	if CoreGui then
		parentTarget = CoreGui
	end
end)

local screenGui = Instance.new("ScreenGui")
screenGui.Name = guiName
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = parentTarget

-- หน้าต่างหลัก (Window)
local mainWindow = Instance.new("Frame")
mainWindow.Name = "MainWindow"
mainWindow.Size = UDim2.new(0, 480, 0, 310)
mainWindow.Position = UDim2.new(0.5, -240, 0.5, -155)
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

-- แถบหัวหน้าต่าง (TopBar สำหรับลากย้าย)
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

-- ปุ่มย่อ/ขยายหน้าต่าง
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

-- ปุ่มหมวดหมู่แรก: Fram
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

-- หน้าเนื้อหาของหมวดหมู่ Fram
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

-- หัวข้อในหมวดหมู่ Fram
local framHeader = Instance.new("TextLabel")
framHeader.Name = "FramHeader"
framHeader.Size = UDim2.new(1, 0, 0, 24)
framHeader.BackgroundTransparency = 1
framHeader.Text = CONFIG.FirstTabName .. " — หมวดหมู่หลัก"
framHeader.TextColor3 = Color3.fromRGB(220, 226, 235)
framHeader.TextSize = 14
framHeader.Font = Enum.Font.GothamBold
framHeader.TextXAlignment = Enum.TextXAlignment.Left
framHeader.Parent = framPage

-- กล่องรูปภาพในหมวดหมู่ Fram
local framImage = Instance.new("ImageLabel")
framImage.Name = "FramBanner"
framImage.Size = UDim2.new(1, 0, 0, 120)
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

-- ระบบลากย้ายหน้าต่างด้วย TopBar
local dragging = false
local dragStart
local startPos

topBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = mainWindow.Position
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		mainWindow.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end)

-- ฟังก์ชันย่อ/ขยายหน้าต่าง
local isMinimized = false
minimizeBtn.MouseButton1Click:Connect(function()
	isMinimized = not isMinimized
	sidebar.Visible = not isMinimized
	contentArea.Visible = not isMinimized
	if isMinimized then
		mainWindow.Size = UDim2.new(0, 480, 0, 38)
		minimizeBtn.Text = "+"
	else
		mainWindow.Size = UDim2.new(0, 480, 0, 310)
		minimizeBtn.Text = "-"
	end
end)

-- คลิกแท็บ Fram เพื่อแสดงหน้าเนื้อหา Fram
framTabBtn.MouseButton1Click:Connect(function()
	framPage.Visible = true
end)

warn("โหลดหน้าต่าง UI + หมวดหมู่ Fram + กรอบรูปภาพสำเร็จแล้ว!")