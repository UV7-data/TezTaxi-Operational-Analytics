# 4.3 c) Python da soatlik grafik chizing: bitta o’qda buyurtmalar va bajarilganlar, ikkinchisida onlayn
# haydovchilar. Grafikni ko’rgan odam muammoni 5 soniyada tushunishi kerak.

import matplotlib.pyplot as plt
import numpy as np

soat = [f"{h:02d}:00" for h in range(24)]
buyurtma = [420,260,150,110,180,640,1850,3600,4200,3100,1900,1620,
            1780,1500,1350,1480,2100,3900,4400,3500,2300,1600,1100,700]
bajarilgan = [405,250,144,106,171,595,1520,2520,2950,2480,1805,1555,
              1700,1455,1320,1435,1995,2730,3080,2660,2140,1520,1056,679]
haydovchi = [310,190,120,95,150,410,760,1010,1180,1150,1290,1360,
             1420,1480,1520,1490,1380,1170,1220,1130,1020,880,700,520]

x = np.arange(24)
b = np.array(buyurtma); j = np.array(bajarilgan)
bajarilmagan = b - j

fig, ax1 = plt.subplots(figsize=(14, 6.5))

# 1-o'q: buyurtmalar va bajarilganlar
ax1.plot(x, b, color="#1f4e79", lw=2.5, label="Buyurtmalar")
ax1.plot(x, j, color="#2e9e5b", lw=2.5, label="Bajarilgan")
ax1.fill_between(x, j, b, color="#e63946", alpha=0.35,
                 label="Bajarilmagan buyurtmalar")
ax1.set_ylabel("Buyurtmalar soni", fontsize=12)
ax1.set_ylim(0, 4800)

# 2-o'q: onlayn haydovchilar (bir xil shkala, shuning uchun chalg'itmaydi)
ax2 = ax1.twinx()
ax2.plot(x, haydovchi, color="#f4a261", lw=2.5, ls="--", marker="o",
         ms=4, label="Onlayn haydovchilar")
ax2.set_ylabel("Onlayn haydovchilar soni", fontsize=12)
ax2.set_ylim(0, 4800)

# Eng katta yo'qotilgan 3 ta soatni belgilash
for i in np.argsort(bajarilmagan)[-3:]:
    ax1.annotate(f"−{bajarilmagan[i]:,}".replace(",", " "),
                 xy=(i, (b[i] + j[i]) / 2), xytext=(i, b[i] + 350),
                 ha="center", color="#c1121f", fontweight="bold", fontsize=11,
                 arrowprops=dict(arrowstyle="->", color="#c1121f"))

# Haydovchilar eng ko'p bo'lgan payt
ax2.annotate("Haydovchilar eng ko'p —\nlekin talab past", xy=(14, 1520),
             xytext=(11.2, 2700), fontsize=10, color="#b5651d",
             arrowprops=dict(arrowstyle="->", color="#b5651d"))

ax1.set_xticks(x)
ax1.set_xticklabels(soat, rotation=60, fontsize=9)
ax1.grid(axis="y", alpha=0.25)
for s in ("top",):
    ax1.spines[s].set_visible(False); ax2.spines[s].set_visible(False)

plt.title("Talab cho'qqisida (07–09 va 17–19) haydovchilar yetishmaydi:\n"
          "buyurtmalarning ~30% bajarilmay qolmoqda",
          fontsize=15, fontweight="bold", loc="left")

h1, l1 = ax1.get_legend_handles_labels()
h2, l2 = ax2.get_legend_handles_labels()
ax1.legend(h1 + h2, l1 + l2, loc="upper center", ncol=4,
           frameon=False, bbox_to_anchor=(0.5, -0.18))

plt.tight_layout()
plt.savefig("soatlik_grafik.png", dpi=200)
plt.show()


## 4.3 a) 2-jadval asosida haftalik ushlab qolish egri chizig’ini chizing (Python). Qaysi haftalarda eng katta
# tushish bor?
import matplotlib.pyplot as plt

haftalar = [1, 2, 3, 4, 6, 8, 12, 24]
faol = [1000, 870, 690, 560, 470, 425, 390, 355]
foiz = [x / faol[0] * 100 for x in faol]   # ushlab qolish, %

fig, ax = plt.subplots(figsize=(9, 5))
ax.plot(haftalar, foiz, marker="o", linewidth=2, color="#1f3b73")

for h, f in zip(haftalar, foiz):
    ax.annotate(f"{f:.1f}%", (h, f), textcoords="offset points",
                xytext=(0, 8), ha="center", fontsize=9)

ax.set_title("Haftalik ushlab qolish egri chizig'i (1 000 ta yangi haydovchi)")
ax.set_xlabel("Hafta")
ax.set_ylabel("Faol qolganlar (%)")
ax.set_xticks(haftalar)
ax.set_ylim(0, 105)
ax.grid(alpha=0.3)
plt.tight_layout()
plt.show()
