-- ВХАК RED/GREEN By VexedoV
-- Полная рабочая версия

local p=game:GetService("Players")
local l=p.LocalPlayer
local g=l:WaitForChild("PlayerGui")

-- Кнопка ФУ ЧИТЕР!
local gui=Instance.new("ScreenGui")
gui.Name="VexedoV"
gui.ResetOnSpawn=false
gui.Parent=g

local btn=Instance.new("TextButton")
btn.Size=UDim2.new(0,180,0,45)
btn.Position=UDim2.new(1,-190,1,-60)
btn.BackgroundColor3=Color3.fromRGB(180,0,0)
btn.BackgroundTransparency=0.2
btn.BorderSizePixel=2
btn.BorderColor3=Color3.fromRGB(255,0,0)
btn.Text="ФУ ЧИТЕР!"
btn.TextColor3=Color3.fromRGB(255,255,255)
btn.TextSize=20
btn.Font=Enum.Font.GothamBold
btn.Parent=gui

local corner=Instance.new("UICorner")
corner.CornerRadius=UDim.new(0,10)
corner.Parent=btn

-- Меню
local menu=Instance.new("ScreenGui")
menu.Name="Menu"
menu.ResetOnSpawn=false
menu.Enabled=false
menu.Parent=g

local frame=Instance.new("Frame")
frame.Size=UDim2.new(0,260,0,180)
frame.Position=UDim2.new(0.5,-130,0.5,-90)
frame.BackgroundColor3=Color3.fromRGB(25,25,25)
frame.BackgroundTransparency=0.15
frame.BorderSizePixel=0
frame.Parent=menu

local mcorner=Instance.new("UICorner")
mcorner.CornerRadius=UDim.new(0,12)
mcorner.Parent=frame

local cred=Instance.new("TextLabel")
cred.Size=UDim2.new(1,0,0,25)
cred.Position=UDim2.new(0,0,0,5)
cred.BackgroundTransparency=1
cred.Text="By VexedoV"
cred.TextColor3=Color3.fromRGB(255,100,100)
cred.TextSize=12
cred.Font=Enum.Font.Gotham
cred.TextXAlignment=Enum.TextXAlignment.Center
cred.Parent=frame

local title=Instance.new("TextLabel")
title.Size=UDim2.new(1,0,0,40)
title.Position=UDim2.new(0,0,0,30)
title.BackgroundTransparency=1
title.Text="УПРАВЛЕНИЕ"
title.TextColor3=Color3.fromRGB(255,255,255)
title.TextSize=18
title.Font=Enum.Font.GothamBold
title.Parent=frame

local tog=Instance.new("TextButton")
tog.Size=UDim2.new(0,180,0,55)
tog.Position=UDim2.new(0.5,-90,0,80)
tog.BackgroundColor3=Color3.fromRGB(0,150,0)
tog.BackgroundTransparency=0.2
tog.Text="ВКЛЮЧЕНО"
tog.TextColor3=Color3.fromRGB(255,255,255)
tog.TextSize=18
tog.Font=Enum.Font.GothamBold
tog.Parent=frame

local tcorner=Instance.new("UICorner")
tcorner.CornerRadius=UDim.new(0,8)
tcorner.Parent=tog

local close=Instance.new("TextButton")
close.Size=UDim2.new(0,80,0,30)
close.Position=UDim2.new(0.5,-40,0,145)
close.BackgroundColor3=Color3.fromRGB(80,80,80)
close.BackgroundTransparency=0.3
close.Text="ЗАКРЫТЬ"
close.TextColor3=Color3.fromRGB(255,255,255)
close.TextSize=12
close.Font=Enum.Font.GothamBold
close.Parent=frame

local ccorner=Instance.new("UICorner")
ccorner.CornerRadius=UDim.new(0,6)
ccorner.Parent=close

-- Подсветка
local en=true
local hls={}

local function add(p2)
    if not en then return end
    if p2==l then return end
    local c=p2.Character
    if not c then return end
    if hls[p2] then hls[p2]:Destroy() end
    local col=p2.Name=="повелитель" and Color3.fromRGB(0,255,0) or Color3.fromRGB(255,0,0)
    local h=Instance.new("Highlight")
    h.FillColor=col
    h.FillTransparency=0.5
    h.OutlineColor=Color3.fromRGB(255,255,255)
    h.OutlineTransparency=0.3
    h.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
    h.Parent=c
    hls[p2]=h
end

local function rem(p2)
    if hls[p2] then
        hls[p2]:Destroy()
        hls[p2]=nil
    end
end

local function upd()
    if not en then
        for _,h in pairs(hls) do h:Destroy() end
        hls={}
        return
    end
    for _,pl in ipairs(p:GetPlayers()) do
        if pl~=l then
            if pl.Character then add(pl) else rem(pl) end
        end
    end
end

btn.MouseButton1Click:Connect(function()
    menu.Enabled = not menu.Enabled
end)

close.MouseButton1Click:Connect(function()
    menu.Enabled=false
end)

local function toggle()
    en=not en
    if en then
        tog.BackgroundColor3=Color3.fromRGB(0,150,0)
        tog.Text="ВКЛЮЧЕНО"
        upd()
    else
        tog.BackgroundColor3=Color3.fromRGB(150,0,0)
        tog.Text="ВЫКЛЮЧЕНО"
        for _,h in pairs(hls) do h:Destroy() end
        hls={}
    end
end

tog.MouseButton1Click:Connect(toggle)

for _,pl in ipairs(p:GetPlayers()) do
    if pl~=l and pl.Character then
        add(pl)
    end
    pl.CharacterAdded:Connect(function() add(pl) end)
    pl.CharacterRemoving:Connect(function() rem(pl) end)
end

p.PlayerAdded:Connect(function(pl)
    if pl~=l then
        pl.CharacterAdded:Connect(function() add(pl) end)
        pl.CharacterRemoving:Connect(function() rem(pl) end)
    end
end)

-- Уведомление
local notif=Instance.new("ScreenGui")
notif.Name="Notif"
notif.ResetOnSpawn=false
notif.Parent=g

local nf=Instance.new("Frame")
nf.Size=UDim2.new(0,350,0,60)
nf.Position=UDim2.new(0.5,-175,0.5,-30)
nf.BackgroundColor3=Color3.fromRGB(0,0,0)
nf.BackgroundTransparency=0.2
nf.BorderSizePixel=0
nf.Parent=notif

local ncorner=Instance.new("UICorner")
ncorner.CornerRadius=UDim.new(0,10)
ncorner.Parent=nf

local nt=Instance.new("TextLabel")
nt.Size=UDim2.new(1,0,1,0)
nt.BackgroundTransparency=1
nt.Text="Любимому от VexedoV ❤️"
nt.TextColor3=Color3.fromRGB(255,255,255)
nt.TextSize=20
nt.Font=Enum.Font.GothamBold
nt.Parent=nf

task.wait(3)
notif:Destroy()

while task.wait(0.5) do
    upd()
end
