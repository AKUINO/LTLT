# AKUINO / LTLT — Modular Low-Temperature Pasteurization Unit (12 L)

"Open hardware" equipment for LTLT pasteurization (*Low Temperature Long Time*: $65\text{ °C}$ for $30\text{ min}$ and heating up to $80\text{ °C}$ for yogurt/*Sow*) designed for artisanal and semi-artisanal fruit (juice) or dairy processing in West Africa (Senegal context: fresh milk, *Sow*, yogurt) or elsewhere, and adaptable to juices or soups.

> **Project Status & Pricing Policy:** The hardware architecture, OpenSCAD plans, and energy/financial simulator are open and documented below. The AKUINO trademark is negotiable under license.

---

## 1. Context: Users and Manufacturing Ecosystem

### 1.1 End-User Profile

- **Target audience:** Small dairy processing units, village cooperatives, and women's groups processing batches of $10\text{ to }100\text{ liters/day}$ ($1\text{ to }2\text{ pasteurization stations}$ in parallel performing $1\text{ to }8\text{ cycles}$ of $12\text{ L}$ each).
- **Main production:** The majority of the processed volume is intended for **acidic fermented milks** (*Sow*, set or stirred yogurt, $\text{final pH } \approx 4.4\text{–}4.6$), with the remainder sold as fresh pasteurized milk.
- **Operating constraints:**
  - Absence or high cost of electricity: use of various types of stoves: butane gas or biogas.
  - Absence of pressurized water or a reliable network: the installation operates with clean water reserves (not necessarily potable for secondary circuits).
  - Autonomous maintenance by the operator without specialized tools.

### 1.2 Capabilities and Constraints of Local Manufacturers

The design is calibrated for light sheet-metal and tinsmith workshops found in secondary urban centers in West Africa:

- **Available tooling:** Guillotine shear or nibbler, manual three-roll bending machine, stick (MMA) and basic stainless steel TIG welder, drill press, rivet gun.
- **Material supply:**
  - **Black steel, galvanized steel, and aluminum sheet ($1\text{ to }2\text{ mm}$):** Locally available at controlled cost.
  - **304 stainless steel:** Expensive and imported; its use is strictly confined to walls in contact with the hot water of the water bath.
  - **Plumbing and elastomers:** Standard brass fittings with gas thread ($1"$ / DN25) and flexible **high-temperature food-grade silicone** tubing ($\ge 95\text{ °C}$ continuous) to ensure flexible connections without complex bending.

---

## 2. User Needs, Technical Trade-offs, and Solutions

<img src="docs/LTLT_IA-Design2-mail.jpeg" title="" alt="" data-align="center" />

<u>Placing or removing 12 bottles in the pasteurizer tank</u>

Each architectural choice results from an explicit trade-off between investment cost, thermal performance, food safety, and repairability.

| Operational Need                                                              | Engineering Constraint / Trade-off                                                                                                                                                                                                                                                                                                                                                                                         | Solution Adopted in `AKUINO/LTLT`                                                                                                                                                                                                                                                                              |
|:----------------------------------------------------------------------------- |:-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |:-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **1. Pasteurization and fermentation without recontamination**                | 304 stainless steel is too expensive to multiply cans. Artisanal aluminum is affordable and an excellent conductor ($\lambda = 237\text{ W/m}\cdot\text{K}$), but **suffers pitting corrosion in contact with lactic acid** ($\text{pH } 4.5$). Conversely, a polypropylene bucket (`PP`, code `5`) resists acid up to $85\text{ °C}$ but conducts heat poorly ($\lambda = 0.22\text{ W/m}\cdot\text{K}$) and softens when hot. | **Universal tank ($\varnothing\ 385 \times 320\text{ mm}$)** accepting drums, buckets, or a bottle basket.<br/>A weight can be placed on the bottles to fix their spacing and stabilize them.<br/>Holders can also be placed in the basket to space out pouches for pasteurization. |
| **2. Energy recovery**                                                        | Energy is conserved per container (rather than by hot water circulation): these containers benefit from being covered and insulated. A solar-heated water reserve (or other source) can be useful but is not mandatory.                                                                                                                                                                                                      | **Pre-heating / pre-cooling bucket** allows containers to be pre-heated BEFORE entering the tank and pre-cooled AFTER.<br/>Other buckets of cold water bring the containers close to room temperature before refrigeration.                                                                                    |
| **3. Precise water dosing according to milk volume ($10\text{ to }20\text{ kg}$)** | Depending on whether containers are absent (hot pre-filling) or immersed, the water level in the tank changes for the same volume.                                                                                                                                                                                                                                                                                         | **Fixed ruler in the tank graduated from `1` to `10`** + **laminated paper reference sheet** indicating for each quantity of milk the number to aim for *empty* and *with containers*.                                                                                                                         |
| **4. Resistance to combustion gases, burner, and probes**                     | Gases from the annular flue ($22\text{ mm}$) exit at $150\text{–}200\text{ °C}$ around the lid perimeter; an integrated burner is complex to repair.                                                                                                                                                                                                                                                                      | **Incombustible sandwich lid ($20\text{ mm}$)** made of thin stainless steel sheets ($1\text{ mm}$) riveted around a rigid insulating core ($18\text{ mm}$) + **commercial cast-iron gas stove** slipped under a tripod with an open windscreen + **digital dual-probe wired thermometer** passing through the top of the tank. |

### Insulated Buffer Bucket (Pre-heating / Pre-cooling)
To limit heat loss between two successive batches without adding extra plumbing, it is recommended to insulate the buffer bucket:
* **Recommended dimensions:** A 20 L cylindrical food-grade polypropylene (PP, code 5) bucket (base diameter ~300–330 mm, height ~330–350 mm), which allows the basket or bottles to be submerged comfortably.
* **Cost-effective insulation:** An outer wrap made of closed-cell foam (such as a camping mat/sleeping pad, 10–15 mm thick) or rock wool covered with an aluminum vapor barrier/sleeve, secured by two removable straps or bands.
* **Lid:** The bucket’s original lid, lined with an insulating disc (15 mm foam or cork) to prevent evaporation while the bucket is sitting between cycles.

---

## 3. Hydraulic and Thermal Architecture of the System

```mermaid
flowchart LR
    subgraph PREP ["1. Preparation & Pre-heating"]
        PROD["Milk / Juice\n(11 to 12 L)"]
        EMB["12 TO48 bottles\nor 44 250 mL pouches\nin the Ø 364 mm basket"]
        PROD --> EMB
    end

    subgraph PAST ["2. LTLT Pasteurizer (Water Bath)"]
        CUVE["Insulated water-bath tank\nØ 385 x 327 mm\n(315 mm usable)"]
        GAZ["Removable gas / biogas stove\n+ windscreen"]
        SONDE["Digital dual probe\n(Water bath + reference bottle)"]
        LEST["Ballast plate\n(retention & stability)"]
        GAZ -.->|Heats 65–80 °C| CUVE
        SONDE --- CUVE
        LEST --- CUVE
    end

    subgraph RECUP ["3. Energy Recovery"]
        SEAU_PREC["Pre-heating /\npre-cooling bucket\n(Covered & insulated)"]
    end

    subgraph FROID ["4. Cooling & Storage"]
        SEAU_FR["Buckets of room-T° water\n(Brings to 43 °C or < 30 °C)"]
        ENS["Direct inoculation\n(yogurt / Sow)"]
        FRIGO["Refrigerator\n(6 °C)"]
    end

    EMB ==>|"1. Pre-heating"| SEAU_PREC
    SEAU_PREC ==>|"2. Immersion & stirring"| CUVE
    CUVE ==>|"3. Pre-cooling"| SEAU_PREC
    SEAU_PREC ==>|"4. Final cooling"| SEAU_FR
    SEAU_FR -->|"If fermented milk"| ENS
    SEAU_FR -->|"If fresh milk / juice"| FRIGO
    ENS -->|"After incubation"| FRIGO
```
---

## 4. Repository Structure and OpenSCAD Modules (`.scad` files)

### 4.1 Parametric Mechanical Design

The entire mechanical design is split into **separate standalone OpenSCAD scripts**. Each script includes a `mode_affichage` selector at the top of the file to instantly switch between:

- `"assemblage"`: Complete assembled view (with a cutaway option to inspect internal components).
- `"eclate"`: 3D exploded view for the assembly workshop.
- `"2d_..."`: Flat patterns at the neutral axis ready for **DXF / SVG** export (*F6 → File → Export*).
1. **`2_....scad`:** Stainless steel water-bath tank $\varnothing\ 385 \times 320\text{ mm}$, annular flue ($22\text{ mm}$), $40\text{ mm}$ rockwool insulation under strapped aluminum vapor barrier, tripod with open windscreen for removable cast-iron gas stove, sandwich lid, and graduated ruler.

2. **`1_....scad`:** Stainless steel wire basket $\varnothing\ 374 \times 230\text{ mm}$ with handles for easy loading / unloading of all contents.

3. **`6_....scad`:** Mask to hold 12 bottles in place in the basket. Other masks can be useful for other packaging types.

4. **`7_....scad`:** Network of holders for up to 44 pouches of 250 mL (two levels of 22 pouches), totaling 11 liters.

### 4.2 Energy, Pricing, and Uncertainty Simulation (`ROI/`)

- **`ROI/simulateur_ltlt_roi.py`:** Standalone Python script (standard library only) modeling the dry-season / rainy-season thermal and water balance ($100\text{ L/day}$), the remuneration structure for cooperative chain actors, and a **Monte-Carlo analysis ($10\,000\text{ scenarios}$ over $80\ \%$ confidence intervals)** to bound cost risks and payback time.
- **`docs/nomenclature_debits.md`:** Complete tables of sheet-metal cutting dimensions at the neutral axis (DXF references) and plumbing/hardware shopping list.

---

## 5. Quick Operating Protocol (Standard 12 L Cycle)

1. **Filling the water bath:** Check the laminated sheet (*empty mark*), add clean water (hot if possible) to fill the tank with hot water from the workshop according to the required volume, set the probe alarm to the desired setpoint + 3 °C, and light the gas stove.
   Also fill the pre-heating bucket with the same volume of hot water from the workshop water heater (solar thermal panels recommended).
   The containers must pass through the pre-heating (pre-cooling) bucket to recover energy and also to prevent them from cracking.
2. **Immersion and heating:** Lower the basket (bottles with caps placed on but not screwed tight) or the stainless steel containers into the water bath, and place the lid on the tank. Heat the milk to **$65\text{ °C}$** ($30\text{ min}$) or **$75\text{ °C}$** (juice) or **$80\text{ °C}$** (yogurt/*Sow*) while turning the basket from time to time to stir gently. Reduce the stove intensity once the target temperature is reached.
3. **Cooling and energy recovery:** Turn off the gas. Move the basket or containers to the pre-heating/pre-cooling bucket. Then transfer to a bucket at room temperature until the milk is brought down to **$43\text{ °C}$** (yogurt/*Sow* inoculation) or **$< 30\text{ °C}$** (fresh milk to be refrigerated).
4. **Inoculation without transferring:** Before tightening the bottle caps or by partially opening the containers, inoculate directly in the container and close its original lid for incubation.
5. **Refrigeration for storage**: shelf life is much better at 6 °C than at 7 °C or above.

---

## 6. Authorship, Open-Source Licenses, and Trademark Notice

- **Hardware architecture:** Insulated LTLT water-bath pasteurizer ($12\text{ L}$)
- **Initial design & authorship:** Christophe Dupriez — **AKUINO** ([https://www.akuino.net](https://www.akuino.net))
- **Hardware license (CAD plans, OpenSCAD scripts, BOM):** [CERN-OHL-S v2](https://ohwr.org/cern_ohl_s_v2.txt) (*CERN Open Hardware Licence — Strongly Reciprocal*)
- **Documentation license (guides, manuals, simulator, and diagrams):** [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.en) (*Creative Commons Attribution-ShareAlike 4.0 International*)

> **TRADEMARK NOTICE:** "**AKUINO**" is a protected trademark. This license authorizes the manufacture, modification, and sale of the equipment provided that any modification is published under the same license (`CERN-OHL-S v2`), but **DOES NOT** grant the right to use the "AKUINO" names, logos, or conformity labels without prior written consent.

