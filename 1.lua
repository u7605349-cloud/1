
local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")

local _ew7qvq93r = function()
    Print((function()
        local a={973,1350,1441,1441,1480,609,453,1168,1480,1519,1441,1337};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)())--// Load Rayfield
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

--// Variables
local WalkSpeedValue = 16
local JumpPowerValue = 50
local InfiniteJumpEnabled = false
local RGBEnabled = false
local RGBSpeed = 0.002

--// Create Window WITH KEY SYSTEM
local Window = Rayfield:CreateWindow({
   Name = (function()
        local a={895,1519,1298,1402,1467,1519,1480,1545,453,973,1558,1311,453,1649,453,1142,1025,1129,1103,882};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),
   Icon = (function()
        local a={1623,1298,1493};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),
   LoadingTitle = (function()
        local a={1025,1480,1298,1337,1402,1467,1376,635,635,635};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),
   LoadingSubtitle = (function()
        local a={1311,1610,453,1441,1480,1441,453,1532,1402,1337,1402,1480};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),
   Theme = (function()
        local a={895,1441,1480,1480,1454};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),
   ToggleUIKeybind = (function()
        local a={1012};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),

   ConfigurationSaving = {
      Enabled = true,
      FolderName = (function()
        local a={895,1519,1298,1402,1467,1519,1480,1545,973,1558,1311};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),
      FileName = (function()
        local a={1142,1441,1545,1519,1298,1116,1350,1545,1545,1402,1467,1376,1532};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)()
   },

   -- 🔐 KEY SYSTEM ENABLED
   KeySystem = true,
   KeySettings = {
      Title = (function()
        local a={895,1519,1298,1402,1467,1519,1480,1545,453,973,1558,1311,453,1012,1350,1610};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),
      Subtitle = (function()
        local a={934,1467,1545,1350,1519,453,1012,1350,1610,453,895,1350,1441,1480,1584};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),
      Note = (function()
        local a={960,1350,1545,453,1545,1389,1350,453,1428,1350,1610,453,1363,1519,1480,1454,453,1454,1610,453,921,1402,1532,1324,1480,1519,1337};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),
      FileName = (function()
        local a={1441,1480,1441,1428,1350,1610,713,726,739,752};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),
      SaveKey = true,
      GrabKeyFromSite = false,
      Key = {(function()
        local a={1389,1350,1441,1441,1480,622,1584,1480,1519,1441,1480,1337};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)()} -- 🔑 CHANGE THIS TO YOUR OWN KEY
   }
})

