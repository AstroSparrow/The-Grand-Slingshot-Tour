# The Grand Slingshot Tour (TGST)
### [Tango Golf Sierra Tango]
### My Very first Godot Game (Prototype) as a Tribute to Voyager - 1 and my love for Physics/Space!

(The game is an Early Prototype of an Idea my mind cooked up (As also Evident by the Godot Icon as the Spacecraft lol))

### [Clickie here to Try out the Game yourself! :D](https://the-astronomical-sparrow.itch.io/the-grand-slingshot-tour)


## Some Game-based Eye-Candy :D

<p align="center">
    <img
        src="https://cdn.hackclub.com/01a24b9b-8b88-79a4-92ce-6aaddfdea573/Screenshot%202026-12-06%20190906.png"
        alt="An Urgent Transmission from UESC Mission Control"
        title="An Urgent Transmission from UESC Mission Control"
        width="400"
    >
</p>


<p align="center">
    <img
        src="https://cdn.hackclub.com/01a24b9b-8d2b-75ab-b707-5914ab388ddf/Screenshot%202026-12-06%20191049.png"
        alt="The Player Planning their Earth Outbound Trajectory"
        title="The Player Planning their Earth Outbound Trajectory"
        width="400"
    >
</p>


<p align="center">
    <img
        src="https://cdn.hackclub.com/01a24b9b-8eb9-7c79-b7dd-3875cb77a969/Screenshot%202026-12-06%20191422.png"
        alt="The Player Attaining an Orbit around the Moon"
        title="The Player Attaining an Orbit around the Moon"
        width="400"
    >
</p>


## Backstory
Recently Voyager - 1 Achieved a Distance of 1 Light-day from Earth (Which is an absolutely Jaw-Dropping feat!). And me being a Big Space nerd, I wanted to make something as a Tribute to this Achievement.

Around the same time, I also heard about a the Harvest Game Jam by Hack Club, And i knew i just had to Participate!
So i opened Godot for the very first time and decided to make a Game!


