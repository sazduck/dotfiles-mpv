mp.observe_property("idle-active", "bool", function(_, is_idle)
    if is_idle then
        mp.add_timeout(0.1, function()
            if mp.get_property_native("idle-active") then
                mp.command("script-binding select/select-watch-history")
            end
        end)
    end
end)
