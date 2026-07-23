-- AIMBOT GHIM SIÊU CHẶT - TEAM CHECK CHUẨN RIVALS
-- Dành cho map copy Rivals
-- KÉO GUI BẰNG CHUỘT TRÁI HOẶC CHUỘT PHẢI

local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

-- CONFIG
local aimbotEnabled = false
local teamCheck = true -- Bỏ qua đồng đội (cùng team)
local wallCheck = true
local fovRadius = 200
local showFov = true
local maxDistance = 500
local isDead = false

-- GUI SETUP
local gui = Instance.new("ScreenGui")
gui.Name = "AimbotRivals"
gui.ResetOnSpawn = false
gui.Parent = game:GetService("CoreGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 220, 0, 210)
main.Position = UDim2.new(0.5, -110, 0.2, -105)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
main.BorderSizePixel = 0
main.Active = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
Instance.new("UIStroke", main).Color = Color3.fromRGB(255, 0, 0)

-- DRAG
local dragging = false
local dragStart, startPos

main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2 then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

main.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2 then
        dragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

-- Title
local title = Instance.new("TextLabel")
title.Text = "🎯 AIMBOT RIVALS"
title.Size = UDim2.new(1, 0, 0, 28)
title.BackgroundTransparency = 1
title.TextColor3 = Color3.fromRGB(255, 0, 0)
title.TextSize = 15
title.Font = Enum.Font.GothamBlack
title.Parent = main

-- Status
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(0.9, 0, 0, 16)
statusLabel.Position = UDim2.new(0.05, 0, 0.15, 0)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "🔴 TẮT (H)"
statusLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
statusLabel.TextSize = 11
statusLabel.Font = Enum.Font.GothamBold
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Parent = main

-- Target Info
local targetInfo = Instance.new("TextLabel")
targetInfo.Size = UDim2.new(0.9, 0, 0, 14)
targetInfo.Position = UDim2.new(0.05, 0, 0.23, 0)
targetInfo.BackgroundTransparency = 1
targetInfo.Text = "🎯 KHÔNG MỤC TIÊU"
targetInfo.TextColor3 = Color3.fromRGB(200, 200, 200)
targetInfo.TextSize = 9
targetInfo.Font = Enum.Font.Gotham
targetInfo.TextXAlignment = Enum.TextXAlignment.Left
targetInfo.Parent = main

-- Distance Info
local distanceInfo = Instance.new("TextLabel")
distanceInfo.Size = UDim2.new(0.9, 0, 0, 14)
distanceInfo.Position = UDim2.new(0.05, 0, 0.30, 0)
distanceInfo.BackgroundTransparency = 1
distanceInfo.Text = "📏 KHOẢNG CÁCH: --"
distanceInfo.TextColor3 = Color3.fromRGB(200, 200, 200)
distanceInfo.TextSize = 9
distanceInfo.Font = Enum.Font.Gotham
distanceInfo.TextXAlignment = Enum.TextXAlignment.Left
distanceInfo.Parent = main

-- Toggle Button
local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0.9, 0, 0, 28)
toggleBtn.Position = UDim2.new(0.05, 0, 0.39, 0)
toggleBtn.Text = "🎯 BẬT AIMBOT (H)"
toggleBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 12
toggleBtn.BorderSizePixel = 0
toggleBtn.Parent = main
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 5)

-- FOV Settings
local fovLabel = Instance.new("TextLabel")
fovLabel.Size = UDim2.new(0.5, 0, 0, 14)
fovLabel.Position = UDim2.new(0.05, 0, 0.54, 0)
fovLabel.BackgroundTransparency = 1
fovLabel.Text = "🔴 FOV: " .. fovRadius
fovLabel.TextColor3 = Color3.fromRGB(255, 130, 130)
fovLabel.TextSize = 10
fovLabel.Font = Enum.Font.GothamBold
fovLabel.TextXAlignment = Enum.TextXAlignment.Left
fovLabel.Parent = main

local fovInput = Instance.new("TextBox")
fovInput.Size = UDim2.new(0.35, 0, 0, 20)
fovInput.Position = UDim2.new(0.55, 0, 0.53, 0)
fovInput.Text = tostring(fovRadius)
fovInput.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
fovInput.TextColor3 = Color3.fromRGB(255, 255, 255)
fovInput.TextSize = 10
fovInput.Font = Enum.Font.Gotham
fovInput.BorderSizePixel = 0
fovInput.Parent = main
Instance.new("UICorner", fovInput).CornerRadius = UDim.new(0, 4)

