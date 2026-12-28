local v1 = nil
v1 = hookfunction(getrenv().setmetatable, newcclosure(function(arg1, arg2)
    if not (arg2 and typeof(arg2) == "table" and rawget(arg2, "__mode") == "kv") or not debug.traceback():find("MiscellaneousController") then
        return v1(arg1, arg2)
    else
        return v1({1, 2, 3}, {})
    end
end))
task.spawn(function()
    pcall(function()
        local function fn100(arg1)
            pcall(function()
                if arg1:IsA("LocalScript") or arg1:IsA("ModuleScript") then
                    local v48, v49 = pcall(function()
                        return arg1.Name:lower()
                    end)
                    if not v48 or not v49 then
                        return
                    end
                    local tbl16 = {"anticheat", "ac", "detection", "ban", "kick", "security", "moderation"}
                    for i3 = 1, #tbl16 do
                        if v49:find(tbl16[i3]) then
                            pcall(function()
                                arg1.Disabled = true
                            end)
                            break
                        end
                    end
                end
            end)
        end
        local children = game:GetDescendants()
        for i = 1, #children do
            fn100(children[i])
        end
        game.DescendantAdded:Connect(fn100)
    end)
    pcall(function()
        local NetworkClient = game:GetService("NetworkClient")
        if NetworkClient then
            NetworkClient.ChildAdded:Connect(function(arg1)
                pcall(function()
                    local v50, v51 = pcall(function()
                        return arg1.Name:lower()
                    end)
                    if v50 and v51 and (v51:find("anticheat") or v51:find("detection")) then
                        pcall(function()
                            arg1:Destroy()
                        end)
                    end
                end)
            end)
        end
    end)
end)
local v2 = nil
pcall(function()
    v2 = Instance.new("RemoteEvent")
    v2.Name = "ClientAlert"
    v2.Parent = game.Players.LocalPlayer
end)
task.spawn(function()
    pcall(function()
        local localScript3 = game:GetService("ReplicatedFirst"):FindFirstChild("LocalScript3")
        if localScript3 then
            local v52 = getgc(false)
            for i4 = 1, #v52 do
                local v53 = v52[i4]
                if not (type(v53) == "function") then
                    continue
                end
                local v54, v55 = pcall(getfenv, v53)
                if not (v54 and type(v55) == "table") then
                    continue
                end
                local v56, v57 = pcall(function()
                    return rawget(v55, "script")
                end)
                if not (v56 and v57 and typeof(v57) == "Instance" and (v57 == localScript3 or type(tostring(v57)) == "string" and tostring(v57):find("LoadingScreen"))) then
                    continue
                end
                local v58, v59 = pcall(debug.getconstants, v53)
                if v58 and type(v59) == "table" then
                    for i5 = 1, #v59 do
                        local v60 = v59[i5]
                        if type(v60) == "string" and (v60:find("TakeTheL") or v60:find("ban") or v60:find("kick")) then
                            pcall(function()
                                hookfunction(v53, function() end)
                            end)
                            break
                        end
                    end
                end
            end
        end
    end)
end)
repeat
    task.wait()
until not game:IsLoaded()
