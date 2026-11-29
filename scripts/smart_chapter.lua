mp.register_script_message("smart-chapter-next", function()
    local chapter = mp.get_property_number("chapter", -1)
    local chapters = mp.get_property_number("chapters", 0)
    if chapters == 0 or chapter >= chapters - 1 then
        mp.command("playlist-next")
    else
        mp.command("add chapter 1")
    end
end)

mp.register_script_message("smart-chapter-prev", function()
    local chapter = mp.get_property_number("chapter", -1)
    if chapter <= 0 then
        mp.command("playlist-prev")
    else
        mp.command("add chapter -1")
    end
end)
