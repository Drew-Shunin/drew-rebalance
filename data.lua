-- map colors
-- pcall(function()
--     data.raw["assembling-machine"]["captive-biter-spawner"].map_color = { 190, 142, 105 }
--     data.raw["asteroid-collector"]["asteroid-collector"].map_color = { 255, 255, 255 }
--     data.raw["rocket-silo"]["rocket-silo"].map_color = { 118, 114, 97 }
--     data.raw["heat-pipe"]["heat-pipe"].map_color = { 255, 73, 17 }
--     data.raw["fusion-reactor"]["fusion-reactor"].map_color = { 231, 114, 190 }
--     data.raw["fusion-generator"]["fusion-generator"].map_color = { 231, 114, 190 }
--     data.raw["lightning-attractor"]["lightning-rod"].map_color = { 140, 162, 175 }
--     data.raw["lightning-attractor"]["lightning-collector"].map_color = { 140, 162, 175 }
--     data.raw["lab"]["biolab"].map_color = { 255, 153, 255 }
--     data.raw["thruster"]["thruster"].map_color = { 110, 0, 203 }
--     data.raw["cargo-landing-pad"]["cargo-landing-pad"].map_color = { 180, 174, 170 }
--     data.raw["space-platform-hub"]["space-platform-hub"].map_color = { 180, 174, 170 }
--     data.raw["cargo-bay"]["cargo-bay"].map_color = { 180, 174, 170 }
--     data.raw["cargo-bay"]["landing-pad-unloading-bay"].map_color = { 131, 65, 56 }
-- end)

-- vulcanis steam changes
pcall(function()
    data.raw["recipe"]["acid-neutralisation"].results = {
        {
            amount = 200,
            name = "steam",
            type = "fluid",
            temperature = 500
        }
    }
end)

-- foundry
pcall(function()
    data["raw"]["assembling-machine"]["foundry"]["effect_receiver"]["base_effect"]["productivity"] = 0.4
    data["raw"]["recipe"]["iron-ore-melting"]["ingredients"][2]["amount"] = 2
    data["raw"]["recipe"]["copper-ore-melting"]["ingredients"][2]["amount"] = 2
    data["raw"]["recipe"]["molten-iron-from-lava"]["ingredients"][2]["amount"] = 5
    data["raw"]["recipe"]["molten-copper-from-lava"]["ingredients"][2]["amount"] = 5
    data["raw"]["recipe"]["concrete-from-molten-iron"]["allow_productivity"] = false
end)

-- em plant
pcall(function() data["raw"]["assembling-machine"]["electromagnetic-plant"]["effect_receiver"]["base_effect"]["productivity"] = 0.4 end)

-- mining drill
pcall(function()
    data["raw"]["mining-drill"]["big-mining-drill"]["energy_source"]["emissions_per_minute"]["pollution"] = 50
    data["raw"]["mining-drill"]["big-mining-drill"]["resource_drain_rate_percent"] = 90
    data["raw"]["mining-drill"]["electric-mining-drill"]["module_slots"] = 2
end)

-- tungsten ore can only be mined by the big mining drill with lubricant
pcall(function()
    data["raw"]["resource"]["tungsten-ore"]["minable"]["required_fluid"] = "lubricant"
    data["raw"]["resource"]["tungsten-ore"]["minable"]["fluid_amount"] = 10
end)

-- promethium science pack
pcall(function()
    data["raw"]["recipe"]["promethium-science-pack"]["ingredients"][1]["amount"] = 15
    data.raw["recipe"]["promethium-science-pack"].ingredients = {
        {
            type = "item",
            name = "promethium-asteroid-chunk",
            amount = 15
        },
        {
            type = "item",
            name = "quantum-processor",
            amount = 1
        },
        {
            type = "item",
            name = "uranium-235",
            amount = 2
        },
        {
            type = "item",
            name = "biter-egg",
            amount = 10
        }
    }
end)

-- rocket silo
pcall(function()
    data["raw"]["rocket-silo"]["rocket-silo"]["rocket_parts_required"] = 100
end)

-- effiency module
pcall(function()
    data["raw"]["module"]["efficiency-module"]["effect"]["consumption"] = -0.2
    data["raw"]["module"]["efficiency-module-2"]["effect"]["consumption"] = -0.35
end)

-- biolab
pcall(function()
    data["raw"]["lab"]["biolab"]["science_pack_drain_rate_percent"] = 60
end)

-- cryogenic plant module slots
pcall(function()
    data.raw["assembling-machine"]["cryogenic-plant"].module_slots = 6
end)

