-- ============================================================
-- PATITOS HUB | MACACOS FATAIS (VERSÃO FINAL)
-- ============================================================
print(">>> PATITOS HUB CARREGANDO... <<<")

local PS = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local Run = game:GetService("RunService")
local WS = game:GetService("Workspace")
local VIM = game:GetService("VirtualInputManager")
local LP = PS.LocalPlayer
local PG = LP:WaitForChild("PlayerGui")

-- Limpa UI antiga
for _, g in ipairs(PG:GetChildren()) do if g.Name == "MFH_Hub_Gui" then g:Destroy() end end

-- Cores
local C_BG, C_PANEL, C_RED = Color3.fromRGB(15,15,17), Color3.fromRGB(22,22,25), Color3.fromRGB(200,30,40)
local C_DARKRED, C_TEXT, C_DIM, C_BTN = Color3.fromRGB(100,15,20), Color3.fromRGB(245,245,250), Color3.fromRGB(130,130,140), Color3.fromRGB(30,30,35)

-- Estado
local S = { Farm=false, Fuga=true, EspP=false, EspE=false, EspI=false, Noc=false, Spd=false, SpeedVal=50, Jmp=false, Fly=false }

-- ============================================================
-- UI PRINCIPAL
-- ============================================================
local gui = Instance.new("ScreenGui", PG); gui.Name = "MFH_Hub_Gui"; gui.ResetOnSpawn = false; gui.DisplayOrder = 999
local main = Instance.new("Frame", gui); main.Size, main.Position, main.BackgroundColor3, main.BorderSizePixel, main.ClipsDescendants = UDim2.new(0,280,0,380), UDim2.new(0.5,-140,0.5,-190), C_BG, 0, true
Instance.new("UICorner", main).CornerRadius = UDim.new(0,10); Instance.new("UIStroke", main).Color = C_RED

local titleBar = Instance.new("Frame", main); titleBar.Size, titleBar.BackgroundColor3 = UDim2.new(1,0,0,42), C_PANEL
Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0,10)
local grad = Instance.new("Frame", titleBar); grad.Size, grad.Position, grad.BackgroundColor3, grad.BorderSizePixel = UDim2.new(1,0,0,2), UDim2.new(0,0,1,-2), C_RED, 0
local titleTxt = Instance.new("TextLabel", titleBar); titleTxt.Size, titleTxt.Position, titleTxt.BackgroundTransparency, titleTxt.Text, titleTxt.TextColor3, titleTxt.Font, titleTxt.TextSize, titleTxt.TextXAlignment = UDim2.new(1,-100,1,0), UDim2.new(0,12,0,0), 1, "👑 PATITOS HUB", C_TEXT, Enum.Font.GothamBold, 13, Enum.TextXAlignment.Left

local minBtn = Instance.new("TextButton", titleBar); minBtn.Size, minBtn.Position, minBtn.BackgroundColor3, minBtn.Text, minBtn.TextColor3, minBtn.Font = UDim2.new(0,24,0,24), UDim2.new(1,-58,0,9), C_BTN, "−", C_TEXT, Enum.Font.GothamBold
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0,5)
local closeBtn = Instance.new("TextButton", titleBar); closeBtn.Size, closeBtn.Position, closeBtn.BackgroundColor3, closeBtn.Text, closeBtn.TextColor3, closeBtn.Font = UDim2.new(0,24,0,24), UDim2.new(1,-32,0,9), C_BTN, "×", C_TEXT, Enum.Font.GothamBold
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0,5)

local tabBar = Instance.new("Frame", main); tabBar.Size, tabBar.Position, tabBar.BackgroundColor3 = UDim2.new(1,-20,0,28), UDim2.new(0,10,0,50), Color3.fromRGB(25,25,28)
Instance.new("UICorner", tabBar).CornerRadius = UDim.new(0,5)
local tabL = Instance.new("UIListLayout", tabBar); tabL.FillDirection, tabL.HorizontalAlignment, tabL.Padding = Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Center, UDim.new(0,4)

