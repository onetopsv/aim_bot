local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

if _G.AimbotRivalsRunning then
    _G.AimbotRivalsRunning = false
    if _G.AimbotConnection then
        pcall(function() _G.AimbotConnection:Disconnect() end)
        _G.AimbotConnection = nil
    end
    if _G.ESPConnections then
        for _, conn in pairs(_G.ESPConnections) do
            pcall(function() conn:Disconnect() end)
        end
        _G.ESPConnections = nil
    end
    if _G.ESPDrawings then
        for _, drawings in pairs(_G.ESPDrawings) do
            for _, d in pairs(drawings) do
                pcall(function() d:Remove() end)
            end
        end
        _G.ESPDrawings = nil
    end
    if _G.ESPGUIs then
        for _, guis in pairs(_G.ESPGUIs) do
            for _, g in pairs(guis) do
                pcall(function() g:Destroy() end)
            end
        end
        _G.ESPGUIs = nil
    end
    if _G.AimbotGUI then
        pcall(function() _G.AimbotGUI:Destroy() end)
        _G.AimbotGUI = nil
    end
    wait(0.5)
end

_G.AimbotRivalsRunning = true

local aimbotEnabled = false
local teamCheck = false
local wallCheck = true
local fovRadius = 200
local showFov = true
local maxDistance = 500
local isDead = false
local guiVisible = true
local lastTarget = nil
local espEnabled = true

_G.ESPConnections = {}
_G.ESPDrawings = {}
_G.ESPGUIs = {}

local gui = Instance.new("ScreenGui")
gui.Name = "AimbotRivals"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 999
gui.Parent = Player:WaitForChild("PlayerGui")
_G.AimbotGUI = gui

spawn(function()
    while _G.AimbotRivalsRunning and gui and gui.Parent and wait(1) do
        pcall(function() gui.DisplayOrder = 999 end)
    end
end)

local toggleGuiBtn = Instance.new("TextButton")
toggleGuiBtn.Size = UDim2.new(0, 40, 0, 40)
toggleGuiBtn.Position = UDim2.new(0.02, 0, 0.45, 0)
toggleGuiBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
toggleGuiBtn.Text = "🎯"
toggleGuiBtn.Font = Enum.Font.GothamBlack
toggleGuiBtn.TextSize = 18
toggleGuiBtn.BorderSizePixel = 0
toggleGuiBtn.ZIndex = 999
toggleGuiBtn.Parent = gui
Instance.new("UICorner", toggleGuiBtn).CornerRadius = UDim.new(1, 0)
Instance.new("UIStroke", toggleGuiBtn).Color = Color3.fromRGB(255, 255, 255)
Instance.new("UIStroke", toggleGuiBtn).Thickness = 2

local draggingBtn = false
local dragStartBtn, startPosBtn
toggleGuiBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingBtn = true; dragStartBtn = input.Position; startPosBtn = toggleGuiBtn.Position
    end
end)
toggleGuiBtn.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingBtn = false
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if draggingBtn and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStartBtn
        toggleGuiBtn.Position = UDim2.new(startPosBtn.X.Scale, startPosBtn.X.Offset + delta.X, startPosBtn.Y.Scale, startPosBtn.Y.Offset + delta.Y)
    end
end)

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 220, 0, 230)
main.Position = UDim2.new(0.5, -110, 0.2, -115)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
main.BorderSizePixel = 0
main.Active = true
main.ZIndex = 999
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
Instance.new("UIStroke", main).Color = Color3.fromRGB(255, 0, 0)

local draggingMain = false
local dragStartMain, startPosMain
main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.Touch then
        draggingMain = true; dragStartMain = input.Position; startPosMain = main.Position
    end
end)
main.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.Touch then
        draggingMain = false
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if draggingMain and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStartMain
        main.Position = UDim2.new(startPosMain.X.Scale, startPosMain.X.Offset + delta.X, startPosMain.Y.Scale, startPosMain.Y.Offset + delta.Y)
    end
end)

