using ACE.Entity.Enum;

namespace ACE.Server.WorldObjects
{
    partial class Player
    {
        /// <summary>
        /// JawnTide: a staff character with @bypass on (stored in IgnorePortalRestrictions, the flag @portal_bypass already used)
        /// ignores portal restrictions (level, PK status, quest flags, PK timer), chest restrictions (locked, quest, level,
        /// another player's loot window) and vendor restrictions (Town Control ownership, level). Mules and house storage
        /// stay private to their owners.
        /// </summary>
        public bool AdminBypass => IgnorePortalRestrictions && (Session?.AccessLevel ?? AccessLevel.Player) >= AccessLevel.Sentinel;
    }
}