local pages = {}
local function criarAba(n)
    local b = Instance.new("TextButton", tabBar); b.Size, b.BackgroundColor3, b.Text, b.TextColor3, b.Font, b.TextSize, b.AutoButtonColor = UDim2.new(0,75,0,20), Color3.fromRGB(45,45,50), n, C_DIM, Enum.Font.GothamBold, 11, false
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,4)
    local p = Instance.new("ScrollingFrame", main); p.Size, p.Position, p.BackgroundTransparency, p.AutomaticCanvasSize, p.Visible = UDim2.new(1,-20,1,-82), UDim2.new(0,10,0,82), 1, Enum.AutomaticSize.Y, false
    local l = Instance.new("UIListLayout", p); l.Padding = UDim.new(0,5)
    pages[n] = p
    b.MouseButton1Click:Connect(function()
        for _, pg in pairs(pages) do pg.Visible = false end
        for _, tb in ipairs(tabBar:GetChildren()) do if tb:IsA("TextButton") then tb.BackgroundColor3, tb.TextColor3 = Color3.fromRGB(45,45,50), C_DIM end end
        p.Visible, b.BackgroundColor3, b.TextColor3 = true, C_RED, C_TEXT
    end)
    return p
end

local pFarm, pVis, pMov = criarAba("FARM"), criarAba("VISUAL"), criarAba("MOVE")
for _, b in ipairs(tabBar:GetChildren()) do if b:IsA("TextButton") and b.Text=="FARM" then b.BackgroundColor3, b.TextColor3, pFarm.Visible = C_RED, C_TEXT, true break end end

local resizer = Instance.new("TextButton", main); resizer.Size, resizer.Position, resizer.BackgroundTransparency, resizer.Text, resizer.TextColor3, resizer.Font = UDim2.new(0,20,0,20), UDim2.new(1,-20,1,-20), 1, "◢", C_RED, Enum.Font.GothamBold

local function btn(p, ic, txt)
    local b = Instance.new("TextButton", p); b.Size, b.BackgroundColor3, b.Text, b.AutoButtonColor = UDim2.new(1,-6,0,36), C_BTN, "", false
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,6); Instance.new("UIStroke", b).Color = C_RED
    local l = Instance.new("TextLabel", b); l.Size, l.Position, l.BackgroundTransparency, l.Text, l.TextColor3, l.Font, l.TextSize, l.TextXAlignment = UDim2.new(1,-60,1,0), UDim2.new(0,10,0,0), 1, ic.."  "..txt, C_TEXT, Enum.Font.GothamMedium, 12, Enum.TextXAlignment.Left
    local s = Instance.new("TextLabel", b); s.Size, s.Position, s.BackgroundTransparency, s.Text, s.TextColor3, s.Font, s.TextSize = UDim2.new(0,35,1,0), UDim2.new(1,-45,0,0), 1, "OFF", C_DIM, Enum.Font.GothamBold, 11
    local function setS(on) b:SetAttribute("Active", on); if on then TS:Create(b, TweenInfo.new(0.2), {BackgroundColor3=C_DARKRED}):Play(); s.Text, s.TextColor3 = "ON", C_TEXT else TS:Create(b, TweenInfo.new(0.2), {BackgroundColor3=C_BTN}):Play(); s.Text, s.TextColor3 = "OFF", C_DIM end end
    return b, setS
end

local bFarm, sFarm = btn(pFarm, "⛏️", "AUTO FARM")
local bFuga, sFuga = btn(pFarm, "🏃", "FUGA AUTO")
sFuga(true)
local bEspP, sEspP = btn(pVis, "👁️", "ESP PLAYERS (AZUL)")
local bEspE, sEspE = btn(pVis, "👹", "ESP MOBS (VERMELHO)")
local bEspI, sEspI = btn(pVis, "💰", "ESP MINÉRIOS (OURO)")
local bNoc, sNoc = btn(pMov, "👻", "NOCLIP")
local bSpd, sSpd = btn(pMov, "⚡", "PLAYER SPEED")
local bJmp, sJmp = btn(pMov, "🦘", "INFINITE JUMP")
local bFly, sFly = btn(pMov, "🕊️", "FLY")

