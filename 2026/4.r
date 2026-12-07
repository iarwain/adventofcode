REBOL [
  Title: {Day 4}
  Date: 04-12-2026
]

data: read/lines %data/4.txt

; --- Part 1 ---
shortest?: function [barcode [string!]] [
  repeat k result: n: length? barcode [
    valid: true
    repeat i k [
      letter: none
      for j i n k [
        if #"?" != new: barcode/:j [
          if all [
            not none? letter
            new != letter
          ][
            valid: false
            break
          ]
          letter: new
        ]
      ]
      unless valid [break]
    ]
    all [valid result: k break]
  ]
  return result
]

r1: 0
foreach barcode data [
  r1: r1 + shortest? barcode
]
print [{Part 1:} r1]

; --- Part 2 ---
r2: shortest? rejoin data
print [{Part 2:} r2]
