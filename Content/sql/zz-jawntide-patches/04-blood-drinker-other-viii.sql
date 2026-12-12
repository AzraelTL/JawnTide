-- JawnTide patch: Aura of Incantation of Blood Drinker Other gives the same damage as the Self version.
--
-- Stock data has two "Aura of Incantation of Blood Drinker Other" spells: 5997 (+24) and 5998 (+22).
-- Aura of Incantation of Blood Drinker Self (4395) is +24, so the Other spell cast with 5998 came out 2 short.
-- Both Other spells take the Self spell's value, whatever that is set to.
--
-- Spells are read when the server starts, so this shows after a restart.

UPDATE `spell` o JOIN `spell` s ON s.`id` = 4395
SET o.`stat_Mod_Val` = s.`stat_Mod_Val`
WHERE o.`id` IN (5997, 5998) AND o.`stat_Mod_Val` <> s.`stat_Mod_Val`;