-- Slider Velocidade
local sliderFrame = Instance.new("Frame", pMov); sliderFrame.Size, sliderFrame.BackgroundColor3 = UDim2.new(1,-6,0,60), C_BTN
Instance.new("UICorner", sliderFrame).CornerRadius = UDim.new(0,6); Instance.new("UIStroke", sliderFrame).Color = C_RED
local sliderValue = Instance.new("TextLabel", sliderFrame); sliderValue.Size, sliderValue.Position, sliderValue.BackgroundTransparency, sliderValue.Text, sliderValue.TextColor3, sliderValue.Font, sliderValue.TextSize = UDim2.new(1,-20,0,20), UDim2.new(0,10,0,4), 1, "Velocidade: 50", C_TEXT, Enum.Font.GothamMedium, 12
local sliderTrack = Instance.new("Frame", sliderFrame); sliderTrack.Size, sliderTrack.Position, sliderTrack.BackgroundColor3, sliderTrack.BorderSizePixel = UDim2.new(1,-20,0,8), UDim2.new(0,10,1,-20), Color3.fromRGB(60,60,70), 0
Instance.new("UICorner", sliderTrack).CornerRadius = UDim.new(0,4)
local sliderFill = Instance.new("Frame", sliderTrack); sliderFill.Size, sliderFill.BackgroundColor3, sliderFill.BorderSizePixel = UDim2.new((S.SpeedVal-1)/399,0,1,0), C_RED, 0
Instance.new("UICorner", sliderFill).CornerRadius = UDim.new(0,4)
local sliderKnob = Instance.new("Frame", sliderTrack); sliderKnob.Size, sliderKnob.AnchorPoint, sliderKnob.Position, sliderKnob.BackgroundColor3, sliderKnob.BorderSizePixel = UDim2.new(0,16,0,16), Vector2.new(0.5,0.5), UDim2.new((S.SpeedVal-1)/399,0,0.5,0), Color3.new(1,1,1), 0
Instance.new("UICorner", sliderKnob).CornerRadius = UDim.new(0,8)

local dragK = false
local function updSl(x)
    local rel = math.clamp((x - sliderTrack.AbsolutePosition.X) / sliderTrack.AbsoluteSize.X, 0, 1)
    local v = math.floor(1 + rel * 399)
    S.SpeedVal = v
    sliderFill.Size = UDim2.new(rel,0,1,0); sliderKnob.Position = UDim2.new(rel,0,0.5,0); sliderValue.Text = "Velocidade: "..v
    if S.Spd and LP.Character then local h=LP.Character:FindFirstChildOfClass("Humanoid") if h then h.WalkSpeed=v end end
end
sliderTrack.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragK=true; updSl(i.Position.X) end end)
sliderKnob.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragK=true end end)
UIS.InputChanged:Connect(function(i) if dragK and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then updSl(i.Position.X) end end)
UIS.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragK=false end end)

-- Arrastar / Minimizar
local dr, dS, sP = false, nil, nil
titleBar.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dr=true; dS=i.Position; sP=main.Position end end)
UIS.InputChanged:Connect(function(i) if dr and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then local d=i.Position-dS; main.Position=UDim2.new(sP.X.Scale,sP.X.Offset+d.X,sP.Y.Scale,sP.Y.Offset+d.Y) end end)
UIS.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dr=false end end)
local mn = false
minBtn.MouseButton1Click:Connect(function() mn = not mn; TS:Create(main, TweenInfo.new(0.3), {Size=mn and UDim2.new(0,280,0,42) or UDim2.new(0,280,0,380)}):Play(); tabBar.Visible = not mn; for _,p in pairs(pages) do p.Visible = not mn and (p==pFarm) end; resizer.Visible = not mn end)
closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

-- ============================================================
-- FUNÇÕES
-- ============================================================
local function getP(o) if o:IsA("BasePart") then return o.Position end if o:IsA("Model") then local p=o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart") if p then return p.Position end end return nil end
local function isM(o) if not o or not o.Parent or not (o:IsA("BasePart") or o:IsA("Model")) then return false end local n=o.Name:lower() for _,m in ipairs({"ouro","gold","ferro","iron","cobre","copper","diamante","diamond","esmeralda","emerald","rubi","ruby","cristal","crystal","prata","silver","minerio","ore"}) do if n:find(m,1,true) then return true end end return false end
local function isA(o) if not o or not o.Parent or not (o:IsA("BasePart") or o:IsA("Model")) then return false end if PS:GetPlayerFromCharacter(o) or (o:IsA("Model") and o:FindFirstChildOfClass("Humanoid")) then return false end local n=o.Name:lower() if n:find("presente") or n:find("present") or n:find("gift") or n:find("chao") or n:find("floor") or n:find("baseplate") or n:find("mapa") or n:find("map") then return false end if o:IsA("BasePart") and (o.Size.X>50 or o.Size.Y>50 or o.Size.Z>50) then return false end if o:FindFirstChildWhichIsA("ProximityPrompt",true) then return true end if o:IsA("BasePart") and o.Size.X<10 and o.Size.Y<10 and o.Size.Z<10 then return true end return false end

