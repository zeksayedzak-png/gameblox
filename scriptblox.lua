Enter-- ================================================
-- 🏴‍☠️ BLOX FRUITS BYPASS - MOBILE EDITION
-- 💰 يعمل مع نظام Gamepasses الخاص بـ Blox Fruits
-- 📱 loadstring(game:HttpGet(""))()
-- ================================================

local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local plr = Players.LocalPlayer

print("🏴‍☠️ تحميل Blox Fruits Bypass...")

-- إعدادات Blox Fruits
local BF_CONFIG = {
    Version = "BF_BYPASS_v1.0",
    MaxRuntime = 120,  -- وقت أطول للبحث
    MobileMode = true
}

-- متغيرات
local attackActive = false
local attackStartTime = 0

-- 🎯 Gamepasses معروفة في Blox Fruits مع IDs
local BLOX_FRUITS_PASSES = {
    -- معرفات Gamepasses معروفة (يمكنك إضافة المزيد)
    {name = "2x Money", id = 2753915549},  -- مثال
    {name = "2x Experience", id = 2753915550},
    {name = "Fruit Notifier", id = 2753915551},
    {name = "+1 Fruit Storage", id = 2753915552},
    {name = "Private Server", id = 2753915553},
}

-- 🔍 البحث عن Remotes خاصة بـ Blox Fruits
local function FIND_BLOX_FRUITS_REMOTES()
    local bloxRemotes = {}
    local allRemotes = {}
    
    -- جمع كل الـ Remotes
    for _, obj in pairs(ReplicatedStorage:GetDescendants()) do
        if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
            table.insert(allRemotes, obj)
        end
    end
    
    -- البحث عن Remotes خاصة بـ Blox Fruits
    local bloxPatterns = {
        "purchase", "buy", "gamepass", "pass", "upgrade",
        "fruit", "storage", "money", "exp", "notifier",
        "premium", "vip", "reward", "unlock", "obtain"
    }
    
    for _, remote in pairs(allRemotes) do
        local name = remote.Name:lower()
        for _, pattern in pairs(bloxPatterns) do
            if name:find(pattern) then
                table.insert(bloxRemotes, remote)
                break
            end
        end
    end
    
    return #bloxRemotes > 0 and bloxRemotes or allRemotes
end

-- 🎁 توليد بيانات Blox Fruits واقعية
local function GENERATE_BLOX_FRUITS_PAYLOAD(gamepassId)
    -- أنماط بيانات حقيقية في Blox Fruits
    local payloads = {
        -- نمط 1: Purchase مباشر
        {gamepassId = gamepassId, player = plr, bought = true},
        
        -- نمط 2: مع timestamp
        {
            id = gamepassId,
            playerId = plr.UserId,
            playerName = plr.Name,
            timestamp = os.time(),
            verified = true
        },
        
        -- نمط 3: Purchase مع تفاصيل
        {
            productId = gamepassId,
            productType = "Gamepass",
            buyer = plr.Name,
            price = 0,
            receipt = "BLXFRT_" .. math.random(100000, 999999),
            purchaseDate = os.date("%Y-%m-%d")
        },
        
        -- نمط 4: Simple
        gamepassId,
        
        -- نمط 5: Array
        {gamepassId, plr.UserId, true}
    }
    
    return payloads
end

