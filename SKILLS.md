# 47 hồ sơ kỹ năng · PukiOffline 1.1

Bảng tham khảo từ cấu hình PC. Chiêu trong IPA có thể chỉ thực hiện một phần mô tả. Dấu — là trường không có trong cấu hình. Thông số ghi trong văn bản có thể khác phiên bản PC.

| Pet | ID | Mana | Nộ | Hồi chiêu | Cấp yêu cầu | Sao tối đa |
|---|---:|---:|---:|---:|---:|---:|
| GiantTotem | 84 | 100 | 100 | 2 | 13 | — |
| Raileo | 146 | 100 | 100 | 2 | 13 | — |
| Blazewing | 193 | 100 | 100 | 2 | 13 | — |
| TheReaper | 196 | 100 | 100 | 2 | 13 | — |
| HolyKnight | 248 | 100 | 100 | 2 | 13 | — |
| Inferno | 320 | 100 | 100 | 2 | 13 | — |
| Sphinx | 355 | 100 | 100 | 2 | 13 | — |
| Lunaria | 383 | 100 | 100 | 2 | 13 | — |
| Vexlow | 403 | 100 | 100 | 2 | — | — |
| VoltWyrm | 801 | 100 | 100 | 2 | 13 | — |
| King Ignis | 1125 | 50 | 100 | 2 | — | — |
| HolyGlint | 1128 | 100 | 100 | 2 | — | — |
| GiantWhale | 1207 | 0 | 0 | 2 | — | — |
| HT Yingbei | 2001 | 100 | 100 | 2 | — | 4 |
| HT Xerneas | 2002 | 100 | 100 | 2 | — | 4 |
| HT Shura | 2005 | 100 | 100 | 2 | — | 4 |
| HT Aliclipse | 2007 | 100 | 100 | 2 | — | 4 |
| HT Bianying | 2008 | 100 | 100 | 2 | — | 4 |
| GL Lucky | 2301 | 100 | 100 | 2 | — | 4 |
| MG Zidarose | 3001 | 100 | 100 | 2 | — | 4 |
| MG Icarus | 3004 | 150 | 150 | 2 | — | 4 |
| MG Prysma | 3005 | 120 | 120 | 2 | — | 4 |
| MG TwinFrost | 3007 | 120 | 100 | 2 | — | 4 |
| MG Zero | 3008 | 120 | 100 | 2 | — | — |
| MG Yuki | 3010 | 100 | 100 | 2 | — | 4 |
| GL Glank | 3011 | 150 | 100 | 2 | — | 4 |
| Mega FirePunch | 3012 | 120 | 100 | 2 | — | 4 |
| GL DKnight | 3013 | 100 | 100 | 2 | — | 4 |
| MG Nhusago | 3014 | 120 | 120 | 2 | — | 4 |
| GL Sword | 3015 | — | — | 2 | — | 4 |
| MG Hyon | 3016 | 120 | 120 | 2 | — | 4 |
| GL Aqua | 3017 | 120 | 120 | — | — | 4 |
| MG Ahrina | 3018 | 120 | 120 | 2 | — | 4 |
| GL Chess Master | 3019 | 120 | 120 | — | — | 4 |
| GL God | 3021 | 120 | 120 | — | — | 4 |
| GL Fairy | 3023 | 120 | 120 | — | — | 4 |
| GL Four | 3025 | 0 | 0 | — | — | 4 |
| Galaxy X | 3027 | 120 | 120 | 2 | — | 4 |
| GL Perona | 3029 | 120 | 120 | 2 | — | 4 |
| GL Akuma | 3031 | 120 | 120 | 2 | — | 4 |
| GL Hagi | 3033 | 0 | 0 | — | — | 4 |
| MGs Reaper | 3081 | 120 | 120 | 2 | — | 4 |
| MG Issylt | 200021 | 120 | 120 | 2 | — | 4 |
| HT Spellhowler | 200022 | 100 | 100 | 2 | — | 4 |
| HT Orithyia | 200023 | 100 | 100 | 2 | — | 4 |
| MG Elpidios | 200024 | 120 | 120 | 2 | — | 4 |
| MG TwinFlame | 200025 | 120 | 100 | 2 | — | 4 |

## Nội dung tham khảo

### GiantTotem · 84

*Văn bản trong bộ cài*

100 mana  - 100 nộ: Gây ST bằng với 6 Kiếm. Tăng 100% hiệu quả hồi máu cho toàn đội trong 2 lượt

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "r_lv": 13,
  "mp": 100,
  "effect": [
    {
      "v": 100,
      "id": 14,
      "turn": 3,
      "target": "team"
    }
  ],
  "factor": 6,
  "ap": 100
}
```

</details>

### Raileo · 146

*Văn bản trong bộ cài*

100 mana  - 100 nộ: Gây ST bằng với 5 Kiếm. Giảm 20% Giáp của đối thủ trong 2 lượt

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "r_lv": 13,
  "mp": 100,
  "effect": [
    {
      "v": 20,
      "id": 5,
      "turn": 2,
      "target": "op"
    }
  ],
  "factor": 5,
  "ap": 100
}
```