local function interagir(o)
    local p=o:FindFirstChildWhichIsA("ProximityPrompt",true) if p then pcall(function() p:InputHoldBegin(); task.wait(0.1); p:InputHoldEnd() end) end
    local c=o:FindFirstChildWhichIsA("ClickDetector",true) if c then pcall(function() fireclickdetector(c) end) end
    pcall(function() VIM:SendKeyEvent(true,Enum.KeyCode.E,false,game); task.wait(0.05); VIM:SendKeyEvent(false,Enum.KeyCode.E,false,game) end)
    local h=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") if o:IsA("BasePart") and h then pcall(function() firetouchinterest(h,o,0); task.wait(0.05); firetouchinterest(h,o,1) end) end
end

local fT = nil
local function loopFarm()
    while S.Farm do
        local c=LP.Character if not c or not c:FindFirstChild("HumanoidRootPart") then task.wait(0.5) continue end
        local h=c.HumanoidRootPart
        if S.Fuga then
            for _,o in ipairs(WS:GetChildren()) do
                if o:IsA("Model") and not PS:GetPlayerFromCharacter(o) and o:FindFirstChildOfClass("Humanoid") then
                    local b=o:FindFirstChild("HumanoidRootPart") or o:FindFirstChild("Head")
                    if b and (b.Position-h.Position).Magnitude<35 then pcall(function() h.CFrame=CFrame.new(h.Position+(h.Position-b.Position).Unit*150+Vector3.new(0,30,0)) end) task.wait(0.3) break end
                end
            end
        end
        local alvo, md = nil, 99999
        for _,o in ipairs(WS:GetChildren()) do if isA(o) then local p=getP(o) if p and (p-h.Position).Magnitude<md then md=(p-h.Position).Magnitude; alvo=o end end end
        if alvo then local p=getP(alvo) if p then pcall(function() h.CFrame=CFrame.new(p+Vector3.new(0,2,0)) end) end interagir(alvo) task.wait(0.2) else task.wait(1) end
    end
end

bFarm.MouseButton1Click:Connect(function() S.Farm=not S.Farm; sFarm(S.Farm); if S.Farm then if fT then task.cancel(fT) end fT=task.spawn(loopFarm) else if fT then task.cancel(fT) end end end)
bFuga.MouseButton1Click:Connect(function() S.Fuga=not S.Fuga; sFuga(S.Fuga) end)

-- ============================================================
-- ESP
-- ============================================================
local hl = {players={}, entities={}, items={}}
local function bb(a,t,c,st) local b=Instance.new("BillboardGui",a) b.Size,b.StudsOffset,b.AlwaysOnTop,b.LightInfluence,b.MaxDistance=UDim2.new(0,150,0,15),Vector3.new(0,2.5,0),true,0,2000 local l=Instance.new("TextLabel",b) l.Size,l.BackgroundTransparency,l.TextColor3,l.Font,l.TextSize,l.Text=UDim2.new(1,0,1,0),1,c,Enum.Font.GothamBold,14,t if st then l.TextStrokeTransparency,l.TextStrokeColor3=0,Color3.new(1,1,1) else l.TextStrokeTransparency=1 end return b end
local function add(o,g,n,c,st) if hl[g][o] then return end local h=Instance.new("Highlight",o) h.FillColor,h.FillTransparency,h.OutlineColor,h.OutlineTransparency,h.DepthMode=c,0.4,c,0,Enum.HighlightDepthMode.AlwaysOnTop local hd=o:FindFirstChild("Head") or (o:IsA("BasePart") and o) or o:FindFirstChildWhichIsA("BasePart") hl[g][o]={hl=h, bb=hd and bb(hd,n,c,st)} end
local function cl(g) for o,_ in pairs(hl[g]) do for _,x in pairs(hl[g][o]) do if x and x.Parent then x:Destroy() end end hl[g][o]=nil end end

