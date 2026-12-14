extends RefCounted
## Lightweight, original per-dungeon material palettes for the 48px LocalMap renderer.
## No textures, shaders, external packs, or per-frame resources are allocated.

const DUNGEON_PALETTES := {
    "dungeon_hollowroot": {
        "floor": Color("#354239"), "wall": Color("#a0b39a"),
        "seam": Color("#1f2d27"), "highlight": Color("#718b72"), "crack": Color("#87917a")
    },
    "dungeon_bell": {
        "floor": Color("#3d4635"), "wall": Color("#a5b18d"),
        "seam": Color("#273124"), "highlight": Color("#82936b"), "crack": Color("#9a9a70")
    },
    "dungeon_catacombs": {
        "floor": Color("#3b414b"), "wall": Color("#a4b0c2"),
        "seam": Color("#272d38"), "highlight": Color("#7d899d"), "crack": Color("#a6a6a0")
    },
    "dungeon_tideglass": {
        "floor": Color("#30464a"), "wall": Color("#91b7ba"),
        "seam": Color("#203337"), "highlight": Color("#6d9da2"), "crack": Color("#a0c8c2")
    },
    "dungeon_northstar_wreck": {
        "floor": Color("#493a2e"), "wall": Color("#c1a17c"),
        "seam": Color("#30251f"), "highlight": Color("#987653"), "crack": Color("#b29a74")
    },
    "dungeon_sunken_tollhouse": {
        "floor": Color("#35464a"), "wall": Color("#9eb8b8"),
        "seam": Color("#233438"), "highlight": Color("#73999b"), "crack": Color("#9cb8ac")
    },
    "dungeon_wardens_barrow": {
        "floor": Color("#494033"), "wall": Color("#c1ad88"),
        "seam": Color("#30291f"), "highlight": Color("#9a8058"), "crack": Color("#c1a77c")
    },
    "dungeon_ashen_granary": {
        "floor": Color("#403a35"), "wall": Color("#b0a295"),
        "seam": Color("#2b2724"), "highlight": Color("#82766b"), "crack": Color("#a69a89")
    },
    "dungeon_wreck_kings_hold": {
        "floor": Color("#343a3c"), "wall": Color("#9eaaa8"),
        "seam": Color("#22292b"), "highlight": Color("#6e7e7e"), "crack": Color("#a28d70")
    },
    "dungeon_stormwell": {
        "floor": Color("#34414f"), "wall": Color("#9baec5"),
        "seam": Color("#222c39"), "highlight": Color("#718ca8"), "crack": Color("#a4b6c7")
    }
}


static func has_palette(map_id: String) -> bool:
    return DUNGEON_PALETTES.has(map_id)


static func floor_color(map_id: String, cell: Vector2i) -> Color:
    var palette: Dictionary = DUNGEON_PALETTES.get(map_id, {})
    var base: Color = palette.get("floor", Color("#35403b"))
    var variation := _variation(map_id, cell, 23)
    return base.lerp(base.lightened(0.13), variation)


static func wall_tint(map_id: String) -> Color:
    var palette: Dictionary = DUNGEON_PALETTES.get(map_id, {})
    return palette.get("wall", Color.WHITE)


static func seam_color(map_id: String) -> Color:
    var palette: Dictionary = DUNGEON_PALETTES.get(map_id, {})
    return palette.get("seam", Color("#252b2b"))


static func highlight_color(map_id: String) -> Color:
    var palette: Dictionary = DUNGEON_PALETTES.get(map_id, {})
    return palette.get("highlight", Color("#78827c"))


static func crack_color(map_id: String) -> Color:
    var palette: Dictionary = DUNGEON_PALETTES.get(map_id, {})
    return palette.get("crack", Color("#9b9b8b"))


static func variation_for_cell(map_id: String, cell: Vector2i, salt: int = 0) -> float:
    return _variation(map_id, cell, salt)


static func _variation(map_id: String, cell: Vector2i, salt: int) -> float:
    var seed_value := map_id.hash()
    var mixed := abs(seed_value + cell.x * 73856093 + cell.y * 19349663 + salt * 83492791)
    return float(mixed % 997) / 997.0
