REBOL [
  Title: {Day 2}
  Date: 02-12-2026
]

data: read/string %data/2.txt

; --- Part 1 ---
waypoints: {roygbv} pos: 1
r1: 0
foreach waypoint data [
  new: index? find waypoints waypoint
  either new > pos [
    r1: r1 + new - pos
  ] [
    r1: r1 - pos + new + length? waypoints
  ]
  pos: new
]
print [{Part 1:} r1]

; --- Part 2 ---
r2: 0
append arranged: copy waypoints take arranged
dist: length? waypoints
until [
  waypoint: take back tail arranged
  while [not none? t: take find data waypoint] [
    r2: r2 + dist
    dist: length? waypoints
  ]
  dist: dist - 1
  empty? arranged
]
print [{Part 2:} r2]
