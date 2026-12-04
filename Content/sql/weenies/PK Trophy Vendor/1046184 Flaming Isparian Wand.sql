DELETE FROM `weenie` WHERE `class_Id` = 1046184;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046184, 'ace1046184-flamingisparianwandtailor', 35, '2026-12-04 00:00:00') /* Caster */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046184,   1,      32768) /* ItemType - Caster */
     , (1046184,   3,         14) /* PaletteTemplate - Red */
     , (1046184,   5,          1) /* EncumbranceVal */
     , (1046184,   9,   16777216) /* ValidLocations - Held */
     , (1046184,  16,          1) /* ItemUseable - No */
     , (1046184,  18,          1) /* UiEffects - Magical */
     , (1046184,  19,         20) /* Value */
     , (1046184,  45,         16) /* DamageType - Fire */
     , (1046184,  46,        512) /* DefaultCombatStyle - Magic */
     , (1046184,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046184,  94,         16) /* TargetType - Creature */
     , (1046184, 151,          2) /* HookType - Wall */
     , (1046184, 158,          7) /* WieldRequirements - Level */
     , (1046184, 159,          1) /* WieldSkillType */
     , (1046184, 160,        999) /* WieldDifficulty */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046184,  11, True ) /* IgnoreCollisions */
     , (1046184,  13, True ) /* Ethereal */
     , (1046184,  14, True ) /* GravityStatus */
     , (1046184,  19, True ) /* Attackable */
     , (1046184,  22, True ) /* Inscribable */
     , (1046184,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046184,  29,       1) /* WeaponDefense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046184,   1, 'Flaming Isparian Wand') /* Name */
     , (1046184,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046184,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046184,   1, 0x02000D1C) /* Setup */
     , (1046184,   3, 0x20000014) /* SoundTable */
     , (1046184,   6, 0x04000BEF) /* PaletteBase */
     , (1046184,   7, 0x100003AB) /* ClothingBase */
     , (1046184,   8, 0x060025E4) /* Icon */
     , (1046184,  22, 0x3400002B) /* PhysicsEffectTable */;
