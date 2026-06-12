-- Простейший тестовый скрипт
local p=game:GetService("Players")
local l=p.LocalPlayer
local g=l:WaitForChild("PlayerGui")

local gui=Instance.new("ScreenGui")
gui.Name="TestGUI"
gui.Parent=g

local frame=Instance.new("Frame")
frame.Size=UDim2.new(0,300,0,200)
frame.Position=UDim2.new(0.5,-150,0.5,-100)
frame.BackgroundColor3=Color3.fromRGB(50,50,50)
frame.Parent=gui

local text=Instance.new("TextLabel")
text.Size=UDim2.new(1,0,1,0)
text.BackgroundTransparency=1
text.Text="РАБОТАЕТ!"
text.TextColor3=Color3.fromRGB(255,255,255)
text.TextSize=30
text.Font=Enum.Font.GothamBold
text.Parent=frame

task.wait(5)
gui:Destroy()