local title = Instance.new("TextLabel")
title.Text = "🎯 AIMBOT RIVALS"
title.Size = UDim2.new(1, 0, 0, 18)
title.Position = UDim2.new(0, 0, 0.02, 0)
title.BackgroundTransparency = 1
title.TextColor3 = Color3.fromRGB(255, 0, 0)
title.TextSize = 12
title.Font = Enum.Font.GothamBlack
title.ZIndex = 999
title.Parent = main

local creditLabel = Instance.new("TextLabel")
creditLabel.Size = UDim2.new(1, 0, 0, 10)
creditLabel.Position = UDim2.new(0, 0, 0.09, 0)
creditLabel.BackgroundTransparency = 1
creditLabel.Text = "By @onetopsvmc"
creditLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
creditLabel.TextSize = 9
creditLabel.Font = Enum.Font.Gotham
creditLabel.TextXAlignment = Enum.TextXAlignment.Center
creditLabel.ZIndex = 999
creditLabel.Parent = main

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0.9, 0, 0, 26)
toggleBtn.Position = UDim2.new(0.05, 0, 0.15, 0)
toggleBtn.Text = "🎯 BẬT AIMBOT (H)"
toggleBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 10
toggleBtn.BorderSizePixel = 0
toggleBtn.ZIndex = 999
toggleBtn.Parent = main
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 5)

local targetInfo = Instance.new("TextLabel")
targetInfo.Size = UDim2.new(0.9, 0, 0, 10)
targetInfo.Position = UDim2.new(0.05, 0, 0.28, 0)
targetInfo.BackgroundTransparency = 1
targetInfo.Text = "🎯 KHÔNG MỤC TIÊU"
targetInfo.TextColor3 = Color3.fromRGB(200, 200, 200)
targetInfo.TextSize = 8
targetInfo.Font = Enum.Font.Gotham
targetInfo.TextXAlignment = Enum.TextXAlignment.Left
targetInfo.ZIndex = 999
targetInfo.Parent = main

local distanceInfo = Instance.new("TextLabel")
distanceInfo.Size = UDim2.new(0.9, 0, 0, 10)
distanceInfo.Position = UDim2.new(0.05, 0, 0.32, 0)
distanceInfo.BackgroundTransparency = 1
distanceInfo.Text = "📏 KHOẢNG CÁCH: --"
distanceInfo.TextColor3 = Color3.fromRGB(200, 200, 200)
distanceInfo.TextSize = 8
distanceInfo.Font = Enum.Font.Gotham
distanceInfo.TextXAlignment = Enum.TextXAlignment.Left
distanceInfo.ZIndex = 999
distanceInfo.Parent = main

local fovLabel = Instance.new("TextLabel")
fovLabel.Size = UDim2.new(0.45, 0, 0, 12)
fovLabel.Position = UDim2.new(0.05, 0, 0.39, 0)
fovLabel.BackgroundTransparency = 1
fovLabel.Text = "🔴 FOV: " .. fovRadius
fovLabel.TextColor3 = Color3.fromRGB(255, 130, 130)
fovLabel.TextSize = 9
fovLabel.Font = Enum.Font.GothamBold
fovLabel.TextXAlignment = Enum.TextXAlignment.Left
fovLabel.ZIndex = 999
fovLabel.Parent = main

local fovInput = Instance.new("TextBox")
fovInput.Size = UDim2.new(0.45, 0, 0, 16)
fovInput.Position = UDim2.new(0.50, 0, 0.38, 0)
fovInput.Text = tostring(fovRadius)
fovInput.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
fovInput.TextColor3 = Color3.fromRGB(255, 255, 255)
fovInput.TextSize = 9
fovInput.Font = Enum.Font.Gotham
fovInput.BorderSizePixel = 0
fovInput.ZIndex = 999
fovInput.Parent = main
Instance.new("UICorner", fovInput).CornerRadius = UDim.new(0, 4)

local distLabel = Instance.new("TextLabel")
distLabel.Size = UDim2.new(0.45, 0, 0, 12)
distLabel.Position = UDim2.new(0.05, 0, 0.47, 0)
distLabel.BackgroundTransparency = 1
distLabel.Text = "📏 MAX DIST: " .. maxDistance
distLabel.TextColor3 = Color3.fromRGB(130, 200, 255)
distLabel.TextSize = 9
distLabel.Font = Enum.Font.GothamBold
distLabel.TextXAlignment = Enum.TextXAlignment.Left
distLabel.ZIndex = 999
distLabel.Parent = main

