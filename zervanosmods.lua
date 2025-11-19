-- ZERVANOSMODS v5.1 
-- CREATED BY LANGITDEV

local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

-- LOAD EXTERNAL LIBRARIES
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- CREATE MAIN WINDOW
local Window = Rayfield:CreateWindow({
   Name = "🎮 ZervanosMods v5.1 - ULTRA SPEED",
   LoadingTitle = "ZervanosMods by LangitDev",
   LoadingSubtitle = "Loading Ultra Speed Features...",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "ZervanosMods",
      FileName = "Config"
   },
   Discord = {
      Enabled = false,
      Invite = "noinvite",
      RememberJoins = true
   },
   KeySystem = false,
   KeySettings = {
      Title = "ZervanosMods",
      Subtitle = "Key System",
      Note = "No Key Required",
      FileName = "Key",
      SaveKey = true,
      GrabKeyFromSite = false,
   }
})

-- MAIN TAB - AUTO FARM
local FarmTab = Window:CreateTab("🤖 Auto Farm", "rbxassetid://4483345998")
local FarmSection = FarmTab:CreateSection("Auto Farming Features")

local AutoTapToggle = FarmTab:CreateToggle({
   Name = "🔘 Auto Tap / Click",
   CurrentValue = false,
   Flag = "AutoTap",
   Callback = function(Value)
       getgenv().AutoTap = Value
       if Value then
           coroutine.wrap(function()
               while getgenv().AutoTap do
                   task.wait(0.08) -- SUPER FAST TAPPING
                   pcall(function()
                       -- MULTIPLE EVENT TRY FOR COMPATIBILITY
                       game:GetService("ReplicatedStorage").ClickEvent:FireServer()
                       game:GetService("ReplicatedStorage").TapEvent:FireServer()
                       game:GetService("ReplicatedStorage").Click:FireServer("Tap")
                       game:GetService("ReplicatedStorage").Events.Tap:FireServer()
                       game:GetService("ReplicatedStorage").FarmEvent:FireServer()
                   end)
               end
           end)()
       end
   end,
})

local AutoFishToggle = FarmTab:CreateToggle({
   Name = "🎣 Auto Fishing",
   CurrentValue = false,
   Flag = "AutoFish", 
   Callback = function(Value)
       getgenv().AutoFish = Value
       if Value then
           coroutine.wrap(function()
               while getgenv().AutoFish do
                   task.wait(1.5) -- FASTER FISHING CYCLE
                   pcall(function()
                       -- FISHING CYCLE
                       game:GetService("ReplicatedStorage").FishingEvent:FireServer("Cast")
                       task.wait(2) -- SHORTER WAIT TIME
                       game:GetService("ReplicatedStorage").FishingEvent:FireServer("Reel")
                   end)
               end
           end)()
       end
   end,
})

local AutoSecretToggle = FarmTab:CreateToggle({
   Name = "💎 Auto Collect Secrets",
   CurrentValue = false,
   Flag = "AutoSecret",
   Callback = function(Value)
       getgenv().AutoSecret = Value
       if Value then
           coroutine.wrap(function()
               while getgenv().AutoSecret do
                   task.wait(0.8) -- FASTER COLLECTION
                   pcall(function()
                       for _, obj in pairs(workspace:GetDescendants()) do
                           if not getgenv().AutoSecret then break end
                           local name = obj.Name:lower()
                           if name:find("chest") or name:find("treasure") or name:find("secret") or name:find("coin") or name:find("reward") then
                               if obj:IsA("Part") and Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
                                   -- INSTANT TELEPORT & COLLECT
                                   local hrp = Player.Character.HumanoidRootPart
                                   local originalPos = hrp.CFrame
                                   
                                   hrp.CFrame = obj.CFrame
                                   task.wait(0.2) -- FASTER INTERACTION
                                   
                                   -- TRY MULTIPLE COLLECT METHODS
                                   game:GetService("ReplicatedStorage").CollectEvent:FireServer(obj.Name)
                                   game:GetService("ReplicatedStorage").Events.Collect:FireServer(obj)
                                   firetouchinterest(hrp, obj, 0)
                                   firetouchinterest(hrp, obj, 1)
                                   
                                   task.wait(0.2)
                                   hrp.CFrame = originalPos
                               end
                           end
                       end
                   end)
               end
           end)()
       end
   end,
})

