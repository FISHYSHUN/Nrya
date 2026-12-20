# Nrya practice menu

From the checkout root, run `rojo build practice.project.json -o NryaPractice.rbxlx`. Open the generated place in Roblox Studio and press Play. The Studio entry script requires the root loader, which starts the practice menu. The practice block is tagged and ready to click.

Press **DEL** to show or hide the menu. Click the practice block to score a hit. Use **Practice Outlines** to highlight tagged targets. Equip **Sprint Boots** to increase walk speed. Equip **Medkit**, then select **Use Equipped Item** while injured to restore health. Inventory and score reset when you leave.

To add targets, tag NPC models or parts in Workspace with `PracticeTarget`. Target parts must have `CanQuery` enabled and be within 150 studs.
