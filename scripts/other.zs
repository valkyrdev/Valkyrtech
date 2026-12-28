#values
    val base_panel = <RotaryCraft:rotarycraft_item_shaftcraft>;
    val aluminum_alloy = <RotaryCraft:rotarycraft_item_compacts:11>;
    val reservoir = <RotaryCraft:rotarycraft_item_machine:18>;
    val bedrock_allot_ingot = <RotaryCraft:rotarycraft_item_compacts:3>;
#removals
    recipes.remove(<avaritiaddons:CompressedChest>);
    recipes.remove(<minecraft:flint_and_steel>);
    recipes.remove(<harvestcraft:market>);
    recipes.remove(<ExtraUtilities:drum>);
    mods.avaritia.ExtremeCrafting.remove(<ThermalExpansion:Cell>);
    mods.avaritia.ExtremeCrafting.remove(<appliedenergistics2:tile.BlockCreativeEnergyCell>);
#vanilla additions
    recipes.addShapeless(<minecraft:flint_and_steel>, [<RotaryCraft:rotarycraft_item_shaftcraft:1>, <minecraft:flint>]);
#convert uncraftable netherite chests to use effrine which acts as a netherite stand in
        recipes.addShapeless(<IronChest:BlockIronChest:8>, [<IronChest:BlockIronChest:6>, <netherlicious:Ingot>]);
                recipes.addShapeless(<IronChest:obsidianNetheriteUpgrade>, [<ore:obsidian>, <netherlicious:Ingot>]);
#new compressed chest recipe
        recipes.addShaped(<avaritiaddons:CompressedChest>,[
            [<GeoStrata:geostrata_block_voidopal>, <GeoStrata:geostrata_block_voidopal>, <GeoStrata:geostrata_block_voidopal>],
            [<GeoStrata:geostrata_block_voidopal>, <IronChest:BlockIronChest:8>, <GeoStrata:geostrata_block_voidopal>],
            [<GeoStrata:geostrata_block_voidopal>, <GeoStrata:geostrata_block_voidopal>, <GeoStrata:geostrata_block_voidopal>]]); 

#custom resources
    #heat coil
        recipes.addShaped(<valcore:item.heatcoil>,
            [[null, <valcore:item.cupronickel>, null],
            [<valcore:item.cupronickel>, null, <valcore:item.cupronickel>],
            [null, <valcore:item.cupronickel>, null]]);

#drum
    recipes.addShaped(<ExtraUtilities:drum>,[
            [aluminum_alloy, base_panel, aluminum_alloy],
            [aluminum_alloy, reservoir, aluminum_alloy],
            [aluminum_alloy, base_panel, aluminum_alloy]]); 

#drum
    recipes.addShaped(<ExtraUtilities:drum:1>,[
            [bedrock_allot_ingot, base_panel, bedrock_allot_ingot],
            [bedrock_allot_ingot, reservoir, bedrock_allot_ingot],
            [bedrock_allot_ingot, base_panel, bedrock_allot_ingot]]);

recipes.addShaped(<minecraft:enchanted_book>.withTag({StoredEnchantments: [{lvl: 1 as short, id: 12 as short}]}),[
            [<ore:shardCrystal>, <ore:shardCrystal>, <ore:shardCrystal>],
            [<ore:shardCrystal>, <minecraft:book>, <ore:shardCrystal>],
            [<ore:shardCrystal>, <ore:shardCrystal>, <ore:shardCrystal>]]);

recipes.addShapeless(<harvestcraft:doughItem>, [<ore:listAllwater>, <harvestcraft:mixingbowlItem>, <ore:dustSalt>, <RotaryCraft:rotarycraft_item_powders:9>]);

recipes.addShapeless(<minecraft:slime_ball>, [<ore:listAllwater>, <harvestcraft:doughItem>, <minecraft:dye:10>]);

recipes.addShapeless(<minecraft:magma_cream>, [<harvestcraft:doughItem>, <minecraft:dye:10>, <minecraft:blaze_powder>]);