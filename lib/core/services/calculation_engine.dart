import 'dart:math';
import 'package:easy_four_diy/models/calculation_result_model.dart';

class CalculationEngine {
  static CalculationResultModel calculate({
    required double length,
    required double width,
    required double height,
    required bool isPainting,
    bool isBehangen = false,
    bool isTerras = false,
    bool isLaminaat = false,
    bool isDeurbel = false,
    bool isOverkapping = false,
    bool isGipswand = false,
    bool isArtificialGrass = false,
    bool isPlakplinten = false,
    bool isTiler = false,
    bool isTilerWall = false,
    bool isTilerGrouting = false,
    bool isPlumber = false,
    bool includeExtra = true,
    String laminateQuality = 'Standaard',
    bool isApartment = false,
    bool includeTransitionProfile = false,
    String subfloor = 'Beton',
    int doorCount = 1,
    double doorHeight = 2.015,
    String doorType = 'Honingraat',
    bool plinthHighTack = false,
    int stairTreads = 1,
    double stairDepth = 0.30,
    double stairHeight = 0.18,
    double stairWidth = 0.90,
    String wallType = 'Voorzetwand',
    bool isWetRoom = false,
    bool includeWallInsulation = false,
  }) {
    if (isDeurbel) {
      // Doorbell installation (single unit)
      const double matCost = 35.00;
      const int hours = 1; // 30-45 min (ca. 0,5 - 1 uur)
      const double proCost = 85.00;
      const double sav = proCost - matCost;
      const int savPct = 59;
      return CalculationResultModel(
        area: 0.0,
        reserveArea: 0.0,
        packs: 1,
        paintLiters: 0,
        laborHours: hours,
        proHours: 0.5,
        klusserHours: 1.0,
        materialCost: matCost,
        laborCost: 0.0,
        outsourcingCost: proCost,
        savings: sav,
        savingsPercent: savPct,
      );
    }

    // ── Klus 3: Overkapping bouwen (met kanaalplaten) ─────────────────────────
    if (isOverkapping) {
      // For overkapping, width is breedte (e.g. 6.00m) and length is diepte (e.g. 2.00m)
      final double b = width > 0 ? width : (length > 0 ? length : 6.0);
      final double d = (width > 0 && length > 0)
          ? (length < width ? length : width)
          : (height > 0 ? height : 2.0);
      final double area = b * d;

      // Universele regel: Daken & dakplaten vereisen +15% tot +20% snijverlies/afschot
      const double wastePct = 0.15;
      final double reserveArea = includeExtra ? area * (1.0 + wastePct) : area;

      final double effectiveArea = includeExtra ? reserveArea : area;
      final double materialCost = effectiveArea * 123.0;
      final double proMaterialCost = effectiveArea * 116.0;
      final int sheetPacks = (b / 1.00).ceil();

      final double proHours = area * 0.80;
      final double klusserHours = area * 2.0;
      final double outsourcingCost = proMaterialCost + (proHours * 40.0);
      final double savings = outsourcingCost - materialCost;
      final int savingsPercent = outsourcingCost > 0
          ? ((savings / outsourcingCost) * 100).round()
          : 0;

      return CalculationResultModel(
        area: area,
        reserveArea: reserveArea,
        packs: sheetPacks,
        paintLiters: 0,
        laborHours: max(1, klusserHours.ceil()),
        proHours: proHours,
        klusserHours: klusserHours,
        materialCost: materialCost,
        laborCost: 0.0,
        outsourcingCost: outsourcingCost,
        savings: savings,
        savingsPercent: savingsPercent,
      );
    }

    // ── Klus 5: Wand plaatsen (Gipsplaat + Metaalstud) ─────────────────────
    if (isGipswand) {
      final double l = length > 0 ? length : 4.0;
      final double h = height > 0 ? height : 2.5;
      final double area = l * h;
      final bool partition = wallType.toLowerCase().contains('scheid');
      final bool greenBoard = isWetRoom;

      final int boardsCount =
          ((area * 1.10 / 3.12).ceil() * (partition ? 2 : 1)).clamp(1, 200);
      final int studsCount = (l / 0.60).ceil() + 1;
      final int tracksCount = ((l * 2) / 3).ceil();
      final int screwBoxes = ((area * 25) / 250).ceil();
      final int fillerBags = (area / 10).ceil();
      final int insulationPacks = includeWallInsulation ? (area / 5).ceil() : 0;

      final double boardC = greenBoard ? 16.0 : 12.0;
      final double boardP = greenBoard ? 10.0 : 7.5;
      final double materialCost =
          boardsCount * boardC +
          studsCount * 12.0 +
          tracksCount * 12.0 +
          screwBoxes * 8.0 +
          fillerBags * 15.0 +
          insulationPacks * 18.0;
      final double proMaterialCost =
          boardsCount * boardP +
          studsCount * 7.5 +
          tracksCount * 7.5 +
          screwBoxes * 5.0 +
          fillerBags * 10.0 +
          insulationPacks * 12.0;
      final double reserveArea = area * 1.10;

      final double proHours = area * 0.33;
      // Document 5 – Klus 5: Klusser-tijd 1,0 u per m²
      final double klusserHours = area * 1.0;
      final double outsourcingCost = proMaterialCost + (proHours * 45.0);
      final double savings = outsourcingCost - materialCost;
      final int savingsPercent = outsourcingCost > 0
          ? ((savings / outsourcingCost) * 100).round()
          : 0;

      return CalculationResultModel(
        area: area,
        reserveArea: reserveArea,
        packs: boardsCount,
        paintLiters: 0,
        laborHours: max(1, klusserHours.ceil()),
        proHours: proHours,
        klusserHours: klusserHours,
        materialCost: materialCost,
        laborCost: 0.0,
        outsourcingCost: outsourcingCost,
        savings: savings,
        savingsPercent: savingsPercent,
      );
    }

    // ── Klus 3: Plinten monteren (Plakplint) ─────────────────────────────────
    if (isPlakplinten && !isLaminaat) {
      // Perimeter calculation: 2 * (length + width) minus doors (~1.8m)
      final double perimeter;
      if (length > 0 && width > 0) {
        perimeter = max(2.0, (2 * (length + width)) - 1.8);
      } else if (length > 0) {
        perimeter = length;
      } else {
        perimeter = 14.0; // fallback perimeter
      }

      // Universele regel: Snijverlies +10% voor plinten
      const double wastePct = 0.10;
      final double effectivePerimeter = includeExtra
          ? perimeter * (1.0 + wastePct)
          : perimeter;
      // Document 5 – Klus 3: length incl. 10% / 2.40 m per strip.
      final int totalStrips = ((perimeter * 1.10) / 2.40).ceil();
      final double materialCost =
          totalStrips * 10.0 + 7.0 + (plinthHighTack ? 8.0 : 0.0) + 4.0;
      final double proMaterialCost =
          totalStrips * 7.0 + 5.0 + (plinthHighTack ? 6.0 : 0.0) + 2.5;

      final double proHours = perimeter * 0.10;
      // Document 5 – Klus 3: Klusser-tijd 0,30 u per meter
      final double klusserHours = perimeter * 0.30;
      final double outsourcingCost = proMaterialCost + (proHours * 45.0);
      final double savings = outsourcingCost - materialCost;
      final int savingsPercent = outsourcingCost > 0
          ? ((savings / outsourcingCost) * 100).round()
          : 0;

      return CalculationResultModel(
        area: perimeter,
        reserveArea: effectivePerimeter,
        packs: totalStrips,
        paintLiters: 0,
        laborHours: max(1, klusserHours.ceil()),
        proHours: proHours,
        klusserHours: klusserHours,
        materialCost: materialCost,
        laborCost: 0.0,
        outsourcingCost: outsourcingCost,
        savings: savings,
        savingsPercent: savingsPercent,
      );
    }

    // ── Area Calculation for Other Traditional Jobs ──────────────────────────
    double area = 0.0;
    if (height > 0) {
      area = length * height;
    } else {
      area = length * width;
    }

    // Area with 10% reserve
    double reserveArea = includeExtra ? area * 1.10 : area;
    double effectiveArea = includeExtra ? reserveArea : area;

    // Materials Required
    int packs = isBehangen
        ? (reserveArea / 5.3).ceil()
        : (isTiler
              ? max(1, (reserveArea / 1.44).ceil())
              : (isLaminaat
                    ? ((area * 1.10) / 2).ceil()
                    : (reserveArea / 2.4).ceil()));
    int paintLiters = (area * 0.1).ceil();

    // laborHours is derived after proHours/klusserHours are computed below

    // Costs
    double materialCost;
    double proMaterialCost;
    if (isBehangen) {
      materialCost = effectiveArea * 7.0;
      proMaterialCost = effectiveArea * 5.0;
    } else if (isTerras) {
      materialCost = effectiveArea * 48.0;
      proMaterialCost = effectiveArea * 33.0;
    } else if (isLaminaat) {
      final double m2 = area;
      final int laminatePacks = ((m2 * 1.10) / 2).ceil();
      final int underlayRolls = ((m2 * 1.10) / 15).ceil();

      double laminateC;
      double laminateP;
      switch (laminateQuality.toLowerCase()) {
        case 'budget':
          laminateC = 20.0;
          laminateP = 16.0;
          break;
        case 'premium':
          laminateC = 36.0;
          laminateP = 28.0;
          break;
        default:
          laminateC = 28.0;
          laminateP = 22.0;
      }

      final bool soundUnderlay = isApartment;
      final double underlayC = soundUnderlay ? 90.0 : 45.0;
      final double underlayP = soundUnderlay ? 70.0 : 35.0;
      final bool concrete =
          subfloor.toLowerCase() == 'beton' ||
          subfloor.toLowerCase() == 'concrete';
      final int foilRolls = concrete ? ((m2 * 1.10) / 15).ceil() : 0;

      materialCost =
          laminatePacks * laminateC +
          underlayRolls * underlayC +
          foilRolls * 25.0 +
          8.0 +
          10.0 +
          (includeTransitionProfile ? 12.0 : 0.0) +
          4.0;
      proMaterialCost =
          laminatePacks * laminateP +
          underlayRolls * underlayP +
          foilRolls * 18.0 +
          5.0 +
          6.0 +
          (includeTransitionProfile ? 8.0 : 0.0) +
          2.5;
    } else if (isArtificialGrass) {
      materialCost = effectiveArea * 41.60;
      proMaterialCost = effectiveArea * 28.50;
    } else if (isPainting) {
      materialCost = effectiveArea * 4.50;
      proMaterialCost = effectiveArea * 3.00;
    } else if (isTiler) {
      if (isTilerGrouting) {
        materialCost = effectiveArea * 5.20;
        proMaterialCost = effectiveArea * 3.30;
      } else {
        materialCost = effectiveArea * (isTilerWall ? 57.50 : 39.90);
        proMaterialCost = effectiveArea * (isTilerWall ? 39.00 : 26.80);
      }
    } else if (isPlumber) {
      materialCost = packs * 45.0;
      proMaterialCost = materialCost;
    } else {
      materialCost = packs * 25.0;
      proMaterialCost = materialCost;
    }
    double proHours = 0.0;
    double klusserHours = 0.0;
    double hourlyRate = 45.0; // default for carpenter/painter/tiler

    if (isBehangen) {
      proHours = area * 0.25;
      klusserHours = area * 0.60;
    } else if (isTerras) {
      // Bestrating
      proHours = area * 0.30;
      klusserHours = area * 0.75;
      hourlyRate = 40.0; // Gardener
    } else if (isOverkapping || isArtificialGrass) {
      proHours = area * (isOverkapping ? 0.80 : 0.10);
      klusserHours = area * (isOverkapping ? 2.00 : 0.25);
      hourlyRate = 40.0;
    } else if (isLaminaat) {
      // Vloer leggen
      // Document 5 – Klus 1: Pro-tijd 0,15 u/m², Klusser-tijd 0,45 u/m²
      proHours = area * 0.15;
      klusserHours = area * 0.45;
    } else if (isPainting) {
      // Muur/plafond sauzen
      proHours = area * 0.10;
      klusserHours = area * 0.25;
    } else if (isTiler) {
      // Tegelzetter (€45/u) – vloertegels 0.50/1.20, wandtegels 0.40/1.00 per m²
      if (isTilerGrouting) {
        proHours = area * 0.10;
        klusserHours = area * 0.25;
      } else if (isTilerWall) {
        proHours = area * 0.40;
        klusserHours = area * 1.00;
      } else {
        proHours = area * 0.50;
        klusserHours = area * 1.20;
      }
      hourlyRate = 45.0;
    } else if (isPlumber) {
      // Loodgieter (€55/u)
      proHours = max(1.0, area * 0.20);
      klusserHours = max(2.0, area * 0.50);
      hourlyRate = 55.0;
    } else {
      proHours = area * 0.15;
      klusserHours = area * 0.40;
    }

    int laborHours = max(1, klusserHours.ceil()); // DIY active hours

    // DIY uses consumer materials only; professional cost uses P-material plus labour.
    final double outsourcingCost = proMaterialCost + (proHours * hourlyRate);
    final double savings = outsourcingCost - materialCost;
    int savingsPercent = 0;

    if (outsourcingCost > 0) {
      savingsPercent = ((savings / outsourcingCost) * 100).round();
    }

    return CalculationResultModel(
      area: area,
      reserveArea: reserveArea,
      packs: packs,
      paintLiters: paintLiters,
      laborHours: laborHours,
      proHours: proHours,
      klusserHours: klusserHours,
      materialCost: materialCost,
      laborCost: 0.0,
      outsourcingCost: outsourcingCost,
      savings: savings,
      savingsPercent: savingsPercent,
    );
  }
}
