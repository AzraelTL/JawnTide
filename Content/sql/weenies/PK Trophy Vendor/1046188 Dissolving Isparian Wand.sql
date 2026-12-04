DELETE FROM `weenie` WHERE `class_Id` = 1046188;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046188, 'ace1046188-dissolvingisparianwandtailor', 35, '2026-12-04 00:00:00') /* Caster */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046188,   1,      32768) /* ItemType - Caster */
     , (1046188,   3,          8) /* PaletteTemplate - Green */
     , (1046188,   5,          1) /* EncumbranceVal */
     , (1046188,   9,   16777216) /* ValidLocations - Held */
     , (1046188,  16,          1) /* ItemUseable - No */
     , (1046188,  18,          1) /* UiEffects - Magical */
     , (1046188,  19,         20) /* Value */
     , (1046188,  45,         32) /* DamageType - Acid */
     , (1046188,  46,        512) /* DefaultCombatStyle - Magic */
     , (1046188,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046188,  94,         16) /* TargetType - Creature */
     , (1046188, 151,          2) /* HookType - Wall */
     , (1046188, 158,          7) /* WieldRequirements - Level */
     , (1046188, 159,          1) /* WieldSkillType */
     , (1046188, 160,        999) /* WieldDifficulty */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046188,  11, True ) /* IgnoreCollisions */
     , (1046188,  13, True ) /* Ethereal */
     , (1046188,  14, True ) /* GravityStatus */
     , (1046188,  19, True ) /* Attackable */
     , (1046188,  22, True ) /* Inscribable */
     , (1046188,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046188,  29,       1) /* WeaponDefense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046188,   1, 'Dissolving Isparian Wand') /* Name */
     , (1046188,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046188,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046188,   1, 0x02000D17) /* Setup */
     , (1046188,   3, 0x20000014) /* SoundTable */
     , (1046188,   6, 0x04000BEF) /* PaletteBase */
     , (1046188,   7, 0x100003AB) /* ClothingBase */
     , (1046188,   8, 0x060025E3) /* Icon */
     , (1046188,  22, 0x3400002B) /* PhysicsEffectTable */;
