import 'dart:math';

import 'package:flutter/material.dart';

/// One shopping-list row: purchase quantity × that material's C-price.
///
/// The job's €/m² total is not split across these rows.
class MaterialBillLine {
  const MaterialBillLine({
    required this.name,
    required this.nameEn,
    required this.qty,
    required this.qtyEn,
    required this.total,
    double? totalP,
    this.icon = Icons.inventory_2_outlined,
  }) : totalP = totalP ?? total;

  final String name;
  final String nameEn;
  final String qty;
  final String qtyEn;
  final double total;
  final double totalP;
  final IconData icon;

  Map<String, dynamic> toMap() => {
    'name': name,
    'nameEn': nameEn,
    'qty': qty,
    'qtyEn': qtyEn,
    'price': formatEuro(total),
    'priceP': formatEuro(totalP),
    'icon': icon,
  };
}

String formatEuro(double value) => '€ ${value.toStringAsFixed(2)}';

String _countLabel(int count, String one, String many) =>
    '$count ${count == 1 ? one : many}';

/// Price of one row.
///
/// [unitPrice] is the C-price of the unit written in [qtyLabel]
/// (piece, box, roll, bag, m², metre, tread). A measured label such as
/// "16 m²" or "12 m" is priced as measure × C-price. A converted label
/// such as "2 dozen" or "1 rol" is priced as that count × C-price.
double lineConsumerTotal({
  required String name,
  required String qtyLabel,
  required double unitPrice,
  required double measure,
}) {
  final qty = qtyLabel.toLowerCase();
  final material = name.toLowerCase();
  if (qty.contains('m²') || qty.endsWith(' m')) {
    return measure * unitPrice;
  }
  if (material.contains('ondervloer')) {
    return measure * unitPrice;
  }
  if (qty.contains('treden') || qty.contains('step')) {
    return measure * unitPrice;
  }
  final match = RegExp(r'\d+(?:[.,]\d+)?').firstMatch(qtyLabel);
  final count = match == null
      ? 1.0
      : double.parse(match.group(0)!.replaceAll(',', '.'));
  return count * unitPrice;
}