local distInput = Instance.new("TextBox")
distInput.Size = UDim2.new(0.45, 0, 0, 16)
distInput.Position = UDim2.new(0.50, 0, 0.46, 0)
distInput.Text = tostring(maxDistance)
distInput.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
distInput.TextColor3 = Color3.fromRGB(255, 255, 255)
distInput.TextSize = 9
distInput.Font = Enum.Font.Gotham
distInput.BorderSizePixel = 0
distInput.ZIndex = 999
distInput.Parent = main
Instance.new("UICorner", distInput).CornerRadius = UDim.new(0, 4)

local espBtn = Instance.new("TextButton")
espBtn.Size = UDim2.new(0.9, 0, 0, 22)
espBtn.Position = UDim2.new(0.05, 0, 0.56, 0)
espBtn.Text = "👁 ESP: ON"
espBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
espBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
espBtn.Font = Enum.Font.GothamBold
espBtn.TextSize = 8
espBtn.BorderSizePixel = 0
espBtn.ZIndex = 999
espBtn.Parent = main
Instance.new("UICorner", espBtn).CornerRadius = UDim.new(0, 4)

local teamBtn = Instance.new("TextButton")
teamBtn.Size = UDim2.new(0.42, 0, 0, 22)
teamBtn.Position = UDim2.new(0.05, 0, 0.68, 0)
teamBtn.Text = "👥 TEAM: OFF"
teamBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
teamBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
teamBtn.Font = Enum.Font.GothamBold
teamBtn.TextSize = 8
teamBtn.BorderSizePixel = 0
teamBtn.ZIndex = 999
teamBtn.Parent = main
Instance.new("UICorner", teamBtn).CornerRadius = UDim.new(0, 4)

local wallBtn = Instance.new("TextButton")
wallBtn.Size = UDim2.new(0.42, 0, 0, 22)
wallBtn.Position = UDim2.new(0.53, 0, 0.68, 0)
wallBtn.Text = "🧱 WALL: ON"
wallBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
wallBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
wallBtn.Font = Enum.Font.GothamBold
wallBtn.TextSize = 8
wallBtn.BorderSizePixel = 0
wallBtn.ZIndex = 999
wallBtn.Parent = main
Instance.new("UICorner", wallBtn).CornerRadius = UDim.new(0, 4)

local fovVisBtn = Instance.new("TextButton")
fovVisBtn.Size = UDim2.new(0.9, 0, 0, 20)
fovVisBtn.Position = UDim2.new(0.05, 0, 0.79, 0)
fovVisBtn.Text = "👁 FOV: HIỆN"
fovVisBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 200)
fovVisBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
fovVisBtn.Font = Enum.Font.GothamBold
fovVisBtn.TextSize = 8
fovVisBtn.BorderSizePixel = 0
fovVisBtn.ZIndex = 999
fovVisBtn.Parent = main
Instance.new("UICorner", fovVisBtn).CornerRadius = UDim.new(0, 4)

local destroyBtn = Instance.new("TextButton")
destroyBtn.Size = UDim2.new(0.9, 0, 0, 20)
destroyBtn.Position = UDim2.new(0.05, 0, 0.89, 0)
destroyBtn.Text = "❌ HỦY"
destroyBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
destroyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
destroyBtn.Font = Enum.Font.GothamBold
destroyBtn.TextSize = 9
destroyBtn.BorderSizePixel = 0
destroyBtn.ZIndex = 999
destroyBtn.Parent = main
Instance.new("UICorner", destroyBtn).CornerRadius = UDim.new(0, 5)

local fovCircle = Instance.new("Frame")
fovCircle.Size = UDim2.new(0, fovRadius * 2, 0, fovRadius * 2)
fovCircle.Position = UDim2.new(0.5, -fovRadius, 0.5, -fovRadius)
fovCircle.BackgroundTransparency = 1
fovCircle.BorderSizePixel = 0
fovCircle.Visible = false
fovCircle.ZIndex = 998
fovCircle.Parent = gui