</details>

### Blazewing · 193

*Văn bản trong bộ cài*

100 mana  - 100 nộ: Gây ST bằng với 6 Kiếm. Giảm 70% hiệu quả hồi máu của đối thủ trong 2 lượt

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "r_lv": 13,
  "mp": 100,
  "effect": [
    {
      "v": 70,
      "id": 17,
      "turn": 3,
      "target": "op"
    }
  ],
  "factor": 6,
  "ap": 100
}
```

</details>

### TheReaper · 196

*Văn bản trong bộ cài*

100 mana - 100 nộ: Gây ST bằng với 6 Kiếm. Triệt tiêu 50 mana của đối thủ, khiến đối thủ không thể sử dụng viên mana trong 1 lượt

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "r_lv": 13,
  "mp": 100,
  "effect": [
    {
      "id": 23,
      "turn": 2,
      "target": "op"
    }
  ],
  "factor": 6,
  "destroy_mana": 50,
  "ap": 100
}
```

</details>

### HolyKnight · 248

*Văn bản trong bộ cài*

100 mana  - 100 nộ: Gây ST bằng với 5 Kiếm. Tăng 5% ST cho cả đội trong 1 lượt

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "r_lv": 13,
  "mp": 100,
  "effect": [
    {
      "v": 5,
      "id": 20,
      "turn": 2,
      "target": "team"
    }
  ],
  "factor": 5,
  "ap": 100
}
```

</details>

### Inferno · 320

*Văn bản trong bộ cài*

100 mana  - 100 nộ: Gây ST bằng với 5 Kiếm. Tăng 10% tỉ lệ chí mạng của cả đội trong 1 lượt

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "r_lv": 13,
  "mp": 100,
  "effect": [
    {
      "v": 10,
      "id": 19,
      "turn": 2,
      "target": "team"
    }
  ],
  "factor": 5,
  "ap": 100
}
```

</details>

### Sphinx · 355

*Văn bản trong bộ cài*

100 mana  - 100 nộ: Gây ST bằng với 6 Kiếm. Xóa bỏ hiệu ứng bất lợi trên bản thân và đồng đội

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "r_lv": 13,
  "mp": 100,
  "factor": 6,
  "ap": 100
}
```

</details>

### Lunaria · 383

*Văn bản trong bộ cài*

100 mana  - 100 nộ: Gây ST bằng với 5 Kiếm. Khiến đối thủ không thể sử dụng viên Kiếm trong 1 lượt

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "r_lv": 13,
  "mp": 100,
  "effect": [
    {
      "id": 13,
      "turn": 2,
      "target": "op"
    }
  ],
  "factor": 5,
  "ap": 100
}
```

</details>

### Vexlow · 403

*Văn bản trong bộ cài*

100 mana  - 100 nộ: Gây ST bằng với 5 Kiếm. Hồi 10% HP tối đa cho toàn đội. Hồi lại 50 mana sau khi dùng.

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 100,
  "heal": 10,
  "rg_mp": 50,
  "factor": 5,
  "ap": 100,
  "target": "team"
}
```

</details>

### VoltWyrm · 801

*Văn bản trong bộ cài*

100 mana  - 100 nộ: Gây ST bằng với 6 Kiếm. Khiến đối thủ nhận thêm 30% ST từ hệ Thổ (kéo dài 2 lượt)

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "r_lv": 13,
  "mp": 100,
  "effect": [
    {
      "v": 30,
      "id": 10,
      "turn": 3,
      "ele": "g",
      "target": "op"
    }
  ],
  "factor": 5,
  "ap": 100
}
```

</details>

### King Ignis · 1125

*Văn bản trong bộ cài*

50 mana - 100 nộ: Gây ST bằng với 6 Kiếm. Triệt tiêu 100 nộ của đối thủ

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "destroy_angry": 100,
  "mp": 50,
  "factor": 6,
  "ap": 100
}
```

</details>

### HolyGlint · 1128

*Văn bản trong bộ cài*

Gây ST bằng với 5 Kiếm. Toàn đội giảm 25% sát thương nhận vào trong 1 lượt

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 100,
  "effect": [
    {
      "v": 25,
      "id": 1,
      "turn": 1,
      "target": "team"
    }
  ],
  "factor": 5,
  "ap": 100
}
```

</details>

### GiantWhale · 1207

*Văn bản trong bộ cài*

