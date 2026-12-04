REBOL [
  Title: {Day 3}
  Date: 03-12-2026
]

data: read/lines %data/3.txt

; --- Part 1 ---
r1: 0
for y 1 length? data 1 [
  for x 1 length? data/1 1 [
    if data/:y/:x = #"#" [
      for delta 1 (length? data/1) - x 1 [
        attempt [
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
]
print [{Part 1:} r1]

; --- Part 2 ---
r2: 0
for y 1 length? data 1 [
  for x 1 length? data/1 1 [
    if data/:y/:x = #"#" [
      for delta-x 1 (length? data/1) - x 1 [
        for delta-y 0 (length? data) 1 [
          attempt [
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
]
print [{Part 2:} r2]
