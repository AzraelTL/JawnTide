DELETE FROM `weenie` WHERE `class_Id` = 1046122;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046122, 'ace1046122-atlanwandtailor', 35, '2026-12-04 00:00:00') /* Caster */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046122,   1,      32768) /* ItemType - Caster */
     , (1046122,   3,          2) /* PaletteTemplate - Blue */
     , (1046122,   5,          1) /* EncumbranceVal */
     , (1046122,   9,   16777216) /* ValidLocations - Held */
     , (1046122,  16,          1) /* ItemUseable - No */
     , (1046122,  19,         20) /* Value */
     , (1046122,  46,        512) /* DefaultCombatStyle - Magic */
     , (1046122,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046122,  94,         16) /* TargetType - Creature */
     , (1046122, 151,          2) /* HookType - Wall */
     , (1046122, 158,          7) /* WieldRequirements - Level */
     , (1046122, 159,          1) /* WieldSkillType */
     , (1046122, 160,        999) /* WieldDifficulty */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046122,  11, True ) /* IgnoreCollisions */
     , (1046122,  13, True ) /* Ethereal */
     , (1046122,  14, True ) /* GravityStatus */
     , (1046122,  19, True ) /* Attackable */
     , (1046122,  22, True ) /* Inscribable */
     , (1046122,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046122,  12,       0) /* Shade */
     , (1046122,  29,       1) /* WeaponDefense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046122,   1, 'Atlan Wand') /* Name */
     , (1046122,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046122,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046122,   1, 0x02000D16) /* Setup */
     , (1046122,   3, 0x20000014) /* SoundTable */
     , (1046122,   6, 0x04000BEF) /* PaletteBase */
     , (1046122,   7, 0x10000839) /* ClothingBase */
     , (1046122,   8, 0x060025DD) /* Icon */
     , (1046122,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046122,  52, 0x060011CB) /* IconUnderlay */;