/// Job 5 — wand plaatsen, gipsplaat met metaalstud.
///
/// Sheet size is 1.20 × 2.60 m = 3.12 m². Screws are about 20 per m²,
/// sold in boxes of 250 at the box C-price. Profiles are bought as whole
/// bars and priced per metre.
List<MaterialBillLine> drywallBill({
  required double area,
  required double length,
  required double height,
  bool includeExtra = false,
  String wallType = 'Voorzetwand',
  bool isWetRoom = false,
  bool includeWallInsulation = false,
}) {
  final wallArea = area > 0
      ? area
      : (length > 0 && height > 0 ? length * height : 0);
  final wallHeight = height > 0 ? height : 2.60;
  final wallLength = length > 0
      ? length
      : (wallHeight > 0 && wallArea > 0 ? wallArea / wallHeight : 0);
  final partition = wallType.toLowerCase().contains('scheid');
  final faceMultiplier = partition ? 2 : 1;
  final sheets =
      ((wallArea * 1.10) / 3.12).ceil().clamp(1, 200) * faceMultiplier;
  final studs = wallLength <= 0 ? 0 : (wallLength / 0.60).ceil() + 1;
  final uProfiles = wallLength <= 0 ? 0 : ((wallLength * 2) / 3).ceil();
  final screwBoxes = ((wallArea * 25) / 250).ceil();
  final compoundBags = (wallArea / 10).ceil();
  final insulationPacks = includeWallInsulation ? (wallArea / 5).ceil() : 0;
  final acousticTapeRolls = (((wallLength * 2) + (wallHeight * 2)) / 20).ceil();
  final meshRolls = (wallArea / 50).ceil();
  final stucProfiles = wallLength <= 0 ? 0 : ((wallLength * 2) / 2.5).ceil();

  return [
    MaterialBillLine(
      name: isWetRoom ? 'Gipsplaat (Groen, AK)' : 'Gipsplaat (Standaard, AK)',
      nameEn: isWetRoom
          ? 'Moisture-resistant plasterboard (green)'
          : 'Standard plasterboard',
      qty: _countLabel(sheets, 'stuk', 'stuks'),
      qtyEn: _countLabel(sheets, 'piece', 'pieces'),
      total: sheets * (isWetRoom ? 16.0 : 12.0),
      totalP: sheets * (isWetRoom ? 10.0 : 7.50),
      icon: Icons.layers,
    ),
    MaterialBillLine(
      name: 'C-profiel (Staander, 3 m)',
      nameEn: 'C-profile (stud, 3 m)',
      qty: _countLabel(studs, 'stuk', 'stuks'),
      qtyEn: _countLabel(studs, 'piece', 'pieces'),
      total: studs * 12.0,
      totalP: studs * 7.50,
      icon: Icons.view_column,
    ),
    MaterialBillLine(
      name: 'U-profiel (Boven/onder, 3 m)',
      nameEn: 'U-profile (top/bottom, 3 m)',
      qty: _countLabel(uProfiles, 'stuk', 'stuks'),
      qtyEn: _countLabel(uProfiles, 'piece', 'pieces'),
      total: uProfiles * 12.0,
      totalP: uProfiles * 7.50,
      icon: Icons.horizontal_rule,
    ),
    MaterialBillLine(
      name: 'Gipsplaatschroeven',
      nameEn: 'Plasterboard screws',
      qty:
          '${_countLabel(screwBoxes, 'doos', 'dozen')} (${screwBoxes * 250} stuks)',
      qtyEn:
          '${_countLabel(screwBoxes, 'box', 'boxes')} (${screwBoxes * 250} pcs)',
      total: screwBoxes * 8.0,
      totalP: screwBoxes * 5.0,
      icon: Icons.hardware,
    ),
    _once(
      'Slagpluggen',
      'Hammer-in plugs',
      '1 doos (100 st.)',
      '1 box (100 pcs)',
      15,
      10,
    ),
    _once(
      'Afdichtingsband (akoestisch)',
      'Acoustic sealing tape',
      '$acousticTapeRolls rol (20 m)',
      '$acousticTapeRolls roll (20 m)',
      acousticTapeRolls * 8,
      acousticTapeRolls * 5,
    ),
    if (includeWallInsulation)
      _once(
        'Glaswol/Steenwol isolatie',
        'Glass or stone wool insulation',
        '$insulationPacks pak (5 m²)',
        '$insulationPacks pack (5 m²)',
        insulationPacks * 18,
        insulationPacks * 12,
      ),
    MaterialBillLine(
      name: 'Gaasband',
      nameEn: 'Mesh tape',
      qty: _countLabel(meshRolls, 'rol', 'rollen'),
      qtyEn: _countLabel(meshRolls, 'roll', 'rolls'),
      total: meshRolls * 6.0,
      totalP: meshRolls * 4.0,
      icon: Icons.wrap_text,
    ),
    MaterialBillLine(
      name: 'Voegen-/stucmateriaal',
      nameEn: 'Joint compound',
      qty: _countLabel(compoundBags, 'zak', 'zakken'),
      qtyEn: _countLabel(compoundBags, 'bag', 'bags'),
      total: compoundBags * 15.0,
      totalP: compoundBags * 10.0,
      icon: Icons.format_paint,
    ),
    _once(
      'Stucprofielen (hoek/stop)',
      'Corner/stop profiles',
      '$stucProfiles stuk (2,5 m)',
      '$stucProfiles piece (2.5 m)',
      stucProfiles * 4,
      stucProfiles * 2.50,
    ),
    MaterialBillLine(
      name: 'Schuurpapier',
      nameEn: 'Sandpaper',
      qty: '1 stuk',
      qtyEn: '1 piece',
      total: 1.50,
      totalP: 1.0,
      icon: Icons.texture,
    ),
    MaterialBillLine(
      name: 'Puinzakken',
      nameEn: 'Rubble bags',
      qty: '1 rol',
      qtyEn: '1 roll',
      total: 4.0,
      totalP: 2.50,
      icon: Icons.delete_outline,
    ),
  ];
}