Nội tại Tăng 2000 HP tối đa cho toàn đội (không cộng dồn)

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 0,
  "hp": 2000,
  "passive": true,
  "ap": 0
}
```

</details>

### HT Yingbei · 2001

*Văn bản trong bộ cài*

100 mana  - 100 nộ: Chỉ định ăn 1 loại viên trên bàn (số lượng phụ thuộc theo cấp độ Pet)

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 100,
  "ap": 100
}
```

</details>

### HT Xerneas · 2002

*Văn bản trong bộ cài*

100 mana  - 100 nộ: Ăn viên Kiếm, viên Mana trên bàn (số lượng phụ thuộc theo cấp độ Pet).

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 100,
  "ap": 100
}
```

</details>

### HT Shura · 2005

*Tóm tắt video và ảnh*

Gây sát thương bằng 7 Kiếm và hồi 10% sát thương gây ra.

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 100,
  "heal": 10,
  "factor": 7,
  "ap": 100
}
```

</details>

### HT Aliclipse · 2007

*Văn bản trong bộ cài*

100 mana  - 100 nộ: Ăn viên Kiếm, viên Nộ trên bàn (số lượng phụ thuộc theo cấp độ Pet).

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 100,
  "ap": 100
}
```

</details>

### HT Bianying · 2008

*Văn bản trong bộ cài*

100 mana  - 100 nộ: Ăn viên Kiếm và viên Máu trên bàn (số lượng phụ thuộc theo cấp độ Pet)

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 100,
  "ap": 100
}
```

</details>

### GL Lucky · 2301

*Văn bản trong bộ cài*

100 mana  - 100 nộ: Chọn 1 trong 3 thẻ bài để gây ST.
-Bài xanh: Gây ST bằng với 7 Kiếm, hồi lại 100 mana.
-Bài đỏ: Gây ST bằng với 6 Kiếm, hồi máu bằng 10% ST gây ra, hồi lại 100 nộ.
-Bài vàng: Gây ST bằng với 5 Kiếm, choáng kẻ địch trong 1 lượt.
 Mỗi lần ra skill thứ 4, 100% chí mạng.
- 3 Sao: Khi kéo viên nộ, mana sẽ đc x2 giá trị
- 4 Sao: Các thẻ bài tăng thêm ST ứng với 5% HP hiện tại của đối thủ (tối đa 500k HP đối với Boss vô hạn máu)
 + Bài xanh:: Giảm 100 mana của đối thủ
 + Bài đỏ:: Giảm 10% chí mạng của đối thủ trong 1 lượt

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 100,
  "cards": {
    "red": {
      "effect_4star": [
        {
          "v": 10,
          "id": 28,
          "turn": 2,
          "target": "op"
        }
      ],
      "ls": 0.3,
      "factor": 6,
      "ap": 100
    },
    "blue": {
      "mn": 100,
      "factor": 7
    },
    "yellow": {
      "mp": 150,
      "effect": [
        {
          "id": 6,
          "turn": 2,
          "target": "op"
        }
      ],
      "factor": 5,
      "ap": 150
    }
  },
  "value_4star": 2.0,
  "heals": {
    "5": 10,
    "20": 60,
    "10": 30
  },
  "bonus_dmg_4star": 5,
  "effect_clean": [
    {
      "stack": true,
      "v": 30,
      "id": 77,
      "turn": 3,
      "target": "me"
    }
  ],
  "bonus_dmg_4star_dot_pha": 5,
  "effect_stack": [
    {
      "stack": true,
      "buff_hp": 5000,
      "max_buff": 50,
      "buff_atk": 30,
      "id": 76,
      "turn": 99999,
      "target": "me"
    }
  ],
  "ap": 100
}
```

</details>

### MG Zidarose · 3001

*Văn bản trong bộ cài*

120 mana  - 120 nộ: Ăn ngẫu nhiên 3 hàng ngang trên bàn

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 100,
  "row": 3,
  "ap": 100
}
```

</details>

### MG Icarus · 3004

*Văn bản trong bộ cài*

150 mana  - 150 nộ: Ăn 1 vùng lớn trên bàn chơi (x2 giá trị viên Kiếm ăn được trong vùng)
3 Sao: X2 viên Nộ ăn được trong vùng
4 Sao: X2 các viên ăn được trong vùng, viên Kiếm đc x3

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 150,
  "ap": 150
}
```

</details>

### MG Prysma · 3005

*Văn bản trong bộ cài*

120 mana  - 120 nộ: Chọn 1 viên, sẽ nổ ngang, dọc tại viên đó, viên Kiếm ăn được sẽ x3. Gây hiệu ứng Mảnh Băng, tồn tại 2 lượt. Khi tích đủ 3 Mảnh Băng sẽ đóng băng đối thủ trong 1 lượt

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 120,
  "effect": [
    {
      "stack": true,
      "v": 30,
      "effect": [
        {
          "v": 30,
          "id": 27,
          "turn": 2,
          "target": "op"
        }
      ],
      "id": 26,
      "turn": 3,
      "target": "op"
    }
  ],
  "effect_3star": [
    {
      "stack": true,
      "v": 30,
      "effect": [
        {
          "v": 30,
          "id": 27,
          "turn": 2,
          "target": "op"
        }
      ],
      "id": 26,
      "turn": 4,
      "target": "op"
    }
  ],
  "ap": 120
}
```

