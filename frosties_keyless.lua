getgenv().WebSocket = nil
getgenv().Websocket = nil

local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()

pcall(function()
    if not isfolder("Frosties") then
        makefolder("Frosties")
    end
end)

local FrostiesVersion = "2"

local Window = Fluent:CreateWindow({
    Title = "Frosties " .. FrostiesVersion,
    SubTitle = "discord.gg/XUUjpeyc3S",
    TabWidth = 160,
    Size = UDim2.fromOffset(550, 280),
    Acrylic = true,
    Theme = "Cat",
    MinimizeKey = Enum.KeyCode.LeftControl
})

local Tabs1 = {
    Main = Window:AddTab({
        Title = "Main",
        Icon = ""
    }),
}

Tabs1.Main:AddParagraph({
    Title = "Key System Disabled",
    Content = "This version is keyless 🐱\nNo key is required.\nEnjoy using Frosties without restrictions!"
})

Tabs1.Main:AddButton({
    Title = "Copy discord link",
    Description = "This copies the discord invite to your clipboard",
    Callback = function()
        setclipboard("https://discord.gg/XUUjpeyc3S")
    end
})

Window:SelectTab(1)
