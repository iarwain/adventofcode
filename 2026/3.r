REBOL [
  Title: {Day 3}
  Date: 03-12-2026
]

data: read/lines %data/3.txt
width: length? data/1 height: length? data

; --- Part 1 ---
r1: 0
for y 1 height 1 [
  for x 1 width 1 [
    if data/:y/:x = #"#" [
      for delta 1 min (height - y) (width - x) 1 [
        all [
          data/:y/(x + delta) = #"#"
          data/(y + delta)/:x = #"#"
          data/(y + delta)/(x + delta) = #"#"
          r1: r1 + 1
        ]
      ]
    ]
  ]
]
print [{Part 1:} r1]

; --- Part 2 ---
r2: 0
for y 1 height 1 [
  for x 1 width 1 [
    if data/:y/:x = #"#" [
      for delta-x 1 (min (height - y) (width - x)) 1 [
        for delta-y 0 (min (height - y - delta-x) (x - 1)) 1 [
          all [
            data/(y + delta-y)/(x + delta-x) = #"#"
            data/(y + delta-y + delta-x)/(x + delta-x - delta-y) = #"#"
            data/(y + delta-x)/(x - delta-y) = #"#"
            r2: r2 + 1
          ]
        ]
      ]
    ]
  ]
]
print [{Part 2:} r2]
