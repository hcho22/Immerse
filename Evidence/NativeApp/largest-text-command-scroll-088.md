# Largest-text Load Film command scroll (088)

`JournalFlowTests/testLargestDynamicTypeCatalogAndLandscapeSettings` failed once on CI, in the light run of `ui-flows` (run 46817323015, 2026-12-02).
It reported that `load-film` was not hittable and that `load-film-sound` failed the contrast check.

## What happened

- The test scrolled until `load-film` was hittable, which holds while only a sliver of it shows.
- The recording shows the list stopped with the command cut off by the bottom edge and the title field already half under the navigation bar.
- The short drags that follow look for the 33.9 point gap between the title field and the access row, and assume the list starts below it, at the end of the screen.
- The list had already passed that gap, so ten drags carried it on to the Film title heading.
- There the command was off screen, and the Sound text sat under the navigation bar, where the contrast check measured it.
- In the passing run 46817311610 the list started lower and five drags reached the gap.

## The change

The test now scrolls until the whole command shows.
From the frames in the failing run, the bottom of `load-film` is 756 points below the top of `load-entitlement`.
With the command whole, its bottom is at or above y 834, so the access row starts at or above y 78.
That is always before the gap, which the drags reach with the access row between y 132 and y 166.
The screen itself did not change, and no check was removed.

## How it was checked

All runs were on an Intel Mac's iOS simulator, with `CODE_SIGNING_ALLOWED=NO` as on CI.

- Without help, the old and the new test each passed 4 runs of 4, so the CI failure did not happen by itself here.
- With temporary lines that first left the list where CI's had stopped (`load-film` from y 819.7, `load-entitlement` from y 206.9, the command still hittable), the old test failed on the same `load.isHittable` check and the new test passed.
- An earlier forced run of the old test passed, but it never recorded the forced start, so it is not counted.
- With signing on, the screen offers the Trial Film, whose access row is too tall for the command to share the screen with it, and the new test failed 3 runs of 3.
  The old test was not run that way.
  CI and `Scripts/validate-local.sh` never sign.