## The Initial Idea for the Game
The theme for the Game Jam was 'BounceBack'. And My Interpretation of the Theme is a Spacecraft using Gravitational Slingshots to achieve Mission objectives! (BounceBack in a way cause the Spacecraft appears to lose it's Trajectory but then emerges out with a Faster Trajectory!)

The Initial Idea of the game was to make a Story-based 2D Game based on real (Well 2D) Orbital Mechanics.

In the story, You are one of the Spacecraft operators for the United Earth Space Council (UESC), and they are just beginning to venture away from Earth in Search of the Great Unknown.

Your job as a Spacecraft Operator is to control and pilot the craft from Low Earth Orbit to their Destination Goals (Depending on the Mission)


I really really really wanna reveal what Story and Ideas i have in my head for the game Going forward but that'd spoil the fun yk...

But, I can give you a hint, The story is in the Name of the Game itself! :D


But that is as far as I am going to reveal rn (Let the Suspense build up a little yk!)



## Controls for the Game

### Main Controls

- Forward Thrust (Spacecraft) : W
- Rotate Left (Spacecraft): A
- Rotate Right (Spacecraft): D
- Show Path Prediction (Spacecraft): P
- Zoom in (Camera): +/=
- Zoom out (Camera): -
- Camera Pan Up (Camera): Keypad 8/Up Arrow
- Camera Pan Left (Camera): Keypad 4/Left Arrow
- Camera Pan Right (Camera): Keypad 6/Right Arrow
- Camera Pan Down (Camera): Keypad 2/Down Arrow
- Open Planner (Planner): Hold Space
- Exit Planner (Planner): Shift+Space
- Retry Mission/Planner: R/Hold R


## Quality of Life/Auxiliary Controls:

- Stop Rotation (Spacecraft): Hold F
- Time Warp (Speed Up): .
- Time Warp (Slow Down): ,
- Time Warp (Speed Reset): 0
- Follow Spacecraft (Camera): H
- Instant Closeup of the Spacecraft (Camera): J
- Toggle Rotation Lock - Prograde (Spacecraft): Z
- Toggle Rotation Lock - Retrograde (Spacecraft): X
- Toggle Rotation Lock - Radial In (Spacecraft): C
- Toggle Rotation Lock - Radial Out (Spacecraft): V



## Features I have currently (Painstakingly) Implemented into the Game
   
- 2D Orbital Mechanics (The coolest thing according to me tbh!)
- Spacecraft Thrust/Rotational Controls
- Trajectory Prediction and Path Visualization
- Interactive Trajectory Planner (The Hardest thing to implement but also the most Useful!)
- Prograde, Retrograde, Radial In and Radial Out Rotation locks.
- Time Acceleration and Deceleration (I have become Doctor Strange muahahaha!)
- Camera Tracking, Zooming and Panning.
- Original Space-Themed Soundtrack by Stellardrone.
- Some hidden Easter Eggs
- Wavy Text (Not a feature but is fun to mention lol!)



## Some more things to add into the Game

- [ ] Build the Story Narrative further
- [ ] Make the Initial Planned 6 Missions
- [ ] Polish up the Game with Proper Music/Sound Effects/Animations etc
- [ ] Replace the Visual Assets with Better ones (Especially the Godot Icon Spacecraft lol)
- [ ] Make Some Interactive Tutorials for the game
- [ ] Make Hand-Drawn Animations explaining the Physics Concepts behind the Gameplay and Further things the Player can do to improve their Trajectories!
- [ ]  Expand the Playable Prototype into a Complete Game
- [ ] Think of more things to add to the Game! :D



## Technical Details (For my Nerd peers!)

- **Engine:** Godot Engine
- **Language:** GDScript
- **Genre:** 2D Space Simulation / Educational Game
- **Core Concept:** Simplified 2D Orbital Mechanics and Gravitational Slingshots



## Setup Instructions
### (For when someone wanna run the Source code itself! (And see my bad coding habits :/))

1. Download and Install Godot 4.7 from their [Official Website](https://godotengine.org/)
2. Clone/Download this [Repository](https://github.com/AstroSparrow/The-Grand-Slingshot-Tour)
3. Open the Godot Project Manager (The First Screen that shows up when you Open Godot)
4. Click on Import Project, And then Open the Cloned/Downloaded Repo and point Godot to the `project.godot` file in the Root of the Repo
5. Open the now Imported Project in Godot
6. Let Godot Import the Assets and the other shtuff
7. Viola! You now have a working copy of my Project for you to do Anything with! (Please don't Judge the Source Code too much lol, It's badly Implemented and the comments are even more... uhm weird...)
   


## Notes

- The Project is still Under Development, And its Physics Implementation is an Educational Simplification rather than a Complete N-Body Orbital Simulation.
- I was more focused on making the Mechanics for the game, So Assets and Design wise the game is kinda lacking (And i apologize for that...). As evident by the Moon Texture being used to show SOI Areas, The Godot Icon as the Spacecraft etc
- I have also (Painstakingly) added a Special "Planner" Feature to the game, Via which you could try out Different Trajectories before commiting to one that works, While in the Planner mode whenever you Fire the engines to Change your Trajectory, It records that data and shows it to you when you actually are doing the Real Trajectory. Do give me your Advice/Thoughts about this feature btw!
- If you want to read through the Source Code of the Project, Beware of an excessive amount of Commented out code btw lol. I have a weird tendency of want to save the things i Implemented Earlier and were later rendered Obsolete (Just for Funsies and Sentimental reasons tbh)



## Music Credits

The following music tracks are featured in The Grand Slingshot Tour:

All music is composed and performed by Stellardrone.

Tracks used:
- Breathe In The Light
- Northern Lights
- To The Great Beyond

Artist: Stellardrone (Edgaras)
Artist's Website: https://stellardrone.bandcamp.com/
License: Creative Commons Attribution 4.0 International (CC BY 4.0)
License URL: https://creativecommons.org/licenses/by/4.0/

The music is credited to its original creator. No ownership of the music is claimed by me or the game!

All rights to the original musical compositions remain with their respective creator.


## License
This project is licensed under the MIT License (Excluding the Musical Assets used ofcourse!).
Suggestions, Ideas, and Feedback are always Welcome and Appreciated! :)


**_I hope you will help the United Earth Space Council (UESC) Reach for the Stars! :)_**

**_Thanks a ton for your time! :D_**