-- Max Distance
local distLabel = Instance.new("TextLabel")
distLabel.Size = UDim2.new(0.5, 0, 0, 14)
distLabel.Position = UDim2.new(0.05, 0, 0.65, 0)
distLabel.BackgroundTransparency = 1
distLabel.Text = "📏 MAX DIST: " .. maxDistance
distLabel.TextColor3 = Color3.fromRGB(130, 200, 255)
distLabel.TextSize = 10
distLabel.Font = Enum.Font.GothamBold
distLabel.TextXAlignment = Enum.TextXAlignment.Left
distLabel.Parent = main

local distInput = Instance.new("TextBox")
distInput.Size = UDim2.new(0.35, 0, 0, 20)
distInput.Position = UDim2.new(0.55, 0, 0.64, 0)
distInput.Text = tostring(maxDistance)
distInput.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
distInput.TextColor3 = Color3.fromRGB(255, 255, 255)
distInput.TextSize = 10
distInput.Font = Enum.Font.Gotham
distInput.BorderSizePixel = 0
distInput.Parent = main
Instance.new("UICorner", distInput).CornerRadius = UDim.new(0, 4)

-- Team Check Button
local teamBtn = Instance.new("TextButton")
teamBtn.Size = UDim2.new(0.42, 0, 0, 20)
teamBtn.Position = UDim2.new(0.05, 0, 0.77, 0)
teamBtn.Text = "👥 TEAM: ON"
teamBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
teamBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
teamBtn.Font = Enum.Font.GothamBold
teamBtn.TextSize = 9
teamBtn.BorderSizePixel = 0
teamBtn.Parent = main
Instance.new("UICorner", teamBtn).CornerRadius = UDim.new(0, 4)

-- Wall Check Button
local wallBtn = Instance.new("TextButton")
wallBtn.Size = UDim2.new(0.42, 0, 0, 20)
wallBtn.Position = UDim2.new(0.53, 0, 0.77, 0)
wallBtn.Text = "🧱 WALL: ON"
wallBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
wallBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
wallBtn.Font = Enum.Font.GothamBold
wallBtn.TextSize = 9
wallBtn.BorderSizePixel = 0
wallBtn.Parent = main
Instance.new("UICorner", wallBtn).CornerRadius = UDim.new(0, 4)

-- FOV Visibility
local fovVisBtn = Instance.new("TextButton")
fovVisBtn.Size = UDim2.new(0.9, 0, 0, 18)
fovVisBtn.Position = UDim2.new(0.05, 0, 0.88, 0)
fovVisBtn.Text = "👁 FOV: HIỆN"
fovVisBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 200)
fovVisBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
fovVisBtn.Font = Enum.Font.GothamBold
fovVisBtn.TextSize = 9
fovVisBtn.BorderSizePixel = 0
fovVisBtn.Parent = main
Instance.new("UICorner", fovVisBtn).CornerRadius = UDim.new(0, 4)

-- Destroy Button
local destroyBtn = Instance.new("TextButton")
destroyBtn.Size = UDim2.new(0.9, 0, 0, 20)
destroyBtn.Position = UDim2.new(0.05, 0, 0.96, 0)
destroyBtn.Text = "❌ HỦY"
destroyBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
destroyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
destroyBtn.Font = Enum.Font.GothamBold
destroyBtn.TextSize = 10
destroyBtn.BorderSizePixel = 0
destroyBtn.Parent = main
Instance.new("UICorner", destroyBtn).CornerRadius = UDim.new(0, 5)

-- FOV Circle
local fovCircle = Instance.new("Frame")
fovCircle.Size = UDim2.new(0, fovRadius * 2, 0, fovRadius * 2)
fovCircle.Position = UDim2.new(0.5, -fovRadius, 0.5, -fovRadius)
fovCircle.BackgroundTransparency = 1
fovCircle.BorderSizePixel = 0
fovCircle.Visible = showFov
fovCircle.ZIndex = 10
fovCircle.Parent = gui

local circleInner = Instance.new("Frame")
circleInner.Size = UDim2.new(1, 0, 1, 0)
circleInner.BackgroundTransparency = 0.9
circleInner.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
circleInner.BorderSizePixel = 0
circleInner.Parent = fovCircle
Instance.new("UICorner", circleInner).CornerRadius = UDim.new(1, 0)
Instance.new("UIStroke", circleInner).Color = Color3.fromRGB(255, 0, 0)

