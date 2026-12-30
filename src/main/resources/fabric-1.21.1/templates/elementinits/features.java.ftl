<#-- @formatter:off -->
<#assign hasStructureFeatureClass = w.getElementsOfType("feature")?filter(e -> e.getMetadata("has_nbt_structure")??)?size != 0>

<#macro makeBiomeSelector biomesList>
	<#assign biomes = w.filterBrokenReferences(biomesList)>
	<#if biomes?has_content>
		context -> {
			<#list biomes as restrictionBiome>
				<#assign biomeValue = restrictionBiome.getUnmappedValue()>
				<#if biomeValue.startsWith("#")>
					if (context.hasTag(TagKey.create(Registries.BIOME, ResourceLocation.parse("${biomeValue?substring(1)?replace('mod:', modid + ':')}")))) return true;
				<#elseif biomeValue.startsWith("TAG:")>
					if (context.hasTag(TagKey.create(Registries.BIOME, ResourceLocation.parse("${biomeValue?substring(4)?replace('mod:', modid + ':')}")))) return true;
				<#elseif biomeValue.startsWith("CUSTOM:")>
					if (context.getBiomeKey().equals(ResourceKey.create(Registries.BIOME, ResourceLocation.fromNamespaceAndPath(${JavaModName}.MODID, "${w.getWorkspace().getModElementByName(biomeValue?substring(7)).getRegistryName()}")))) return true;
				<#else>
					if (context.getBiomeKey().equals(ResourceKey.create(Registries.BIOME, ResourceLocation.parse("${generator.map(biomeValue, "biomes")}")))) return true;
				</#if>
			</#list>
			return false;
		}
	<#else>
		BiomeSelectors.all()
	</#if>
</#macro>

package ${package}.init;

import net.fabricmc.fabric.api.biome.v1.BiomeModifications;
import net.fabricmc.fabric.api.biome.v1.BiomeSelectionContext;
import net.fabricmc.fabric.api.biome.v1.BiomeSelectors;
import net.minecraft.core.Registry;
import net.minecraft.core.registries.BuiltInRegistries;
import net.minecraft.core.registries.Registries;
import net.minecraft.resources.ResourceKey;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.tags.TagKey;
import net.minecraft.world.level.levelgen.GenerationStep;
import net.minecraft.world.level.levelgen.feature.Feature;
import net.minecraft.world.level.levelgen.feature.RandomPatchFeature;
import net.minecraft.world.level.levelgen.feature.configurations.RandomPatchConfiguration;
<#if hasStructureFeatureClass>
import ${package}.world.features.StructureFeature;
import ${package}.world.features.configurations.StructureFeatureConfiguration;
</#if>

import java.util.function.Predicate;

public class ${JavaModName}Features {

	public static void load() {
		<#list w.getElementsOfType("feature") as featureElement>
			<#assign feature = featureElement.getGeneratableElement()>
			<#-- The configured feature JSON refers to the element's own feature class only when a generation condition is set -->
			<#if feature.hasGenerationConditions()>
				register("${featureElement.getRegistryName()}", new ${featureElement.getName()}Feature());
			</#if>
			<#-- Only place the feature when the element generates a placed feature JSON -->
			<#if feature.hasPlacedFeature()>
				BiomeModifications.addFeature(
					<@makeBiomeSelector feature.restrictionBiomes/>,
					GenerationStep.Decoration.${generator.map(feature.generationStep, "generationsteps")?upper_case},
					ResourceKey.create(Registries.PLACED_FEATURE, ResourceLocation.fromNamespaceAndPath(${JavaModName}.MODID, "${featureElement.getRegistryName()}"))
				);
			</#if>
		</#list>

		<#list w.getGElementsOfType('plant')?filter(e -> e.generateFeature) as feature>
			register("${feature.getModElement().getRegistryName()}", new RandomPatchFeature(RandomPatchConfiguration.CODEC),
				${feature.getModElement().getName()}Block.GENERATE_BIOMES, GenerationStep.Decoration.VEGETAL_DECORATION);
		</#list>

		<#list w.getGElementsOfType('block')?filter(e -> e.generateFeature) as feature>
			BiomeModifications.addFeature(
				<@makeBiomeSelector feature.restrictionBiomes/>,
				GenerationStep.Decoration.UNDERGROUND_ORES,
				ResourceKey.create(Registries.PLACED_FEATURE, ResourceLocation.fromNamespaceAndPath(${JavaModName}.MODID, "${feature.getModElement().getRegistryName()}"))
			);
		</#list>

		<#if hasStructureFeatureClass>
			register("structure_feature", new StructureFeature(StructureFeatureConfiguration.CODEC));
		</#if>
	}

	private static void register(String registryname, Feature feature, Predicate<BiomeSelectionContext> biomes, GenerationStep.Decoration stage) {
		register(registryname, feature);
		BiomeModifications.addFeature(biomes, stage, ResourceKey.create(Registries.PLACED_FEATURE, ResourceLocation.fromNamespaceAndPath(${JavaModName}.MODID, registryname)));
	}

	private static void register(String registryname, Feature feature) {
		Registry.register(BuiltInRegistries.FEATURE, ResourceLocation.fromNamespaceAndPath(${JavaModName}.MODID, registryname), feature);
	}
}
<#-- @formatter:on -->
