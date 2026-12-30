<#-- @formatter:off -->

/*
 *    MCreator note: This file will be REGENERATED on each build.
 */

package ${package}.init;

import net.minecraft.world.level.block.state.properties.WoodType;
import net.minecraft.world.level.block.state.properties.BlockSetType;
import net.minecraft.resources.ResourceLocation;

import net.fabricmc.fabric.api.object.builder.v1.block.type.WoodTypeBuilder;

public class ${JavaModName}WoodTypes {
	<@javacompress>
	<#list blocks?filter(e -> e.isSign()) as block>
	public static final WoodType ${block.getModElement().getRegistryNameUpper()}_WOOD_TYPE = WoodTypeBuilder.copyOf(WoodType.OAK)
			.register(ResourceLocation.fromNamespaceAndPath("${modid}", "${block.getModElement().getRegistryName()}"), BlockSetType.OAK);
	</#list>
	</@javacompress>
}