</details>

### MG TwinFrost · 3007

*Văn bản trong bộ cài*

120 mana  - 100 nộ: Chọn 2 viên, sẽ nổ ngang, dọc tại viên đó, viên Kiếm ăn được sẽ x2. Tích lũy thêm 1 Stack lên bản thân (tồn tại 2 lượt, tối đa 5 Stack, tích lũy thêm sẽ về 1). Mỗi Stack tăng 10% tỉ lệ chí mạng.

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 120,
  "effect": [
    {
      "stack": true,
      "max": 5,
      "v": 10,
      "id": 34,
      "turn": 3,
      "max_4star": 10,
      "target": "me"
    }
  ],
  "ap": 100
}
```

</details>

### MG Zero · 3008

*Tóm tắt video và ảnh*

Chọn hai hàng ngang để thu đá.

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 120,
  "row": 2,
  "ap": 100
}
```

</details>

### MG Yuki · 3010

*Tóm tắt video và ảnh*

7 Kiếm. Bong bóng phản 20% sát thương, tối đa 100.000 trong một lượt. 3★ hoàn 50 mana và nộ. 4★ phản 50%, tối đa 250.000 trong hai lượt.

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 100,
  "effect_4star": [
    {
      "max_dmg_4star": -250000,
      "return_dmg_4star": 50,
      "max_dmg": -100000,
      "return_dmg": 20,
      "id": 60,
      "turn": 3,
      "buff_4star": 25,
      "target": "op"
    }
  ],
  "rg_mp_3star": 50,
  "effect": [
    {
      "max_dmg_4star": -250000,
      "return_dmg_4star": 50,
      "max_dmg": -100000,
      "return_dmg": 20,
      "id": 60,
      "turn": 2,
      "buff_4star": 25,
      "target": "op"
    }
  ],
  "rg_ap_3star": 50,
  "factor": 7,
  "ap": 100
}
```

</details>

### GL Glank · 3011

*Văn bản trong bộ cài*

150 mana  - 100 nộ: Gây ST bằng với 4 Kiếm và tăng thêm 1000 sát thương + thêm với mỗi viên giáp trên bàn. Toàn đội giảm 30% sát thương nhận vào trong 2 lượt. (Hồi lại 50 mana)
- 3 Sao: Khi kéo viên nộ, mana sẽ đc x2 giá trị
- 4 Sao: Hồi HP bằng với 50% ST gây ra

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 150,
  "value_4star": 2.0,
  "effect": [
    {
      "v": 30,
      "id": 1,
      "turn": 2,
      "target": "team"
    }
  ],
  "heal_3star": 50,
  "rg_mp": 50,
  "factor_diamond": 1000,
  "factor": 4,
  "ap": 100
}
```

</details>

### Mega FirePunch · 3012

*Tóm tắt video và ảnh*

Chọn hai ô nổ ngang dọc, nhân đôi Kiếm. 3★ nhân đôi đá trên đường nổ.

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 120,
  "destroy_angry_factor": 10,
  "ap": 100
}
```

</details>

### GL DKnight · 3013

*Văn bản trong bộ cài*

Skill 1: 100 mana - 100 nộ: Đặt dấu ấn lên đối thủ, gây ST bằng với 8 Kiếm (hồi lại 50 nộ sau khi dùng). Tích lũy thêm 1 Stack (tối đa 6)
Skill 2: 100 mana - 100 nộ: Hồi HP bằng với 10000 + 30% ST gây ra từ khi có dấu ấn (tối đa 100k ST tích lũy). Tích lũy thêm 1 Stack (tối đa 6)
Mỗi Stack Tăng 6% ST và 10% HP tối đa
3 Sao: Tăng thêm 200 mana tối đa.
4 Sao:
 + Khi kéo viên nộ, mana sẽ đc x2 giá trị.
 + Khi sử dụng Skill 1, gây hiệu ứng giảm 50% hồi máu trong 2 lượt. Mỗi Stack tăng thêm ST bằng 1% HP tối đa của đối thủ
 + Nâng giới hạn Skill 3 lên 10.

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 100,
  "cards": {
    "1": {
      "bonus_dmg_4star": 1,
      "effect_4star": [
        {
          "v": 50,
          "id": 17,
          "turn": 3,
          "target": "op"
        }
      ],
      "effect": [
        {
          "cd": 0,
          "stack": true,
          "buff_hp": 10,
          "max": 6,
          "v": 6,
          "id": 21,
          "turn": 99999,
          "target": "me"
        }
      ],
      "factor": 8,
      "rg_ap": 50
    },
    "2": {
      "effect": [
        {
          "cd": 0,
          "stack": true,
          "buff_hp": 10,
          "max": 6,
          "v": 6,
          "id": 21,
          "turn": 99999,
          "target": "me"
        }
      ],
      "heal": 10000,
      "heal_stack": 30
    },
    "3": {
      "mp": 100,
      "effect": [
        {
          "cd": 3,
          "stack": true,
          "buff_hp": 10,
          "max": 6,
          "v": 6,
          "id": 21,
          "turn": 99999,
          "target": "me"
        }
      ],
      "rg_mp": 200,
      "ap": 100,
      "rg_ap": 200
    }
  },
  "value_4star": 2.0,
  "ap": 100
}
```