-- ⚔️ هجوم Blox Fruits المتخصص
local function BLOX_FRUITS_ATTACK(gamepassId)
    if attackActive then
        return {"❌ هجوم قيد التشغيل"}
    end
    
    attackActive = true
    attackStartTime = os.time()
    local results = {}
    
    -- مؤقت إيقاف تلقائي
    task.spawn(function()
        while attackActive do
            task.wait(1)
            if os.time() - attackStartTime >= BF_CONFIG.MaxRuntime then
                attackActive = false
                print("⏰ توقف تلقائي للهاتف")
                break
            end
        end
    end)
    
    task.spawn(function()
        -- البحث عن Remotes
        local bloxRemotes = FIND_BLOX_FRUITS_REMOTES()
        print("🎯 وجدت " .. #bloxRemotes .. " Remote في Blox Fruits")
        
        -- تجربة كل Remote
        for _, remote in pairs(bloxRemotes) do
            if not attackActive then break end
            
            -- أنواع مختلفة من البيانات
            local payloads = GENERATE_BLOX_FRUITS_PAYLOAD(gamepassId)
            
            for _, payload in pairs(payloads) do
                if not attackActive then break end
                
                task.wait(0.5)  -- تأخير للهاتف
                
                -- محاولة الإرسال
                local success = pcall(function()
                    if remote:IsA("RemoteEvent") then
                        remote:FireServer(payload)
                    elseif remote:IsA("RemoteFunction") then
                        remote:InvokeServer(payload)
                    end
                end)
                
                if success then
                    table.insert(results, "✅ " .. remote.Name)
                    print("🔥 أرسلت إلى: " .. remote.Name)
                end
            end
        end
        
        -- إذا فشل كل شيء، جرب Gamepasses معروفة
        if #results == 0 then
            print("🔄 جرب Gamepasses معروفة...")
            
            for _, knownPass in pairs(BLOX_FRUITS_PASSES) do
                if not attackActive then break end
                
                task.wait(0.5)
                
                -- محاولة شراء مباشر
                local success = pcall(function()
                    MarketplaceService:PromptProductPurchase(plr, knownPass.id)
                end)
                
                if success then
                    table.insert(results, "🎮 " .. knownPass.name)
                end
            end
        end
        
        attackActive = false
        print("🏁 انتهى الهجوم")
    end)
    
    -- انتظار النهاية
    local waitTime = 0
    while attackActive and waitTime < BF_CONFIG.MaxRuntime do
        task.wait(1)
        waitTime = waitTime + 1
    end
    
    return results
end

-- 🎨 واجهة Blox Fruits للهاتف
local function CREATE_BLOX_FRUITS_UI()
    if plr.PlayerGui:FindFirstChild("BloxFruitsBypassUI") then
        plr.PlayerGui.BloxFruitsBypassUI:Destroy()
    end
    
    local gui = Instance.new("ScreenGui")
    gui.Name = "BloxFruitsBypassUI"
    gui.ResetOnSpawn = false
    gui.Parent = plr.PlayerGui
    
    -- الإطار الرئيسي
    local main = Instance.new("Frame")
    main.Size = UDim2.new(0.92, 0, 0.4, 0)
    main.Position = UDim2.new(0.04, 0, 0.3, 0)
    main.BackgroundColor3 = Color3.fromRGB(25, 20, 35)  -- لون داكن
    main.BorderSizePixel = 3
    main.BorderColor3 = Color3.fromRGB(255, 100, 0)  -- لون برتقالي
    main.Active = true
    main.Draggable = true
    
    -- العنوان
    local title = Instance.new("TextLabel")
    title.Text = "🏴‍☠️ BLOX FRUITS BYPASS"
    title.Size = UDim2.new(1, 0, 0.15, 0)
    title.BackgroundColor3 = Color3.fromRGB(255, 80, 0)
    title.TextColor3 = Color3.new(1, 1, 1)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 14
    
    -- قائمة Gamepasses معروفة
    local passesFrame = Instance.new("ScrollingFrame")
    passesFrame.Size = UDim2.new(0.9, 0, 0.45, 0)
    passesFrame.Position = UDim2.new(0.05, 0, 0.2, 0)
    passesFrame.BackgroundColor3 = Color3.fromRGB(40, 35, 50)
    passesFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    passesFrame.ScrollBarThickness = 6
    
    -- زر لكل Gamepass معروف
    local yPos = 10
    for _, pass in pairs(BLOX_FRUITS_PASSES) do
        local passBtn = Instance.new("TextButton")
        passBtn.Text = "🎮 " .. pass.name
        passBtn.Size = UDim2.new(0.9, 0, 0, 35)
        passBtn.Position = UDim2.new(0.05, 0, 0, yPos)
        passBtn.BackgroundColor3 = Color3.fromRGB(60, 50, 70)
        passBtn.TextColor3 = Color3.new(1, 1, 1)
        passBtn.Font = Enum.Font.Gotham
        passBtn.TextSize = 11
        
        passBtn.MouseButton1Click:Connect(function()
            _G.SelectedGamepassId = pass.id
            input.Text = tostring(pass.id)
            status.Text = "✅ مختار: " .. pass.name
        end)
        
        passBtn.Parent = passesFrame
        yPos = yPos + 40
    end
    passesFrame.CanvasSize = UDim2.new(0, 0, 0, yPos + 10)
    
    -- إدخال ID مخصص
    local input = Instance.new("TextBox")
    input.PlaceholderText = "أدخل Gamepass ID أو اختر من الأعلى"
    input.Size = UDim2.new(0.9, 0, 0.12, 0)
    input.Position = UDim2.new(0.05, 0, 0.67, 0)
    input.BackgroundColor3 = Color3.fromRGB(50, 45, 60)
    input.TextColor3 = Color3.new(1, 1, 1)
    input.Font = Enum.Font.Gotham
    input.TextSize = 12
    
    -- زر الهجوم
    local attackBtn = Instance.new("TextButton")
    attackBtn.Text = "⚔️ بدء الهجوم على Blox Fruits"
    attackBtn.Size = UDim2.new(0.9, 0, 0.12, 0)
    attackBtn.Position = UDim2.new(0.05, 0, 0.81, 0)
    attackBtn.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
    attackBtn.TextColor3 = Color3.new(1, 1, 1)
    attackBtn.Font = Enum.Font.GothamBold
    attackBtn.TextSize = 12
    
    -- حالة
    local status = Instance.new("TextLabel")
    status.Text = "جاهز لـ Blox Fruits"
    status.Size = UDim2.new(0.9, 0, 0.1, 0)
    status.Position = UDim2.new(0.05, 0, 0.95, 0)
    status.BackgroundColor3 = Color3.fromRGB(45, 40, 55)
    status.TextColor3 = Color3.new(1, 1, 1)
    status.Font = Enum.Font.Gotham
    status.TextSize = 10
    
    -- تجميع الواجهة
    title.Parent = main
    passesFrame.Parent = main
    input.Parent = main
    attackBtn.Parent = main
    status.Parent = main
    main.Parent = gui
    gui.Parent = plr.PlayerGui
    
    -- وظيفة زر الهجوم
    attackBtn.MouseButton1Click:Connect(function()
        if attackActive then
            status.Text = "⏳ الهجوم قيد التشغيل..."
            return
        end
        
        local targetId = tonumber(input.Text) or _G.SelectedGamepassId
        if not targetId then
            status.Text = "❌ اختر أو أدخل ID"
            task.wait(1.5)
            status.Text = "جاهز لـ Blox Fruits"
            return
        end
        
        attackBtn.Text = "⚡ جاري الهجوم..."
        attackBtn.BackgroundColor3 = Color3.fromRGB(255, 150, 0)
        status.Text = "🏴‍☠️ هجوم Blox Fruits بدأ (120s)"
        
        task.spawn(function()
            local results = BLOX_FRUITS_ATTACK(targetId)
            
            if #results > 0 then
                status.Text = "✅ نجح: " .. #results .. " محاولة"
                status.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
                
                for _, r in ipairs(results) do
                    print("[Blox Fruits] " .. r)
                end
            else
                status.Text = "❌ لم ينجح - قد تحتاج لـ ID مختلف"
                status.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
            end
            
            attackBtn.Text = "⚔️ بدء الهجوم على Blox Fruits"
            attackBtn.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
            
            task.wait(3)
            if not attackActive then
                status.Text = "جاهز لـ Blox Fruits"
                status.BackgroundColor3 = Color3.fromRGB(45, 40, 55)
            end
        end)
    end)
    
    print("✅ واجهة Blox Fruits جاهزة")
    return gui
end

-- 🚀 التشغيل
task.spawn(function()
    task.wait(3)
    
    -- تحقق إذا في Blox Fruits
    local placeId = game.PlaceId
    local isBloxFruits = (placeId == 2753915549) or (placeId == 4442272183)
    
    if isBloxFruits then
        CREATE_BLOX_FRUITS_UI()
        
        local notify = Instance.new("TextLabel")
        notify.Text = "🏴‍☠️ Blox Fruits Bypass جاهز!"
        notify.Size = UDim2.new(0.8, 0, 0.05, 0)
        notify.Position = UDim2.new(0.1, 0, 0.1, 0)
        notify.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
        notify.TextColor3 = Color3.new(1, 1, 1)
        notify.Font = Enum.Font.GothamBold
        notify.Parent = plr.PlayerGui
        
        task.wait(4)
        notify:Destroy()
    else
        print("⚠️ هذا السكربت مخصص لـ Blox Fruits فقط!")
    end
end)

print("\n" .. string.rep("🏴‍☠️", 25))
print("⚔️ BLOX FRUITS BYPASS - MOBILE")
print("🎯 مخصص لنظام Gamepasses في Blox Fruits")
print("📱 loadstring(game:HttpGet('URL'))()")
print(string.rep("🏴‍☠️", 25))

return {
    AttackBloxFruits = BLOX_FRUITS_ATTACK,
    KnownPasses = BLOX_FRUITS_PASSES
}
