---====== Load spawner ======---
local spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Entity%20Spawner/V2/Source.lua"))()

-- GLOBAL one-time flag (persists across executions)
_G.A60BadgeGiven = _G.A60BadgeGiven or false

---====== Create entity ======---

local entity = spawner.Create({
    Entity = {
        Name = "Hardcore A-60",
        Asset = "rbxassetid://12263106166", 
        HeightOffset = 0
    },
    Lights = {
        Flicker = {
            Enabled = false,
            Duration = 1
        },
        Shatter = true,
        Repair = false
    },
    Earthquake = {
        Enabled = false
    },
    CameraShake = {
        Enabled = true,
        Range = 200,
        Values = {1.5, 20, 0.1, 1}
    },
    Movement = {
        Speed = 300,
        Delay = 4,
        Reversed = false
    },
    Rebounding = {
        Enabled = true,
        Type = "Ambush",
        Min = 1.5,
        Max = 4,
        Delay = 1
    },
    Damage = {
        Enabled = true,
        Range = 65,
        Amount = 200
    },
    Crucifixion = {
        Enabled = false,
        Range = 40,
        Resist = false,
        Break = true
    },
    Death = {
        Type = "Guiding",
        Hints = {
            "You died to Hardcore A-60...",
            "He will announce his presence with a loud scream.",
            "Hes fast and he can rebound, so stay hidden until hes gone!",
            "Im Sure Youll Make it!"
        },
        Cause = "Hardcore A-60"
    }
})

---====== Debug entity ======---

entity:SetCallback("OnSpawned", function()
    print("Entity has spawned")
end)

entity:SetCallback("OnStartMoving", function()
    print("Entity has started moving")
end)

entity:SetCallback("OnEnterRoom", function(room, firstTime)
    if firstTime == true then
        print("Entity has entered room: ".. room.Name.. " for the first time")
    else
        print("Entity has entered room: ".. room.Name.. " again")
    end
end)

entity:SetCallback("OnLookAt", function(lineOfSight)
    if lineOfSight == true then
        print("Player is looking at entity")
    else
        print("Player view is obstructed by something")
    end
end)

entity:SetCallback("OnRebounding", function(startOfRebound)
    if startOfRebound == true then
        print("Entity has started rebounding")
    else
        print("Entity has finished rebounding")
    end
end)

entity:SetCallback("OnDespawning", function()
    print("Entity is despawning")
end)

entity:SetCallback("OnDespawned", function()
    print("Entity has despawned")

    -- ✅ FIXED: Give achievement ONLY once and only if alive
    if not _G.A60BadgeGiven then
        local player = game.Players.LocalPlayer
        if player.Character and player.Character:FindFirstChild("Humanoid") then
            if player.Character.Humanoid.Health > 0 then
                _G.A60BadgeGiven = true

                local achievementGiver = loadstring(game:HttpGet("https://raw.githubusercontent.com/Voor-Pr00/Achivements/refs/heads/main/Voorpr0"))()

                achievementGiver({
                    Title = "A Nostalgic Fright...",
                    Desc = "Might Come Back...",
                    Reason = "Encounter Hardcore A-60.",
                    Image = "rbxassetid://82796688979450"
                })
            end
        end
    end
end)

entity:SetCallback("OnDamagePlayer", function(newHealth)
    if newHealth == 0 then
        print("Entity has killed the player")
    else
        print("Entity has damaged the player")
    end
end)

---====== Run entity ======---
entity:Run()