/// Document 2 shopping list for one job.
///
/// Optional rows (marked "optioneel" or "indien nodig") are left out.
/// A material priced per m², metre, or step uses that measure.
/// A material priced per piece, roll, box, bag, or set uses the purchase count.
/// Fixed consumables such as a pencil or one roll of rubble bags stay at 1 per job.
List<MaterialBillLine>? documentBill({
  required String trade,
  required String job,
  required double area,
  double length = 0,
  double width = 0,
  double height = 0,
  double meters = 0,
  int count = 1,
  int steps = 0,
  bool includeExtra = false,
  bool seniorToilet = false,
  double hotMeters = 0,
  int elbows = 0,
  int tees = 0,
  String laminateQuality = 'Standaard',
  bool isApartment = false,
  String subfloor = 'Beton',
  bool includeTransitionProfile = false,
  bool plinthHighTack = false,
  double doorHeight = 2.015,
  String doorType = 'Honingraat',
  String hingeType = 'Inboorpaumelle',
  String wallType = 'Voorzetwand',
  bool isWetRoom = false,
  bool includeWallInsulation = false,
}) {
  bool has(List<String> terms) => terms.any(job.contains);
  final size = includeExtra ? area * 1.10 : area;
  final n = max(1, count);

  if (trade == 'carpenter') {
    if (has(['trap', 'stair'])) {
      final treads = max(1, steps > 0 ? steps : 1);
      final glueTubes = (treads / 5).ceil();
      return [
        _scaled(
          'Trapbekleding laminaat',
          'Laminate stair cladding',
          treads,
          'trede',
          'treden',
          'step',
          'steps',
          35,
          25,
        ),
        _once(
          'Traplijm',
          'Stair adhesive',
          '$glueTubes tube',
          '$glueTubes tube',
          glueTubes * 8,
          glueTubes * 5,
        ),
        _rubble(),
      ];
    }
    if (has([
      'laminaat',
      'laminate',
      'floor installation',
      'vloer leggen',
      'floor laying',
      'flooring',
    ])) {
      final m2 = area;
      final packs = ((m2 * 1.10) / 2).ceil();
      final underlayRolls = ((m2 * 1.10) / 15).ceil();
      final quality = laminateQuality.toLowerCase();
      final laminateC = quality == 'budget'
          ? 20.0
          : quality == 'premium'
          ? 36.0
          : 28.0;
      final laminateP = quality == 'budget'
          ? 16.0
          : quality == 'premium'
          ? 28.0
          : 22.0;
      final soundUnderlay = isApartment;
      final underlayC = soundUnderlay ? 90.0 : 45.0;
      final underlayP = soundUnderlay ? 70.0 : 35.0;
      final concrete =
          subfloor.toLowerCase() == 'beton' ||
          subfloor.toLowerCase() == 'concrete';
      final foilRolls = concrete ? ((m2 * 1.10) / 15).ceil() : 0;
      return [
        _once(
          'Laminaat ($laminateQuality)',
          'Laminate (${laminateQuality == 'Standaard' ? 'Standard' : laminateQuality})',
          '$packs pak (2 m²)',
          '$packs pack (2 m²)',
          packs * laminateC,
          packs * laminateP,
        ),
        _once(
          soundUnderlay
              ? 'Ondervloer (Geluiddempend)'
              : 'Ondervloer (Standaard)',
          soundUnderlay ? 'Underlay (Sound-reducing)' : 'Underlay (Standard)',
          '$underlayRolls rol (15 m²)',
          '$underlayRolls roll (15 m²)',
          underlayRolls * underlayC,
          underlayRolls * underlayP,
        ),
        if (foilRolls > 0)
          _once(
            'Dampdichte folie (alleen bij beton)',
            'Damp-proof membrane (concrete only)',
            '$foilRolls rol (15 m²)',
            '$foilRolls roll (15 m²)',
            foilRolls * 25,
            foilRolls * 18,
          ),
        _once(
          'Alu-tape (dampdicht aftapen)',
          'Aluminium tape (vapour-tight sealing)',
          '1 rol',
          '1 roll',
          8,
          5,
        ),
        _once(
          'Laminaat legset (klopblok, wiggen)',
          'Laminate laying set (tapping block, wedges)',
          '1 set',
          '1 set',
          10,
          6,
        ),
        if (includeTransitionProfile)
          _once(
            'Aluminium Overgangsprofiel (optioneel)',
            'Aluminium transition profile (optional)',
            '1 stuk (2,7 m)',
            '1 piece (2.7 m)',
            12,
            8,
          ),
        _once(
          'Puinzakken',
          'Rubble bags',
          '1 rol (10 stuks)',
          '1 roll (10 pieces)',
          4,
          2.50,
        ),
      ];
    }
    if (has(['plint', 'skirting'])) {
      final run = meters > 0 ? meters : (size > 0 ? size : 1.0);
      final strips = ((run * 1.10) / 2.40).ceil();
      return [
        _once(
          'Plakplint',
          'Self-adhesive skirting',
          '$strips stuk (2,40 m)',
          '$strips piece (2.40 m)',
          strips * 10,
          strips * 7,
        ),
        _once(
          'Ontvetter',
          'Degreaser',
          '1 stuk (fles)',
          '1 piece (bottle)',
          7,
          5,
        ),
        if (plinthHighTack)
          _once('High Tack Kit', 'High Tack kit', '1 tube', '1 tube', 8, 6),
        _rubble(),
      ];
    }
    if (has(['deur', 'door'])) {
      final doors = n;
      final solidCore =
          doorType.toLowerCase().contains('volspaan') ||
          doorType.toLowerCase().contains('solid');
      final doorC = solidCore ? 180.0 : 130.0;
      final doorP = solidCore ? 130.0 : 90.0;
      final hingeCount = doorHeight > 2.20 || solidCore ? 4 : 3;
      final surfaceHinge =
          hingeType.toLowerCase().contains('opliggend') ||
          hingeType.toLowerCase().contains('surface');
      final hingeC = surfaceHinge ? 24.0 : 15.0;
      final hingeP = surfaceHinge ? 15.0 : 11.0;
      final hingeNl = surfaceHinge
          ? 'Scharnierset Opliggend ($hingeCount)'
          : 'Scharnierset Inboorpaumelle ($hingeCount)';
      final hingeEn = surfaceHinge
          ? 'Surface-mounted hinge set ($hingeCount)'
          : 'Inbore hinge set ($hingeCount)';
      return [
        _once(
          'Binnendeur (${solidCore ? 'Volspaan' : 'Honingraat'})',
          'Interior door (${solidCore ? 'Solid-core' : 'Honeycomb'})',
          '$doors stuk',
          '$doors piece',
          doors * doorC,
          doors * doorP,
        ),
        _once(
          hingeNl,
          hingeEn,
          '$doors set',
          '$doors set',
          doors * hingeC,
          doors * hingeP,
        ),
        _once(
          'Slot (loopslot)',
          'Latch lock',
          '$doors stuk',
          '$doors piece',
          doors * 15,
          doors * 10,
        ),
        _once(
          'Deurbeslag (kruk + rozetten)',
          'Door furniture (handle + roses)',
          '$doors set',
          '$doors set',
          doors * 30,
          doors * 20,
        ),
        _once(
          'Houtvuller',
          'Wood filler',
          '$doors tube',
          '$doors tube',
          doors * 8,
          doors * 5,
        ),
        _once(
          'Klein materiaal (schroeven, wiggen)',
          'Small materials (screws, wedges)',
          '$doors set',
          '$doors set',
          doors * 12,
          doors * 8,
        ),
        _once(
          'Puinzakken',
          'Rubble bags',
          '1 rol (10 stuks)',
          '1 roll (10 pieces)',
          4,
          2.50,
        ),
      ];
    }
    if (has(['gips', 'partition', 'wand plaatsen', 'stud', 'plasterboard'])) {
      return drywallBill(
        area: area > 0 ? area : size,
        length: length,
        height: height,
        includeExtra: includeExtra,
        wallType: wallType,
        isWetRoom: isWetRoom,
        includeWallInsulation: includeWallInsulation,
      );
    }
  }

  if (trade == 'painter') {
    final liters = max(1, (size * 2 / 10).ceil());
    final primer = max(1, (size / 10).ceil());
    if (has(['plafond', 'ceiling'])) {
      return [
        _liters('Latex (wit)', 'White latex', liters, 15, 10.50),
        _liters('Voorstrijk', 'Primer', primer, 8, 5.50),
        _once('Afplaktape', 'Masking tape', '1 rol', '1 roll', 4, 2.50),
        _once('Afdekfolie / stucloper', 'Cover film', '1 rol', '1 roll', 6, 4),
        _once(
          'Starterspakket (verfbak, roller, kwasten)',
          'Starter kit',
          '1 set',
          '1 set',
          12,
          8,
        ),
        _pencil(),
        _rubble(),
      ];
    }
    if (has(['behang', 'wallpaper'])) {
      final rolls = max(1, (size / 5.3).ceil());
      final glue = max(1, (rolls / 3).ceil());
      return [
        _scaled(
          'Behang (vlies, 53 cm breed)',
          'Non-woven wallpaper, 53 cm',
          rolls,
          'rol',
          'rollen',
          'roll',
          'rolls',
          27.50,
          19,
        ),
        _scaled(
          'Behanglijm',
          'Wallpaper adhesive',
          glue,
          'pak',
          'pakken',
          'pack',
          'packs',
          12,
          8,
        ),
        _liters('Voorstrijk', 'Primer', primer, 8, 5.50),
        _once('Afdekfolie / stucloper', 'Cover film', '1 rol', '1 roll', 6, 4),
        _pencil(),
        _rubble(),
      ];
    }
    if (has(['radiator'])) {
      final paint = max(1, (n * 0.5).ceil());
      return [
        _liters('Radiatorlak', 'Radiator paint', paint, 18, 12),
        _liters('Grondverf (primer) voor metaal', 'Metal primer', paint, 12, 8),
        _once('Afplaktape', 'Masking tape', '1 rol', '1 roll', 4, 2.50),
        _once('Schuurpapier', 'Sandpaper', '1 vel', '1 sheet', 1, 0.60),
        _once('Afdekfolie / stucloper', 'Cover film', '1 rol', '1 roll', 6, 4),
        _once(
          'Allesreiniger/ontvetter',
          'Degreaser',
          '1 fles',
          '1 bottle',
          6,
          4,
        ),
        _once(
          'Starterspakket (verfbak, roller, kwasten)',
          'Starter kit',
          '1 set',
          '1 set',
          12,
          8,
        ),
        _pencil(),
        _rubble(),
      ];
    }
    if (has(['kozijn', 'frame', 'door'])) {
      return [
        _liters('Verf', 'Paint', n, 12, 8),
        _liters('Grondverf', 'Primer', n, 10, 7),
        _once('Afplaktape', 'Masking tape', '1 rol', '1 roll', 4, 2.50),
        _once('Schuurpapier', 'Sandpaper', '1 vel', '1 sheet', 1, 0.60),
        _once('Afdekfolie / stucloper', 'Cover film', '1 rol', '1 roll', 6, 4),
        _once(
          'Allesreiniger/ontvetter',
          'Degreaser',
          '1 fles',
          '1 bottle',
          6,
          4,
        ),
        _once(
          'Starterspakket (verfbak, roller, kwasten)',
          'Starter kit',
          '1 set',
          '1 set',
          12,
          8,
        ),
        _pencil(),
        _rubble(),
      ];
    }
    if (has(['muur', 'wall', 'sauzen', 'paint'])) {
      return [
        _liters('Latex (wit)', 'White latex', liters, 15, 10.50),
        _liters('Voorstrijk', 'Primer', primer, 8, 5.50),
        _once('Afplaktape', 'Masking tape', '1 rol', '1 roll', 4, 2.50),
        _once('Afdekfolie / stucloper', 'Cover film', '1 rol', '1 roll', 6, 4),
        _once('Schuurpapier', 'Sandpaper', '1 vel', '1 sheet', 1, 0.60),
        _once(
          'Allesreiniger/ontvetter',
          'Degreaser',
          '1 fles',
          '1 bottle',
          6,
          4,
        ),
        _once(
          'Starterspakket (verfbak, roller, kwasten)',
          'Starter kit',
          '1 set',
          '1 set',
          12,
          8,
        ),
        _pencil(),
        _rubble(),
      ];
    }
  }

  if (trade == 'gardener') {
    if (has(['schutting', 'fence'])) {
      final run = meters > 0 ? meters : (size > 0 ? size : 1.0);
      final panels = max(1, (run / 1.8).ceil());
      final posts = panels + 1;
      return [
        _scaled(
          'Schuttingpaneel 180 x 180 cm',
          'Fence panel 180 x 180 cm',
          panels,
          'paneel',
          'panelen',
          'panel',
          'panels',
          55,
          41,
        ),
        _scaled(
          'Schuttingpaal',
          'Fence post',
          posts,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          20,
          14,
        ),
        _scaled(
          'Snelbeton',
          'Post concrete',
          posts,
          'zak',
          'zakken',
          'bag',
          'bags',
          8,
          5.50,
        ),
        _once('RVS schroeven', 'Stainless screws', '1 doos', '1 box', 15, 10),
        _pencil(),
        _rubble(),
      ];
    }
    if (has(['bestrating', 'paving', 'terras'])) {
      final edge = (length > 0 && width > 0)
          ? 2 * (length + width)
          : 4 * sqrt(max(size, 1));
      return [
        _measure(
          'Grindtegel 60 x 60 cm',
          'Gravel tile 60 x 60 cm',
          size,
          'm²',
          'm²',
          35,
          24.50,
        ),
        _measure('Ophoogzand', 'Filling sand', size * 0.10, 'm³', 'm³', 25, 18),
        _measure('Voegzand', 'Jointing sand', size * 0.01, 'm³', 'm³', 30, 22),
        _measure(
          'Betonband/opsluitband',
          'Concrete edging',
          edge,
          'm',
          'm',
          6,
          4,
        ),
        _pencil(),
        _rubble(),
      ];
    }
    if (has(['snoeien', 'pruning', 'hortensia'])) {
      return [
        _once(
          'Puinzakken (voor groenafval)',
          'Rubble bags (for green waste)',
          '1 rol',
          '1 roll',
          4,
          2.50,
        ),
      ];
    }
    if (has(['overkapping', 'canopy', 'carport'])) {
      final span = length > 0 ? length : max(3.0, sqrt(max(size, 1)));
      final depth = width > 0 ? width : (size > 0 ? size / span : 3);
      final posts = span >= 3.8 ? 6 : 4;
      final beamMeters = (2 * span) + (((span / 1.0).ceil() + 1) * depth);
      final sheets = max(1, span.ceil());
      return [
        _scaled(
          'Houten staander',
          'Wooden post',
          posts,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          26.50,
          21,
        ),
        _measure(
          'Houten balk',
          'Wooden beam',
          beamMeters,
          'm',
          'm',
          22.50,
          16.50,
        ),
        _scaled(
          'Houten dakplaat',
          'Wooden roof panel',
          sheets,
          'plaat',
          'platen',
          'sheet',
          'sheets',
          32.50,
          23,
        ),
        _measure(
          'Dakbedekking',
          'Roofing',
          max(size, span * depth),
          'm²',
          'm²',
          7.50,
          5.25,
        ),
        _scaled(
          'Betonpoer',
          'Concrete base',
          posts,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          8,
          5.50,
        ),
        _scaled(
          'Hoekverbinder',
          'Angle bracket',
          posts * 2,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          4,
          2.50,
        ),
        _once('Daktrim/goot', 'Roof trim', '1 stuk', '1 piece', 12, 8),
        _once('Schroeven', 'Screws', '1 doos', '1 box', 15, 10),
        _pencil(),
        _rubble(),
      ];
    }
    if (has(['gazon', 'kunstgras', 'lawn', 'grass'])) {
      return [
        _measure('Kunstgras', 'Artificial grass', size, 'm²', 'm²', 35, 24.50),
        _measure('Grond', 'Soil', size * 0.05, 'm³', 'm³', 30, 22),
        _measure('Worteldoek', 'Weed membrane', size, 'm²', 'm²', 1.60, 1),
        _pencil(),
        _rubble(),
      ];
    }
  }

  if (trade == 'electrician') {
    if (has(['kabelgoot', 'trunking'])) {
      final run = meters > 0 ? meters : (size > 0 ? size : 1.0);
      final clips = max(1, run.ceil());
      return [
        _measure('Kabelgoot', 'Cable trunking', run, 'm', 'm', 3, 2),
        _scaled(
          'Beugels',
          'Clips',
          clips,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          0.60,
          0.40,
        ),
        _scaled(
          'Pluggen',
          'Wall plugs',
          clips,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          0.50,
          0.35,
        ),
        _pencil(),
        _rubble(),
      ];
    }
    if (has(['stroomleiding', 'wiring', 'cable'])) {
      final run = meters > 0 ? meters : (size > 0 ? size : 1.0);
      final clips = max(1, run.ceil());
      return [
        _measure('Draad 2,5 mm²', '2.5 mm² wire', run, 'm', 'm', 1.80, 1.20),
        _scaled(
          'Beugels',
          'Clips',
          clips,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          0.60,
          0.40,
        ),
        _scaled(
          'Pluggen',
          'Wall plugs',
          clips,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          0.50,
          0.35,
        ),
        _pencil(),
        _rubble(),
      ];
    }
    if (has(['rookmelder', 'smoke'])) {
      return [
        _scaled(
          'Rookmelder',
          'Smoke detector',
          n,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          25,
          18,
        ),
        _scaled(
          'Pluggen',
          'Wall plugs',
          n,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          0.50,
          0.35,
        ),
        _pencil(),
        _rubble(),
      ];
    }
    if (has(['verlichting', 'lighting', 'lamp'])) {
      return [
        _scaled(
          'LED armatuur (droge ruimte)',
          'LED fitting (dry room)',
          n,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          35,
          25,
        ),
        _scaled(
          'Kroonsteen',
          'Terminal block',
          n,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          0.50,
          0.30,
        ),
        _scaled(
          'Pluggen',
          'Wall plugs',
          n,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          0.50,
          0.35,
        ),
        _pencil(),
        _rubble(),
      ];
    }
    if (has(['stopcontact', 'outlet', 'socket'])) {
      return [
        _scaled(
          'Inbouwdoos',
          'Flush-mounted box',
          n,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          12,
          8,
        ),
        _scaled(
          'Inbouw stopcontact (binnenwerk)',
          'Flush-mounted socket mechanism',
          n,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          8,
          5,
        ),
        _scaled(
          'Afdekplaat',
          'Cover plate',
          n,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          6,
          3.75,
        ),
        _scaled(
          'Lasklemmen',
          'Connector terminals',
          n,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          0.50,
          0.30,
        ),
        _scaled(
          'Pluggen',
          'Wall plugs',
          n,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          0.50,
          0.35,
        ),
        _pencil(),
        _rubble(),
      ];
    }
  }

  if (trade == 'tiler') {
    if (has(['repar', 'repair'])) {
      return [
        _scaled(
          'Tegel',
          'Tile',
          n,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          5,
          3.75,
        ),
        _scaled(
          'Tegellijm',
          'Tile adhesive',
          n,
          'tegel',
          'tegels',
          'tile',
          'tiles',
          2,
          1.50,
        ),
        _scaled(
          'Voegmiddel',
          'Grout',
          n,
          'tegel',
          'tegels',
          'tile',
          'tiles',
          1,
          0.70,
        ),
        _once(
          'Vitstif / tegelpotlood',
          'Tile marker',
          '1 stuk',
          '1 piece',
          2.50,
          1.50,
        ),
        _rubble(),
      ];
    }
    if (has(['voeg', 'grout'])) {
      final bags = max(1, (size * 0.5 / 5).ceil());
      return [
        _scaled(
          'Binnenvoegmiddel',
          'Indoor grout',
          bags,
          'zak (5 kg)',
          'zakken (5 kg)',
          'bag (5 kg)',
          'bags (5 kg)',
          12,
          8,
        ),
        _rubble(),
      ];
    }
    if (has(['kit', 'sealant'])) {
      final run = meters > 0 ? meters : (size > 0 ? size : 1.0);
      final tubes = max(1, (run / 10).ceil());
      return [
        _scaled(
          'Sanitairkit',
          'Sanitary sealant',
          tubes,
          'koker',
          'kokers',
          'cartridge',
          'cartridges',
          7,
          4.50,
        ),
        _rubble(),
        _once('Ontvetter/cleaner', 'Degreaser', '1 fles', '1 bottle', 7, 5),
        _once(
          'Afwasmiddel',
          'Washing-up liquid',
          '1 fles',
          '1 bottle',
          2,
          1.50,
        ),
        _once('Keukenpapier', 'Kitchen paper', '1 rol', '1 roll', 1, 0.80),
      ];
    }
    if (has(['wandtegel', 'wall tile'])) {
      return [
        _measure(
          'Tegels 30 × 60 cm',
          'Tiles 30 × 60 cm',
          size,
          'm²',
          'm²',
          27.50,
          19,
        ),
        _measure('Tegellijm', 'Tile adhesive', size, 'm²', 'm²', 12, 8),
        _measure('Voegmiddel', 'Grout', size, 'm²', 'm²', 10, 7),
        _measure(
          'Levelingsysteem',
          'Levelling system',
          size,
          'm²',
          'm²',
          1,
          0.70,
        ),
        _once(
          'Vitstif / tegelpotlood',
          'Tile marker',
          '1 stuk',
          '1 piece',
          2.50,
          1.50,
        ),
        _rubble(),
        _once('Starterspakket', 'Starter kit', '1 set', '1 set', 18, 12),
        _once(
          'Sanitairkit',
          'Sanitary sealant',
          '1 koker',
          '1 cartridge',
          7,
          4.50,
        ),
      ];
    }
    if (has(['vloertegel', 'floor tile', 'laying floor'])) {
      final adhesive = max(1, (size * 4 / 25).ceil());
      final grout = max(1, (size * 0.5 / 5).ceil());
      return [
        _measure(
          'Tegels 60 × 60 cm',
          'Tiles 60 × 60 cm',
          size,
          'm²',
          'm²',
          27.50,
          19,
        ),
        _scaled(
          'Tegellijm',
          'Tile adhesive',
          adhesive,
          'zak (25 kg)',
          'zakken (25 kg)',
          'bag (25 kg)',
          'bags (25 kg)',
          15,
          10,
        ),
        _scaled(
          'Voegmiddel',
          'Grout',
          grout,
          'zak (5 kg)',
          'zakken (5 kg)',
          'bag (5 kg)',
          'bags (5 kg)',
          12,
          8,
        ),
        _measure(
          'Levelingsysteem',
          'Levelling system',
          size,
          'm²',
          'm²',
          1,
          0.70,
        ),
        _once(
          'Vitstif / tegelpotlood',
          'Tile marker',
          '1 stuk',
          '1 piece',
          2.50,
          1.50,
        ),
        _rubble(),
        _once('Starterspakket', 'Starter kit', '1 set', '1 set', 18, 12),
        _once(
          'Sanitairkit',
          'Sanitary sealant',
          '1 koker',
          '1 cartridge',
          7,
          4.50,
        ),
      ];
    }
  }

  if (trade == 'plumber') {
    if (has(['kraan', 'tap', 'faucet'])) {
      return [
        _scaled(
          'Keukenkraan standaard bladmontage',
          'Standard deck-mounted kitchen tap',
          n,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          110,
          75,
        ),
        _once(
          'Emmer en oude doeken',
          'Bucket and old cloths',
          '1 set',
          '1 set',
          5,
          3,
        ),
      ];
    }
    if (has(['sifon', 'ontstop', 'unclog', 'unblock'])) {
      return [
        _once('Plopper/ontstopper', 'Plunger', '1 stuk', '1 piece', 10, 7),
        _once(
          'Emmer en oude doeken',
          'Bucket and old cloths',
          '1 set',
          '1 set',
          5,
          3,
        ),
      ];
    }
    if (has(['toilet'])) {
      return [
        _scaled(
          seniorToilet
              ? 'Staand senior/verhoogd toilet'
              : 'Staand standaard toilet',
          seniorToilet
              ? 'Senior floor-standing toilet'
              : 'Standard floor-standing toilet',
          n,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          seniorToilet ? 350 : 300,
          seniorToilet ? 260 : 225,
        ),
        _scaled(
          'Afvoermanchet',
          'Drain connector',
          n,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          8,
          4.50,
        ),
        _scaled(
          'Afvoer-/aansluitset',
          'Drain connection kit',
          n,
          'set',
          'sets',
          'set',
          'sets',
          12,
          8,
        ),
        _scaled(
          'Sanitairkit',
          'Sanitary sealant',
          n,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          7,
          4.50,
        ),
        _scaled(
          'Schroeven en pluggen',
          'Screws and wall plugs',
          n,
          'set',
          'sets',
          'set',
          'sets',
          10,
          6,
        ),
        _pencil(),
        _rubble(),
        _once(
          'Emmer en oude doeken',
          'Bucket and old cloths',
          '1 set',
          '1 set',
          5,
          3,
        ),
      ];
    }
    if (has(['cv', 'central', 'refill', 'bijvullen'])) {
      return [
        _once(
          'Vulslang voor CV-installatie',
          'Central-heating filling hose',
          '1 stuk',
          '1 piece',
          13,
          9,
        ),
        _once(
          'Emmer en oude doeken',
          'Bucket and old cloths',
          '1 set',
          '1 set',
          5,
          3,
        ),
      ];
    }
    if (has(['leiding', 'pipe', 'copper', 'koper'])) {
      final cold = meters > 0 ? meters : 1.0;
      final clips = max(1, (cold + hotMeters).ceil());
      return [
        _measure(
          'Koperen waterleiding koudwater (15 mm)',
          'Cold copper pipe (15 mm)',
          cold,
          'm',
          'm',
          6.50,
          4.50,
        ),
        if (hotMeters > 0)
          _measure(
            'Koperen waterleiding warmwater (12 mm)',
            'Hot copper pipe (12 mm)',
            hotMeters,
            'm',
            'm',
            5.50,
            4,
          ),
        if (elbows > 0)
          _scaled(
            'Knelkoppeling knie 90 graden',
            'Compression elbow',
            elbows,
            'stuk',
            'stuks',
            'piece',
            'pieces',
            3.50,
            2.50,
          ),
        if (tees > 0)
          _scaled(
            'Knelkoppeling T-stuk',
            'Compression tee',
            tees,
            'stuk',
            'stuks',
            'piece',
            'pieces',
            4,
            2.50,
          ),
        _scaled(
          'Muur-/zadelbeugel',
          'Pipe clip',
          clips,
          'stuk',
          'stuks',
          'piece',
          'pieces',
          0.80,
          0.50,
        ),
        _once(
          'Schroeven en pluggen (voor beugels)',
          'Screws and wall plugs',
          '1 set',
          '1 set',
          5,
          3,
        ),
        if (hotMeters > 0)
          _measure(
            'Leidingisolatie warmwater',
            'Hot-water pipe insulation',
            hotMeters,
            'm',
            'm',
            1.50,
            1,
          ),
        _pencil(),
        _rubble(),
        _once(
          'Emmer en oude doeken',
          'Bucket and old cloths',
          '1 set',
          '1 set',
          5,
          3,
        ),
      ];
    }
  }

  return null;
}