local circleInner = Instance.new("Frame")
circleInner.Size = UDim2.new(1, 0, 1, 0)
circleInner.BackgroundTransparency = 0.9
circleInner.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
circleInner.BorderSizePixel = 0
circleInner.ZIndex = 998
circleInner.Parent = fovCircle
Instance.new("UICorner", circleInner).CornerRadius = UDim.new(1, 0)
Instance.new("UIStroke", circleInner).Color = Color3.fromRGB(255, 0, 0)

toggleGuiBtn.MouseButton1Click:Connect(function()
    guiVisible = not guiVisible
    main.Visible = guiVisible
    toggleGuiBtn.BackgroundColor3 = guiVisible and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(100, 100, 100)
end)

local function isBehindWall(fromPos, toPos, ignoreList)
    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Blacklist
    rayParams.FilterDescendantsInstances = ignoreList
    local rayResult = Workspace:Raycast(fromPos, (toPos - fromPos).Unit * (toPos - fromPos).Magnitude, rayParams)
    if rayResult then
        local hitPart = rayResult.Instance
        if not hitPart:IsDescendantOf(ignoreList[1]) and not hitPart:IsDescendantOf(ignoreList[2]) then return true end
    end
    return false
end

local function findBestTarget()
    if not aimbotEnabled or isDead then return nil end
    local char = Player.Character
    if not char then return nil end
    local myHead = char:FindFirstChild("Head")
    local myRoot = char:FindFirstChild("HumanoidRootPart")
    if not myHead or not myRoot then return nil end
    local camera = Workspace.CurrentCamera
    if not camera then return nil end
    local mousePos = UserInputService:GetMouseLocation()
    local screenCenter = camera.ViewportSize / 2
    
    local bestTarget = nil
    local bestDist = fovRadius
    
    for _, p in pairs(Players:GetPlayers()) do
        if p == Player then continue end
        local tc = p.Character
        if not tc then continue end
        local hum = tc:FindFirstChild("Humanoid")
        if not hum or hum.Health <= 0 then continue end
        if teamCheck then continue end
        local th = tc:FindFirstChild("Head")
        local tr = tc:FindFirstChild("HumanoidRootPart")
        if not th or not tr then continue end
        
        local dist = (myRoot.Position - tr.Position).Magnitude
        if dist > maxDistance then continue end
        if wallCheck and isBehindWall(myHead.Position, th.Position, {char, tc}) then continue end
        
        local sp, os = camera:WorldToViewportPoint(th.Position)
        if not os then continue end
        
        -- Tính khoảng cách từ tâm màn hình (FOV) đến vị trí mục tiêu
        local d = (Vector2.new(sp.X, sp.Y) - Vector2.new(screenCenter.X, screenCenter.Y)).Magnitude
        
        -- Chỉ chọn mục tiêu nếu nằm trong FOV
        if d < bestDist then
            bestDist = d
            bestTarget = {head = th, player = p, distance = math.floor(dist), fovDist = d}
        end
    end
    
    -- Nếu không tìm thấy mục tiêu trong FOV, trả về nil
    return bestTarget
end

local function stopAimbot()
    aimbotEnabled = false
    fovCircle.Visible = false
    lastTarget = nil
    toggleBtn.Text = "🎯 BẬT AIMBOT (H)"
    toggleBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    targetInfo.Text = "🎯 KHÔNG MỤC TIÊU"
    distanceInfo.Text = "📏 KHOẢNG CÁCH: --"
    
    -- Khôi phục AutoRotate khi tắt aimbot
    local char = Player.Character
    if char then
        local hum = char:FindFirstChild("Humanoid")
        if hum then
            hum.AutoRotate = true
        end
    end
end

local function startAimbot()
    if isDead then return end
    aimbotEnabled = true
    toggleBtn.Text = "🎯 ĐANG GHIM (H TẮT)"
    toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    
    -- Tắt AutoRotate khi bật aimbot
    local char = Player.Character
    if char then
        local hum = char:FindFirstChild("Humanoid")
        if hum then
            hum.AutoRotate = false
        end
    end
end