</details>

### MG Nhusago · 3014

*Tóm tắt video và ảnh*

Nổ ngang dọc, nhân đôi Kiếm. 3★ thêm một ô. 4★ có cơ hội giải độc.

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 120,
  "ratio_4star": 30,
  "ap": 120
}
```

</details>

### GL Sword · 3015

*Văn bản trong bộ cài*

Kéo đủ Kim Cương sẽ ra kỹ năng.
Mốc 9/10/11/12 sẽ gây sát thương tương ứng 6/7/8/9 viên Kiếm, hồi máu dựa vào 15/25/35/45% sát thương gây ra.
- 3 Sao: Khi kéo viên máu sẽ đc x2 giá trị.
- 4 Sao: Mỗi mốc kĩ năng giảm 1 điểm yêu cầu. Khi ra kỹ năng có 40% cơ hội xóa bỏ mọi trạng thái bất lợi của bản thân

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "cost": [
    9,
    10,
    11,
    12
  ],
  "cards": {
    "ls": [
      15,
      25,
      35,
      45
    ],
    "factor": [
      6,
      7,
      8,
      9
    ]
  },
  "value_4star": 2.0,
  "ratio_clean_4star": 40
}
```

</details>

### MG Hyon · 3016

*Văn bản trong bộ cài*

120 mana  - 120 nộ: Chọn 2 viên, sẽ nổ ngang, dọc tại viên đó, viên Kiếm ăn được sẽ x2. Gây Câm Lặng đối thủ trong 2 lượt

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "ratio_pvp": 40,
  "mp": 120,
  "effect": [
    {
      "id": 30,
      "turn": 3,
      "target": "op",
      "ratio_silent_3star": 40
    }
  ],
  "ap": 120
}
```

</details>

### GL Aqua · 3017

*Văn bản trong bộ cài*

120 mana  - 120 nộ: Ăn các viên Mana và Hút trên bàn, gây ST thêm bằng với Tổng viên lúc ăn x2000.
Khi ra kỹ năng sẽ để lại Kết Ấn (tồn tại 2 lượt), khi tích đủ 3 Kết Ấn sẽ gây thêm ST bằng với 7% HP tối đa của đổi thủ, hồi lại lượng HP ứng với 5% HP tối đa của đối thủ. Khi đối thủ còn dưới 10% HP, có 5% cơ hội kết liễu đối thủ.
- 3 Sao: Mỗi 3 lượt bản thân, tạo 1 lớp giáp (tồn tại 2 lượt), nếu kẻ địch tấn công sẽ phản lại 150% ST (không gây kết liễu đối thủ)
 - 4 Sao: Tăng ngưỡng kết liễu của Kết Ấn lên thành 30% HP và 30% cơ hội.

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "mp": 120,
  "effect": [
    {
      "stack": true,
      "p_die_4star": 30,
      "p_die": 5,
      "hp": 7,
      "heal": 5,
      "id": 31,
      "turn": 3,
      "low_hp": 10,
      "low_hp_4star": 30,
      "target": "op"
    }
  ],
  "factor_diamond": 2000,
  "effect_shield": [
    {
      "stack": true,
      "max": 3,
      "effect": [
        {
          "return_dmg": 150,
          "heal": 100,
          "id": 32,
          "turn": 2,
          "target": "me"
        }
      ],
      "id": 33,
      "turn": 999,
      "target": "me"
    }
  ],
  "ap": 120
}
```

</details>

### MG Ahrina · 3018

*Tóm tắt video và ảnh*

