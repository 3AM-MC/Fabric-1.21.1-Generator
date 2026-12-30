<#-- @formatter:off -->
<#include "../procedures.java.ftl">

package ${package}.network;

import ${package}.world.inventory.${name}Menu;

public record ${name}ButtonMessage(int buttonID, int x, int y, int z) implements CustomPacketPayload {

	public static final Type<${name}ButtonMessage> TYPE = new Type<>(ResourceLocation.fromNamespaceAndPath(${JavaModName}.MODID, "${registryname}_buttons"));

	public static final StreamCodec<RegistryFriendlyByteBuf, ${name}ButtonMessage> STREAM_CODEC = StreamCodec.of(
			(RegistryFriendlyByteBuf buffer, ${name}ButtonMessage message) -> {
				buffer.writeInt(message.buttonID);
				buffer.writeInt(message.x);
				buffer.writeInt(message.y);
				buffer.writeInt(message.z);
			},
			(RegistryFriendlyByteBuf buffer) -> new ${name}ButtonMessage(buffer.readInt(), buffer.readInt(), buffer.readInt(), buffer.readInt())
	);

	@Override public Type<${name}ButtonMessage> type() {
		return TYPE;
	}

	public static void handleData(final ${name}ButtonMessage message, final ServerPlayNetworking.Context context) {
		context.server().execute(() -> handleButtonAction(context.player(), message.buttonID, message.x, message.y, message.z));
	}

	public static void handleButtonAction(Player entity, int buttonID, int x, int y, int z) {
		Level world = entity.level();

		// Use the coordinates of the open menu instead of the client-supplied values.
		// The client cannot know the block position for menus created by a plain MenuType.
		if (!(entity.containerMenu instanceof ${name}Menu menu))
			return;

		x = menu.x;
		y = menu.y;
		z = menu.z;

		// security measure to prevent arbitrary chunk generation
		if (!world.getChunkSource().hasChunk(SectionPos.blockToSectionCoord(x), SectionPos.blockToSectionCoord(z)))
			return;

		<#assign btid = 0>
		<#list data.getComponentsOfType("Button") as component>
			<#if hasProcedure(component.onClick)>
				if (buttonID == ${btid}) {
					<@procedureOBJToCode component.onClick/>
				}
			</#if>
			<#assign btid +=1>
		</#list>
		<#list data.getComponentsOfType("ImageButton") as component>
			<#if hasProcedure(component.onClick)>
				if (buttonID == ${btid}) {
					<@procedureOBJToCode component.onClick/>
				}
			</#if>
			<#assign btid +=1>
		</#list>
	}
}
<#-- @formatter:on -->