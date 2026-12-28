# Godot 4 SpriteFrames timing lab

Why does an eight-frame jump take 900 ms at 10 fps? Watch the fourth frame. Its bar is twice as wide as the others because the pose lasts two beats.

![Three animated robots with timing bars for idle, run and jump](preview.gif)

[Download the example ZIP](https://github.com/drhan-boop/godot-spriteframes-example/archive/refs/heads/main.zip) · [한국어 설명](#한국어)

## Run it

Extract the ZIP. Import `project.godot` in Godot 4.5.1 and press **F5**. All three sprite sheets and the timing inspector are included. No plugins required.

| Key | What changes |
| --- | --- |
| 0 | Compare idle, run and jump side by side |
| 1, 2, 3 | Play the same clip on all three robots |
| R | Replay the current clips, including the one-shot jump |
| S | Toggle quarter-speed playback |
| Space | Pause or resume |

The green segment follows the current frame. Its width represents its share of the clip. The readout shows the duration at normal speed, even in slow motion.

## Try changing one pose

1. Open [ember.tscn](characters/robots/ember.tscn). Select the Actor node and open its SpriteFrames resource.
2. Select **jump**. Change the fourth frame’s duration from 2 to 4. Save and run the project again.
3. Press **3** and then **S**. The orange robot now hangs in the air longer than the others. Press **R** to replay.

Godot stores a relative duration for each frame. At normal playback speed, milliseconds equal `1000 × relative duration / FPS`. With seven ordinary poses and one double-length pose, the jump lasts `(7 + 2) / 10 = 0.9` seconds. After the edit it lasts 1.1 seconds. You can hold a pose without duplicating its texture.

See [lab.gd](lab.gd) for the timeline drawing logic and [ember.tres](characters/robots/ember.tres) for the atlas regions. Each PNG has eight columns and three rows of 32 × 32 cells. Each skin has its own SpriteFrames resource so edits stay independent.

## 한국어

압축을 풀고 Godot 4.5.1에서 `project.godot`을 가져온 뒤 **F5**를 누르세요. 로봇 세 개의 동작과 프레임별 재생 시간을 비교할 수 있습니다.

- **0**은 세 동작 비교, **1·2·3**은 각각 대기·달리기·점프입니다.
- **R**은 처음부터 재생, **S**는 ¼배속 전환, **스페이스**는 일시 정지와 재개입니다.
- 초록색 칸은 현재 프레임입니다. 칸이 넓을수록 오래 유지됩니다. 숫자는 기본 속도 기준입니다.

`characters/robots/ember.tscn`을 열고 Actor 노드의 SpriteFrames에서 jump를 고르세요. 네 번째 프레임의 길이를 2에서 4로 바꾸고 저장한 뒤 **F5 → 3 → S** 순서로 누르면 주황색 로봇이 공중에 더 오래 머뭅니다. 10fps에서 한 박은 100ms이므로 점프는 0.9초에서 1.1초로 늘어납니다.

## How the resources were made

I used [RowPilot, my paid offline batch editor for Godot](https://vinspire63.gumroad.com/l/rowpilot-godot?utm_source=github&utm_medium=readme&utm_campaign=timing_lab) to apply the same three clip recipes to all the sheets and export their .tres and .tscn files. You can run and edit this example with Godot alone.

세 시트에 같은 동작을 적용할 때는 직접 만든 유료 일괄 편집기 RowPilot을 썼습니다. 이 무료 예제는 Godot만 있으면 실행하고 수정할 수 있습니다.

Built with AI assistance. You may use and modify this example and the robots in personal and commercial games. Please do not resell or redistribute the standalone asset pack. This is an independent project.