-- ============ AIMBOT CORE ============

-- Wall check
local function isBehindWall(fromPos, toPos, ignoreList)
    local direction = toPos - fromPos
    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Blacklist
    rayParams.FilterDescendantsInstances = ignoreList
    
    local rayResult = Workspace:Raycast(fromPos, direction.Unit * direction.Magnitude, rayParams)
    
    if rayResult then
        local hitPart = rayResult.Instance
        if not hitPart:IsDescendantOf(ignoreList[1]) and not hitPart:IsDescendantOf(ignoreList[2]) then
            return true
        end
    end
    return false
end

-- Tìm mục tiêu - Team check chuẩn Rivals
local function findBestTarget()
    if isDead then return nil end
    
    local char = Player.Character
    if not char then return nil end
    
    local myHead = char:FindFirstChild("Head")
    local myRoot = char:FindFirstChild("HumanoidRootPart")
    if not myHead or not myRoot then return nil end
    
    local camera = Workspace.CurrentCamera
    if not camera then return nil end
    
    local mousePos = UserInputService:GetMouseLocation()
    local bestTarget = nil
    local bestDist = fovRadius
    
    for _, p in pairs(Players:GetPlayers()) do
        if p == Player then continue end
        
        local targetChar = p.Character
        if not targetChar then continue end
        
        local hum = targetChar:FindFirstChild("Humanoid")
        if not hum or hum.Health <= 0 then continue end
        
        -- TEAM CHECK CHUẨN RIVALS:
        -- Rivals dùng Team object mặc định của Roblox
        -- Nếu team check ON và cùng Team -> bỏ qua (đồng đội)
        if teamCheck then
            if Player.Team and p.Team then
                -- So sánh Team trực tiếp (cách Rivals dùng)
                if Player.Team == p.Team then
                    continue -- Cùng team = đồng đội -> bỏ qua
                end
            end
        end
        
        local targetHead = targetChar:FindFirstChild("Head")
        local targetRoot = targetChar:FindFirstChild("HumanoidRootPart")
        if not targetHead or not targetRoot then continue end
        
        -- KIỂM TRA KHOẢNG CÁCH
        local distance = (myRoot.Position - targetRoot.Position).Magnitude
        if distance > maxDistance then
            continue
        end
        
        -- WALL CHECK
        if wallCheck and isBehindWall(myHead.Position, targetHead.Position, {char, targetChar}) then
            continue
        end
        
        local screenPos, onScreen = camera:WorldToViewportPoint(targetHead.Position)
        if not onScreen then continue end
        
        local dist = (Vector2.new(screenPos.X, screenPos.Y) - Vector2.new(mousePos.X, mousePos.Y)).Magnitude
        
        if dist < bestDist then
            bestDist = dist
            bestTarget = {head = targetHead, player = p, distance = math.floor(distance)}
        end
    end
    
    return bestTarget
end

-- ============ MAIN LOOP ============

local lastTarget = nil

RunService.RenderStepped:Connect(function()
    if not aimbotEnabled then
        fovCircle.Visible = false
        lastTarget = nil
        return
    end
    
    if isDead then
        fovCircle.Visible = false
        targetInfo.Text = "💀 ĐÃ CHẾT - CHỜ RESPAWN"
        targetInfo.TextColor3 = Color3.fromRGB(255, 0, 0)
        distanceInfo.Text = "📏 KHOẢNG CÁCH: --"
        statusLabel.Text = "💀 ĐÃ CHẾT"
        statusLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
        lastTarget = nil
        return
    end
    
    fovCircle.Visible = showFov
    statusLabel.Text = "🟢 ĐANG GHIM ĐẦU"
    statusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
    
    pcall(function()
        local target = findBestTarget()
        
        if target then
            lastTarget = target
            
            local isTeam = (Player.Team and target.player.Team and Player.Team == target.player.Team)
            local teamTag = isTeam and " [ĐỒNG ĐỘI]" or " [ĐỊCH]"
            targetInfo.Text = "🎯 " .. target.player.Name .. teamTag
            targetInfo.TextColor3 = isTeam and Color3.fromRGB(0, 150, 255) or Color3.fromRGB(0, 255, 0)
            distanceInfo.Text = "📏 KHOẢNG CÁCH: " .. target.distance .. " studs"
            
            local camera = Workspace.CurrentCamera
            if camera and target.head then
                camera.CFrame = CFrame.lookAt(camera.CFrame.Position, target.head.Position)
            end
        else
            targetInfo.Text = "🎯 KHÔNG MỤC TIÊU"
            targetInfo.TextColor3 = Color3.fromRGB(200, 200, 200)
            distanceInfo.Text = "📏 KHOẢNG CÁCH: --"
        end
    end)
end)

