<#-- @formatter:off -->
<#include "../triggers.java.ftl">
package ${package}.item;

import net.minecraft.core.BlockPos;
import net.minecraft.core.registries.BuiltInRegistries;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.sounds.SoundSource;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.level.LevelAccessor;
import net.minecraft.world.level.gameevent.GameEvent;

public class ${name}Item extends BucketItem {

	public ${name}Item(Item.Properties properties) {
		super(${JavaModName}Fluids.${REGISTRYNAME},
			properties.craftRemainder(Items.BUCKET).stacksTo(1)
			<#if data.rarity != "COMMON">.rarity(Rarity.${data.rarity})</#if>
		);
	}

	<#if data.emptySound?has_content && data.emptySound.getMappedValue()?has_content>
	@Override protected void playEmptySound(Player player, LevelAccessor level, BlockPos pos) {
		level.playSound(player, pos, BuiltInRegistries.SOUND_EVENT.get(ResourceLocation.parse("${data.emptySound}")), SoundSource.BLOCKS, 1.0F, 1.0F);
		level.gameEvent(player, GameEvent.FLUID_PLACE, pos);
	}
	</#if>

	<@addSpecialInformation data.specialInformation, "item." + modid + "." + registryname + "_bucket"/>
}
<#-- @formatter:on -->