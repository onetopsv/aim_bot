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
        -- KIỂM TRA LAST TARGET CÒN SỐNG KHÔNG - FIX LỖI DI CHUYỂN
        if lastTarget and not isTargetValid(lastTarget) then
            lastTarget = nil
        end
        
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
            lastTarget = nil -- XÓA LAST TARGET KHI KHÔNG TÌM THẤY MỤC TIÊU
        end
    end)
end)

-- XÓA 2 ĐOẠN NÀY ĐI (Stepped và Heartbeat) vì chúng gây lỗi giữ target cũ
-- RunService.Stepped:Connect(...) -- XÓA
-- RunService.Heartbeat:Connect(...) -- XÓA