Nổ ngang dọc. Miêu Thuật có thể vô hiệu hóa kỹ năng và Pow. 4★ thêm một ô.

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 120,
  "effect": [
    {
      "id": 47,
      "turn": 2,
      "target": "op"
    }
  ],
  "ratio_3star": 33,
  "ratio_0star": 5,
  "ap": 120,
  "ratio_2star": 11
}
```

</details>

### GL Chess Master · 3019

*Văn bản trong bộ cài*

120 mana  - 120 nộ: Ăn các viên Mana và Nộ trên bàn, gây ST thêm bằng với Tổng viên lúc ăn x1500. Tích lũy 1 Nước cờ cho bản thân (tối đa 30). Hồi 0.5% x Nước cờ HP tối đa cho bản thân.
 - 10 Nước cờ: Tăng 2000 Giáp.
 - 20 Nước cờ: Kháng Hút Mana.
 - 30 Nước cờ: Kháng Hút Nộ

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "mp": 120,
  "effect": [
    {
      "stack": true,
      "buff_hp": 3,
      "max": 20,
      "id": 42,
      "turn": 99999,
      "max_heal": 10,
      "chess_10": 1000,
      "target": "me"
    }
  ],
  "heal": 5.0,
  "dmg_hp_4star": 15,
  "factor_diamond": 1500,
  "ap": 120
}
```

</details>

### GL God · 3021

*Tóm tắt video và ảnh*

Tích Kim Cang để giảm sát thương độc. Hàng Yêu tích Hộ Thể để bảo vệ đội.

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "noi_tai_1star": 5,
  "mp": 120,
  "heals": {
    "5": 5,
    "20": 50,
    "10": 20
  },
  "cost_count_dm": 2,
  "effect_swap": [
    {
      "stack": true,
      "buff_hp": 3,
      "max": 20,
      "id": 44,
      "turn": 9999,
      "target": "me"
    },
    {
      "v": 30,
      "id": 17,
      "turn": 2,
      "target": "op"
    }
  ],
  "ap": 120,
  "bonus_dmg": {
    "25": 350,
    "15": 250,
    "5": 150,
    "30": 400,
    "20": 300,
    "10": 200
  },
  "heal_swap": 10,
  "effect_4star": [
    {
      "stack": true,
      "max": 3,
      "id": 45,
      "turn": 9999,
      "effect_shield": [
        {
          "id": 46,
          "turn": 1,
          "target": "team"
        }
      ],
      "target": "me"
    }
  ],
  "heal_swap_5": 80,
  "effect": [
    {
      "stack": true,
      "buff_hp": 3,
      "max": 20,
      "id": 44,
      "turn": 9999,
      "target": "me"
    },
    {
      "stack": true,
      "buff_hp": 3,
      "max": 20,
      "id": 44,
      "turn": 9999,
      "target": "me"
    }
  ],
  "ratio_noi_tai_1star": 10,
  "factor_diamond": 1500,
  "factor_swap": 4
}
```

</details>

### GL Fairy · 3023

*Văn bản trong bộ cài*

120 mana  - 120 nộ: Ăn các viên Kiếm và Máu trên bàn, gây ST thêm bằng với Tổng viên lúc ăn x1500. Tích lũy 1 Tầng Khí cho bản thân (tối đa 5). Mỗi Tầng Khí tăng thêm 5% HP tối đa, 5% tỉ lệ thanh tẩy mọi hiệu ứng bất lợi khi sử dụng kĩ năng
- 3 Sao: Gây hiệu ứng Tinh Linh lên đối thủ (2 lượt), giảm 20% sức tấn công của đối thủ, đồng thời tăng 40% sát thương phải nhận.
- 4 Sao: Tăng giá trị tỉ lệ thanh tẩy từ 5% -> 10%. Hồi 50 nộ, 50 mana khi sử dụng kỹ năng

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "mp": 120,
  "effect": [
    {
      "stack": true,
      "buff_hp": 5,
      "v_4star": 10,
      "max": 5,
      "v": 5,
      "id": 35,
      "turn": 99999,
      "target": "me"
    }
  ],
  "effect_3star": [
    {
      "reduce": 20,
      "id": 36,
      "turn": 3,
      "more_st": 40,
      "target": "target"
    }
  ],
  "factor_diamond": 1500,
  "rg_mp": 50,
  "ap": 120,
  "rg_ap": 50
}
```

</details>

### GL Four · 3025

*Tóm tắt video và ảnh*

