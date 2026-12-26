local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()


    -- Window --

    local Window = Rayfield:CreateWindow({
        Name = "RBLXLOL",
        Icon = "code-xml", -- Icon in Topbar. Can use Lucide Icons (string) or Roblox Image (number). 0 to use no icon (default).
        LoadingTitle = "RBLXLOL",
        LoadingSubtitle = "by NoxDivina",
        Theme = "Default", -- Check https://docs.sirius.menu/rayfield/configuration/themes

        DisableRayfieldPrompts = false,
        DisableBuildWarnings = false, -- Prevents Rayfield from warning when the script has a version mismatch with the interface

        ConfigurationSaving = {
           Enabled = true,
           FolderName = "RBLXLOL-Cfg", -- Create a custom folder for your hub/game
           FileName = "RBLXLOL-Hub"
        },

        Discord = {
           Enabled = false, -- Prompt the user to join your Discord server if their executor supports it
           Invite = "noinvitelink", -- The Discord invite code, do not include discord.gg/. E.g. discord.gg/ ABCD would be ABCD
           RememberJoins = true -- Set this to false to make them join the discord every time they load it up
        },

        KeySystem = true, -- Set this to true to use our key system
        KeySettings = {
           Title = "KeySys",
           Subtitle = "Key System",
           Note = "You can find the key at github.com/NoxDivina/RBLXLOL", -- Use this to tell the user how to get a key
           FileName = "RblxLOLKey", -- It is recommended to use something unique as other scripts using Rayfield may overwrite your key file
           SaveKey = true, -- The user's key will be saved, but if you change the key, they will be unable to use your script
           GrabKeyFromSite = false, -- If this is true, set Key below to the RAW site you would like Rayfield to get the key from
           Key = {"Tempus finitum est, sapienter utere"} -- List of keys that will be accepted by the system, can be RAW file links (pastebin, github etc) or simple strings ("hello","key22")
        }
     })

     -- Tabs --

     local Tab = Window:CreateTab("Simple Scripts", "file-code-2") -- Title, Image
     local Tab2 = Window:CreateTab("Advanced Scripts", "terminal") -- Title, Image
     local Tab3 = Window:CreateTab("Troll Scripts", "skull") -- Title, Image
     local Tab4 = Window:CreateTab("Keybinds", "keyboard") -- Title, Image
     if game.PlaceId == 17625359962 then
        local RivalsTab = Window:CreateTab("Rivals", "bow-arrow")
     end


     -- Sliders --

     local Slider = Tab:CreateSlider({
        Name = "Walkspeed Slider",
        Range = {16, 80},
        Increment = 1,
        Suffix = "Walkspeed",
        CurrentValue = 16,
        Flag = "SpeedSlider", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
        Callback = function(V)
            game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = V   -- The function that takes place when the slider changes
        -- The variable (Value) is a number which correlates to the value the slider is currently at
        end,
     })

     local Slider = Tab:CreateSlider({
        Name = "Jumppower Slider",
        Range = {50, 100},
        Increment = 1,
        Suffix = "Jumppower",
        CurrentValue = 50,
        Flag = "JumpSlider", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
        Callback = function(V)
            game.Players.LocalPlayer.Character.Humanoid.Jumppower = V -- The function that takes place when the slider changes
        -- The variable (Value) is a number which correlates to the value the slider is currently at
        end,
     })
     local Slider = Tab:CreateSlider({
        Name = "FOV Slider",
        Range = {70, 150},
        Increment = 1,
        Suffix = "FOV",
        CurrentValue = 70,
        Flag = "FOVSlider", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
        Callback = function(V)
            game:GetService('Workspace').Camera.FieldOfView = V -- The function that takes place when the slider changes
        -- The variable (Value) is a number which correlates to the value the slider is currently at
        end,
     })

     -- Toggles --

      local EspToggle = Tab2:CreateToggle({
         Name = "ESP Toggle (Wallhack)",
         CurrentValue = false,
         Flag = "ESPToggle", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
         Callback = function (Value)

               if Value == true then
                  local Players = game:GetService("Players"):GetPlayers()
                  local highlight = Instance.new("Highlight")
                  highlight.Name = "Highlight"

                     for i, v in pairs(Players) do
                        repeat task.wait() until v.Character
                        local rootPart = v.Character:FindFirstChild("HumanoidRootPart")


                  if rootPart then
                     local existingHighlight = rootPart:FindFirstChild("Highlight")


                     if not existingHighlight then
                        local highlightClone = highlight:Clone()
                        highlightClone.Adornee = v.Character
                        highlightClone.Parent = rootPart
                     end

                  else
                     if Value == false then
                        local Players = game:GetService("Players"):GetChildren()

                     for i, v in pairs(Players) do
                        local rootPart = v.Character:FindFirstChild("HumanoidRootPart")

                        if rootPart then
                           local existingHighlight = rootPart:FindFirstChild("Highlight")
                           existingHighlight:Destroy()

                        if not existingHighlight then
                           print("NO HIGHLIGHT")
                        end
                      end
                     end
                     end
                  end
               end
            end
         end
         })


    -- Rivals --

      local RivalsEspToggle = RivalsTab:CreateToggle({
         Name = "ESP Toggle (Wallhack)",
         CurrentValue = false,
         Flag = "ESPToggle", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
         Callback = function (Value)

            if Value == true then      -- FUNC THAT HAPPENS WHEN TOGGLE IS ON
                  local Players = game:GetService("Players"):GetPlayers()
                  local highlight = Instance.new("Highlight")
                  highlight.Name = "Highlight"

                     for i, v in pairs(Players) do
                        repeat task.wait() until v.Character
                        local rootPart = v.Character:FindFirstChild("HumanoidRootPart")


                  if rootPart then
                     local existingHighlight = rootPart:FindFirstChild("Highlight")


                     if not existingHighlight then
                        local highlightClone = highlight:Clone()
                        highlightClone.Adornee = v.Character
                        highlightClone.Parent = rootPart
                     end
                  end
               end

            elseif Value == false then    -- FUNC THAT HAPPENS WHEN TOGGLE IS OFF
               	local Players = game:GetService("Players"):GetChildren()
	               for i, v in pairs(Players) do
		            local rootPart = v.Character:FindFirstChild("HumanoidRootPart")

		            if rootPart then
			            -- Check if player already has the highlight
			            local existingHighlight = rootPart:FindFirstChild("Highlight")
			            existingHighlight:Destroy()

			         if not existingHighlight then
				         print("NO HIGHLIGHT")
			         end
		         end
	         end

	game.Players.PlayerAdded:Connect(function(player)
		player.CharacterAdded:Connect(function(character) -- Better way to wait for the character
			local rootPart = character:WaitForChild("HumanoidRootPart")

			-- Check if the new player already has the highlight
			local existingHighlight = rootPart:FindFirstChild("Highlight")

			if existingHighlight then
				existingHighlight:Destroy()
			end

			if not existingHighlight then
				print("NO HIGHLIGHT")
			end

		end)

	end)

      game.Players.PlayerAdded:Connect(function(player)
         player.CharacterAdded:Connect(function(character) -- Better way to wait for the character
            local rootPart = character:WaitForChild("HumanoidRootPart")

            -- Check if the new player already has the highlight
            local existingHighlight = rootPart:FindFirstChild("Highlight")

            if existingHighlight then
               existingHighlight:Destroy()
            end

            if not existingHighlight then
               print("NO HIGHLIGHT")
            end

         end)

      end)

   end
   end
   })

      local RivalsAimToggle = RivalsTab:CreateToggle({
         Name = "Aim Toggle",
         CurrentValue = false,
         Flag = "AimToggle", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
         Callback = function (Value)
            loadstring(game:HttpGet("https://raw.githubusercontent.com/NoxDivina/RBLXLOL/refs/heads/main/Loadstrings/Aimbot.lua"))()
            -- THIS IS NOT FINAL ^^^ --

      local RivalsSkinchanger -- PLACEHOLDER // I don't know how to make a skinchanger yet.

      -- Buttons --

      local Button = Tab2:CreateButton({
         Name = "Dex Explorer",
         Callback = function()
            loadstring(game:HttpGet("https://cdn.wearedevs.net/scripts/Dex%20Explorer.txt"))()
         end,
      })

      local Button = Tab2:CreateButton({
         Name = "Infinite Yield",
         Callback = function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
         end,
      })



     -- Keybinds --

     local Keybind = Tab4:CreateKeybind({
      Name = "Panic Keybind",
      CurrentKeybind = "Period",
      HoldToInteract = false,
      Flag = "PanicKeybind",
      Callback = function(Keybind)
         local UIS = game:GetService("UserInputService")

         if UIS.InputBegan == Enum.KeyCode.Period then
            Rayfield:Destroy()
         end-- The function that takes place when the keybind is pressed
      -- The variable (Keybind) is a boolean for whether the keybind is being held or not (HoldToInteract needs to be true)
      end})
   end})