-- ULTRA SPEED TAB
local SpeedTab = Window:CreateTab("⚡ Auto Cepat", "rbxassetid://4483345998")
local SpeedSection = SpeedTab:CreateSection("Ultra Fast Fishing & Farming")

local UltraFishToggle = SpeedTab:CreateToggle({
   Name = "🚀 Ultra Fast Fishing",
   CurrentValue = false,
   Flag = "UltraFish",
   Callback = function(Value)
       getgenv().UltraFish = Value
       if Value then
           coroutine.wrap(function()
               while getgenv().UltraFish do
                   task.wait(0.3) -- EXTREME SPEED
                   pcall(function()
                       -- INSTANT FISHING - NO WAIT TIME
                       game:GetService("ReplicatedStorage").FishingEvent:FireServer("Cast")
                       task.wait(0.1)
                       game:GetService("ReplicatedStorage").FishingEvent:FireServer("Reel")
                       
                       -- TRY ALTERNATIVE EVENTS
                       game:GetService("ReplicatedStorage").Fish:InvokeServer()
                       game:GetService("ReplicatedStorage").RemoteEvent:FireServer("Fish")
                   end)
               end
           end)()
       end
   end,
})

local InstantTapToggle = SpeedTab:CreateToggle({
   Name = "💨 Instant Auto Tap",
   CurrentValue = false,
   Flag = "InstantTap",
   Callback = function(Value)
       getgenv().InstantTap = Value
       if Value then
           coroutine.wrap(function()
               while getgenv().InstantTap do
                   task.wait(0.05) -- EXTREMELY FAST
                   pcall(function()
                       -- SPAM ALL POSSIBLE TAP EVENTS
                       for i = 1, 5 do  -- MULTIPLE FIRES PER CYCLE
                           game:GetService("ReplicatedStorage").ClickEvent:FireServer()
                           game:GetService("ReplicatedStorage").TapEvent:FireServer()
                       end
                   end)
               end
           end)()
       end
   end,
})

local FastTravelToggle = SpeedTab:CreateToggle({
   Name = "🌪️ Fast Travel Collect",
   CurrentValue = false,
   Flag = "FastTravel",
   Callback = function(Value)
       getgenv().FastTravel = Value
       if Value then
           coroutine.wrap(function()
               while getgenv().FastTravel do
                   task.wait(0.5)
                   pcall(function()
                       local character = Player.Character
                       if not character then return end
                       local hrp = character:FindFirstChild("HumanoidRootPart")
                       if not hrp then return end
                       
                       -- COLLECT ALL NEARBY ITEMS FAST
                       for _, obj in pairs(workspace:GetDescendants()) do
                           if not getgenv().FastTravel then break end
                           if obj:IsA("Part") then
                               local name = obj.Name:lower()
                               if name:find("coin") or name:find("reward") or name:find("item") or name:find("orb") then
                                   -- INSTANT TELEPORT WITHOUT RETURN
                                   hrp.CFrame = obj.CFrame
                                   task.wait(0.1)
                               end
                           end
                       end
                   end)
               end
           end)()
       end
   end,
})

-- QUEST TAB
local QuestTab = Window:CreateTab("📜 Auto Quest", "rbxassetid://4483345998")
local QuestSection = QuestTab:CreateSection("Quest Automation")

local GhostfinToggle = QuestTab:CreateToggle({
   Name = "👻 Auto Ghostfin Rod Quest",
   CurrentValue = false,
   Flag = "AutoGhostfin",
   Callback = function(Value)
       getgenv().AutoGhostfin = Value
       if Value then
           coroutine.wrap(function()
               while getgenv().AutoGhostfin do
                   task.wait(3) -- FASTER QUEST COMPLETION
                   pcall(function()
                       -- QUEST COMPLETION LOGIC
                       game:GetService("ReplicatedStorage").QuestEvent:FireServer("Ghostfin Rod", "Complete")
                       game:GetService("ReplicatedStorage").Events.Quest:FireServer("ClaimReward")
                       game:GetService("ReplicatedStorage").RemoteEvent:FireServer("CompleteQuest", "Ghostfin Rod")
                   end)
               end
           end)()
       end
   end,
})

