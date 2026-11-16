# Astra

This project was made for Terra week 4.

Puzzle game where you have a second state, Astral. Going through the puzzle, objects and walls may change according to your state, letting you pass through or interact with it.

There's only two levels at the moment and a dev testing environment. 
Bugs may occur. 

Controls:
 - Movement: Arrow keys
 - Action keys:
    - 'Z' to interact
    - 'X' to roll
    - 'C' to open menu
    - 'space' to switch phases

Puzzle mechanics:
 - Boxes: You can pick them up only in Normal
 - Plates: Only boxes can activate
 - Levers: You can toggle them on and off
 - Teleboxes: Boxes that, in Astral, allows you to teleport to its connector
 - Portals: Lets you teleport between them
 - Box Portals: Sends boxes inside to a set location
 - Button: Levers but shorter time on
 - Player Plates: Plates but they look for players instead of boxes
 - Astral Walls: Walls that you can normally pass through but you can't in Astral
 - Normal Walls: Walls that you can't normally pass through but you can in Astral
 - Walls: Self explanatory
 - Fog: Currently only implemented in level 1 but it covers parts of a level unless you're in a certain region

Forms:
 - Normal:
    - In your normal form, well everything looks normal. You have no speed multi. You can interact with most puzzle mechanics
 - Astral:
    - In your astral form, everything should be purple. You will gain a 1.5x speed multi. You won't be able to interact with most puzzle mechanics.

Install Instructions:
 - Download from Releases
   - Unzip folder
   - Run .exe
 - Play in browser (via Itch.io)

---