local function toggleAimbot()
    if aimbotEnabled then stopAimbot() else startAimbot() end
end

local function destroyESP(playerName)
    if _G.ESPConnections and _G.ESPConnections[playerName] then
        pcall(function() _G.ESPConnections[playerName]:Disconnect() end)
        _G.ESPConnections[playerName] = nil
    end
    if _G.ESPDrawings and _G.ESPDrawings[playerName] then
        for _, d in pairs(_G.ESPDrawings[playerName]) do
            pcall(function() d:Remove() end)
        end
        _G.ESPDrawings[playerName] = nil
    end
    if _G.ESPGUIs and _G.ESPGUIs[playerName] then
        for _, g in pairs(_G.ESPGUIs[playerName]) do
            pcall(function() g:Destroy() end)
        end
        _G.ESPGUIs[playerName] = nil
    end
end

local function clearAllESP()
    if not _G.ESPConnections then return end
    for playerName, _ in pairs(_G.ESPConnections) do
        destroyESP(playerName)
    end
    _G.ESPConnections = {}
    _G.ESPDrawings = {}
    _G.ESPGUIs = {}
end

local function isInCameraFrustum(position)
    local camera = Workspace.CurrentCamera
    if not camera then return false end
    
    local screenPoint, onScreen = camera:WorldToViewportPoint(position)
    if not onScreen then return false end
    
    local screenSize = camera.ViewportSize
    
    if screenPoint.X < -100 or screenPoint.X > screenSize.X + 100 then return false end
    if screenPoint.Y < -100 or screenPoint.Y > screenSize.Y + 100 then return false end
    
    local cameraPos = camera.CFrame.Position
    local lookVector = camera.CFrame.LookVector
    local toTarget = (position - cameraPos).Unit
    local dotProduct = lookVector:Dot(toTarget)
    
    return dotProduct > 0
end

