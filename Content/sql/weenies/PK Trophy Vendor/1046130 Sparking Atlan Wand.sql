DELETE FROM `weenie` WHERE `class_Id` = 1046130;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046130, 'ace1046130-sparkingatlanwandtailor', 35, '2026-12-04 00:00:00') /* Caster */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046130,   1,      32768) /* ItemType - Caster */
     , (1046130,   3,         82) /* PaletteTemplate - PinkPurple */
     , (1046130,   5,          1) /* EncumbranceVal */
     , (1046130,   9,   16777216) /* ValidLocations - Held */
     , (1046130,  16,          1) /* ItemUseable - No */
     , (1046130,  18,          1) /* UiEffects - Magical */
     , (1046130,  19,         20) /* Value */
     , (1046130,  45,         64) /* DamageType - Electric */
     , (1046130,  46,        512) /* DefaultCombatStyle - Magic */
     , (1046130,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046130,  94,         16) /* TargetType - Creature */
     , (1046130, 151,          2) /* HookType - Wall */
     , (1046130, 158,          7) /* WieldRequirements - Level */
     , (1046130, 159,          1) /* WieldSkillType */
     , (1046130, 160,        999) /* WieldDifficulty */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046130,  11, True ) /* IgnoreCollisions */
     , (1046130,  13, True ) /* Ethereal */
     , (1046130,  14, True ) /* GravityStatus */
     , (1046130,  19, True ) /* Attackable */
     , (1046130,  22, True ) /* Inscribable */
     , (1046130,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046130,  29,       1) /* WeaponDefense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046130,   1, 'Sparking Atlan Wand') /* Name */
     , (1046130,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046130,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046130,   1, 0x02000D1A) /* Setup */
     , (1046130,   3, 0x20000014) /* SoundTable */
     , (1046130,   6, 0x04000BEF) /* PaletteBase */
     , (1046130,   7, 0x100003AB) /* ClothingBase */
     , (1046130,   8, 0x060025E0) /* Icon */
     , (1046130,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046130,  52, 0x060011CB) /* IconUnderlay */;