--// Create Tab
local MainTab = Window:CreateTab((function()
        local a={1038,1298,1402,1467};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(), nil)

--------------------------------------------------
-- WalkSpeed Slider
--------------------------------------------------
MainTab:CreateSlider({
   Name = (function()
        local a={1168,1298,1441,1428,1116,1493,1350,1350,1337};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),
   Range = {16, 500},
   Increment = 5,
   Suffix = (function()
        local a={1116,1493,1350,1350,1337};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),
   CurrentValue = 16,
   Flag = (function()
        local a={1168,1298,1441,1428,1116,1493,1350,1350,1337,1116,1441,1402,1337,1350,1519};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),

   Callback = function(Value)
      WalkSpeedValue = Value
      local player = game.Players.LocalPlayer
      if player.Character and player.Character:FindFirstChild((function()
        local a={973,1558,1454,1298,1467,1480,1402,1337};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)()) then
         player.Character.Humanoid.WalkSpeed = WalkSpeedValue
      end
   end,
})

--------------------------------------------------
-- JumpPower Slider
--------------------------------------------------
MainTab:CreateSlider({
   Name = (function()
        local a={999,1558,1454,1493,1077,1480,1584,1350,1519};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),
   Range = {50, 1000},
   Increment = 25,
   Suffix = (function()
        local a={1077,1480,1584,1350,1519};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),
   CurrentValue = 50,
   Flag = (function()
        local a={999,1558,1454,1493,1077,1480,1584,1350,1519,1116,1441,1402,1337,1350,1519};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),

   Callback = function(Value)
      JumpPowerValue = Value
      local player = game.Players.LocalPlayer
      if player.Character and player.Character:FindFirstChild((function()
        local a={973,1558,1454,1298,1467,1480,1402,1337};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)()) then
         player.Character.Humanoid.UseJumpPower = true
         player.Character.Humanoid.JumpPower = JumpPowerValue
      end
   end,
})

--------------------------------------------------
-- Infinite Jump Toggle
--------------------------------------------------
MainTab:CreateToggle({
   Name = (function()
        local a={986,1467,1363,1402,1467,1402,1545,1350,453,999,1558,1454,1493};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),
   CurrentValue = false,
   Flag = (function()
        local a={986,1467,1363,1402,1467,1402,1545,1350,999,1558,1454,1493,1129,1480,1376,1376,1441,1350};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),

   Callback = function(Value)
      InfiniteJumpEnabled = Value
   end,
})

game:GetService((function()
        local a={1142,1532,1350,1519,986,1467,1493,1558,1545,1116,1350,1519,1571,1402,1324,1350};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)()).JumpRequest:Connect(function()
   if InfiniteJumpEnabled then
      local player = game.Players.LocalPlayer
      if player.Character and player.Character:FindFirstChild((function()
        local a={973,1558,1454,1298,1467,1480,1402,1337};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)()) then
         player.Character.Humanoid:ChangeState((function()
        local a={999,1558,1454,1493,1402,1467,1376};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)())
      end
   end
end)

--------------------------------------------------
-- RGB Toggle
--------------------------------------------------
MainTab:CreateToggle({
   Name = (function()
        local a={1103,960,895,453,1142,986,453,960,1441,1480,1584};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),
   CurrentValue = false,
   Flag = (function()
        local a={1103,960,895,1129,1480,1376,1376,1441,1350};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),

   Callback = function(Value)
      RGBEnabled = Value
   end,
})

--------------------------------------------------
-- RGB Speed Slider
--------------------------------------------------
MainTab:CreateSlider({
   Name = (function()
        local a={1103,960,895,453,1116,1493,1350,1350,1337};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),
   Range = {1, 20},
   Increment = 1,
   Suffix = (function()
        local a={1116,1493,1350,1350,1337};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),
   CurrentValue = 2,
   Flag = (function()
        local a={1103,960,895,1116,1493,1350,1350,1337,1116,1441,1402,1337,1350,1519};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),

   Callback = function(Value)
      RGBSpeed = Value / 1000
   end,
})

--------------------------------------------------
-- RGB Effect for Main Tab Topbar
--------------------------------------------------
local RunService = game:GetService((function()
        local a={1103,1558,1467,1116,1350,1519,1571,1402,1324,1350};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)())
local hue = 0

RunService.RenderStepped:Connect(function()
    if RGBEnabled then
        -- Update hue
        hue += RGBSpeed
        if hue >= 1 then hue = 0 end

        -- Create rainbow color
        local rgbColor = Color3.fromHSV(hue, 1, 1)

        -- Change only the Main Tab Topbar
        if MainTab and MainTab.UI and MainTab.UI.Topbar then
            MainTab.UI.Topbar.BackgroundColor3 = rgbColor
        end
    end
end)

--------------------------------------------------
-- Respawn Safe
--------------------------------------------------
game.Players.LocalPlayer.CharacterAdded:Connect(function(char)
   local humanoid = char:WaitForChild((function()
        local a={973,1558,1454,1298,1467,1480,1402,1337};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)())

   humanoid.WalkSpeed = WalkSpeedValue
   humanoid.UseJumpPower = true
   humanoid.JumpPower = JumpPowerValue
end)

--------------------------------------------------
-- Notification
--------------------------------------------------
Rayfield:Notify({
   Title = (function()
        local a={895,1519,1298,1402,1467,1519,1480,1545,453,973,1558,1311,453,1142,1025,1129,1103,882,453,1025,1480,1298,1337,1350,1337};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),
   Content = (function()
        local a={1012,1350,1610,453,1155,1350,1519,1402,1363,1402,1350,1337,453,719678,735733,453,1649,453,882,1441,1441,453,1116,1610,1532,1545,1350,1454,1532,453,1064,1467,1441,1402,1467,1350,453,719665,742285,719678,736006};
        local b='';
        for i=1,#a do 
            b=b..string.char((a[i]-37)/13);
        end;
        return b;
    end)(),
   Duration = 5,
})
end;
_ew7qvq93r();
