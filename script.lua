local Window = Library.CreateLib("TITLE", "DarkTheme")
local Tab = Window:NewTab("TabName")
local Section = Tab:NewSection("Walkspeed")

Section:NewToggle("ToggleText", "ToggleInfo", function(state)
    if state then
        print("Toggle On")
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 100
    else
        print("Toggle Off")
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 20
    end
end)

Section:NewTextBox("TextboxText", "TextboxInfo", function(txt)
    -- แนะนำให้ใส่ tonumber() ครอบ txt ไว้ เพื่อแปลงข้อความจากช่องพิมพ์ให้กลายเป็นตัวเลขที่ระบบต้องการ
    local speed = tonumber(txt)
    if speed then
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = speed
    end
end) -- <- เพิ่ม ) ปิดตรงนี้ให้ถูกต้องเรียบร้อยครับ