local ElementRodToggle = QuestTab:CreateToggle({
   Name = "⚡ Auto Element Rod Quest", 
   CurrentValue = false,
   Flag = "AutoElementRod",
   Callback = function(Value)
       getgenv().AutoElementRod = Value
       if Value then
           coroutine.wrap(function()
               while getgenv().AutoElementRod do
                   task.wait(3) -- FASTER QUEST COMPLETION
                   pcall(function()
                       game:GetService("ReplicatedStorage").QuestEvent:FireServer("Element Rod", "Complete")
                       game:GetService("ReplicatedStorage").Events.Quest:FireServer("ClaimReward")
                       game:GetService("ReplicatedStorage").RemoteEvent:FireServer("CompleteQuest", "Element Rod")
                   end)
               end
           end)()
       end
   end,
})

local FastQuestToggle = QuestTab:CreateToggle({
   Name = "🔥 Instant Quest Completer",
   CurrentValue = false,
   Flag = "FastQuest",
   Callback = function(Value)
       getgenv().FastQuest = Value
       if Value then
           coroutine.wrap(function()
               while getgenv().FastQuest do
                   task.wait(1) -- ULTRA FAST QUEST
                   pcall(function()
                       -- COMPLETE ALL QUEST TYPES
                       local quests = {
                           "Ghostfin Rod", "Element Rod", "Golden Rod", 
                           "Mythical Rod", "Legendary Rod", "Special Quest"
                       }
                       
                       for _, quest in pairs(quests) do
                           game:GetService("ReplicatedStorage").QuestEvent:FireServer(quest, "Complete")
                           game:GetService("ReplicatedStorage").Events.Quest:FireServer("ClaimReward")
                       end
                   end)
               end
           end)()
       end
   end,
})

-- TELEPORT TAB
local TeleportTab = Window:CreateTab("🚀 Teleport", "rbxassetid://4483345998")
local TeleportSection = TeleportTab:CreateSection("Location Teleport")

TeleportTab:CreateButton({
   Name = "🏠 Teleport to Base",
   Callback = function()
       pcall(function()
           if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
               Player.Character.HumanoidRootPart.CFrame = CFrame.new(0, 10, 0)
           end
       end)
   end,
})

TeleportTab:CreateButton({
   Name = "🎣 Teleport to Best Fishing Spot",
   Callback = function()
       pcall(function()
           if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
               Player.Character.HumanoidRootPart.CFrame = CFrame.new(100, 5, 50)
           end
       end)
   end,
})

TeleportTab:CreateButton({
   Name = "💎 Teleport to Secret Area",
   Callback = function()
       pcall(function()
           if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
               Player.Character.HumanoidRootPart.CFrame = CFrame.new(-200, 15, -100)
           end
       end)
   end,
})

TeleportTab:CreateButton({
   Name = "⚡ Instant Treasure Room",
   Callback = function()
       pcall(function()
           if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
               Player.Character.HumanoidRootPart.CFrame = CFrame.new(150, -5, 200)
           end
       end)
   end,
})

-- VISUAL TAB
local VisualTab = Window:CreateTab("👁️ Visual", "rbxassetid://4483345998")
local VisualSection = VisualTab:CreateSection("Visual Enhancements")

