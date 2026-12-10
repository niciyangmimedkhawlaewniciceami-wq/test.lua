warn("สคริปต์ของฉันรันติดแล้ว!")

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hum = char:FindFirstChildOfClass("Humanoid")

if hum then
    hum.WalkSpeed = 32 -- ปรับความเร็วเดิน (ค่าปกติคือ 16)
end