bEspP.MouseButton1Click:Connect(function() S.EspP=not S.EspP; sEspP(S.EspP); if S.EspP then for _,p in ipairs(PS:GetPlayers()) do if p~=LP and p.Character then add(p.Character,"players",p.Name,Color3.fromRGB(0,170,255),false) end end else cl("players") end end)

local eC, iC
bEspE.MouseButton1Click:Connect(function()
    S.EspE=not S.EspE; sEspE(S.EspE)
    if S.EspE then
        local function r() local cr={} for _,o in ipairs(WS:GetChildren()) do if o:IsA("Model") and not PS:GetPlayerFromCharacter(o) and o:FindFirstChildOfClass("Humanoid") then cr[o]=true; add(o,"entities",o.Name,Color3.fromRGB(255,0,0),false) end end for e,_ in pairs(hl.entities) do if not cr[e] or not e.Parent then for _,x in pairs(hl.entities[e]) do if x and x.Parent then x:Destroy() end end hl.entities[e]=nil end end end
        r(); local l=0; eC=Run.Heartbeat:Connect(function() local n=tick() if n-l>0.5 then l=n; r() end end)
    else if eC then eC:Disconnect() end; cl("entities") end
end)

bEspI.MouseButton1Click:Connect(function()
    S.EspI=not S.EspI; sEspI(S.EspI)
    if S.EspI then
        iC=Run.Heartbeat:Connect(function()
            local c=LP.Character local h=c and c:FindFirstChild("HumanoidRootPart") if not h then return end
            local cr={}
            for _,o in ipairs(WS:GetChildren()) do if isM(o) then cr[o]=true local p=getP(o) if p then local d=math.floor((p-h.Position).Magnitude) local n=string.upper(o.Name).." ["..d.."m]" if not hl.items[o] then add(o,"items",n,Color3.fromRGB(255,215,0),true) else local dt=hl.items[o] if dt.bb then local tl=dt.bb:FindFirstChildWhichIsA("TextLabel") if tl then tl.Text=n end end end end end end
            for e,d in pairs(hl.items) do if not cr[e] or not e.Parent then if d.hl then d.hl:Destroy() end if d.bb then d.bb:Destroy() end hl.items[e]=nil end end
        end)
    else if iC then iC:Disconnect() end; cl("items") end
end)

-- NOCLIP / SPEED
local nC
bNoc.MouseButton1Click:Connect(function()
    S.Noc=not S.Noc; sNoc(S.Noc)
    if S.Noc then
        if LP.Character then for _,p in ipairs(LP.Character:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide=false end end end
        nC=Run.Stepped:Connect(function() if LP.Character then for _,p in ipairs(LP.Character:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide=false end end end end)
    else if nC then nC:Disconnect() end if LP.Character then for _,p in ipairs(LP.Character:GetDescendants()) do if p:IsA("BasePart") and not p:FindFirstAncestorOfClass("Accessory") then p.CanCollide=true end end end end
end)
bSpd.MouseButton1Click:Connect(function() S.Spd=not S.Spd; sSpd(S.Spd); if LP.Character then local h=LP.Character:FindFirstChildOfClass("Humanoid") if h then h.WalkSpeed=S.Spd and S.SpeedVal or 16 end end end)

-- JUMP / FLY
bJmp.MouseButton1Click:Connect(function() S.Jmp=not S.Jmp; sJmp(S.Jmp) end)
UIS.JumpRequest:Connect(function() if S.Jmp then local c=LP.Character if c then local h=c:FindFirstChildOfClass("Humanoid") if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end end end end)
local fC
bFly.MouseButton1Click:Connect(function()
    S.Fly=not S.Fly; sFly(S.Fly)
    if S.Fly then
        fC=Run.RenderStepped:Connect(function()
            local c=LP.Character if not c then return end local h=c:FindFirstChild("HumanoidRootPart") if not h then return end
            local cam=WS.CurrentCamera local d=Vector3.zero
            if UIS:IsKeyDown(Enum.KeyCode.W) then d+=cam.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.S) then d-=cam.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.A) then d-=cam.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.D) then d+=cam.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.Space) then d+=Vector3.new(0,1,0) end
            if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then d-=Vector3.new(0,1,0) end
            if d.Magnitude>0 then h.CFrame=h.CFrame+(d.Unit*2) end h.Velocity=Vector3.zero
        end)
    else if fC then fC:Disconnect() end end
end)

print(">>> PATITOS HUB - TUDO PRONTO! <<<")
