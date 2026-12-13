-- ============================================================
-- DovEn529 Enhanced — Usage Examples (Beta)
-- استدعاء المكتبة:
-- local redzlib = loadstring(game:HttpGet("..."))()
-- ============================================================

-- 1) Glow
local g = redzlib.CreateGlow(myFrame, Color3.fromRGB(0,255,136), 0.6, 1.5)

-- 2) Ripple (تلقائي داخل CreateButton، أو thủ công)
redzlib.CreateRipple(myButton, UDim2.fromScale(0.5,0.5))

-- 3) Tooltip
redzlib.CreateTooltip(myButton, "انقر لتفعيل")

-- 4) Badge
redzlib.CreateBadge(myButton, "3", Color3.fromRGB(255,51,102))

-- 5) Spinner
local sp = redzlib.CreateSpinner(myFrame, 24, Color3.fromRGB(0,255,136))

-- 6) Progress
local bar, fill = redzlib.CreateProgress(myFrame, 60, 100, Color3.fromRGB(0,255,136))
-- تحديث: fill.Size = UDim2.fromScale(0.8,1)

-- 7) Toggle
local tog, getState = redzlib.CreateToggle(myFrame, false, function(state)
    print("Toggle:", state)
end)

-- 8) Slider
redzlib.CreateSlider(myFrame, 0, 100, 50, function(val)
    print("Value:", val)
end)

-- 9) Tabs
local tabs, pages = redzlib.CreateTabs(myFrame, {
    { name = "Home", build = function(p) print("home page") end },
    { name = "Settings", build = function(p) print("settings page") end },
})

-- 10) Toast
redzlib.CreateToast("تم الحفظ بنجاح!", "success", 3)
redzlib.CreateToast("خطأ في الاتصال", "error", 4)
redzlib.CreateToast("تحذير", "warning", 3)
redzlib.CreateToast("معلومات", "info", 3)

-- 11) Modal
local modal, close = redzlib.CreateModal("تأكيد", nil, function() print("closed") end)

-- 12) Dropdown
redzlib.CreateDropdown(myFrame, {"خيار 1","خيار 2","خيار 3"}, function(sel)
    print("Selected:", sel)
end)

-- 13) Accordion
redzlib.CreateAccordion(myFrame, {
    { title = "قسم 1", height = 80, content = myContentFrame },
    { title = "قسم 2", height = 60, content = myContentFrame2 },
})

-- 14) Skeleton
redzlib.CreateSkeleton(myFrame, 200, 14)

-- 15) ContextMenu (right-click)
redzlib.CreateContextMenu(myFrame, {
    { label = "نسخ", callback = function() end },
    { label = "حذف", callback = function() end },
})

-- 16) Avatar Button + Dev Team Panel
redzlib.CreateAvatarButton(myFrame, "rbxassetid://123", "Redz", "Lead Dev", function()
    print("Redz clicked")
end)

redzlib.CreateDevTeamPanel(myFrame, {
    { name = "Redz", role = "Lead Dev", img = "rbxassetid://1", cb = function() end },
    { name = "Zed", role = "UI/UX", img = "rbxassetid://2", cb = function() end },
    { name = "Nova", role = "Backend", img = "rbxassetid://3", cb = function() end },
    { name = "Kilo", role = "QA", img = "rbxassetid://4", cb = function() end },
})

-- 17) Particle System
redzlib.ParticleSystem:Spawn(myFrame, {
    count = 30,
    color = Color3.fromRGB(0,255,136),
    lifetime = 1.2,
    speed = 100,
    size = 4,
    gravity = 50,
    origin = UDim2.fromScale(0.5,0.5),
})

-- 18) Magnetic hover
redzlib.EnableMagnetic(myButton, 0.2)

-- 19) Animated stroke (energy border)
redzlib.EnableAnimatedStroke(myFrame, Color3.fromRGB(0,255,136))

-- 20) Pulse glow
redzlib.EnablePulseGlow(myFrame, Color3.fromRGB(0,255,136))

-- 21) Enhanced Button (variants + states)
local btn = redzlib.CreateButton(myFrame, {
    text = "حفظ",
    variant = "neon",   -- solid/outline/ghost/gradient/neon
    size = "md",        -- sm/md/lg/icon
    leftIcon = "rbxassetid://10734923549",
    onClick = function() print("clicked") end,
})
btn:SetLoading(true)   -- يظهر spinner
btn:SetSuccess()       -- ✓ зелёный
btn:SetError()         -- ✗ красный + shake

-- ============================================================
-- ملاحظة: استبدل myFrame / myButton بعناصرك الفعلية.
-- ============================================================
