# Nrya practice menu

From the checkout root, run `rojo build practice.project.json -o NryaPractice.rbxlx`. Open the generated place in Roblox Studio and press Play. The Studio entry script requires the root loader, which starts the practice menu. The practice block is tagged and ready to click.

Press **DEL** to show or hide the menu. Click the practice block to score a hit. Use **Practice Outlines** to highlight tagged targets. Equip **Sprint Boots** to increase walk speed. Equip **Medkit**, then select **Use Equipped Item** while injured to restore health. Inventory and score reset when you leave.

To add targets, tag NPC models or parts in Workspace with `PracticeTarget`. Target parts must have `CanQuery` enabled and be within 150 studs.

Equip **PracticeBlaster** and turn on **Local Shot Trace** to see a line from the equipped tool's `Muzzle` attachment to the first surface hit by the local ray, or to the end of its 150-stud range. The preview uses the character's head if the tool has no muzzle. Server scoring uses its own ray.

For another client project, require `Framework/modules/shot_visualizer/module.lua` as a ModuleScript. Construct it with `ShotVisualizer.new()` and call `visualizer:show(origin, endpoint, hitSurface)` with two world-space vectors and a boolean. Use `visualizer:clear()` to remove the active trace immediately.
