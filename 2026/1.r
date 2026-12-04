REBOL [
  Title: {Day 1}
  Date: 01-12-2026
]

data: map-each line read/lines %data/1.txt [load line]

; --- Part 1 ---
hist: copy []
foreach entry data [
  either item: find/skip hist entry 2 [
    item/2: item/2 + 1
  ] [
    append hist reduce [entry 1]
  ]
]
r1: 1
foreach thing copy/part extract sort/skip/compare/reverse hist 2 [2] 2 3 [
  r1: r1 * thing
]
print [{Part 1:} r1]

; --- Part 2 ---
r2: 1
foreach thing copy/part extract sort/skip/compare hist 2 [2] 2 3 [
  r2: r2 * thing
]
print [{Part 2:} r2]
