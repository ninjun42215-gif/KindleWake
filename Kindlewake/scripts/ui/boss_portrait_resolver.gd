extends RefCounted
## Pure resolver for commander portraits. Shared generic IDs are never treated as a
## named boss identity; the Hask alias preserves the existing Gravelteeth portrait.

const PortraitResolverScript = preload("res://scripts/ui/portrait_resolver.gd")
const BOSS_CHARACTER_IDS := [
    "boss_hollow_hart",
    "boss_drowned_crown",
    "boss_ash_regent",
    "boss_pale_matriarch",
    "boss_briar_sovereign",
    "boss_star_eater",
    "boss_last_cantor",
    "ash_bailiff",
    "hask_convoy_champion"
]
const CHARACTER_PORTRAIT_ALIASES := {
    "hask_convoy_champion": "hask_gravelteeth"
}


static func expected_portrait_id(character_id: String) -> String:
    var normalized_id := character_id.strip_edges()
    if normalized_id.is_empty() or not BOSS_CHARACTER_IDS.has(normalized_id):
        return ""
    return str(CHARACTER_PORTRAIT_ALIASES.get(normalized_id, normalized_id))


static func load_commander_portrait(character_id: String, portrait_id: String) -> Texture2D:
    var normalized_character_id := character_id.strip_edges()
    var normalized_portrait_id := portrait_id.strip_edges()
    if normalized_character_id.is_empty() or normalized_portrait_id.is_empty():
        return null
    if normalized_portrait_id != expected_portrait_id(normalized_character_id):
        return null
    return PortraitResolverScript.load_character_texture(normalized_portrait_id, normalized_character_id)
