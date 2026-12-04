DELETE FROM `weenie` WHERE `class_Id` = 1046133;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046133, 'ace1046133-stingingatlanwandtailor', 35, '2026-12-04 00:00:00') /* Caster */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046133,   1,      32768) /* ItemType - Caster */
     , (1046133,   3,          8) /* PaletteTemplate - Green */
     , (1046133,   5,          1) /* EncumbranceVal */
     , (1046133,   9,   16777216) /* ValidLocations - Held */
     , (1046133,  16,          1) /* ItemUseable - No */
     , (1046133,  18,          1) /* UiEffects - Magical */
     , (1046133,  19,         20) /* Value */
     , (1046133,  45,         32) /* DamageType - Acid */
     , (1046133,  46,        512) /* DefaultCombatStyle - Magic */
     , (1046133,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046133,  94,         16) /* TargetType - Creature */
     , (1046133, 151,          2) /* HookType - Wall */
     , (1046133, 158,          7) /* WieldRequirements - Level */
     , (1046133, 159,          1) /* WieldSkillType */
     , (1046133, 160,        999) /* WieldDifficulty */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046133,  11, True ) /* IgnoreCollisions */
     , (1046133,  13, True ) /* Ethereal */
     , (1046133,  14, True ) /* GravityStatus */
     , (1046133,  19, True ) /* Attackable */
     , (1046133,  22, True ) /* Inscribable */
     , (1046133,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046133,  12,       0) /* Shade */
     , (1046133,  29,       1) /* WeaponDefense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046133,   1, 'Stinging Atlan Wand') /* Name */
     , (1046133,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046133,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046133,   1, 0x02000D17) /* Setup */
     , (1046133,   3, 0x20000014) /* SoundTable */
     , (1046133,   6, 0x04000BEF) /* PaletteBase */
     , (1046133,   7, 0x10000839) /* ClothingBase */
     , (1046133,   8, 0x060025E3) /* Icon */
     , (1046133,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046133,  52, 0x060011CB) /* IconUnderlay */;