RunService.Stepped:Connect(function()
    if not aimbotEnabled then return end
    if isDead then return end
    if not lastTarget then return end
    
    pcall(function()
        local camera = Workspace.CurrentCamera
        if camera and lastTarget.head and lastTarget.head.Parent then
            camera.CFrame = CFrame.lookAt(camera.CFrame.Position, lastTarget.head.Position)
        end
    end)
end)

RunService.Heartbeat:Connect(function()
    if not aimbotEnabled then return end
    if isDead then return end
    if not lastTarget then return end
    
    pcall(function()
        local camera = Workspace.CurrentCamera
        if camera and lastTarget.head and lastTarget.head.Parent then
            camera.CFrame = CFrame.lookAt(camera.CFrame.Position, lastTarget.head.Position)
        end
    end)
end)

-- ============ PHÍM H ============
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.H then
        aimbotEnabled = not aimbotEnabled
        
        if aimbotEnabled then
            if isDead then
                aimbotEnabled = false
                return
            end
            toggleBtn.Text = "🎯 ĐANG GHIM (H TẮT)"
            toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
            statusLabel.Text = "🟢 ĐANG GHIM ĐẦU"
            statusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
        else
            toggleBtn.Text = "🎯 BẬT AIMBOT (H)"
            toggleBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
            statusLabel.Text = "🔴 TẮT (H)"
            statusLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
            lastTarget = nil
        end
    end
end)

-- ============ CHẾT/RESPAWN ============

Player.CharacterAdded:Connect(function(char)
    isDead = false
    lastTarget = nil
    
    local hum = char:WaitForChild("Humanoid")
    if hum then
        hum.Died:Connect(function()
            isDead = true
            lastTarget = nil
        end)
        hum.HealthChanged:Connect(function(health)
            isDead = health <= 0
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
        end)
    end
end

-- ============ GUI EVENTS ============

toggleBtn.MouseButton1Click:Connect(function()
    if not aimbotEnabled and isDead then return end
    
    aimbotEnabled = not aimbotEnabled
    
    if aimbotEnabled then
        toggleBtn.Text = "🎯 ĐANG GHIM (H TẮT)"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        statusLabel.Text = "🟢 ĐANG GHIM ĐẦU"
        statusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
    else
        toggleBtn.Text = "🎯 BẬT AIMBOT (H)"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
        statusLabel.Text = "🔴 TẮT (H)"
        statusLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
        lastTarget = nil
    end
end)

teamBtn.MouseButton1Click:Connect(function()
    teamCheck = not teamCheck
    if teamCheck then
        teamBtn.Text = "👥 TEAM: ON"
        teamBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
    else
        teamBtn.Text = "👥 TEAM: OFF"
        teamBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    end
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
    if n then
        fovRadius = math.clamp(n, 20, 800)
        fovCircle.Size = UDim2.new(0, fovRadius * 2, 0, fovRadius * 2)
        fovCircle.Position = UDim2.new(0.5, -fovRadius, 0.5, -fovRadius)
    end
    fovInput.Text = tostring(fovRadius)
    fovLabel.Text = "🔴 FOV: " .. fovRadius
end)

distInput.FocusLost:Connect(function()
    local n = tonumber(distInput.Text)
    if n then
        maxDistance = math.clamp(n, 10, 10000)
    end
    distInput.Text = tostring(maxDistance)
    distLabel.Text = "📏 MAX DIST: " .. maxDistance
end)

destroyBtn.MouseButton1Click:Connect(function()
    aimbotEnabled = false
    lastTarget = nil
    gui:Destroy()
end)

print("🔒 AIMBOT RIVALS ĐÃ SẴN SÀNG!")
print("👥 Team Check: Player.Team == p.Team (chuẩn Rivals)")
print("🩸 Khác team = ĐỊCH (ghim) | Cùng team = ĐỒNG ĐỘI (bỏ qua)")
print("⌨️ Phím H để bật/tắt")
print("🖱️ Chuột trái/phải GIỮ để kéo GUI")