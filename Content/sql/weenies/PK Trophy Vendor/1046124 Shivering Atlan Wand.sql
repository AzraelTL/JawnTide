DELETE FROM `weenie` WHERE `class_Id` = 1046124;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046124, 'ace1046124-shiveringatlanwandtailor', 35, '2026-12-04 00:00:00') /* Caster */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046124,   1,      32768) /* ItemType - Caster */
     , (1046124,   3,          2) /* PaletteTemplate - Blue */
     , (1046124,   5,          1) /* EncumbranceVal */
     , (1046124,   9,   16777216) /* ValidLocations - Held */
     , (1046124,  16,          1) /* ItemUseable - No */
     , (1046124,  18,          1) /* UiEffects - Magical */
     , (1046124,  19,         20) /* Value */
     , (1046124,  45,          8) /* DamageType - Cold */
     , (1046124,  46,        512) /* DefaultCombatStyle - Magic */
     , (1046124,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046124,  94,         16) /* TargetType - Creature */
     , (1046124, 151,          2) /* HookType - Wall */
     , (1046124, 158,          7) /* WieldRequirements - Level */
     , (1046124, 159,          1) /* WieldSkillType */
     , (1046124, 160,        999) /* WieldDifficulty */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046124,  11, True ) /* IgnoreCollisions */
     , (1046124,  13, True ) /* Ethereal */
     , (1046124,  14, True ) /* GravityStatus */
     , (1046124,  19, True ) /* Attackable */
     , (1046124,  22, True ) /* Inscribable */
     , (1046124,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046124,  12,       0) /* Shade */
     , (1046124,  29,       1) /* WeaponDefense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046124,   1, 'Shivering Atlan Wand') /* Name */
     , (1046124,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046124,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046124,   1, 0x02000D15) /* Setup */
     , (1046124,   3, 0x20000014) /* SoundTable */
     , (1046124,   6, 0x04000BEF) /* PaletteBase */
     , (1046124,   7, 0x10000839) /* ClothingBase */
     , (1046124,   8, 0x060025DD) /* Icon */
     , (1046124,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046124,  52, 0x060011CB) /* IconUnderlay */;