MaterialBillLine _pencil() =>
    _once('Potlood', 'Pencil', '1 stuk', '1 piece', 1, 0.50);

MaterialBillLine _rubble() =>
    _once('Puinzakken', 'Rubble bags', '1 rol', '1 roll', 4, 2.50);

MaterialBillLine _once(
  String name,
  String nameEn,
  String qty,
  String qtyEn,
  double total, [
  double? totalP,
]) {
  return MaterialBillLine(
    name: name,
    nameEn: nameEn,
    qty: qty,
    qtyEn: qtyEn,
    total: total,
    totalP: totalP ?? total,
  );
}

MaterialBillLine _scaled(
  String name,
  String nameEn,
  int count,
  String one,
  String many,
  String oneEn,
  String manyEn,
  double unitPrice, [
  double? unitPriceP,
]) {
  return MaterialBillLine(
    name: name,
    nameEn: nameEn,
    qty: _countLabel(count, one, many),
    qtyEn: _countLabel(count, oneEn, manyEn),
    total: count * unitPrice,
    totalP: count * (unitPriceP ?? unitPrice),
  );
}

MaterialBillLine _liters(
  String name,
  String nameEn,
  int liters,
  double unitPrice, [
  double? unitPriceP,
]) {
  return MaterialBillLine(
    name: name,
    nameEn: nameEn,
    qty: '$liters L',
    qtyEn: '$liters L',
    total: liters * unitPrice,
    totalP: liters * (unitPriceP ?? unitPrice),
  );
}

MaterialBillLine _measure(
  String name,
  String nameEn,
  double amount,
  String unitNl,
  String unitEn,
  double unitPrice, [
  double? unitPriceP,
]) {
  final label = (amount - amount.round()).abs() < 0.001
      ? amount.round().toString()
      : amount.toStringAsFixed(2);
  return MaterialBillLine(
    name: name,
    nameEn: nameEn,
    qty: '$label $unitNl',
    qtyEn: '$label $unitEn',
    total: amount * unitPrice,
    totalP: amount * (unitPriceP ?? unitPrice),
  );
}