local ESPToggle = VisualTab:CreateToggle({
   Name = "🔮 ESP - Show Secrets",
   CurrentValue = false,
   Flag = "ESP",
   Callback = function(Value)
       getgenv().ESPEnabled = Value
       if Value then
           coroutine.wrap(function()
               while getgenv().ESPEnabled do
                   task.wait(1) -- FASTER ESP UPDATE
                   pcall(function()
                       for _, obj in pairs(workspace:GetDescendants()) do
                           if not getgenv().ESPEnabled then break end
                           local name = obj.Name:lower()
                           if name:find("chest") or name:find("treasure") or name:find("secret") or name:find("coin") or name:find("reward") then
                               if obj:IsA("Part") and not obj:FindFirstChild("ZervanosESP") then
                                   local highlight = Instance.new("Highlight")
                                   highlight.Name = "ZervanosESP"
                                   highlight.FillColor = Color3.fromRGB(255, 215, 0)
                                   highlight.OutlineColor = Color3.fromRGB(255, 255, 0)
                                   highlight.FillTransparency = 0.3
                                   highlight.Parent = obj
                               end
                           end
                       end
                   end)
               end
           end)()
       else
           -- CLEAR ESP
           pcall(function()
               for _, obj in pairs(workspace:GetDescendants()) do
                   if obj:FindFirstChild("ZervanosESP") then
                       obj.ZervanosESP:Destroy()
                   end
               end
           end)
       end
   end,
})

-- PLAYER TAB
local PlayerTab = Window:CreateTab("👤 Player", "rbxassetid://4483345998")
local PlayerSection = PlayerTab:CreateSection("Player Modifications")

local WalkSpeedSlider = PlayerTab:CreateSlider({
   Name = "Walk Speed",
   Range = {16, 200}, -- HIGHER MAX SPEED
   Increment = 1,
   Suffix = "studs",
   CurrentValue = 16,
   Flag = "WalkSpeed",
   Callback = function(Value)
       pcall(function()
           if Player.Character and Player.Character:FindFirstChild("Humanoid") then
               Player.Character.Humanoid.WalkSpeed = Value
           end
       end)
   end,
})

local JumpPowerSlider = PlayerTab:CreateSlider({
   Name = "Jump Power", 
   Range = {50, 300}, -- HIGHER JUMP
   Increment = 1,
   Suffix = "power",
   CurrentValue = 50,
   Flag = "JumpPower",
   Callback = function(Value)
       pcall(function()
           if Player.Character and Player.Character:FindFirstChild("Humanoid") then
               Player.Character.Humanoid.JumpPower = Value
           end
       end)
   end,
})

-- ANTI AFK
local AntiAFKToggle = PlayerTab:CreateToggle({
   Name = "🛡️ Anti AFK System",
   CurrentValue = true,
   Flag = "AntiAFK",
   Callback = function(Value)
       if Value then
           pcall(function()
               local VirtualUser = game:GetService("VirtualUser")
               game:GetService("Players").LocalPlayer.Idled:connect(function()
                   VirtualUser:CaptureController()
                   VirtualUser:ClickButton2(Vector2.new())
               end)
           end)
       end
   end,
})

-- CREDITS TAB
local CreditsTab = Window:CreateTab("📝 Credits", "rbxassetid://4483345998")
CreditsTab:CreateLabel("ZervanosMods v5.1 - ULTRA SPEED")
CreditsTab:CreateLabel("Created by: LangitDev")
CreditsTab:CreateLabel("Inspired by: ViKai-HUB")
CreditsTab:CreateLabel("Shadow Core Enhanced")
CreditsTab:CreateLabel("Ultra Speed Technology")

-- LOAD NOTIFICATION
Rayfield:Notify({
   Title = "ZervanosMods Loaded",
   Content = "v5.1 ULTRA SPEED by LangitDev - Max Velocity!",
   Duration = 6.5,
   Image = 4483362458,
})

print("🎮 ZervanosMods v5.1 ULTRA SPEED Loaded!")
print("⚡ Featuring Instant Fishing & Fast Farming")
print("💨 Maximum Velocity Activated!")

-- AUTO SETUP ANTI AFK
pcall(function()
   local VirtualUser = game:GetService("VirtualUser")
   game:GetService("Players").LocalPlayer.Idled:connect(function()
       VirtualUser:CaptureController()
       VirtualUser:ClickButton2(Vector2.new())
   end)
end)
