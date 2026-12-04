DELETE FROM `weenie` WHERE `class_Id` = 1046127;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046127, 'ace1046127-smolderingatlanwandtailor', 35, '2026-12-04 00:00:00') /* Caster */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046127,   1,      32768) /* ItemType - Caster */
     , (1046127,   3,         14) /* PaletteTemplate - Red */
     , (1046127,   5,          1) /* EncumbranceVal */
     , (1046127,   9,   16777216) /* ValidLocations - Held */
     , (1046127,  16,          1) /* ItemUseable - No */
     , (1046127,  18,          1) /* UiEffects - Magical */
     , (1046127,  19,         20) /* Value */
     , (1046127,  45,         16) /* DamageType - Fire */
     , (1046127,  46,        512) /* DefaultCombatStyle - Magic */
     , (1046127,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046127,  94,         16) /* TargetType - Creature */
     , (1046127, 151,          2) /* HookType - Wall */
     , (1046127, 158,          7) /* WieldRequirements - Level */
     , (1046127, 159,          1) /* WieldSkillType */
     , (1046127, 160,        999) /* WieldDifficulty */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046127,  11, True ) /* IgnoreCollisions */
     , (1046127,  13, True ) /* Ethereal */
     , (1046127,  14, True ) /* GravityStatus */
     , (1046127,  19, True ) /* Attackable */
     , (1046127,  22, True ) /* Inscribable */
     , (1046127,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046127,  12,       0) /* Shade */
     , (1046127,  29,       1) /* WeaponDefense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046127,   1, 'Smoldering Atlan Wand') /* Name */
     , (1046127,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046127,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046127,   1, 0x02000D1C) /* Setup */
     , (1046127,   3, 0x20000014) /* SoundTable */
     , (1046127,   6, 0x04000BEF) /* PaletteBase */
     , (1046127,   7, 0x10000839) /* ClothingBase */
     , (1046127,   8, 0x060025E4) /* Icon */
     , (1046127,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046127,  52, 0x060011CB) /* IconUnderlay */;