Tích Công Nghệ bằng combo. Tăng HP và Kiếm, hồi máu và giảm sát thương chí mạng.

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "noi_tai_1star": 5,
  "mp": 0,
  "heals": {
    "15": 30,
    "5": 20,
    "30": 40
  },
  "cost_count_dm": 2,
  "effect_swap": [],
  "ratio_clean": 100,
  "ap": 0,
  "factors": [
    7.1,
    9.1,
    9.1,
    9.1,
    9.1,
    10.1
  ],
  "ratio_clean_mini": 50,
  "bonus_dmg": {
    "25": 350,
    "15": 250,
    "5": 150,
    "30": 400,
    "20": 300,
    "10": 200
  },
  "heal_swap": 10,
  "effect_4star": [],
  "heal_swap_5": 80,
  "effect": [],
  "ratio_noi_tai_1star": 10,
  "factor_diamond": 100,
  "factor_swap": 4,
  "effect_stack": [
    {
      "stack": true,
      "buff_hp": 2500,
      "max_buff_3star": 100,
      "max_buff": 50,
      "buff_atk": 10,
      "reduce_dmg_crit": 20,
      "id": 59,
      "turn": 99999,
      "effect_reduce": [
        {
          "v": 15,
          "id": 1,
          "turn": 2,
          "target": "me"
        }
      ],
      "target": "me"
    }
  ],
  "ratio_clean_combo_5": 80
}
```

</details>

### Galaxy X · 3027

*Tóm tắt video và ảnh*

Thủy Kích • Chọn hai ô phá hàng và cột. Tích Long Nhãn từ mana và cường hóa Tất Sát.

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 120,
  "heals": {
    "60": 40,
    "30": 30,
    "10": 20
  },
  "bonus_dmg_4star": 5,
  "effect_4star": [
    {
      "stack": true,
      "max": 3,
      "id": 57,
      "turn": 9999,
      "target": "me"
    }
  ],
  "heal_battu": 35,
  "factor_diamond": 5,
  "effect_stack": [
    {
      "stack": true,
      "buff_hp": 2500,
      "max_buff_3star": 100,
      "max_buff": 50,
      "p_die": 100,
      "buff_atk": 5,
      "id": 56,
      "turn": 99999,
      "low_hp": 20,
      "target": "me"
    }
  ],
  "ap": 120,
  "ratio_noi_tai_4star": 10
}
```

</details>

### GL Perona · 3029

*Tóm tắt video và ảnh*

Tích Đoạt Mệnh để tăng máu và Kiếm. Các mốc mở hồi phục, kháng hiệu ứng và bảo hộ.

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 120,
  "heals": {
    "15": 30,
    "5": 20,
    "30": 40
  },
  "bonus_dmg_4star": 5,
  "effect_battu": [
    {
      "stack": true,
      "v": 35,
      "id": 52,
      "turn": 99999,
      "target": "team"
    }
  ],
  "effect_4star": [
    {
      "stack": true,
      "max": 3,
      "effect_battu": [
        {
          "v": 35,
          "id": 52,
          "turn": 1,
          "target": "team"
        }
      ],
      "id": 51,
      "turn": 9999,
      "target": "me"
    }
  ],
  "heal_battu": 35,
  "doatmenh_2_battu": 9,
  "effect_stack": [
    {
      "stack": true,
      "buff_hp": 5000,
      "max_buff_3star": 50,
      "max_buff": 30,
      "buff_atk": 10,
      "id": 50,
      "turn": 99999,
      "target": "me"
    }
  ],
  "ap": 120,
  "ratio_noi_tai_4star": 10
}
```

</details>

### GL Akuma · 3031

*Tóm tắt video và ảnh*

Chọn hướng chém. Hợp thể với Angelina tăng hiệu quả câm lặng hoặc suy yếu.

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 120,
  "cards": {
    "1": {
      "ratio_couple": 40,
      "effect": [
        {
          "id": 6,
          "turn": 2,
          "target": "op"
        }
      ],
      "factor": 8.2,
      "ratio": 25
    },
    "2": {
      "ratio_couple": 80,
      "effect": [
        {
          "id": 30,
          "turn": 3,
          "target": "op",
          "ratio_silent_3star": 0
        }
      ],
      "factor": 8.8,
      "ratio": 40
    },
    "3": {
      "effect": [
        {
          "v": 30,
          "id": 62,
          "turn": 2,
          "target": "op"
        }
      ],
      "effect_couple": [
        {
          "v": 50,
          "id": 62,
          "turn": 2,
          "target": "op"
        }
      ],
      "factor": 8.8
    },
    "4": {
      "effect": [
        {
          "id": 63,
          "turn": 3,
          "more_st": 20,
          "target": "op"
        }
      ],
      "effect_couple": [
        {
          "id": 63,
          "turn": 3,
          "more_st": 40,
          "target": "op"
        }
      ],
      "factor": 8.8
    }
  },
  "heals": {
    "15": 30,
    "5": 20,
    "50": 60,
    "30": 50
  },
  "bonus_dmg_4star": 5,
  "effect_4star": [
    {
      "stack": true,
      "max": 3,
      "id": 65,
      "turn": 9999,
      "target": "me"
    }
  ],
  "rg_mp": 50,
  "effect_stack": [
    {
      "stack": true,
      "buff_hp": 2500,
      "max_buff_3star": 100,
      "max_buff": 50,
      "buff_atk": 15,
      "reduce_dmg_crit": 20,
      "id": 64,
      "turn": 99999,
      "target": "me"
    }
  ],
  "ap": 120,
  "rg_ap": 50,
  "ratio_noi_tai_4star": 20
}
```

</details>

### GL Hagi · 3033

*Tóm tắt video và ảnh*

