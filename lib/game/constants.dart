// Tốc độ di chuyển mèo
const double catWalkSpeed = 60.0;
const double catRunSpeed = 200.0;
const double catDashSpeed = 250.0;

// Kích thước mèo
const double catWidth = 80.0;
const double catHeight = 80.0;

// Thời gian tối thiểu / tối đa cho mỗi hành động (giây)
const double minActionTime = 1.0;
const double maxActionTime = 3.5;
const double minIdleTime = 0.8;
const double maxIdleTime = 2.5;

// Frame count cho từng sprite sheet
const int framesIdle = 6;
const int framesWalk = 6;
const int framesRun = 8;
const int framesJump = 6;
const int framesRoll = 6;

// Ngồi trên thuyền câu cá / chèo thuyền
const int framesFishCast = 6;
const int framesFishWait = 6;
const int framesFishReel = 6;
const int framesFishHold = 4;
const int framesRow = 6;
const int framesSleep = 6;

/// Where the caught fish is drawn in each fish-hold frame, per breed, in
/// sheet pixels (one frame is 256 x 256, cat facing right). Frame 0 holds it
/// in the paws at the chest; in frames 1-3 the cat cheers with its arms up
/// and the fish floats just above its head.
const fishHoldPawsByBreed = {
  'orange': [(150.0, 160.0), (134.0, 46.0), (134.5, 39.0), (134.5, 47.0)],
  'black': [(159.0, 165.0), (136.5, 57.0), (136.0, 54.0), (136.0, 60.0)],
  'himalaya': [(158.0, 155.0), (138.0, 32.0), (137.0, 26.0), (137.0, 33.0)],
  'scottish': [(152.0, 155.0), (140.5, 33.0), (138.5, 27.0), (141.0, 33.0)],
  'calico': [(151.0, 150.0), (134.0, 32.0), (132.5, 21.0), (132.5, 31.0)],
};

/// Paw point of [frame] in the fish-hold sheet of breed [cat].
(double, double) fishHoldPaws(String cat, int frame) {
  final paws = fishHoldPawsByBreed[cat] ?? fishHoldPawsByBreed['orange']!;
  return paws[frame.clamp(0, paws.length - 1)];
}

/// How high each jump-sheet frame already draws the cat, as a share of the
/// sprite size. Code that moves the cat itself subtracts this so the feet
/// follow the physics instead of being lifted twice.
const jumpSheetLift = [0.0, .075, .19, .1, 0.0, 0.0];
const int framesTurnAround = 6;
const int framesDragged = 4;
const int framesDropSuccess = 5;
const int framesDropWrong = 5;
const int framesPanic = 4;
const int framesDashEscape = 6;
const int framesCelebrate = 5;
const int framesVanish = 6;

// Tốc độ animation (step time giữa mỗi frame)
const double animationStepTime = 0.12;
const double vanishStepTime = 0.22;
const double sleepStepTime = 0.32;

/// Sprite frame at a normalized rowing stroke; shared by paws and oar art.
int rowingFrame(double cycle) => cycle < .18
    ? 0
    : cycle < .65
        ? 1 + ((cycle - .18) / .47 * 3).floor().clamp(0, 2)
        : 4 + ((cycle - .65) / .35 * 2).floor().clamp(0, 1);