local function createESP(player)
    if not _G.AimbotRivalsRunning then return end
    local playerName = player.Name
    destroyESP(playerName)

    if not _G.ESPDrawings then _G.ESPDrawings = {} end
    if not _G.ESPGUIs then _G.ESPGUIs = {} end
    _G.ESPDrawings[playerName] = {}
    _G.ESPGUIs[playerName] = {}

    local nameGui = Instance.new("BillboardGui")
    nameGui.Size = UDim2.new(0, 200, 0, 30)
    nameGui.AlwaysOnTop = true
    nameGui.StudsOffset = Vector3.new(0, 2.5, 0)
    nameGui.MaxDistance = maxDistance
    nameGui.Parent = gui
    table.insert(_G.ESPGUIs[playerName], nameGui)

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, 0, 0, 14)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = playerName
    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLabel.TextSize = 11
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextStrokeTransparency = 0
    nameLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    nameLabel.Parent = nameGui

    local distLabel = Instance.new("TextLabel")
    distLabel.Size = UDim2.new(1, 0, 0, 14)
    distLabel.Position = UDim2.new(0, 0, 0, 14)
    distLabel.BackgroundTransparency = 1
    distLabel.Text = "0m"
    distLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    distLabel.TextSize = 10
    distLabel.Font = Enum.Font.Gotham
    distLabel.TextStrokeTransparency = 0
    distLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    distLabel.Parent = nameGui

    local tracer = Drawing.new("Line")
    tracer.Visible = false
    tracer.Color = Color3.fromRGB(255, 255, 255)
    tracer.Thickness = 1
    tracer.Transparency = 1
    table.insert(_G.ESPDrawings[playerName], tracer)

    local boxOutline = Drawing.new("Square")
    boxOutline.Visible = false
    boxOutline.Color = Color3.fromRGB(255, 50, 50)
    boxOutline.Thickness = 2
    boxOutline.Filled = false
    boxOutline.Transparency = 1
    table.insert(_G.ESPDrawings[playerName], boxOutline)

    local connection
    connection = RunService.RenderStepped:Connect(function()
        if not _G.AimbotRivalsRunning then
            pcall(function() connection:Disconnect() end)
            return
        end
        pcall(function()
            local char = player.Character
            local camera = Workspace.CurrentCamera
            
            if not espEnabled or not char or not char:FindFirstChild("Head") or not camera then
                nameGui.Enabled = false; tracer.Visible = false; boxOutline.Visible = false
                return
            end
            
            local hum = char:FindFirstChild("Humanoid")
            if not hum or hum.Health <= 0 then
                nameGui.Enabled = false; tracer.Visible = false; boxOutline.Visible = false
                return
            end
            
            if teamCheck then
                nameGui.Enabled = false; tracer.Visible = false; boxOutline.Visible = false
                return
            end

            local head = char.Head
            local root = char:FindFirstChild("HumanoidRootPart")
            if not root then
                nameGui.Enabled = false; tracer.Visible = false; boxOutline.Visible = false
                return
            end

            local dist = 0
            if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
                dist = math.floor((Player.Character.HumanoidRootPart.Position - root.Position).Magnitude)
                distLabel.Text = dist .. "m"
            end

            if dist > maxDistance then
                nameGui.Enabled = false; tracer.Visible = false; boxOutline.Visible = false
                return
            end

            local inFrustum = isInCameraFrustum(root.Position)
            
            if not inFrustum then
                nameGui.Enabled = false; tracer.Visible = false; boxOutline.Visible = false
                return
            end

            nameGui.Enabled = true
            nameGui.MaxDistance = maxDistance
            nameGui.Adornee = head

            local headPos2D = camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))
            local legPos2D = camera:WorldToViewportPoint(root.Position - Vector3.new(0, 3, 0))
            local rootPos2D = camera:WorldToViewportPoint(root.Position)
            local screenSize = camera.ViewportSize

            local topY = math.clamp(headPos2D.Y, 0, screenSize.Y)
            local bottomY = math.clamp(legPos2D.Y, 0, screenSize.Y)
            local height = math.abs(topY - bottomY)
            local width = height * 0.55
            local x = math.clamp(rootPos2D.X - width / 2, 0, screenSize.X - width)

            boxOutline.Position = Vector2.new(x, topY)
            boxOutline.Size = Vector2.new(width, height)
            boxOutline.Visible = true

            local centerX = math.clamp(rootPos2D.X, 0, screenSize.X)
            local centerY = math.clamp(topY + height / 2, 0, screenSize.Y)

            tracer.From = Vector2.new(screenSize.X / 2, screenSize.Y)
            tracer.To = Vector2.new(centerX, centerY)
            tracer.Visible = true
        end)
    end)

    if not _G.ESPConnections then _G.ESPConnections = {} end
    _G.ESPConnections[playerName] = connection
end

local function updateAllESP()
    clearAllESP()
    if not espEnabled then return end
    if not _G.AimbotRivalsRunning then return end
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= Player then createESP(player) end
    end
end

Players.PlayerAdded:Connect(function(player)
    if espEnabled and player ~= Player and _G.AimbotRivalsRunning then createESP(player) end
end)

Players.PlayerRemoving:Connect(function(player)
    destroyESP(player.Name)
end)

updateAllESP()

_G.AimbotConnection = RunService.RenderStepped:Connect(function()
    if not _G.AimbotRivalsRunning then
        pcall(function() _G.AimbotConnection:Disconnect() end)
        return
    end
    if not aimbotEnabled then
        fovCircle.Visible = false
        return
    end
    if isDead then
        fovCircle.Visible = false
        return
    end
    fovCircle.Visible = showFov
    pcall(function()
        local target = findBestTarget()
        if target and target.head then
            lastTarget = target
            targetInfo.Text = "🎯 " .. target.player.Name
            distanceInfo.Text = "📏 " .. target.distance .. "m"
            
            local camera = Workspace.CurrentCamera
            if camera then
                -- Camera vẫn nhìn vào aimPos như script gốc
                local targetPos = target.head.Position
                local camPos = camera.CFrame.Position
                local newLookVector = (targetPos - camPos).Unit
                camera.CFrame = CFrame.new(camPos, camPos + newLookVector)
            end
            
            -- Xoay HumanoidRootPart về hướng địch (chỉ xoay ngang)
            local char = Player.Character
            if char then
                local hrp = char:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local targetPos = target.head.Position
                    local lookDir = (targetPos - hrp.Position).Unit
                    -- Chỉ lấy hướng ngang (bỏ qua trục Y)
                    lookDir = Vector3.new(lookDir.X, 0, lookDir.Z).Unit
                    if lookDir.Magnitude > 0 then
                        hrp.CFrame = CFrame.new(hrp.Position, hrp.Position + lookDir)
                    end
                end
            end
        else
            lastTarget = nil
            targetInfo.Text = "🎯 KHÔNG MỤC TIÊU"
            distanceInfo.Text = "📏 KHOẢNG CÁCH: --"
        end
    end)
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.H then toggleAimbot() end
end)