-- research bonuses
-- Technology effects are the per-level modifier for infinite technologies.
-- In Space Age, mining-productivity-3 is the infinite technology (it removes
-- mining-productivity-4), so its +5% applies at every infinite level.
pcall(function()
    data["raw"]["technology"]["research-productivity"]["effects"][1]["modifier"] = 0.05

    data["raw"]["technology"]["mining-productivity-1"]["effects"][1]["modifier"] = 0.05
    data["raw"]["technology"]["mining-productivity-2"]["effects"][1]["modifier"] = 0.05
    data["raw"]["technology"]["mining-productivity-3"]["effects"][1]["modifier"] = 0.05

    data["raw"]["technology"]["steel-plate-productivity"]["effects"][1]["change"] = 0.05
    data["raw"]["technology"]["steel-plate-productivity"]["effects"][2]["change"] = 0.05

    data["raw"]["technology"]["low-density-structure-productivity"]["effects"][1]["change"] = 0.05
    data["raw"]["technology"]["low-density-structure-productivity"]["effects"][2]["change"] = 0.05

    data["raw"]["technology"]["plastic-bar-productivity"]["effects"][1]["change"] = 0.05
    data["raw"]["technology"]["plastic-bar-productivity"]["effects"][2]["change"] = 0.05
    data["raw"]["technology"]["rocket-fuel-productivity"]["effects"][1]["change"] = 0.05
    data["raw"]["technology"]["rocket-fuel-productivity"]["effects"][2]["change"] = 0.05
    data["raw"]["technology"]["rocket-fuel-productivity"]["effects"][3]["change"] = 0.05

    data["raw"]["technology"]["scrap-recycling-productivity"]["effects"][1]["change"] = 0.05
    data["raw"]["technology"]["processing-unit-productivity"]["effects"][1]["change"] = 0.05

    data["raw"]["technology"]["asteroid-productivity"]["effects"][1]["change"] = 0.05
    data["raw"]["technology"]["asteroid-productivity"]["effects"][2]["change"] = 0.05
    data["raw"]["technology"]["asteroid-productivity"]["effects"][3]["change"] = 0.05
    data["raw"]["technology"]["asteroid-productivity"]["effects"][4]["change"] = 0.05
    data["raw"]["technology"]["asteroid-productivity"]["effects"][5]["change"] = 0.05
    data["raw"]["technology"]["asteroid-productivity"]["effects"][6]["change"] = 0.05
end)

-- research ingredients
pcall(function()
    table.insert(data["raw"]["technology"]["mining-productivity-3"]["unit"]["ingredients"],
        { "utility-science-pack", 1 })
    table.insert(data["raw"]["technology"]["mining-productivity-3"]["prerequisites"], "utility-science-pack")

    table.insert(data["raw"]["technology"]["low-density-structure-productivity"]["unit"]["ingredients"],
        { "utility-science-pack", 1 })
    table.insert(data["raw"]["technology"]["low-density-structure-productivity"]["unit"]["ingredients"],
        { "space-science-pack", 1 })
    table.insert(data["raw"]["technology"]["low-density-structure-productivity"]["prerequisites"],
        "utility-science-pack")

    table.insert(data["raw"]["technology"]["plastic-bar-productivity"]["unit"]["ingredients"],
        { "utility-science-pack", 1 })
    table.insert(data["raw"]["technology"]["plastic-bar-productivity"]["unit"]["ingredients"],
        { "space-science-pack", 1 })
    table.insert(data["raw"]["technology"]["plastic-bar-productivity"]["prerequisites"],
        "utility-science-pack")

    table.insert(data["raw"]["technology"]["rocket-fuel-productivity"]["unit"]["ingredients"],
        { "utility-science-pack", 1 })
    table.insert(data["raw"]["technology"]["rocket-fuel-productivity"]["unit"]["ingredients"],
        { "space-science-pack", 1 })
    table.insert(data["raw"]["technology"]["rocket-fuel-productivity"]["prerequisites"],
        "utility-science-pack")

    table.insert(data["raw"]["technology"]["scrap-recycling-productivity"]["unit"]["ingredients"],
        { "utility-science-pack", 1 })
    table.insert(data["raw"]["technology"]["scrap-recycling-productivity"]["unit"]["ingredients"],
        { "space-science-pack", 1 })
    table.insert(data["raw"]["technology"]["scrap-recycling-productivity"]["prerequisites"],
        "utility-science-pack")

    table.insert(data["raw"]["technology"]["processing-unit-productivity"]["unit"]["ingredients"],
        { "utility-science-pack", 1 })
    table.insert(data["raw"]["technology"]["processing-unit-productivity"]["unit"]["ingredients"],
        { "space-science-pack", 1 })
    table.insert(data["raw"]["technology"]["processing-unit-productivity"]["prerequisites"],
        "utility-science-pack")

    table.insert(data["raw"]["technology"]["rocket-part-productivity"]["unit"]["ingredients"],
        { "utility-science-pack", 1 })
    table.insert(data["raw"]["technology"]["rocket-part-productivity"]["unit"]["ingredients"],
        { "space-science-pack", 1 })
end)

-- science pack surface conditions
pcall(function()
    data["raw"]["recipe"]["production-science-pack"]["surface_conditions"] = { { min = 800, max = 2000, property = "pressure" } }
    data["raw"]["recipe"]["utility-science-pack"]["surface_conditions"] = { { min = 800, max = 2000, property = "pressure" } }
end)

-- space science
pcall(function()
    data.raw["recipe"]["space-science-pack"].categories = { "centrifuging" }
    data.raw["recipe"]["space-science-pack"].ingredients = {
        { type = "item", name = "uranium-235", amount = 1 },
        { type = "item", name = "iron-plate",  amount = 3 },
        { type = "item", name = "carbon",      amount = 2 },
        { type = "item", name = "ice",         amount = 1 }
    }
end)