Kéo nhiều loại đá để hỗ trợ đồng đội và tích Thiên Huyết.

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "noi_tai_1star": 5,
  "effect_giap": [
    {
      "v": 10,
      "id": 1,
      "turn": 2,
      "target": "team"
    }
  ],
  "effect_swap": [],
  "ratio_clean": 100,
  "effect_hut": [
    {
      "id": 40,
      "turn": 1,
      "target": "team"
    }
  ],
  "effect_4star": [],
  "factor": 1.3,
  "effect_stack": [
    {
      "stack": true,
      "buff_hp": 2500,
      "max_buff_3star": 100,
      "max_buff": 50,
      "buff_atk": 15,
      "id": 72,
      "turn": 99999,
      "target": "me"
    }
  ],
  "mp": 0,
  "heals": {
    "2": 10,
    "3": 20,
    "4": 30,
    "5": 40,
    "6": 50
  },
  "effect_hut_3sao": [
    {
      "id": 41,
      "turn": 1,
      "target": "team"
    }
  ],
  "bonus_percent_count_kind_diamond": 1,
  "ap": 0,
  "factors": [
    5.1,
    9.1,
    9.3,
    9.5,
    9.7,
    10.3
  ],
  "heals_by_stack": {
    "5": 10,
    "30": 30,
    "10": 15
  },
  "bonus_percent_hp_attack": 5,
  "ratio_clean_mini": 50,
  "effect_mana": [
    {
      "v": 10,
      "id": 75,
      "turn": 2,
      "target": "team"
    }
  ],
  "effect_angry": [
    {
      "v": 10,
      "id": 74,
      "turn": 2,
      "target": "team"
    }
  ],
  "effect": [],
  "ratio_noi_tai_1star": 10,
  "effect_clean": [
    {
      "stack": true,
      "v": 15,
      "id": 73,
      "turn": 99999,
      "target": "me"
    }
  ],
  "factor_diamond": 100,
  "ratio_clean_combo_5": 80
}
```

</details>

### MGs Reaper · 3081

*Tóm tắt video và ảnh*

Tích Linh Hồn, hồi máu và cường hóa khi nâng sao.

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 120,
  "heals": {
    "4": 5,
    "6": 15,
    "10": 25
  },
  "bonus_dmg_4star": 2,
  "effect": [
    {
      "reduce": 10,
      "more_st_4star": 20,
      "id": 69,
      "turn": 3,
      "reduce_4star": 20,
      "more_st": 10,
      "target": "target"
    }
  ],
  "row": 3,
  "ratio_3star": 50,
  "effect_stack": [
    {
      "stack": true,
      "buff_hp": 2500,
      "max_buff": 10,
      "v": 10,
      "buff_atk": 15,
      "id": 70,
      "turn": 99999,
      "max_4star": 20,
      "target": "me"
    }
  ],
  "ap": 120,
  "ratio": 35
}
```

</details>

### MG Issylt · 200021

*Văn bản trong bộ cài*

150 mana  - 120 nộ: Chọn 3 viên để đặt bom trên bàn, sau đó sẽ nổ ăn vùng 3x3. Viên kiếm trong vùng nổ sẽ được x2

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 120,
  "bomb": 3,
  "ratio_3star": 10,
  "ap": 120
}
```

</details>

### HT Spellhowler · 200022

*Văn bản trong bộ cài*

100 mana  - 100 nộ: Ăn viên Kiếm và viên Giáp trên bàn (số lượng phụ thuộc theo cấp độ Pet). Toàn đội giảm 20% sát thương nhận vào trong 1 lượt

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 100,
  "effect": [
    {
      "v": 20,
      "id": 1,
      "turn": 1,
      "target": "team"
    }
  ],
  "ap": 100
}
```

</details>

### HT Orithyia · 200023

*Văn bản trong bộ cài*

100 mana  - 100 nộ: Ăn viên Kiếm, viên Hút trên bàn (số lượng phụ thuộc theo cấp độ Pet).

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 100,
  "ap": 100
}
```

</details>

### MG Elpidios · 200024

*Văn bản trong bộ cài*

120 mana  - 120 nộ: Chọn và ăn 3 hàng ngang trên bàn. Viên kiếm trong hàng sẽ được x2

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 120,
  "row": 3,
  "ap": 120
}
```

</details>

### MG TwinFlame · 200025

*Tóm tắt video và ảnh*

Nổ chéo chữ thập ở hai ô. Nhân đôi Kiếm và tăng chí mạng cho đội.

<details><summary>Thông số kỹ năng đã lọc</summary>

```json
{
  "cd": 2,
  "mp": 120,
  "effect": [
    {
      "v": 15,
      "id": 34,
      "turn": 3,
      "target": "me"
    },
    {
      "v_4star": 35,
      "v": 20,
      "id": 43,
      "turn": 4,
      "target": "team"
    }
  ],
  "ap": 100
}
```

</details>