toggleBtn.MouseButton1Click:Connect(toggleAimbot)

Player.CharacterAdded:Connect(function(char)
    isDead = false; lastTarget = nil
    local hum = char:WaitForChild("Humanoid")
    if hum then
        hum.Died:Connect(function()
            isDead = true
            lastTarget = nil
            -- Khôi phục AutoRotate khi chết
            hum.AutoRotate = true
        end)
    end
end)

if Player.Character then
    local hum = Player.Character:FindFirstChild("Humanoid")
    if hum then
        isDead = hum.Health <= 0
        hum.Died:Connect(function()
            isDead = true
            lastTarget = nil
            -- Khôi phục AutoRotate khi chết
            hum.AutoRotate = true
        end)
    end
end

espBtn.MouseButton1Click:Connect(function()
    espEnabled = not espEnabled
    espBtn.Text = espEnabled and "👁 ESP: ON" or "👁 ESP: OFF"
    espBtn.BackgroundColor3 = espEnabled and Color3.fromRGB(0, 180, 0) or Color3.fromRGB(200, 0, 0)
    updateAllESP()
end)

teamBtn.MouseButton1Click:Connect(function()
    teamCheck = not teamCheck
    teamBtn.Text = teamCheck and "👥 TEAM: ON" or "👥 TEAM: OFF"
    teamBtn.BackgroundColor3 = teamCheck and Color3.fromRGB(0, 180, 0) or Color3.fromRGB(200, 0, 0)
    updateAllESP()
end)

wallBtn.MouseButton1Click:Connect(function()
    wallCheck = not wallCheck
    wallBtn.Text = wallCheck and "🧱 WALL: ON" or "🧱 WALL: OFF"
    wallBtn.BackgroundColor3 = wallCheck and Color3.fromRGB(0, 180, 0) or Color3.fromRGB(100, 100, 100)
end)

fovVisBtn.MouseButton1Click:Connect(function()
    showFov = not showFov
    fovVisBtn.Text = showFov and "👁 FOV: HIỆN" or "👁 FOV: ẨN"
    fovVisBtn.BackgroundColor3 = showFov and Color3.fromRGB(0, 150, 200) or Color3.fromRGB(80, 80, 80)
    fovCircle.Visible = showFov and aimbotEnabled and not isDead
end)

fovInput.FocusLost:Connect(function()
    local n = tonumber(fovInput.Text)
    if n then fovRadius = math.clamp(n, 20, 800)
        fovCircle.Size = UDim2.new(0, fovRadius * 2, 0, fovRadius * 2)
        fovCircle.Position = UDim2.new(0.5, -fovRadius, 0.5, -fovRadius)
    end
    fovInput.Text = tostring(fovRadius); fovLabel.Text = "🔴 FOV: " .. fovRadius
end)

distInput.FocusLost:Connect(function()
    local n = tonumber(distInput.Text)
    if n then maxDistance = math.clamp(n, 10, 10000) end
    distInput.Text = tostring(maxDistance); distLabel.Text = "📏 MAX DIST: " .. maxDistance
    updateAllESP()
end)

destroyBtn.MouseButton1Click:Connect(function()
    _G.AimbotRivalsRunning = false
    stopAimbot()
    if _G.AimbotConnection then
        pcall(function() _G.AimbotConnection:Disconnect() end)
        _G.AimbotConnection = nil
    end
    clearAllESP()
    pcall(function() gui:Destroy() end)
    _G.AimbotGUI = nil
end)

print("✅ AIMBOT RIVALS - By tiktok @onetopsvmc")
