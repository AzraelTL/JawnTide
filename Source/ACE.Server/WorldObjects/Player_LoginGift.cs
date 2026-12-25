using System;
using System.Collections.Generic;
using System.Linq;

using ACE.Database.Models.Shard;
using ACE.Entity.Enum;
using ACE.Server.Factories;
using ACE.Server.Managers;
using ACE.Server.Network.GameMessages.Messages;

namespace ACE.Server.WorldObjects
{
    /// <summary>
    /// JawnTide: a gift item for everyone who is in the game during a set window: one per account and one per
    /// internet address, on a character of at least login_gift_min_level.
    /// Settings: login_gift_wcid (0 = off), login_gift_quest (the stamp that marks an account as served; a new name
    /// starts a new gift), login_gift_start and login_gift_end (unix seconds, UTC; 0 = no limit), login_gift_min_level,
    /// login_gift_message. The address is kept only as a short scrambled tag in a second stamp, never as the address.
    /// It runs from the player's own tick, so it reaches players who log in during the window and players who were
    /// already online when it opened, and it tries again every few minutes for someone whose pack was full.
    /// </summary>
    partial class Player
    {
        /// <summary>
        /// Accounts and addresses served since the server started. The stamp on the character is what lasts; this covers the moment
        /// before that character has been saved.
        /// </summary>
        private static readonly HashSet<string> loginGiftServed = new HashSet<string>();

        /// <summary>
        /// The gift whose address stamps have been read from the database into loginGiftServed (once per server run;
        /// every later one is added by this server as it hands a gift out)
        /// </summary>
        private static string loginGiftAddressesLoadedFor;

        private double loginGiftNextCheck;
        private bool loginGiftDone;

        public void LoginGiftTick(double currentUnixTime)
        {
            if (loginGiftDone || currentUnixTime < loginGiftNextCheck)
                return;

            loginGiftNextCheck = currentUnixTime + 300;

            try
            {
                var wcid = PropertyManager.GetLong("login_gift_wcid").Item;
                var quest = (PropertyManager.GetString("login_gift_quest").Item ?? "").Trim();
                if (wcid <= 0 || quest.Length == 0)
                    return;

                var start = PropertyManager.GetLong("login_gift_start").Item;
                var end = PropertyManager.GetLong("login_gift_end").Item;
                if ((start > 0 && currentUnixTime < start) || (end > 0 && currentUnixTime >= end))
                    return;

                // still arriving: look again shortly
                if (Session == null || Account == null || Teleporting || CurrentLandblock == null || currentUnixTime - (LoginTimestamp ?? currentUnixTime) < 15)
                {
                    loginGiftNextCheck = currentUnixTime + 10;
                    return;
                }

                // only a character of the level asked for can collect it; a lower one is looked at again later
                var minLevel = PropertyManager.GetLong("login_gift_min_level").Item;
                if (minLevel > 0 && (Level ?? 1) < minLevel)
                    return;

                var accountId = Account.AccountId;
                var servedKey = $"{quest}|{accountId}";

                // one per internet address too. The stamp holds a scrambled tag of the address, not the address
                var address = Session.EndPointC2S?.Address?.ToString() ?? "";
                var addressQuest = "";
                if (address.Length > 0)
                {
                    using (var sha = System.Security.Cryptography.SHA256.Create())
                    {
                        var hash = sha.ComputeHash(System.Text.Encoding.UTF8.GetBytes($"{quest}|{address}"));
                        addressQuest = $"{quest}_from_{BitConverter.ToString(hash, 0, 6).Replace("-", "").ToLowerInvariant()}";
                    }
                }
                var servedAddressKey = $"{quest}|@{addressQuest}".ToLowerInvariant();

                bool served;
                lock (loginGiftServed)
                {
                    if (loginGiftAddressesLoadedFor != quest)
                    {
                        var prefix = $"{quest}_from_";
                        using (var context = new ShardDbContext())
                        {
                            foreach (var name in context.CharacterPropertiesQuestRegistry.Where(q => q.QuestName.StartsWith(prefix)).Select(q => q.QuestName).Distinct().ToList())
                                loginGiftServed.Add($"{quest}|@{name}".ToLowerInvariant());
                        }
                        loginGiftAddressesLoadedFor = quest;
                    }

                    served = loginGiftServed.Contains(servedKey) || (addressQuest.Length > 0 && loginGiftServed.Contains(servedAddressKey));
                }

                if (!served)
                    served = QuestManager.HasQuest(quest);

                if (!served)
                {
                    using (var context = new ShardDbContext())
                    {
                        var characterIds = context.Character.Where(c => c.AccountId == accountId).Select(c => c.Id).ToList();
                        served = context.CharacterPropertiesQuestRegistry.Any(q => q.QuestName == quest && characterIds.Contains(q.CharacterId));
                    }
                }

                if (served)
                {
                    lock (loginGiftServed)
                    {
                        loginGiftServed.Add(servedKey);
                        if (addressQuest.Length > 0)
                            loginGiftServed.Add(servedAddressKey);
                    }
                    loginGiftDone = true;
                    return;
                }

                var item = WorldObjectFactory.CreateNewWorldObject((uint)wcid);
                if (item == null)
                {
                    log.Warn($"[GIFT] login_gift_wcid {wcid} is not an item the server knows; nothing given to {Name}");
                    return;
                }

                if (!TryCreateInInventoryWithNetworking(item))
                {
                    item.Destroy();
                    Session.Network.EnqueueSend(new GameMessageSystemChat($"A {item.Name} is waiting for you, but your pack is full. Make room and it will arrive within a few minutes.", ChatMessageType.Broadcast));
                    return;
                }

                QuestManager.Stamp(quest);
                if (addressQuest.Length > 0)
                    QuestManager.Stamp(addressQuest);
                lock (loginGiftServed)
                {
                    loginGiftServed.Add(servedKey);
                    if (addressQuest.Length > 0)
                        loginGiftServed.Add(servedAddressKey);
                }
                loginGiftDone = true;

                var message = (PropertyManager.GetString("login_gift_message").Item ?? "").Trim();
                Session.Network.EnqueueSend(new GameMessageSystemChat($"{(message.Length > 0 ? message + " " : "")}A {item.Name} has been placed in your pack.", ChatMessageType.Broadcast));

                log.Info($"[GIFT] {Name} (account {accountId}) received {item.Name} ({wcid}) for {quest}");
            }
            catch (Exception ex)
            {
                log.Error($"[GIFT] check failed for {Name}: {ex}");
            }
        }
    }
}
