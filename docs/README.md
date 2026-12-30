# Minecraft Fabric 1.21.1 Generator

An MCreator generator plugin that produces Fabric 1.21.1 mod projects. The generator definitions are
derived from the NeoForge 1.21.1 set, with every loader-specific construct replaced by a Fabric or
vanilla equivalent. The plugin contains generator definitions only; it ships no Java runtime code.

The `2026.3` release branch is marked as stable for MCreator 2026.3.

## Compatibility

| Component | Version |
| --- | --- |
| MCreator | 2026.3 (all stable patch releases) |
| Minecraft | 1.21.1 |
| Fabric Loader | 0.20.1 |
| Fabric API | 0.116.19+1.21.1 |
| Fabric Loom | 1.19-SNAPSHOT |
| Generated mod bytecode | Java 21 |
| Plugin project toolchain | Java 25 |

## Installation

1. Build or download `generator-fabric-1.21.1.zip`.
2. In MCreator, open `Preferences` and switch to `Manage plugins`.
3. Choose `Load plugin from file` and select the archive.
4. Restart MCreator and create a workspace with the `Minecraft Fabric 1.21.1 Generator` generator.

The archive contains `plugin.json`, `LICENSE` and the `fabric-1.21.1/` generator definitions at the
archive root. MCreator reads the generator version from the packaged `plugin.json`.

## Building from source

```text
./gradlew buildPlugin
```

The archive is written to `build/dist/generator-fabric-1.21.1.zip`. `build.gradle` resolves the
MCreator installation from `mcreator_path` in `gradle.properties`, from `-Pmcreator_path=<path>` or
from the `MCREATOR_PATH` environment variable.

## Network profiles

Generated workspaces and this plugin project share one network selection step. The profile decides
the Gradle plugin repositories and the project dependency repositories, so a single choice governs
every resolution layer.

| Profile | Behaviour |
| --- | --- |
| `auto` | Probes the official endpoints; keeps the official sources when they answer, otherwise picks the fastest reachable regional mirror |
| `official` | Public sources only, no mirror is contacted |
| `cn` | China mirrors, then the public sources as fallback |
| `ru` | Russia mirror, then the public sources as fallback |

Selection priority, highest first: Gradle property `mcreatorMavenMirror`, Gradle property
`networkProfile`, environment variable `MCREATOR_MAVEN_MIRROR`, environment variable
`MCREATOR_NETWORK_PROFILE`, then `auto`. Accepted aliases: `public` for `official`, `china` for
`cn`, `russia` for `ru`, `mirrors` for `auto`.

Probing uses a two-second connect and read timeout against a real metadata file from each source and
rejects HTML interception pages. In `auto` mode the result is cached for thirty minutes in
`<gradle-user-home>/caches/generator-fabric-1.21.1/network-profile.properties`. Delete that file to
force a fresh probe, for example after the network recovers. Forced profiles never read or write the
cache.

Every build prints one line stating the selected profile and where the decision came from:

```text
[network] profile=cn (probed)
```

The source is one of `forced`, `cached`, `probed` or `fallback`. `fallback` means the automatic probe
failed on every candidate, so the official sources stay in place and the real dependency error is
surfaced instead of a silent mirror substitution.

## Generator coverage

- `FEATURE-PARITY.md` lists element and feature support against the NeoForge 1.21.1 generator.
- `PROCEDURE-COVERAGE.md` lists procedure template support.
- `TRIGGER-CLASSIFICATION.md` lists trigger transport and the triggers without a Fabric callback.

## License and copyright

This project is licensed under the custom LicenseRef-3AML-1.0 license, which is not an OSI-approved open source license. Anthropic PBC, its related companies and organizations, and Anthropic's large language models are strictly prohibited from using this work or any derivative work in any way.

See the `LICENSE` file at the repository root for the full license text.

Licensing is tracked per file:

- Except for the Gradle wrapper scripts noted below, files without a GNU General Public License notice
  are licensed under LicenseRef-3AML-1.0. This includes templates that were modified for this project
  and files changed by merged contributor pull requests; the inherited GPL notice is removed from
  those files.
- The templates listed below were not modified since the initial import and keep their original
  GPL-3.0-or-later notice at the top of the file. They remain under GPL-3.0-or-later, with the
  original copyright notices and, where present, the MCreator template additional permission.
- The Gradle wrapper scripts keep their own Apache-2.0 notice.

### Templates retaining GPL-3.0-or-later

Paths are relative to `src/main/resources/fabric-1.21.1/templates/`.

GPL-3.0-or-later with the MCreator template additional permission:

- `dimension/blockportal.java.ftl`
- `dimension/portalshape.java.ftl`
- `dimension/portaltrigger.java.ftl`
- `feature/structure_feature_configuration.java.ftl`
- `livingentity/livingentity_projectile.java.ftl`
- `livingentity/livingentity_renderer.java.ftl`
- `overlay.java.ftl`
- `particle.java.ftl`
- `plant/plantblockentity.java.ftl`
- `procedure.java.ftl`
- `projectile/projectile.java.ftl`
- `projectile/projectile_renderer.java.ftl`

GPL-3.0-or-later from Fabric-Generator-MCreator:

- `biome/tree_fruits_decorator.java.ftl`
- `biome/tree_leave_decorator.java.ftl`
- `biome/tree_trunk_decorator.java.ftl`
- `dimension/dimension.java.ftl`
- `elementinits/fluids.java.ftl`
- `elementinits/menus.java.ftl`
- `elementinits/screens.java.ftl`
- `feature/feature.java.ftl`
- `feature/structure_feature.java.ftl`
- `fluid/fluidblock.java.ftl`
- `gui/gui_msg_menustate.java.ftl`
- `gui/gui_msg_slider.java.ftl`
- `gui/gui_msg_slot.java.ftl`

### Provenance

The generator definitions are based on the official
[Fabric-Generator-MCreator](https://github.com/Goldorion/Fabric-Generator-MCreator) project and the MCreator
2026.3 NeoForge generator.
