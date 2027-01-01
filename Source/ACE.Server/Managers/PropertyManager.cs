using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Timers;

using log4net;

using ACE.Database;

namespace ACE.Server.Managers
{
    public static class PropertyManager
    {
        private static readonly ILog log = LogManager.GetLogger(System.Reflection.MethodBase.GetCurrentMethod().DeclaringType);

        // caching internally to the server
        private static readonly ConcurrentDictionary<string, ConfigurationEntry<bool>> CachedBooleanSettings = new ConcurrentDictionary<string, ConfigurationEntry<bool>>();
        private static readonly ConcurrentDictionary<string, ConfigurationEntry<long>> CachedLongSettings = new ConcurrentDictionary<string, ConfigurationEntry<long>>();
        private static readonly ConcurrentDictionary<string, ConfigurationEntry<double>> CachedDoubleSettings = new ConcurrentDictionary<string, ConfigurationEntry<double>>();
        private static readonly ConcurrentDictionary<string, ConfigurationEntry<string>> CachedStringSettings = new ConcurrentDictionary<string, ConfigurationEntry<string>>();

        private static Timer _workerThread;

        /// <summary>
        /// Initializes the PropertyManager.
        /// Run this only once per server instance.
        /// </summary>
        /// <param name="loadDefaultValues">Should we use the DefaultPropertyManager to load the default properties for keys?</param>
        public static void Initialize(bool loadDefaultValues = true)
        {
            if (loadDefaultValues)
                DefaultPropertyManager.LoadDefaultProperties();

            LoadPropertiesFromDB();

            if (Program.IsRunningInContainer && !GetString("content_folder").Equals("/ace/Content"))
                ModifyString("content_folder", "/ace/Content");

            _workerThread = new Timer(300000);
            _workerThread.Elapsed += DoWork;
            _workerThread.AutoReset = true;
            _workerThread.Start();
        }


        /// <summary>
        /// Loads the variables from the database directly into the cache.
        /// </summary>
        private static void LoadPropertiesFromDB()
        {
            foreach (var i in DatabaseManager.ShardConfig.GetAllBools())
                CachedBooleanSettings[i.Key] = new ConfigurationEntry<bool>(false, i.Value, i.Description);

            foreach (var i in DatabaseManager.ShardConfig.GetAllLongs())
                CachedLongSettings[i.Key] = new ConfigurationEntry<long>(false, i.Value, i.Description);

            foreach (var i in DatabaseManager.ShardConfig.GetAllDoubles())
                CachedDoubleSettings[i.Key] = new ConfigurationEntry<double>(false, i.Value, i.Description);

            foreach (var i in DatabaseManager.ShardConfig.GetAllStrings())
                CachedStringSettings[i.Key] = new ConfigurationEntry<string>(false, i.Value, i.Description);
        }

        /// <summary>
        /// Resyncs the variables with the database manually.
        /// Disables the timer so that the elapsed event cannot run during the update operation.
        /// </summary>
        public static void ResyncVariables()
        {
            _workerThread.Stop();

            DoWork(null, null);

            _workerThread.Start();
        }

        /// <summary>
        /// Stops updating the cached store from the database.
        /// </summary>
        public static void StopUpdating()
        {
            if (_workerThread != null)
                _workerThread.Stop();
        }


        /// <summary>
        /// Retrieves a boolean property from the cache or database
        /// </summary>
        /// <param name="key">The string key for the property</param>
        /// <param name="fallback">The value to return if the property cannot be found.</param>
        /// <param name="cacheFallback">Whether or not the fallback property should be cached.</param>
        /// <returns>A boolean value representing the property</returns>
        public static Property<bool> GetBool(string key, bool fallback = false, bool cacheFallback = true)
        {
            // first, check the cache. If the key exists in the cache, grab it regardless of its modified value
            // then, check the database. if the key exists in the database, grab it and cache it
            // finally, set it to a default of false.
            if (CachedBooleanSettings.ContainsKey(key))
                return new Property<bool>(CachedBooleanSettings[key].Item, CachedBooleanSettings[key].Description);

            var dbValue = DatabaseManager.ShardConfig.GetBool(key);

            bool useFallback = dbValue?.Value == null;

            var value = dbValue?.Value ?? fallback;

            if (!useFallback || cacheFallback)
                CachedBooleanSettings[key] = new ConfigurationEntry<bool>(useFallback, value, dbValue?.Description);

            return new Property<bool>(value, dbValue?.Description);
        }

        /// <summary>
        /// Modifies a boolean value in the cache and marks it for being synced on the next cycle.
        /// </summary>
        /// <param name="key">The string key for the property</param>
        /// <param name="newVal">The value to replace the old value with</param>
        /// <returns>true if the property was modified, false if no property exists with the given key</returns>
        public static bool ModifyBool(string key, bool newVal)
        {
            if (!DefaultPropertyManager.DefaultBooleanProperties.ContainsKey(key))
                return false;

            if (CachedBooleanSettings.ContainsKey(key))
                CachedBooleanSettings[key].Modify(newVal);
            else
                CachedBooleanSettings[key] = new ConfigurationEntry<bool>(true, newVal, DefaultPropertyManager.DefaultBooleanProperties[key].Description);

            return true;
        }

        public static void ModifyBoolDescription(string key, string description)
        {
            if (CachedBooleanSettings.ContainsKey(key))
                CachedBooleanSettings[key].ModifyDescription(description);
            else
                log.Warn($"Attempted to modify {key} which did not exist in the BOOL cache.");
        }

        /// <summary>
        /// Retreives an integer property from the cache or database
        /// </summary>
        /// <param name="key">The string key for the property</param>
        /// <param name="fallback">The value to return if the property cannot be found.</param>
        /// <param name="cacheFallback">Whether or not the fallback property should be cached</param>
        /// <returns>An integer value representing the property</returns>
        public static Property<long> GetLong(string key, long fallback = 0, bool cacheFallback = true)
        {
            if (CachedLongSettings.ContainsKey(key))
                return new Property<long>(CachedLongSettings[key].Item, CachedLongSettings[key].Description);

            var dbValue = DatabaseManager.ShardConfig.GetLong(key);

            bool useFallback = dbValue?.Value == null;

            var value = dbValue?.Value ?? fallback;

            if (!useFallback || cacheFallback)
                CachedLongSettings[key] = new ConfigurationEntry<long>(useFallback, value, dbValue?.Description);

            return new Property<long>(value, dbValue?.Description);
        }

        /// <summary>
        /// Modifies an integer value in the cache and marks it for being synced on the next cycle.
        /// </summary>
        /// <param name="key">The string key for the property</param>
        /// <param name="newVal">The value to replace the old value with</param>
        /// <returns>true if the property was modified, false if no property exists with the given key</returns>
        public static bool ModifyLong(string key, long newVal)
        {
            if (!DefaultPropertyManager.DefaultLongProperties.ContainsKey(key))
                return false;

            if (CachedLongSettings.ContainsKey(key))
                CachedLongSettings[key].Modify(newVal);
            else
                CachedLongSettings[key] = new ConfigurationEntry<long>(true, newVal, DefaultPropertyManager.DefaultLongProperties[key].Description);
            return true;
        }

        public static void ModifyLongDescription(string key, string description)
        {
            if (CachedLongSettings.ContainsKey(key))
                CachedLongSettings[key].ModifyDescription(description);
            else
                log.Warn($"Attempted to modify {key} which did not exist in the LONG cache.");
        }

        /// <summary>
        /// Retrieves a float property from the cache or database
        /// </summary>
        /// <param name="key">The string key for the property</param>
        /// <param name="fallback">The value to return if the property cannot be found.</param>
        /// <param name="cacheFallback">Whether or not the fallpack property should be cached</param>
        /// <returns>A float value representing the property</returns>
        public static Property<double> GetDouble(string key, double fallback = 0.0f, bool cacheFallback = true)
        {
            if (CachedDoubleSettings.ContainsKey(key))
                return new Property<double>(CachedDoubleSettings[key].Item, CachedDoubleSettings[key].Description);

            var dbValue = DatabaseManager.ShardConfig.GetDouble(key);

            bool useFallback = dbValue?.Value == null;

            var value = dbValue?.Value ?? fallback;

            if (!useFallback || cacheFallback)
                CachedDoubleSettings[key] = new ConfigurationEntry<double>(useFallback, value, dbValue?.Description);

            return new Property<double>(value, dbValue?.Description);
        }

        /// <summary>
        /// Modifies a float value in the cache and marks it for being synced on the next cycle.
        /// </summary>
        /// <param name="key">The string key for the property</param>
        /// <param name="newVal">The value to replace the old value with</param>
        public static bool ModifyDouble(string key, double newVal, bool init = false)
        {
            if (!DefaultPropertyManager.DefaultDoubleProperties.ContainsKey(key))
                return false;
            if (CachedDoubleSettings.ContainsKey(key))
                CachedDoubleSettings[key].Modify(newVal);
            else
                CachedDoubleSettings[key] = new ConfigurationEntry<double>(true, newVal, DefaultPropertyManager.DefaultDoubleProperties[key].Description);

            if (!init)
            {
                switch (key)
                {
                    case "cantrip_drop_rate":
                        Factories.Tables.CantripChance.ApplyNumCantripsMod();
                        break;
                    case "minor_cantrip_drop_rate":
                    case "major_cantrip_drop_rate":
                    case "epic_cantrip_drop_rate":
                    case "legendary_cantrip_drop_rate":
                        Factories.Tables.CantripChance.ApplyCantripLevelsMod();
                        break;
                }
            }
            return true;
        }

        public static void ModifyDoubleDescription(string key, string description)
        {
            if (CachedDoubleSettings.ContainsKey(key))
                CachedDoubleSettings[key].ModifyDescription(description);
            else
                log.Warn($"Attempted to modify the description of {key} which did not exist in the DOUBLE cache.");
        }

        /// <summary>
        /// Retreives a string property from the cache or database
        /// </summary>
        /// <param name="key">The string key for the property</param>
        /// <param name="fallback">The value to return if the property cannot be found.</param>
        /// <param name="cacheFallback">Whether or not the fallback value will be cached.</param>
        /// <returns>A string value representing the property</returns>
        public static Property<string> GetString(string key, string fallback = "", bool cacheFallback = true)
        {
            if (CachedStringSettings.ContainsKey(key))
                return new Property<string>(CachedStringSettings[key].Item, CachedStringSettings[key].Description);

            var dbValue = DatabaseManager.ShardConfig.GetString(key);

            bool useFallback = dbValue?.Value == null;

            var value = dbValue?.Value ?? fallback;

            if (!useFallback || cacheFallback)
                CachedStringSettings[key] = new ConfigurationEntry<string>(useFallback, value, dbValue?.Description);

            return new Property<string>(value, dbValue?.Description);
        }

        /// <summary>
        /// Modifies a string value in the cache and marks it for being synced on the next cycle
        /// </summary>
        /// <param name="key">The string key for the property</param>
        /// <param name="newVal">The value to replace the old value with</param>
        /// <returns>true if the property was modified, false if no property exists with the given key</returns>
        public static bool ModifyString(string key, string newVal)
        {
            if (!DefaultPropertyManager.DefaultStringProperties.ContainsKey(key))
                return false;

            if (CachedStringSettings.ContainsKey(key))
                CachedStringSettings[key].Modify(newVal);
            else
                CachedStringSettings[key] = new ConfigurationEntry<string>(true, newVal, DefaultPropertyManager.DefaultStringProperties[key].Description);
            return true;
        }

        public static void ModifyStringDescription(string key, string description)
        {
            if (CachedStringSettings.ContainsKey(key))
                CachedStringSettings[key].ModifyDescription(description);
            else
                log.Warn($"Attempted to modify {key} which did not exist in the STRING cache.");
        }


        /// <summary>
        /// Writes all of the updated boolean values from the cache into the database.
        /// </summary>
        private static void WriteBoolToDB()
        {
            foreach (var i in CachedBooleanSettings.Where(r => r.Value.Modified))
            {
                // this probably should be upsert. This does 2 queries per modified datapoint.
                // perhaps run a transaction to queue all the queries at once.
                if (DatabaseManager.ShardConfig.BoolExists(i.Key))
                    DatabaseManager.ShardConfig.SaveBool(new Database.Models.Shard.ConfigPropertiesBoolean { Key = i.Key, Value = i.Value.Item, Description = i.Value.Description });
                else
                    DatabaseManager.ShardConfig.AddBool(i.Key, i.Value.Item, i.Value.Description);
            }
        }

        /// <summary>
        /// Writes all of the updated integer values from the cache into the database.
        /// </summary>
        private static void WriteLongToDB()
        {
            foreach (var i in CachedLongSettings.Where(r => r.Value.Modified))
            {
                // todo: see boolean section for caveat in this approach
                if (DatabaseManager.ShardConfig.LongExists(i.Key))
                    DatabaseManager.ShardConfig.SaveLong(new Database.Models.Shard.ConfigPropertiesLong { Key = i.Key, Value = i.Value.Item, Description = i.Value.Description });
                else
                    DatabaseManager.ShardConfig.AddLong(i.Key, i.Value.Item, i.Value.Description);
            }
        }

        /// <summary>
        /// Writes all of the updated float values from the cache into the database.
        /// </summary>
        private static void WriteDoubleToDB()
        {
            foreach (var i in CachedDoubleSettings.Where(r => r.Value.Modified))
            {
                // todo: see boolean section for caveat in this approach
                if (DatabaseManager.ShardConfig.DoubleExists(i.Key))
                    DatabaseManager.ShardConfig.SaveDouble(new Database.Models.Shard.ConfigPropertiesDouble { Key = i.Key, Value = i.Value.Item, Description = i.Value.Description });
                else
                    DatabaseManager.ShardConfig.AddDouble(i.Key, i.Value.Item, i.Value.Description);
            }
        }

        /// <summary>
        /// Writes all of the updated string values from the cache into the database.
        /// </summary>
        private static void WriteStringToDB()
        {
            foreach (var i in CachedStringSettings.Where(r => r.Value.Modified))
            {
                // todo: see boolean section for caveat in this approach
                if (DatabaseManager.ShardConfig.StringExists(i.Key))
                    DatabaseManager.ShardConfig.SaveString(new Database.Models.Shard.ConfigPropertiesString { Key = i.Key, Value = i.Value.Item, Description = i.Value.Description });
                else
                    DatabaseManager.ShardConfig.AddString(i.Key, i.Value.Item, i.Value.Description);
            }
        }

        private static void DoWork(Object source, ElapsedEventArgs e)
        {
            var startTime = DateTime.UtcNow;

            // first, check for variables updated on the server-side. Write those to the DB.
            // then, compare variables to DB and update from DB as necessary. (needs to minimize r/w)

            WriteBoolToDB();
            WriteLongToDB();
            WriteDoubleToDB();
            WriteStringToDB();

            // next, we need to fetch all of the variables from the DB and compare them quickly.
            LoadPropertiesFromDB();

            log.DebugFormat("PropertyManager DoWork took {0:N0} ms", (DateTime.UtcNow - startTime).TotalMilliseconds);
        }
        public static string ListProperties()
        {
            string props = "Boolean properties:\n";
            foreach (var item in DefaultPropertyManager.DefaultBooleanProperties)
                props += string.Format("\t{0}: {1} (current is {2}, default is {3})\n", item.Key, item.Value.Description, GetBool(item.Key).Item, item.Value.Item);

            props += "\nLong properties:\n";
            foreach (var item in DefaultPropertyManager.DefaultLongProperties)
                props += string.Format("\t{0}: {1} (current is {2}, default is {3})\n", item.Key, item.Value.Description, GetLong(item.Key).Item, item.Value.Item);

            props += "\nDouble properties:\n";
            foreach (var item in DefaultPropertyManager.DefaultDoubleProperties)
                props += string.Format("\t{0}: {1} (current is {2}, default is {3})\n", item.Key, item.Value.Description, GetDouble(item.Key).Item, item.Value.Item);

            props += "\nString properties:\n";
            foreach (var item in DefaultPropertyManager.DefaultStringProperties)
                props += string.Format("\t{0}: {1} (default is hidden)\n", item.Key, item.Value.Description);

            return props;
        }
    }

    public struct Property<T>
    {
        public Property(T item, string description) : this()
        {
            Item = item;
            Description = description;
        }

        public T Item { get; }
        public string Description { get; }
    }

    class ConfigurationEntry<T>
    {
        public bool Modified;
        public T Item;
        public string Description;

        public ConfigurationEntry(bool modified, T item)
        {
            Modified = modified;
            Item = item;
        }

        public ConfigurationEntry(bool modified, T item, string description)
        {
            Modified = modified;
            Item = item;
            Description = description;
        }

        public void Modify(T item)
        {
            Item = item;
            Modified = true;
        }

        public void ModifyDescription(string description)
        {
            Description = description;
            Modified = true;
        }

        public override string ToString()
        {
            return Item + " " + Modified;
        }
    }

    public static class DefaultPropertyManager
    {
        private static ReadOnlyDictionary<A,V> DictOf<A, V>()
        {
            return new ReadOnlyDictionary<A, V>(new Dictionary<A, V>());
        }

        private static ReadOnlyDictionary<A, V> DictOf<A, V>(params (A, V)[] pairs)
        {
            return new ReadOnlyDictionary<A, V>(pairs.ToDictionary
            (
                tup => tup.Item1,
                tup => tup.Item2
            ));
        }

        public static void LoadDefaultProperties()
        {
            // Place any default properties to load in here

            //bool
            foreach (var item in DefaultBooleanProperties)
                PropertyManager.ModifyBool(item.Key, item.Value.Item);

            //float
            foreach (var item in DefaultDoubleProperties)
                PropertyManager.ModifyDouble(item.Key, item.Value.Item, true);

            //int
            foreach (var item in DefaultLongProperties)
                PropertyManager.ModifyLong(item.Key, item.Value.Item);

            //string
            foreach (var item in DefaultStringProperties)
                PropertyManager.ModifyString(item.Key, item.Value.Item);
        }

        // ==================================================================================
        // To change these values for the server,
        // please use the /modifybool, /modifylong, /modifydouble, and /modifystring commands
        // ==================================================================================

        public static readonly ReadOnlyDictionary<string, Property<bool>> DefaultBooleanProperties =
            DictOf(
                ("enlightenment_enabled", new Property<bool>(false, "JawnTide: players can enlighten. Off for now; @modifybool enlightenment_enabled true to allow it")),
                ("burning_coals_enabled", new Property<bool>(false, "JawnTide: Burning Coals (460000, 480613) can be used. Off until Stage 2; turn on with the Stage 2 vendor and Campfire files (Ops/loot-stages/DISABLED.md)")),
                ("stuck_state_auto_fix", new Property<bool>(true, "JawnTide: clear a player's busy state when it has lasted 2 minutes (stuck after an action that never finished: can move but can't change stance, wield, use kits or attack). /fixbusy does it after 10 seconds")),
                ("combat_mode_attack_fix", new Property<bool>(true, "JawnTide: when a melee or missile attack or a spell cast arrives while the server still has the player in peace mode (macros switching weapon or stance quickly), switch into the mode the wielded weapon or wand needs and make the attack or cast instead of dropping it")),
                ("transfer_audit_enabled", new Property<bool>(true, "JawnTide bank audit: log bank sends, gives, trades and ground drop-then-pickups between different accounts to transfer_log (/bankaudit)")),
                ("transfer_audit_notify", new Property<bool>(true, "JawnTide bank audit: tell online staff (Sentinel and up) when a transfer is flagged")),
                ("mule_guests_enabled", new Property<bool>(true, "JawnTide My Mule: characters added with /mule storage add NAME can use that account's mule while it is summoned (off = owner's account only; the lists are kept)")),
                ("economy_stats_enabled", new Property<bool>(true, "JawnTide economy stats: count daily luminance earned/spent and vendor pyreals to economy_daily (/economystats)")),
                ("account_login_boots_in_use", new Property<bool>(true, "if FALSE, oldest connection to account is not booted when new connection occurs")),
                ("advanced_combat_pets", new Property<bool>(false, "(non-retail function) If enabled, Combat Pets can cast spells")),
                ("advocate_fane_auto_bestow", new Property<bool>(false, "If enabled, Advocate Fane will automatically bestow new advocates to advocate_fane_auto_bestow_level")),
                ("aetheria_heal_color", new Property<bool>(false, "If enabled, changes the aetheria healing over time messages from the default retail red color to green")),
                ("allow_door_hold", new Property<bool>(true, "enables retail behavior where standing on a door while it is closing keeps the door as ethereal until it is free from collisions, effectively holding the door open for other players")),
                ("allow_fast_chug", new Property<bool>(true, "enables retail behavior where a player can consume food and drink faster than normal by breaking animation")),
                ("allow_jump_loot", new Property<bool>(true, "enables retail behavior where a player can quickly loot items while jumping, bypassing the 'crouch down' animation")),
                ("allow_negative_dispel_resist", new Property<bool>(true, "enables retail behavior where #-# negative dispels can be resisted")),
                ("allow_negative_rating_curve", new Property<bool>(true, "enables retail behavior where negative DRR from void dots didn't switch to the reverse rating formula, resulting in a possibly unintended curve that quickly ramps up as -rating goes down, eventually approaching infinity / divide by 0 for -100 rating. less than -100 rating would produce negative numbers.")),
                ("allow_pkl_bump", new Property<bool>(true, "enables retail behavior where /pkl checks for entry collisions, bumping the player position over if standing on another PKLite. This effectively enables /pkl door skipping from retail")),
                ("allow_summoning_killtask_multicredit", new Property<bool>(true, "enables retail behavior where a summoner can get multiple killtask credits from a monster")),
                ("allow_swear_to_lower_level", new Property<bool>(true, "if TRUE (retail behavior), a player may swear allegiance to a lower-level patron; no allegiance XP passes up until the patron surpasses the vassal's level. If FALSE, the patron must currently be greater or equal level.")),
                ("assess_creature_mod", new Property<bool>(false, "(non-retail function) If enabled, re-enables former skill formula, when assess creature skill is not trained or spec'ed")),
                ("attribute_augmentation_safety_cap", new Property<bool>(true, "if TRUE players are not able to use attribute augmentations if the innate value of the target attribute is >= 96. All normal restrictions to these augmentations still apply.")),
                ("chat_disable_general", new Property<bool>(false, "disable general global chat channel")),
                ("chat_disable_lfg", new Property<bool>(false, "disable lfg global chat channel")),
                ("chat_disable_olthoi", new Property<bool>(false, "disable olthoi global chat channel")),
                ("chat_disable_roleplay", new Property<bool>(false, "disable roleplay global chat channel")),
                ("chat_disable_trade", new Property<bool>(false, "disable trade global chat channel")),
                ("chat_echo_only", new Property<bool>(false, "global chat returns to sender only")),
                ("chat_echo_reject", new Property<bool>(false, "global chat returns to sender on reject")),
                ("chat_inform_reject", new Property<bool>(true, "global chat informs sender on reason for reject")),
                ("chat_log_abuse", new Property<bool>(false, "log abuse chat")),
                ("chat_log_admin", new Property<bool>(false, "log admin chat")),
                ("chat_log_advocate", new Property<bool>(false, "log advocate chat")),
                ("chat_log_allegiance", new Property<bool>(false, "log allegiance chat")),
                ("chat_log_audit", new Property<bool>(true, "log audit chat")),
                ("chat_log_debug", new Property<bool>(false, "log debug chat")),
                ("chat_log_fellow", new Property<bool>(false, "log fellow chat")),
                ("chat_log_general", new Property<bool>(false, "log general chat")),
                ("chat_log_global", new Property<bool>(false, "log global broadcasts")),
                ("chat_log_help", new Property<bool>(false, "log help chat")),
                ("chat_log_lfg", new Property<bool>(false, "log LFG chat")),
                ("chat_log_olthoi", new Property<bool>(false, "log olthoi chat")),
                ("chat_log_qa", new Property<bool>(false, "log QA chat")),
                ("chat_log_roleplay", new Property<bool>(false, "log roleplay chat")),
                ("chat_log_sentinel", new Property<bool>(false, "log sentinel chat")),
                ("chat_log_society", new Property<bool>(false, "log society chat")),
                ("chat_log_trade", new Property<bool>(false, "log trade chat")),
                ("chat_log_townchans", new Property<bool>(false, "log advocate town chat")),
                ("chat_requires_account_15days", new Property<bool>(false, "global chat privileges requires accounts to be 15 days or older")),
                ("chess_enabled", new Property<bool>(true, "if FALSE then chess will be disabled")),
                ("use_cloak_proc_custom_scale", new Property<bool>(false, "If TRUE, the calculation for cloak procs will be based upon the values set by the server oeprator.")),
                ("client_movement_formula", new Property<bool>(false, "If enabled, server uses DoMotion/StopMotion self-client movement methods instead of apply_raw_movement")),
                ("container_opener_name", new Property<bool>(false, "If enabled, when a player tries to open a container that is already in use by someone else, replaces 'someone else' in the message with the actual name of the player")),
                ("corpse_decay_tick_logging", new Property<bool>(false, "If ENABLED then player corpse ticks will be logged")),
                ("corpse_destroy_pyreals", new Property<bool>(true, "If FALSE then pyreals will not be completely destroyed on player death")),
                ("craft_exact_msg", new Property<bool>(false, "If TRUE, and player has crafting chance of success dialog enabled, shows them an additional message in their chat window with exact %")),
                ("creature_name_check", new Property<bool>(true, "if enabled, creature names in world database restricts player names during character creation")),
                ("creatures_drop_createlist_wield", new Property<bool>(false, "If FALSE then Wielded items in CreateList will not drop. Retail defaulted to TRUE but there are currently data errors")),
                ("dispel_rares_pvp", new Property<bool>(false, "If true, disables rare gem buffs from being usable in PvP.")),
                ("equipmentsetid_enabled", new Property<bool>(true, "enable this to allow adding EquipmentSetIDs to loot armor")),                
                ("equipmentsetid_name_decoration", new Property<bool>(false, "enable this to add the EquipmentSet name to loot armor name")),
                ("fastbuff", new Property<bool>(true, "If TRUE, enables the fast buffing trick from retail.")),
                ("fellow_busy_no_recruit", new Property<bool>(true, "if FALSE, fellows can be recruited while they are busy, different from retail")),
                ("fellow_kt_killer", new Property<bool>(false, "if FALSE, fellowship kill tasks will share with the fellowship, even if the killer doesn't have the quest. JawnTide default FALSE (retail TRUE)")),
                ("fellow_kt_landblock", new Property<bool>(false, "if TRUE, fellowship kill tasks will share with landblock range (192 distance radius, or entire dungeon)")),
                ("fellow_quest_bonus", new Property<bool>(false, "if TRUE, applies EvenShare formula to fellowship quest reward XP (300% max bonus, defaults to false in retail)")),
                ("fix_chest_missing_inventory_window", new Property<bool>(false, "Very non-standard fix. This fixes an acclient bug where unlocking a chest, and then quickly opening it before the client has received the Locked=false update from server can result in the chest opening, but with the chest inventory window not displaying. Bug has a higher chance of appearing with more network latency.")),
                ("gateway_ties_summonable", new Property<bool>(true, "if disabled, players cannot summon ties from gateways. defaults to enabled, as in retail")),
                ("gearknight_core_plating", new Property<bool>(true, "if disabled, Gear Knight players are not required to use core plating devices for armor and clothing. defaults to enabled, as in retail")),
                ("house_15day_account", new Property<bool>(true, "if disabled, houses can be purchased with accounts created less than 15 days old")),
                ("mansion_whitelist_only", new Property<bool>(true, "JawnTide: if TRUE, only the monarch of an allegiance on the Town Control whitelist (town_control_alleglist) can buy a mansion")),
                ("house_30day_cooldown", new Property<bool>(true, "if disabled, houses can be purchased without waiting 30 days between each purchase")),
                ("house_hook_limit", new Property<bool>(true, "if disabled, house hook limits are ignored")),
                ("house_hookgroup_limit", new Property<bool>(true, "if disabled, house hook group limits are ignored")),
                ("house_per_char", new Property<bool>(false, "if TRUE, allows 1 house per char instead of 1 house per account")),
                ("house_purchase_requirements", new Property<bool>(true, "if disabled, requirements to purchase/rent house are not checked")),
                ("house_rent_enabled", new Property<bool>(true, "If FALSE then rent is not required")),
                ("iou_trades", new Property<bool>(false, "(non-retail function) If enabled, IOUs can be traded for objects that are missing in DB but added/restored later on")),
                ("item_dispel", new Property<bool>(false, "if enabled, allows players to dispel items. defaults to end of retail, where item dispels could only target creatures")),
                ("legacy_loot_system", new Property<bool>(false, "use the previous iteration of the ace lootgen system")),
                ("lifestone_broadcast_death", new Property<bool>(true, "if true, player deaths are additionally broadcast to other players standing near the destination lifestone")),
                ("loot_quality_mod", new Property<bool>(true, "if FALSE then the loot quality modifier of a Death Treasure profile does not affect loot generation")),
                ("npc_hairstyle_fullrange", new Property<bool>(false, "if TRUE, allows generated creatures to use full range of hairstyles. Retail only allowed first nine (0-8) out of 51")),
                ("offline_xp_passup_limit", new Property<bool>(true, "if FALSE, allows unlimited xp to passup to offline characters in allegiances")),
                ("olthoi_play_enabled", new Property<bool>(false, "allows players to create and play as olthoi characters")),
                ("override_encounter_spawn_rates", new Property<bool>(false, "if enabled, landblock encounter spawns are overidden by double properties below.")),
                ("permit_corpse_all", new Property<bool>(false, "If TRUE, /permit grants permittees access to all corpses of the permitter. Defaults to FALSE as per retail, where /permit only grants access to 1 locked corpse")),
                ("persist_movement", new Property<bool>(false, "If TRUE, persists autonomous movements such as turns and sidesteps through non-autonomous server actions. Retail didn't appear to do this, but some players may prefer this.")),
                ("pet_stow_replace", new Property<bool>(false, "pet stowing for different pet devices becomes a stow and replace. defaults to retail value of false")),
                ("player_config_command", new Property<bool>(false, "If enabled, players can use /config to change their settings via text commands")),
                ("player_receive_immediate_save", new Property<bool>(false, "if enabled, when the player receives items from an NPC, they will be saved immediately")),
                ("pk_server", new Property<bool>(false, "set this to TRUE for darktide servers")),
                ("pk_server_safe_training_academy", new Property<bool>(false, "set this to TRUE to disable pk fighting in training academy and time to exit starter town safely")),
                ("pkl_server", new Property<bool>(false, "set this to TRUE for pink servers")),
                ("quest_info_enabled", new Property<bool>(false, "toggles the /myquests player command")),
                ("rares_real_time", new Property<bool>(true, "allow for second chance roll based on an rng seeded timestamp for a rare on rare eligible kills that do not generate a rare, rares_max_seconds_between defines maximum seconds before second chance kicks in")),
                ("rares_real_time_v2", new Property<bool>(false, "chances for a rare to be generated on rare eligible kills are modified by the last time one was found per each player, rares_max_days_between defines maximum days before guaranteed rare generation")),
                ("runrate_add_hooks", new Property<bool>(false, "if TRUE, adds some runrate hooks that were missing from retail (exhaustion done, raise skill/attribute")),
                ("reportbug_enabled", new Property<bool>(false, "toggles the /reportbug player command")),
                ("require_spell_comps", new Property<bool>(true, "if FALSE, spell components are no longer required to be in inventory to cast spells. defaults to enabled, as in retail")),
                ("safe_spell_comps", new Property<bool>(false, "if TRUE, disables spell component burning for everyone")),
                ("salvage_handle_overages", new Property<bool>(false, "in retail, if 2 salvage bags were combined beyond 100 structure, the overages would be lost")),
                ("show_ammo_buff", new Property<bool>(false, "shows active enchantments such as blood drinker on equipped missile ammo during appraisal")),
                ("show_aura_buff", new Property<bool>(false, "shows active aura enchantments on wielded items during appraisal")),
                ("show_dat_warning", new Property<bool>(false, "if TRUE, will alert player (dat_warning_msg) when client attempts to download from server and boot them from game, disabled by default")),
                ("show_dot_messages", new Property<bool>(false, "enabled, shows combat messages for DoT damage ticks. defaults to disabled, as in retail")),
                ("log_corpse_contents", new Property<bool>(false, "JawnTide: if true, every time a player opens a corpse the server logs each item inside ([CORPSE-CONTENTS]: wcid, name, types, icons, palette, spells, value). For finding the item that crashes a client on opening a corpse")),
                ("show_first_login_gift", new Property<bool>(false, "if TRUE, will show on first login that the player earned bonus item (Blackmoor's Favor and/or Asheron's Benediction), disabled by default because msg is kind of odd on an emulator")),
                ("show_mana_conv_bonus_0", new Property<bool>(true, "if disabled, only shows mana conversion bonus if not zero, during appraisal of casting items")),
                ("smite_uses_takedamage", new Property<bool>(false, "if enabled, smite applies damage via TakeDamage")),
                ("spellcast_recoil_queue", new Property<bool>(false, "if true, players can queue the next spell to cast during recoil animation")),
                ("spellcast_release_requires_stop", new Property<bool>(false, "JawnTide: if true, a spell held for a turn only releases once the caster faces within the angle AND has completely stopped moving and animating (the old behavior, which could leave the spell hanging while a mage kept moving). false = release as soon as the caster faces within the angle, even while moving (stock ACE)")),
                ("spell_projectile_ethereal", new Property<bool>(false, "broadcasts all spell projectiles as ethereal to clients only, and manually send stop velocity on collision. can fix various issues with client missing target id.")),
                ("suicide_instant_death", new Property<bool>(false, "if enabled, @die command kills player instantly. defaults to disabled, as in retail")),
                ("taboo_table", new Property<bool>(true, "if enabled, taboo table restricts player names during character creation")),
                ("tailoring_intermediate_uieffects", new Property<bool>(false, "If true, tailoring intermediate icons retain the magical/elemental highlight of the original item")),
                ("town_control_enable_webhook_debug", new Property<bool>(false, "If true, town control debug messages get sent to webhook")),
                ("trajectory_alt_solver", new Property<bool>(false, "use the alternate trajectory solver for missiles and spell projectiles")),
                ("universal_masteries", new Property<bool>(true, "if TRUE, matches end of retail masteries - players wielding almost any weapon get +5 DR, except if the weapon \"seems tough to master\". " +
                                                                 "if FALSE, players start with mastery of 1 melee and 1 ranged weapon type based on heritage, and can later re-select these 2 masteries")),
                ("unlimited_sequence_gaps", new Property<bool>(false, "upon startup, allows server to find all unused guids in a range instead of a set hard limit")),
                ("use_generator_rotation_offset", new Property<bool>(true, "enables or disables using the generator's current rotation when offseting relative positions")),
                ("use_portal_max_level_requirement", new Property<bool>(true, "disable this to ignore the max level restriction on portals")),
                ("use_turbine_chat", new Property<bool>(true, "enables or disables global chat channels (General, LFG, Roleplay, Trade, Olthoi, Society, Allegience)")),
                ("use_wield_requirements", new Property<bool>(true, "disable this to bypass wield requirements. mostly for dev debugging")),
                ("version_info_enabled", new Property<bool>(false, "toggles the /aceversion player command")),
                ("vendor_shop_uses_generator", new Property<bool>(false, "enables or disables vendors using generator system in addition to createlist to create artificial scarcity")),
                ("equipmentset_whitelist_enabled", new Property<bool>(false, "enable this to limit areas where Sets drop to whitelisted landblocks")),
                ("epic_whitelist_enabled", new Property<bool>(false, "enable this to limit areas where Epic cantrips drop to whitelisted landblocks")),
                ("legendary_whitelist_enabled", new Property<bool>(false, "enable this to limit areas where Legendary cantrips drop to whitelisted landblocks")),
                ("ratings_whitelist_enabled", new Property<bool>(false, "enable this to limit areas where Ratings drop on loot gen armor to whitelisted landblocks")),
                ("loot_disable_ratings", new Property<bool>(false, "JawnTide: if TRUE, random loot (corpses, chests, monster equipment) never rolls gear ratings, at any tier")),
                ("loot_ratings_armor_only", new Property<bool>(false, "JawnTide: if TRUE, random loot only rolls gear ratings on armor (pieces with an armor level), never on clothing, cloaks or jewelry")),
                ("aetheria_whitelist_enabled", new Property<bool>(false, "enable this to limit areas where aetheria drop to whitelisted landblocks")),
                ("aetheria_highlevel_whitelist_enabled", new Property<bool>(false, "enable this to limit areas where level 4 and 5 aetheria drop to whitelisted landblocks")),
                ("block_vpn_connections", new Property<bool>(false, "enable this to block user sessions from IPs identified as VPN proxies")),
                ("enforce_account_ip_binding", new Property<bool>(false, "enable the one-account-per-IP binding system: each IP accumulates onto the account that first used it, and a new account logging in from an IP already claimed by another account is rejected (subject to ip_binding_ip_whitelist and ip_binding_ip_allowance)")),
                ("disable_arenas", new Property<bool>(false, "set to true to disable arena events")),
                ("arena_allow_same_ip_match", new Property<bool>(false, "enable this allow two characters connected from the same IP to be matched in an arena event")),
                ("arena_allow_observers", new Property<bool>(true, "enable this to allow players to watch arena matches as invisible observers")),
                ("arenas_disable_rewards", new Property<bool>(false, "JawnTide: if TRUE, arena events grant no rewards (no XP, luminance or items) to winners, losers or draws. Stats and rankings are still recorded")),
                ("target_drudge_split_sessions", new Property<bool>(true, "JawnTide: if TRUE, a Target Drudge closes and saves an attacker's damage session as soon as they hit it with a different weapon (or a different wand or spell), so every weapon gets its own session and its own damage per second. If FALSE, a session only ends 15 seconds after the last hit or with /dummy next, and everything used in between is recorded in the one session")),
                ("pk_farm_guard", new Property<bool>(true, "JawnTide: keeps farmed players out of the PK quest credit pool. A victim who has died to PK kills too often (pk_farm_deaths_limit, pk_farm_burst_limit) gives no PK quest credit, and one killer only gets so many credits from one victim (pk_farm_pair_limit). Only PK quest credit is withheld. /pkfarm lists and overrides")),
                ("tinker_lotto_enabled", new Property<bool>(false, "enables the tinkering lotto feature")),
                ("market_enabled", new Property<bool>(true, "JawnTide: if FALSE, the game server stops carrying out jawntide.com marketplace requests (they wait until it is turned back on)")),
                ("force_logout_materialization", new Property<bool>(true, "forces players to materialize on logut")),
                ("force_teleport_materialization", new Property<bool>(true, "forces players to materialize on teleport")),
                ("force_login_materialization", new Property<bool>(true, "forces players to materialize on login")),
                ("disable_pvp_cleave", new Property<bool>(false, "disables melee cleave attacks from targeting players")),
                ("disable_world_bosses", new Property<bool>(true, "disables spawning of world bosses")),
                ("disable_low_level_world_bosses", new Property<bool>(true, "JawnTide: disables spawning of the lower-level world bosses (Moloch, Khaz', Death); disable_world_bosses covers all the others")),
                ("disable_mid_level_world_bosses", new Property<bool>(true, "JawnTide: disables spawning of the mid-level world bosses tuned for level 250 (Xa'thrix, Carbonek, Gorgluuk, Hivemind)")),
                ("jump_cancels_melee", new Property<bool>(false, "cancels melee attacks when the target is jumping")),
                ("hop_guard_resync", new Property<bool>(true, "JawnTide: part of hop_guard. After a position is refused the client is sent back, and the positions it sent before that reached it are dropped (for at most 2 seconds) instead of being judged and logged again. false = judge every position as before")),
                ("cheat_flag_log", new Property<bool>(true, "JawnTide: writes a [FLAG] line to the server log when a client reports more than its character can do: a jump or a travel speed above what the server's own Run and Jump skill for it allow, a single move that is too far, or a client clock that gains on real time. Log only, for staff; nothing is refused, changed or shown to players. See Ops/CHEAT-FLAGS.md")),
                ("jump_use_client_start", new Property<bool>(false, "JawnTide: a jump starts from the spot and facing the client sends in its jump packet, instead of the server's own estimate of where the player is")),
                ("position_use_client_contact", new Property<bool>(false, "JawnTide: position updates passed on to other players carry the moving player's own on-ground flag instead of the server simulation's, so a landing is not ignored by other clients")),
                ("position_resync", new Property<bool>(false, "JawnTide: when a position from a player's client passes the normal checks but the server's own copy of the player is more than a landblock away, the server's copy is moved to the client's position. Without this every later position from that player is refused until they teleport, die or relog")),
                ("position_relay_stop", new Property<bool>(false, "JawnTide: when a position that arrived with a key press was held back by position_relay_seconds, the player's latest position is passed on once that time is up, so other players get the spot where someone stopped")),
                ("jump_sync_log", new Property<bool>(false, "JawnTide: writes one [JUMPSYNC] line to the server log per player jump (how far the server's estimate was from the client at take-off and at landing). For measuring, leave off normally")),
                ("vendor_disable_resell", new Property<bool>(false, "disables all vendor reselling of items bought from players; i.e. all items a players sells to a vendor are destroyed")),
                ("turnto_use_heading_stealth", new Property<bool>(false, "If TRUE, uses TurnToHeading (0x09) instead of TurnToObject (0x08) to prevent war detect plugins from detecting target ID (preserves visual, hides target info)")),
                ("enforce_player_movement", new Property<bool>(false, "enable this to enforce server side verification of player movement")),
                ("bounty_system_enabled", new Property<bool>(true, "enable this for the bounty hunter pvp feature")),
                ("writ_of_pursuit_enabled", new Property<bool>(true, "enable this for the writ of pursuit bounty feature")),
                ("bounty_allow_all_locations", new Property<bool>(false, "enable this to allow all locations to be valid bounty locations")),
                ("bounty_allow_logged_out", new Property<bool>(false, "enable this to allow logged out characters to be valid bounties")),
                ("bounty_pk_timer_active_enabled", new Property<bool>(true, "enable this for custom bounty pk timer active check")),
                ("bounty_expirations_enabled", new Property<bool>(true, "enable this to allow bounties to expire")),
                ("broadcast_kill_streak", new Property<bool>(true, "enable this to broadcast kill streak messages")),
                ("recent_teleport_prevention", new Property<bool>(true, "enable this to prevent players from teleporting too frequently")),
                ("town_control_ip_restricted", new Property<bool>(false, "enable this to restrict unique Ip access to Town Control Events")),
                ("local_server", new Property<bool>(false, "Do not enable on live servers! Enable this to allow for server behavior to change as necessary for testing envrionments.")),
                ("world_closed", new Property<bool>(false, "enable this to startup world as a closed to players world")),

                // Season leaderboard
                ("season_leaderboard_enabled", new Property<bool>(false, "master on/off for the season leaderboard + Season Champion weekly milestone snapshots")),

                // Open-world PK economy
                ("pk_xp_kill_reward_enabled", new Property<bool>(false, "award PvP XP (XpType.PvP) to the killer on an open-world PK kill of a different allegiance, scaled by level gap and subject to same-target diminishing returns")),
                ("pk_xp_zerg_penalty_enabled", new Property<bool>(false, "reduce all XpType.PvP XP by the earner's allegiance online headcount (<=10 online = 100%, scaling down to 10% at 17+)")),

                // Season rolling XP cap
                ("rolling_level_cap_enabled", new Property<bool>(false, "master on/off for the server-wide rolling season XP cap")),
                ("rolling_xp_modifier_enabled", new Property<bool>(false, "when true, RollingLevelCapManager drives the xp_modifier config along a season curve (0.25x at start up to rolling_xp_modifier_max)")),
                ("catchup_xp_enabled", new Property<bool>(false, "when true, characters whose total XP is below catchup_xp_threshold of the season cap earn boosted XP"))
                );

        public static readonly ReadOnlyDictionary<string, Property<long>> DefaultLongProperties =
            DictOf(
                ("transfer_audit_large_pyreals", new Property<long>(10000000, "JawnTide bank audit: a transfer worth at least this many pyreals (bank pyreals, or the items' value) is flagged large; 0 = off")),
                ("transfer_audit_large_trophies", new Property<long>(500, "JawnTide bank audit: a transfer of at least this many PK Trophies is flagged large; 0 = off")),
                ("transfer_audit_large_keys", new Property<long>(25, "JawnTide bank audit: a transfer of at least this many Darkbeat, Hera or Shimmering Skeleton keys is flagged large; 0 = off")),
                ("transfer_audit_large_luminance", new Property<long>(50000000, "JawnTide bank audit: a bank send of at least this much luminance is flagged large; 0 = off")),
                ("transfer_audit_repeat_count", new Property<long>(10, "JawnTide bank audit: the same two accounts moving value this many times within transfer_audit_window_minutes is flagged repeat; 0 = off")),
                ("transfer_audit_funnel_count", new Property<long>(5, "JawnTide bank audit: this many different accounts sending to one account within transfer_audit_window_minutes is flagged funnel; 0 = off")),
                ("transfer_audit_window_minutes", new Property<long>(60, "JawnTide bank audit: the time window for the repeat and funnel flags")),
                ("world_boss_tokens_per_ip", new Property<long>(2, "JawnTide: world boss tokens (Claw, Blood, Cloak, Fang, Knucklebone, Shroud) one IP address can pick up from the ground per world boss kill; 0 = no limit. Admins are exempt")),
                ("town_control_governor_vitals_percent", new Property<long>(100, "JawnTide: the Town Control governors' health, stamina and mana as a percent of normal (100 = unchanged, 1 to 1000). Applies when a governor spawns")),
                ("mule_window_max_items", new Property<long>(1500, "JawnTide My Mule: the most items one mule window lists at a time (a page; /mule page N shows the rest). A very long list can crash the game client. 100 to 10000")),
                ("mule_purge_hold_days", new Property<long>(7, "JawnTide /mule purge: days purged mule items are held (/mule purge undo brings them back) before they are deleted for good (0 to 365)")),
                ("town_control_crystal_magic_defense_percent", new Property<long>(100, "JawnTide: the Town Control crystals' magic defense (how often they resist spells) as a percent of normal (100 = unchanged, 0 to 1000). Applies when a crystal spawns")),
                ("town_control_governor_defense_percent", new Property<long>(100, "JawnTide: the Town Control governors' melee, missile and magic defense as a percent of normal (100 = unchanged, 0 to 1000). Applies when a governor spawns")),
                ("town_control_reentries", new Property<long>(3, "JawnTide: how many times a character may re-enter a town control area after its first entry, per town control event (0 = one entry only). Re-entries do not count again toward town_control_allegiance_player_limit or the IP restriction")),
                ("char_delete_time", new Property<long>(3600, "the amount of time in seconds a deleted character can be restored")),
                ("event_boss_look_setup", new Property<long>(0x02000001, "JawnTide live events: model (Setup) the event boss character is given by @eventboss on/make (default: human body, as the Sinister Shadow uses)")),
                ("event_boss_look_clothing_base", new Property<long>(0x100000B0, "JawnTide live events: body skin (ClothingBase) for the event boss (default 0x100000B0: the Shadow look); 0 = keep the character's own look")),
                ("event_boss_look_palette_base", new Property<long>(0x0400007E, "JawnTide live events: palette base for the event boss look")),
                ("event_boss_look_palette_template", new Property<long>(39, "JawnTide live events: palette template (color scheme) for the event boss look; 39 = Black")),
                ("event_boss_level", new Property<long>(100, "JawnTide live events: the level the event boss shows (set by @eventboss on; does not change its strength)")),
                ("event_boss_skill_ranks", new Property<long>(100, "JawnTide live events: ranks the event boss gets in every (specialized) skill; 226 = maxed. Lower it so lower-level players can hit it (apply with @eventboss on)")),
                ("event_boss_attribute_ranks", new Property<long>(100, "JawnTide live events: ranks the event boss gets in every attribute, on top of 100 innate; 190 = maxed (apply with @eventboss on)")),
                ("event_boss_health", new Property<long>(20000, "JawnTide live events: the event boss's maximum health (set by @eventboss on)")),
                ("event_boss_mana", new Property<long>(10000, "JawnTide live events: the event boss's maximum stamina and mana (set by @eventboss on)")),
                ("event_boss_participation_trophies", new Property<long>(5, "JawnTide live events: PK Trophies for every player in the landblock when the event boss dies (0 = none)")),
                ("event_boss_loot_chest_wcid", new Property<long>(480607, "JawnTide live events: when the event boss dies, one pull of this chest's loot (480607 = Darkbeat's Storage Locker) drops on the ground around it. The boss leaves no corpse")),
                ("event_boss_loot_minutes", new Property<long>(30, "JawnTide live events: minutes the event boss's loot stays on the ground before it rots")),
                ("event_boss_reward_boxes", new Property<long>(9, "JawnTide live events: reward boxes dropped around the event boss when it dies")),
                ("event_boss_reward_box_radius", new Property<long>(8, "JawnTide live events: reward boxes scatter at random 2 to this many meters around the event boss's body")),
                ("event_boss_reward_box_wcid", new Property<long>(520102, "JawnTide live events: weenie of the reward box (Shadow Spoils Box)")),
                ("event_boss_minion_wcid", new Property<long>(520101, "JawnTide live events: creature summoned by the event boss's /minions (Shadow Minion)")),
                ("event_boss_minion_count", new Property<long>(9, "JawnTide live events: minions per /minions")),
                ("event_boss_minion_lifespan_seconds", new Property<long>(300, "JawnTide live events: seconds before summoned minions vanish (they also vanish when the event ends)")),
                ("event_boss_summon_cooldown_seconds", new Property<long>(120, "JawnTide live events: seconds between uses of /minions")),
                ("fi_cooldown_seconds", new Property<long>(60, "JawnTide: seconds a player must wait between uses of /fi, which resends nearby monsters and NPCs (no delete) to fix invisible creatures")),
                ("quest_xp_award_max_levels", new Property<long>(5, "JawnTide: a single quest XP reward (AwardXP / AwardNoShareXP emotes: NPC turn-ins, used items) can raise a character at most this many levels; the rest is not awarded. Stops high-level quest items from power-leveling alts. 0 = no limit")),
                ("house_account_age_days", new Property<long>(3, "JawnTide: how many days old an account must be before its characters can buy a cottage, villa or mansion (apartments have no wait). Only applies while house_15day_account is true. Retail was 15")),
                ("skeletal_rynshay_loot_min_tier", new Property<long>(1, "JawnTide: the lowest loot tier in which Skeletal Rynshay pieces can drop (see skeletal_rynshay_loot_chance)")),
                ("death_knight_loot_min_tier", new Property<long>(1, "JawnTide: the lowest loot tier in which Death Knight armor pieces can drop (see death_knight_loot_chance)")),
                ("login_gift_start", new Property<long>(1798174800, "JawnTide gift: when the window opens, in unix seconds (UTC). 1798174800 is midnight Eastern at the start of December 25 2026. 0 = no start limit")),
                ("login_gift_end", new Property<long>(1798261200, "JawnTide gift: when the window closes, in unix seconds (UTC). 1798261200 is midnight Eastern at the end of December 25 2026. 0 = no end limit")),
                ("login_gift_wcid", new Property<long>(491225, "JawnTide gift: the item given to everyone in the game during the window, once per account and once per internet address (491225 = Christmas Gift Box, 500 PK Trophies). 0 = off")),
                ("login_gift_min_level", new Property<long>(200, "JawnTide gift: only a character of at least this level can collect the gift. 0 = any level")),
                ("loot_max_tier", new Property<long>(0, "JawnTide: highest loot tier random loot (corpses, chests, monster equipment) can roll. Higher tiers roll as this tier. 0 = no cap")),
                ("move_log", new Property<long>(1, "JawnTide: the movement record, a text file a day in the server's Logs folder (Movement_DATE.txt) for looking things up later. 0 = only characters being watched with /watchmove. 1 = every jump of every player. 2 = also a line for every 5 seconds each player spends moving (large: hundreds of MB a day on a busy server)")),
                ("move_log_days", new Property<long>(14, "JawnTide: movement record files older than this many days are removed. 0 = keep them all")),
                ("hop_guard_walls", new Property<long>(1, "JawnTide: part of hop_guard. When a client reports a move faster than its character can run, the server traces the straight line to the reported spot through its own copy of the world (walls, floors, doors; other creatures are not counted). 0 = off. 1 = only write a [FLAG] HOP kind=wall line when something solid is in the way. 2 = also refuse the move and send the client back. Ordinary movement is never traced. Indoors it also covers a move of any length that ends in a wall or outside every room (kind=inside)")),
                ("hop_guard", new Property<long>(1, "JawnTide: refuses a position from a client that its character could not have reached by moving (a teleport or 'hop' tool). 0 = off. 1 = only write a [FLAG] HOP line to the server log. 2 = also refuse a move made from a standstill (the client had no movement command in and jumps to another spot) and send the client back. 3 = also refuse a move that is further than its fastest run allows. Teleports, portals, recalls and staff characters are left out")),
                ("target_drudge_underclothes_armor", new Property<long>(0, "JawnTide: armor level of the underclothes a Target Drudge wears under its body armor when no character is copied. It always wears them, at 0 by default: they take Impenetrability and banes as their own layer, like a player's shirt and pants. Save the Target Drudge setup again after changing it.")),
                ("loot_bonus_stat_rolls", new Property<long>(2, "JawnTide: random loot from the chests in loot_bonus_profiles (Hera's Vault) rolls weapon stats and armor level this many times and keeps the best. 1 = no bonus, max 10. A weapon uses the higher of this and loot_weapon_stat_rolls")),
                ("loot_weapon_stat_rolls", new Property<long>(1, "JawnTide: weapon stat rolls (damage, variance, attack/defense mods, elemental bonuses) roll this many times and keep the best. 1 = stock, 2 = best of two (pushes weapons toward the top of their tier), max 10. Weapons only")),
                ("loot_ratings_min_tier", new Property<long>(8, "JawnTide: lowest loot tier whose random loot can roll gear ratings (retail is 8). 7 lets Tier 7 loot roll ratings; rated Tier 7 pieces need level 150 to wield")),
                ("chat_requires_account_time_seconds", new Property<long>(0, "the amount of time in seconds an account is required to have existed for for global chat privileges")),
                ("chat_requires_player_age", new Property<long>(0, "the amount of time in seconds a player is required to have played for global chat privileges")),
                ("chat_requires_player_level", new Property<long>(0, "the level a player is required to have for global chat privileges")),
                ("arena_instances_per_map", new Property<long>(3, "JawnTide instancing: how many arena matches can run on the same arena map at once (each match gets its own private copy). Read at server start.")),
                ("corpse_spam_limit", new Property<long>(15, "the number of corpses a player is allowed to leave on a landblock at one time")),
                ("default_subscription_level", new Property<long>(1, "retail defaults to 1, 1 = standard subscription (same as 2 and 3), 4 grants ToD pre-order bonus item Asheron's Benediction")),
                ("fellowship_even_share_level", new Property<long>(50, "level when fellowship XP sharing is no longer restricted")),
                ("ignore_burden_below_character_level", new Property<long>(10, "The minimum character level at which burden will start to apply. Retail defaults to 0.")),
                ("mansion_min_rank", new Property<long>(6, "overrides the default allegiance rank required to own a mansion")),
                ("allegiance_free_swears", new Property<long>(3, "number of times a character may swear allegiance for free before PK-trophy costs apply")),
                ("allegiance_swear_base_cost", new Property<long>(100, "PK-trophy cost of the first paid allegiance swear (the one after allegiance_free_swears)")),
                ("allegiance_swear_max_cost", new Property<long>(10000, "maximum PK-trophy cost of an allegiance swear; the cost ramps from the base to this cap over 12 paid swears (with 3 free, the cap is reached at the 15th swear)")),
                ("max_chars_per_account", new Property<long>(11, "retail defaults to 11, client supports up to 20")),
                ("pk_logout_delay", new Property<long>(20, "JawnTide: seconds a PK who was in a PK fight in the last 2 minutes stays frozen in the world after clicking logout (separate from pk_timer)")),
                ("pk_timer", new Property<long>(20, "the number of seconds where a player cannot perform certain actions (ie. teleporting) after becoming involved in a PK battle")),
                ("player_save_interval", new Property<long>(300, "the number of seconds between automatic player saves")),
                ("rares_max_days_between", new Property<long>(45, "for rares_real_time_v2: the maximum number of days a player can go before a rare is generated on rare eligible creature kills")),
                ("rares_max_seconds_between", new Property<long>(5256000, "for rares_real_time: the maximum number of seconds a player can go before a second chance at a rare is allowed on rare eligible creature kills that did not generate a rare")),
                ("summoning_killtask_multicredit_cap", new Property<long>(2, "if allow_summoning_killtask_multicredit is enabled, the maximum # of killtask credits a player can receive from 1 kill")),
                ("teleport_visibility_fix", new Property<long>(0, "Fixes some possible issues with invisible players and mobs. 0 = default / disabled, 1 = players only, 2 = creatures, 3 = all world objects")),
                ("pvp_damage_cap", new Property<long>(450, "The cap for PvP damage per strike")),
                ("arena_pvp_damage_cap", new Property<long>(-1, "JawnTide arenas: the cap for PvP damage per strike inside an arena (every arena match). -1 = same as outside (pvp_damage_cap).")),
                ("pvp_dispel_vuln_timer", new Property<long>(300, "the number of seconds where a player's dispel actions will not remove vulns after becoming involved in a PK battle")),
                ("jump_limit", new Property<long>(7, "the number of jumps you can do before being penalized")),
                ("jump_second_timer", new Property<long>(10, "the number of seconds cutoff for jumping")),
                ("jump_penalty_length", new Property<long>(5, "the number of seconds you're penalized after hitting the jump limits")),
                ("town_control_reward_level_minimum", new Property<long>(100, "the minimum level a player has to be to receive town control rewards")),
                ("town_control_reward_zerg_limit", new Property<long>(9, "the maximum numbers of players from the same clan allowed in the town control conflict landblock")), 
                ("town_control_periodic_reward_seconds", new Property<long>(50, "the number seconds between periodic trophy awards during an active town control event")),
                ("town_control_periodic_reward_defender_seconds", new Property<long>(25, "the number seconds between periodic trophy awards during an active town control event for the defending clan")),
                ("town_control_reward_defender_lum_amount", new Property<long>(500, "the amount of lum each defender gets every {town_control_periodic_reward_seconds} during an active town control event")),
                ("arenas_min_level", new Property<long>(25, "the minimum level required to join an arena queue")),
                ("arenas_reward_min_level", new Property<long>(25, "the minimum level required to get arena rewards")),
                ("arenas_reward_min_age", new Property<long>(864000, "the minimum in-game age in seconds required to get arena rewards")),
                ("arena_1v1_min_damage", new Property<long>(100, "JawnTide arenas: in a 1v1, a player who did not win and dealt less damage than this gets no rewards and no PK quest progress for the match. 0 = off")),
                ("arena_1v1_pair_limit", new Property<long>(5, "JawnTide arenas: the same two players (accounts or addresses) are rewarded, and get PK quest progress, for at most this many 1v1 matches against each other in arena_1v1_pair_hours. 0 = no limit")),
                ("pk_farm_deaths_limit", new Property<long>(6, "JawnTide PK farm guard: a victim (character, account or address) who has died to quest-eligible PK kills this many times in pk_farm_deaths_hours gives no PK quest credit until old deaths leave the window. 0 = off")),
                ("pk_farm_burst_limit", new Property<long>(3, "JawnTide PK farm guard: the same, for deaths in the last pk_farm_burst_minutes. 0 = off")),
                ("pk_farm_pair_limit", new Property<long>(3, "JawnTide PK farm guard: the same killer (account or address) gets PK quest credit from the same victim (account or address) at most this many times in pk_farm_pair_hours. 0 = no limit")),
                ("pvp_chug_timer", new Property<long>(0, "the minimum time in milliseconds between chugs. if a chug is used within X milliseconds of a previous one, it will heal for 0. if value is set to 0 the feature is disabled.")),
                ("minimum_portalspace_seconds", new Property<long>(3, "the minimum number of seconds a player must be in portal space before exiting")),
                ("vendor_max_items_per_sale", new Property<long>(24, "the maximum number of items a player can sell to a vendor in a single transaction")),
                ("vendor_sale_rate_limit_seconds", new Property<long>(60, "the minimum number of seconds that must pass after a player sells to a vendor before a player can sell to a vendor again")),
                ("bounty_expiration_time", new Property<long>(60, "the amount of time in minutes a bounty expires")),
                ("bounty_cooldown_expiration_time", new Property<long>(0, "the amount of time in minutes for a bounty hunter's cooldown penalty")),
                ("bounty_cooldown_target_expiration_time", new Property<long>(30, "the amount of time in minutes for a bounty target's cooldown penalty")),
                ("bounty_minimum_player_level", new Property<long>(150, "the minimum player level that a bounty can be assigned to")),
                ("bounty_kill_streak_minimum", new Property<long>(4, "the minimum killstreak count a player must have before being added to high priority bounties")),
                ("pk_bounty_timer", new Property<long>(120, "the number of seconds where a player cannot perform certain actions (ie. teleporting) after encountering a bounty hunter")),
                ("bounty_currency_wcid", new Property<long>(1000003, "the WCID for the type of item used for the bounty currency (DEFAULT: is Phial Of Tears)")),
                ("bounty_currency_return_amount", new Property<long>(1, "the amount of bounty currency to return for expired turn-ins)")),
                ("bounty_wop_currency_wcid", new Property<long>(1000003, "the WCID for the type of item used for the bounty Writ of Pursuit currency (DEFAULT: is Phial Of Tears)")),
                ("bounty_location_currency_wcid", new Property<long>(1000002, "the WCID for the type of item used for the bounty contract location finder (DEFAULT: is PK Trophy)")),
                ("bounty_location_price_amount", new Property<long>(25, "the amount of bounty contract location finder currency it costs to use the location finder")),
                ("town_control_allegiance_player_limit", new Property<long>(13, "the maximum total entries of players per allegiance")),
                ("bounty_max_contracts", new Property<long>(3, "the maximum amount of contracts a player can have")),

                // Season leaderboard
                ("season_kd_min_kills", new Property<long>(10, "minimum kills (in the ranking window) required to appear on the K/D Ratio leaderboard")),

                // Season rolling XP cap
                ("rolling_level_cap_start_timestamp", new Property<long>(0, "Unix timestamp of season day 0 for the rolling XP cap. 0 = season not started.")),
                ("rolling_level_cap_season_days", new Property<long>(90, "number of days over which the rolling XP cap rises linearly from rolling_level_cap_start_xp to the level-275 XP requirement, after which it freezes")),
                ("rolling_level_cap_start_xp", new Property<long>(0, "total-XP value of the rolling cap on season day 0")),
                ("rolling_xp_cap", new Property<long>(0, "current computed rolling XP cap (managed automatically by RollingLevelCapManager)")),
                ("rolling_xp_cap_timestamp", new Property<long>(0, "last time rolling_xp_cap was recomputed (managed automatically)"))

                );

        public static readonly ReadOnlyDictionary<string, Property<double>> DefaultDoubleProperties =
            DictOf(

                ("event_boss_look_shade", new Property<double>(0.5, "JawnTide live events: shade for the event boss look")),
                ("event_boss_scale", new Property<double>(2.0, "JawnTide live events: size of the event boss while the event runs (1 = normal)")),
                ("cantrip_drop_rate", new Property<double>(1.0, "Scales the chance for cantrips to drop in each tier. Defaults to 1.0, as per end of retail")),
                ("cloak_damage_reduction_max_proc", new Property<double>(1.0, "JawnTide: the highest proc chance of a damage reduction (-200) cloak, 0 to 1 (0.10 = 10%). 1.0 = no extra cap: by default these cloaks reach 15% plus 1.25% per cloak level (20% at level 5) on hits of 30%+ of max health; smaller hits proc less (2/3 of the hit's share of max health)")),
                ("cloak_cooldown_seconds", new Property<double>(5.0, "The number of seconds between possible cloak procs.")),
                ("cloak_max_proc_base", new Property<double>(0.25, "The max proc chance of a cloak.")),
                ("cloak_max_proc_damage_percentage", new Property<double>(0.30, "The damage percentage at which cloak proc chance plateaus.")),
                ("cloak_min_proc", new Property<double>(0, "The minimum proc chance of a cloak.")),
                ("pvp_cloak_max_dmg_mitigation", new Property<double>(100, "The maximum amount of damage a cloak proc can mitigate")),
                ("minor_cantrip_drop_rate", new Property<double>(1.0, "Scales the chance for minor cantrips to drop, relative to other cantrip levels in the tier. Defaults to 1.0, as per end of retail")),
                ("major_cantrip_drop_rate", new Property<double>(1.0, "Scales the chance for major cantrips to drop, relative to other cantrip levels in the tier. Defaults to 1.0, as per end of retail")),
                ("epic_cantrip_drop_rate", new Property<double>(1.0, "Scales the chance for epic cantrips to drop, relative to other cantrip levels in the tier. Defaults to 1.0, as per end of retail")),
                ("legendary_cantrip_drop_rate", new Property<double>(1.0, "Scales the chance for legendary cantrips to drop, relative to other cantrip levels in the tier. Defaults to 1.0, as per end of retail")),
                ("loot_quality_edge", new Property<double>(-1.0, "JawnTide: below 0 (default) loot quality works as stock: a high quality profile (top chests, bosses) always rolls Epics, sets and ratings. At 0 or more that is switched off, so every profile rolls them at the same table chance, and the share kept by loot_epic_rate, loot_set_rate and loot_rating_rate is multiplied by (1 + this x the profile quality). 0.5 makes the best chests about 1.5 times as good as a quality 0 monster, and a little better than the best monsters")),
                ("loot_bonus_rate_mult", new Property<double>(2.0, "JawnTide: random loot from the chests in loot_bonus_profiles (Hera's Vault) keeps this many times more of its Epic and Legendary cantrips, equipment sets and gear ratings than loot_epic_rate, loot_legendary_rate, loot_set_rate and loot_rating_rate allow. 1 = no bonus")),
                ("tinker_lotto_armor_slayer_chance", new Property<double>(0.025, "JawnTide: chance per successful Steel tinker that an armor piece with no creature Slayer rating gains one (rating 1 to 3, random creature type). Rolled on its own, apart from the Armor Level lottery and its cap. Needs tinker_lotto_enabled. 0 = off")),
                ("tinker_lotto_armor_resist_chance", new Property<double>(0.025, "JawnTide: chance per successful Steel tinker that an armor piece with no creature Resist rating gains one (rating 1 to 3, random creature type). Rolled on its own, apart from the Armor Level lottery and its cap. Needs tinker_lotto_enabled. 0 = off")),
                ("loot_island_dungeon_rate_mult", new Property<double>(1.0, "JawnTide: monster corpse loot in the Peddler's Outpost dungeons has this many times its top results: Epic and Legendary cantrips, equipment sets, gear ratings, jackpot armor and Epic Blood Thirst on weapons. 1 = no change, 2 = twice as many, 0.5 = half. A result that already always passes can't go higher. The island's surface, chests, vendors and quest rewards are not affected")),
                ("loot_mob_rate_mult", new Property<double>(1.0, "JawnTide: monster corpse loot everywhere except the Peddler's Outpost island and its dungeons keeps this share of its top results: Epic and Legendary cantrips, equipment sets, gear ratings, jackpot armor and Epic Blood Thirst on weapons. 1 = no change, 0.1 = one tenth as many, 0 = none. Chests, vendors and quest rewards are not affected")),
                ("loot_weapon_epic_bloodthirst_chance", new Property<double>(0.0, "JawnTide: chance a melee or missile weapon that rolled cantrips gets Epic Blood Thirst (its Blood Thirst raised to Epic, or one cantrip replaced). 0 = off, 0.1 = one in ten. Not reduced by loot_epic_rate")),
                ("loot_caster_epic_spiritthirst_chance", new Property<double>(-1.0, "JawnTide: chance a war or void wand (one with an element) that rolled cantrips gets Epic Spirit Thirst (its Spirit Thirst raised to Epic, or one cantrip replaced), as loot_weapon_epic_bloodthirst_chance does for melee and missile weapons. Below 0 (default) = the same chance as loot_weapon_epic_bloodthirst_chance. 0 = off, 0.1 = one in ten. Not reduced by loot_epic_rate")),
                ("loot_caster_epic_defender_chance", new Property<double>(-1.0, "JawnTide: chance a plain wand (no element, a level requirement and no magic skill needed, so a melee character can wield it) that rolled cantrips gets Epic Defender (its Defender raised to Epic, or one cantrip replaced). Below 0 (default) = the same chance as loot_weapon_epic_bloodthirst_chance. 0 = off, 0.1 = one in ten. Not reduced by loot_epic_rate")),
                ("loot_epic_rate", new Property<double>(1.0, "JawnTide: share of rolled Epic cantrips that is kept; the rest become Majors. 1 = all, 0.2 = one in five, 0 = none. Applies to every loot profile, including high quality chests")),
                ("loot_legendary_rate", new Property<double>(1.0, "JawnTide: share of rolled Legendary cantrips that is kept; the rest become Epics (and then face loot_epic_rate). 1 = all, 0 = none. Applies to every loot profile")),
                ("loot_set_rate", new Property<double>(1.0, "JawnTide: share of rolled equipment sets that is kept; the rest drop without a set. 1 = all, 0.2 = one in five, 0 = none. Applies to every loot profile, including high quality chests")),
                ("loot_rating_rate", new Property<double>(1.0, "JawnTide: share of rolled gear ratings that is kept; the rest drop without a rating. 1 = all, 0.2 = one in five, 0 = none. Applies on top of rating_drop_rate, to every loot profile")),
                ("rating_drop_rate", new Property<double>(0.25, "Sets the chance for ratings to drop.  Default is 0.25, or 25%.  Keep in mind that ratings only drop on Tier 8, and then there's separate rolls to determine what level of rating you get.  This setting only affects the base drop rate.")),
                ("advocate_fane_auto_bestow_level", new Property<double>(1, "the level that advocates are automatically bestowed by Advocate Fane if advocate_fane_auto_bestow is true")),
                ("aetheria_drop_rate", new Property<double>(1.0, "Modifier for Aetheria drop rate, 1 being normal")),
                ("chess_ai_start_time", new Property<double>(-1.0, "the number of seconds for the chess ai to start. defaults to -1 (disabled)")),
                ("encounter_delay", new Property<double>(1800, "the number of seconds a generator profile for regions is delayed from returning to free slots")),
                ("encounter_regen_interval", new Property<double>(600, "the number of seconds a generator for regions at which spawns its next set of objects")),
                ("equipmentsetid_drop_rate", new Property<double>(1.0, "Modifier for EquipmentSetID drop rate, 1 being normal")),
                ("fast_missile_modifier", new Property<double>(1.2, "The speed multiplier applied to fast missiles. Defaults to retail value of 1.2")),
                ("ignore_magic_armor_pvp_scalar", new Property<double>(1.0, "Scales the effectiveness of IgnoreMagicArmor (ie. hollow weapons) in pvp battles. 1.0 = full effectiveness / ignore all enchantments on armor (default), 0.5 = half effectiveness / use half enchantments from armor, 0.0 = no effectiveness / use full enchantments from armor")),
                ("ignore_magic_resist_pvp_scalar", new Property<double>(1.0, "Scales the effectiveness of IgnoreMagicResist (ie. hollow weapons) in pvp battles. 1.0 = full effectiveness / ignore all resistances from life enchantments (default), 0.5 = half effectiveness / use half resistances from life enchantments, 0.0 = no effectiveness / use full resistances from life enchantments")),
                ("luminance_modifier", new Property<double>(1.0, "Scales the amount of luminance received by players")),
                ("melee_max_angle", new Property<double>(0.0, "for melee players, the maximum angle before a TurnTo is required. retail appeared to have required a TurnTo even for the smallest of angle offsets.")),
                ("mob_awareness_range", new Property<double>(1.0, "Scales the distance the monsters become alerted and aggro the players")),
                ("pk_new_character_grace_period", new Property<double>(300, "the number of seconds, in addition to pk_respite_timer, that a player killer is set to non-player killer status after first exiting training academy")),
                ("pk_respite_timer", new Property<double>(300, "the number of seconds that a player killer is set to non-player killer status after dying to another player killer")),
                ("allegiance_swear_cooldown_days", new Property<double>(7.0, "days a character must wait between allegiance swears once trophy costs apply (i.e. past allegiance_free_swears). The free swears are exempt. Set to 0 to disable the cooldown.")),
                ("quest_lum_modifier", new Property<double>(1.0, "Scale multiplier for amount of quest luminance received by players.  Quest lum is also modified by 'luminance_modifier'.")),
                ("quest_mindelta_rate", new Property<double>(1.0, "scales all quest min delta time between solves, 1 being normal")),
                ("quest_xp_modifier", new Property<double>(1.0, "Scale multiplier for amount of quest XP received by players.  Quest XP is also modified by 'xp_modifier'.")),
                ("rare_drop_rate_percent", new Property<double>(0.04, "Adjust the chance of a rare to spawn as a percentage. Default is 0.04, or 1 in 2,500. Max is 100, or every eligible drop.")),
                ("spellcast_max_angle", new Property<double>(20.0, "for advanced player spell casting, the maximum angle to target release a spell projectile. retail seemed to default to value of around 20, although some players seem to prefer a higher 45 degree angle")),
                ("spellcast_start_max_angle", new Property<double>(-1.0, "JawnTide: the maximum angle to target for starting a cast (windup, and skipping the server's first turn when above 5); spellcast_max_angle still controls release. Below 0 = use spellcast_max_angle")),
                ("trophy_drop_rate", new Property<double>(1.0, "Modifier for trophies dropped on creature death")),
                ("unlocker_window", new Property<double>(10.0, "The number of seconds a player unlocking a chest has exclusive access to first opening the chest.")),
                ("vendor_unique_rot_time", new Property<double>(300, "the number of seconds before unique items sold to vendors disappear")),
                ("vitae_penalty", new Property<double>(0.05, "the amount of vitae penalty a player gets per death")),
                ("vitae_penalty_max", new Property<double>(0.40, "the maximum vitae penalty a player can have")),                
                ("xp_modifier", new Property<double>(1.0, "scales the amount of xp received by players")),                
                ("pvp_dmg_mod_war", new Property<double>(1.0, "Scales the amount of damage for war magic")),
                ("pvp_dmg_mod_war_variance", new Property<double>(1.0, "Scales the low end for war magic bolts and arcs without effecting top end.  Values under 1 will reduce the variance and increase min dmg by the amount the variance was reduced.  Values over 1 will increase variance and reduce min dmg to match.")),
                ("pvp_dmg_mod_war_streak", new Property<double>(1.0, "Scales the amount of damage for war streaks")),
                ("pvp_dmg_mod_war_blast", new Property<double>(1.0, "Scales the amount of damage for war blasts")),                
                ("pvp_dmg_mod_war_cb_crit", new Property<double>(1.0, "Scales the amount of CB crit damage for war magic.")),
                ("pvp_dmg_mod_war_cs_crit", new Property<double>(1.0, "Scales the amount of CS crit damage for war magic.")),
                ("pvp_dmg_mod_war_cs_dmg", new Property<double>(1.0, "Scales the amount of CS damage for war magic for all hits (both crits and non-crits).")),
                ("pvp_dmg_mod_void", new Property<double>(1.0, "Scales the amount of damage players take from Void Magic (not including streaks and DOTs which have their own mods)")),
                ("pvp_dmg_mod_void_streak", new Property<double>(1.0, "Scales the amount of damage for void streaks.")),
                ("pvp_dmg_mod_void_dot", new Property<double>(1.0, "Scales the amount of damage for void DOTs.")),
                ("pvp_dmg_mod_void_crit", new Property<double>(1.0, "Scales the amount of crit damage for void magic.")),
                ("pvp_dmg_mod_void_cb_crit", new Property<double>(1.0, "Scales the amount of CB crit damage for void magic.")),
                ("pvp_dmg_mod_void_variance", new Property<double>(1.0, "Scales the low end for void magic bolts and arcs without effecting top end.  Values under 1 will reduce the variance and increase min dmg by the amount the variance was reduced.  Values over 1 will increase variance and reduce min dmg to match.")),
                ("pvp_dmg_mod_phantom", new Property<double>(1.0, "Scales the amount of damage for phantom")),
                ("pvp_dmg_mod_hollow", new Property<double>(1.0, "Scales the amount of damage for hollow")),                
                ("pvp_dmg_mod_cb", new Property<double>(1.0, "Scales the amount of damage for crippling blow")),
                ("pvp_dmg_mod_ar", new Property<double>(1.0, "Scales the amount of damage for armor rending")),
                ("pvp_dmg_mod_cs", new Property<double>(1.0, "Scales the amount of damage for critical strike")),
                ("pvp_dmg_mod_fw", new Property<double>(1.0, "Scales the amount of damage for Finesse Weapons")),
                ("pvp_dmg_mod_fw_cb", new Property<double>(1.0, "Scales the amount of damage for FW CB.")),
                ("pvp_dmg_mod_fw_cb_crit", new Property<double>(1.0, "Scales the amount of damage for FW CB Crit.")),
                ("pvp_dmg_mod_fw_cs", new Property<double>(1.0, "Scales the amount of damage for FW CS.")),
                ("pvp_dmg_mod_fw_ar", new Property<double>(1.0, "Scales the amount of damage for FW AR.")),
                ("pvp_dmg_mod_fw_hollow", new Property<double>(1.0, "Scales the amount of damage for FW Hollow.")),
                ("pvp_dmg_mod_fw_phantom", new Property<double>(1.0, "Scales the amount of damage for war FW Phantom.")),
                ("pvp_dmg_mod_fw_triplestrike", new Property<double>(1.0, "JawnTide: scales PvP damage of every Triple-Strike (Bandit Hilt) Finesse dagger, imbued or not. The per-imbue settings below apply on top.")),
                ("pvp_dmg_mod_fw_triplestrike_rend", new Property<double>(1.0, "JawnTide: scales PvP damage of Triple-Strike (Bandit Hilt) Finesse daggers with any rend (acid, bludgeon, cold, lightning, fire, pierce or slash rending).")),
                ("pvp_dmg_mod_fw_triplestrike_cs", new Property<double>(1.0, "JawnTide: scales PvP damage of Triple-Strike (Bandit Hilt) Finesse daggers with Critical Strike. Applies on top of pvp_dmg_mod_fw and pvp_dmg_mod_fw_cs.")),
                ("pvp_dmg_mod_fw_triplestrike_ar", new Property<double>(1.0, "JawnTide: scales PvP damage of Triple-Strike (Bandit Hilt) Finesse daggers with Armor Rending. Applies on top of pvp_dmg_mod_fw and pvp_dmg_mod_fw_ar.")),
                ("pvp_dmg_mod_fw_triplestrike_cb", new Property<double>(1.0, "JawnTide: scales PvP damage of Triple-Strike (Bandit Hilt) Finesse daggers with Crippling Blow. Applies on top of pvp_dmg_mod_fw and pvp_dmg_mod_fw_cb.")),
                ("pvp_dmg_mod_lw", new Property<double>(1.0, "Scales the amount of damage for Light Weapons")),
                ("pvp_dmg_mod_lw_cb", new Property<double>(1.0, "Scales the amount of damage for LW CB.")),
                ("pvp_dmg_mod_lw_cb_crit", new Property<double>(1.0, "Scales the amount of damage for LW CB Crit.")),
                ("pvp_dmg_mod_lw_cs", new Property<double>(1.0, "Scales the amount of damage for LW CS.")),
                ("pvp_dmg_mod_lw_ar", new Property<double>(1.0, "Scales the amount of damage for LW AR.")),
                ("pvp_dmg_mod_lw_hollow", new Property<double>(1.0, "Scales the amount of damage for LW Hollow.")),
                ("pvp_dmg_mod_lw_phantom", new Property<double>(1.0, "Scales the amount of damage for LW Phantom.")),
                ("pvp_dmg_mod_lw_triplestrike", new Property<double>(1.0, "Scales the amount of damage for LW Triple Strike weapons.")),
                ("pvp_dmg_mod_lw_cb_crit_triplestrike", new Property<double>(1.0, "Scales the amount of Crit damage for LW Triple Strike weapons.")),
                ("pvp_dmg_mod_hw", new Property<double>(1.0, "Scales the amount of damage for Heavy Weapons")),                
                ("pvp_dmg_mod_hw_cb", new Property<double>(1.0, "Scales the amount of damage for HW CB.")),
                ("pvp_dmg_mod_hw_cb_crit", new Property<double>(1.0, "Scales the amount of damage for HW CB Crit.")),
                ("pvp_dmg_mod_hw_cs", new Property<double>(1.0, "Scales the amount of damage for HW CS.")),
                ("pvp_dmg_mod_hw_ar", new Property<double>(1.0, "Scales the amount of damage for HW AR.")),
                ("pvp_dmg_mod_hw_hollow", new Property<double>(1.0, "Scales the amount of damage for HW Hollow.")),
                ("pvp_dmg_mod_hw_phantom", new Property<double>(1.0, "Scales the amount of damage for HW Phantom.")),
                ("pvp_dmg_mod_hw_multistrike", new Property<double>(1.0, "Scales the amount of damage for HW Multi Strike weapons.")),
                ("pvp_dmg_mod_hw_cb_crit_multistrike", new Property<double>(1.0, "Scales the amount of Crit damage for HW Multi Strike weapons.")),
                ("pvp_dmg_mod_fw_ua", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Finesse Weapons, all their damage: used for them in place of pvp_dmg_mod_fw. -1 = same as pvp_dmg_mod_fw.")),
                ("pvp_dmg_mod_fw_ua_ar", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Finesse Weapons, Armor Rending ones: used for them in place of pvp_dmg_mod_fw_ar. -1 = same as pvp_dmg_mod_fw_ar.")),
                ("pvp_dmg_mod_fw_ua_cb", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Finesse Weapons, Crippling Blow ones: used for them in place of pvp_dmg_mod_fw_cb. -1 = same as pvp_dmg_mod_fw_cb.")),
                ("pvp_dmg_mod_fw_ua_cb_crit", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Finesse Weapons, crits of Crippling Blow ones: used for them in place of pvp_dmg_mod_fw_cb_crit. -1 = same as pvp_dmg_mod_fw_cb_crit.")),
                ("pvp_dmg_mod_fw_ua_cs", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Finesse Weapons, Critical Strike ones: used for them in place of pvp_dmg_mod_fw_cs. -1 = same as pvp_dmg_mod_fw_cs.")),
                ("pvp_dmg_mod_fw_ua_hollow", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Finesse Weapons, Hollow ones: used for them in place of pvp_dmg_mod_fw_hollow. -1 = same as pvp_dmg_mod_fw_hollow.")),
                ("pvp_dmg_mod_fw_ua_phantom", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Finesse Weapons, Phantom ones: used for them in place of pvp_dmg_mod_fw_phantom. -1 = same as pvp_dmg_mod_fw_phantom.")),
                ("pvp_dmg_mod_lw_ua", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Light Weapons, all their damage: used for them in place of pvp_dmg_mod_lw. -1 = same as pvp_dmg_mod_lw.")),
                ("pvp_dmg_mod_lw_ua_ar", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Light Weapons, Armor Rending ones: used for them in place of pvp_dmg_mod_lw_ar. -1 = same as pvp_dmg_mod_lw_ar.")),
                ("pvp_dmg_mod_lw_ua_cb", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Light Weapons, Crippling Blow ones: used for them in place of pvp_dmg_mod_lw_cb. -1 = same as pvp_dmg_mod_lw_cb.")),
                ("pvp_dmg_mod_lw_ua_cb_crit", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Light Weapons, crits of Crippling Blow ones: used for them in place of pvp_dmg_mod_lw_cb_crit. -1 = same as pvp_dmg_mod_lw_cb_crit.")),
                ("pvp_dmg_mod_lw_ua_cs", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Light Weapons, Critical Strike ones: used for them in place of pvp_dmg_mod_lw_cs. -1 = same as pvp_dmg_mod_lw_cs.")),
                ("pvp_dmg_mod_lw_ua_hollow", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Light Weapons, Hollow ones: used for them in place of pvp_dmg_mod_lw_hollow. -1 = same as pvp_dmg_mod_lw_hollow.")),
                ("pvp_dmg_mod_lw_ua_phantom", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Light Weapons, Phantom ones: used for them in place of pvp_dmg_mod_lw_phantom. -1 = same as pvp_dmg_mod_lw_phantom.")),
                ("pvp_dmg_mod_hw_ua", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Heavy Weapons, all their damage: used for them in place of pvp_dmg_mod_hw. -1 = same as pvp_dmg_mod_hw.")),
                ("pvp_dmg_mod_hw_ua_ar", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Heavy Weapons, Armor Rending ones: used for them in place of pvp_dmg_mod_hw_ar. -1 = same as pvp_dmg_mod_hw_ar.")),
                ("pvp_dmg_mod_hw_ua_cb", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Heavy Weapons, Crippling Blow ones: used for them in place of pvp_dmg_mod_hw_cb. -1 = same as pvp_dmg_mod_hw_cb.")),
                ("pvp_dmg_mod_hw_ua_cb_crit", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Heavy Weapons, crits of Crippling Blow ones: used for them in place of pvp_dmg_mod_hw_cb_crit. -1 = same as pvp_dmg_mod_hw_cb_crit.")),
                ("pvp_dmg_mod_hw_ua_cs", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Heavy Weapons, Critical Strike ones: used for them in place of pvp_dmg_mod_hw_cs. -1 = same as pvp_dmg_mod_hw_cs.")),
                ("pvp_dmg_mod_hw_ua_hollow", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Heavy Weapons, Hollow ones: used for them in place of pvp_dmg_mod_hw_hollow. -1 = same as pvp_dmg_mod_hw_hollow.")),
                ("pvp_dmg_mod_hw_ua_phantom", new Property<double>(-1.0, "JawnTide: Unarmed Combat weapons (cestus, katar, nekode and the like) in Heavy Weapons, Phantom ones: used for them in place of pvp_dmg_mod_hw_phantom. -1 = same as pvp_dmg_mod_hw_phantom.")),
                ("pvp_dmg_mod_2h", new Property<double>(1.0, "Scales the amount of damage for Two Handed Weapons")),
                ("pvp_dmg_mod_2h_cb", new Property<double>(1.0, "Scales the amount of damage for v CB.")),
                ("pvp_dmg_mod_2h_cb_crit", new Property<double>(1.0, "Scales the amount of damage for 2H CB Crit.")),
                ("pvp_dmg_mod_2h_cs", new Property<double>(1.0, "Scales the amount of damage for 2H CS.")),
                ("pvp_dmg_mod_2h_ar", new Property<double>(1.0, "Scales the amount of damage for 2H AR.")),
                ("pvp_dmg_mod_2h_hollow", new Property<double>(1.0, "Scales the amount of damage for 2H Hollow.")),
                ("pvp_dmg_mod_2h_phantom", new Property<double>(1.0, "Scales the amount of damage for 2H Phantom.")),                
                ("pvp_dmg_mod_xbow", new Property<double>(1.0, "Scales the amount of damage for Xbow")),                
                ("pvp_dmg_mod_xbow_cb", new Property<double>(1.0, "Scales the amount of damage for Xbow CB.")),
                ("pvp_dmg_mod_xbow_cb_crit", new Property<double>(1.0, "Scales the amount of damage for Xbow CB Crit.")),
                ("pvp_dmg_mod_xbow_cs", new Property<double>(1.0, "Scales the amount of damage for Xbow CS.")),
                ("pvp_dmg_mod_xbow_ar", new Property<double>(1.0, "Scales the amount of damage for Xbow AR.")),
                ("pvp_dmg_mod_xbow_hollow", new Property<double>(1.0, "Scales the amount of damage for Xbow Hollow.")),
                ("pvp_dmg_mod_xbow_phantom", new Property<double>(1.0, "Scales the amount of damage for Xbow Phantom.")),
                ("pvp_dmg_mod_bow", new Property<double>(1.0, "Scales the amount of damage for hollow")),
                ("pvp_dmg_mod_bow_cb", new Property<double>(1.0, "Scales the amount of damage for Bow CB.")),
                ("pvp_dmg_mod_bow_cb_crit", new Property<double>(1.0, "Scales the amount of damage for Bow CB Crit.")),
                ("pvp_dmg_mod_bow_cs", new Property<double>(1.0, "Scales the amount of damage for Bow CS.")),
                ("pvp_dmg_mod_bow_ar", new Property<double>(1.0, "Scales the amount of damage for Bow AR.")),
                ("pvp_dmg_mod_bow_hollow", new Property<double>(1.0, "Scales the amount of damage for Bow Hollow.")),
                ("pvp_dmg_mod_bow_phantom", new Property<double>(1.0, "Scales the amount of damage for Bow Phantom.")),
                ("pvp_dmg_mod_tw", new Property<double>(1.0, "Scales the amount of damage for hollow")),
                ("pvp_dmg_mod_tw_cb", new Property<double>(1.0, "Scales the amount of damage for TW CB.")),
                ("pvp_dmg_mod_tw_cb_crit", new Property<double>(1.0, "Scales the amount of damage for TW CB Crit.")),
                ("pvp_dmg_mod_tw_cs", new Property<double>(1.0, "Scales the amount of damage for TW CS.")),
                ("pvp_dmg_mod_tw_ar", new Property<double>(1.0, "Scales the amount of damage for TW AR.")),
                ("pvp_dmg_mod_tw_hollow", new Property<double>(1.0, "Scales the amount of damage for TW Hollow.")),
                ("pvp_dmg_mod_tw_phantom", new Property<double>(1.0, "Scales the amount of damage for TW Phantom.")),
                ("pvp_cs_critrate_mod", new Property<double>(1.0, "PvP crit chance, every weapon type: multiplies how often a Critical Strike weapon or wand crits against a player (its chance scales with skill, up to 50%; a wand's is already halved against players). Each weapon type has its own setting on top (pvp_critrate_mod_hw_cs and the like). 1 = unchanged, 0.5 = half as often, 2 = twice as often. Hits on a Target Drudge use it too.")),
                ("pvp_cb_critrate_mod", new Property<double>(1.0, "PvP crit chance, every weapon type: multiplies how often a Crippling Blow weapon or wand crits against a player (its base chance, 10% for a weapon and 5% for a wand, before ratings). Each weapon type has its own setting on top (pvp_critrate_mod_hw_cb and the like). 1 = unchanged, 0.5 = half as often, 2 = twice as often. Hits on a Target Drudge use it too.")),
                ("pvp_critrate_mod_hw_cs", new Property<double>(1.0, "PvP crit chance, Heavy Weapons: multiplies how often a Critical Strike weapon crits against a player, on top of pvp_cs_critrate_mod. 1 = unchanged, 0.5 = half as often, 2 = twice as often. Hits on a Target Drudge use it too.")),
                ("pvp_critrate_mod_hw_cb", new Property<double>(1.0, "PvP crit chance, Heavy Weapons: multiplies how often a Crippling Blow weapon crits against a player, on top of pvp_cb_critrate_mod. 1 = unchanged, 0.5 = half as often, 2 = twice as often. Hits on a Target Drudge use it too.")),
                ("pvp_critrate_mod_lw_cs", new Property<double>(1.0, "PvP crit chance, Light Weapons: multiplies how often a Critical Strike weapon crits against a player, on top of pvp_cs_critrate_mod. 1 = unchanged, 0.5 = half as often, 2 = twice as often. Hits on a Target Drudge use it too.")),
                ("pvp_critrate_mod_lw_cb", new Property<double>(1.0, "PvP crit chance, Light Weapons: multiplies how often a Crippling Blow weapon crits against a player, on top of pvp_cb_critrate_mod. 1 = unchanged, 0.5 = half as often, 2 = twice as often. Hits on a Target Drudge use it too.")),
                ("pvp_critrate_mod_fw_cs", new Property<double>(1.0, "PvP crit chance, Finesse Weapons: multiplies how often a Critical Strike weapon crits against a player, on top of pvp_cs_critrate_mod. 1 = unchanged, 0.5 = half as often, 2 = twice as often. Hits on a Target Drudge use it too.")),
                ("pvp_critrate_mod_fw_cb", new Property<double>(1.0, "PvP crit chance, Finesse Weapons: multiplies how often a Crippling Blow weapon crits against a player, on top of pvp_cb_critrate_mod. 1 = unchanged, 0.5 = half as often, 2 = twice as often. Hits on a Target Drudge use it too.")),
                ("pvp_critrate_mod_2h_cs", new Property<double>(1.0, "PvP crit chance, Two Handed: multiplies how often a Critical Strike weapon crits against a player, on top of pvp_cs_critrate_mod. 1 = unchanged, 0.5 = half as often, 2 = twice as often. Hits on a Target Drudge use it too.")),
                ("pvp_critrate_mod_2h_cb", new Property<double>(1.0, "PvP crit chance, Two Handed: multiplies how often a Crippling Blow weapon crits against a player, on top of pvp_cb_critrate_mod. 1 = unchanged, 0.5 = half as often, 2 = twice as often. Hits on a Target Drudge use it too.")),
                ("pvp_critrate_mod_bow_cs", new Property<double>(1.0, "PvP crit chance, bows: multiplies how often a Critical Strike weapon crits against a player, on top of pvp_cs_critrate_mod. 1 = unchanged, 0.5 = half as often, 2 = twice as often. Hits on a Target Drudge use it too.")),
                ("pvp_critrate_mod_bow_cb", new Property<double>(1.0, "PvP crit chance, bows: multiplies how often a Crippling Blow weapon crits against a player, on top of pvp_cb_critrate_mod. 1 = unchanged, 0.5 = half as often, 2 = twice as often. Hits on a Target Drudge use it too.")),
                ("pvp_critrate_mod_xbow_cs", new Property<double>(1.0, "PvP crit chance, crossbows: multiplies how often a Critical Strike weapon crits against a player, on top of pvp_cs_critrate_mod. 1 = unchanged, 0.5 = half as often, 2 = twice as often. Hits on a Target Drudge use it too.")),
                ("pvp_critrate_mod_xbow_cb", new Property<double>(1.0, "PvP crit chance, crossbows: multiplies how often a Crippling Blow weapon crits against a player, on top of pvp_cb_critrate_mod. 1 = unchanged, 0.5 = half as often, 2 = twice as often. Hits on a Target Drudge use it too.")),
                ("pvp_critrate_mod_tw_cs", new Property<double>(1.0, "PvP crit chance, thrown weapons and atlatls: multiplies how often a Critical Strike weapon crits against a player, on top of pvp_cs_critrate_mod. 1 = unchanged, 0.5 = half as often, 2 = twice as often. Hits on a Target Drudge use it too.")),
                ("pvp_critrate_mod_tw_cb", new Property<double>(1.0, "PvP crit chance, thrown weapons and atlatls: multiplies how often a Crippling Blow weapon crits against a player, on top of pvp_cb_critrate_mod. 1 = unchanged, 0.5 = half as often, 2 = twice as often. Hits on a Target Drudge use it too.")),
                ("pvp_critrate_mod_war_cs", new Property<double>(1.0, "PvP crit chance, War Magic spells: multiplies how often a Critical Strike wand crits against a player, on top of pvp_cs_critrate_mod. 1 = unchanged, 0.5 = half as often, 2 = twice as often. Hits on a Target Drudge use it too.")),
                ("pvp_critrate_mod_war_cb", new Property<double>(1.0, "PvP crit chance, War Magic spells: multiplies how often a Crippling Blow wand crits against a player, on top of pvp_cb_critrate_mod. 1 = unchanged, 0.5 = half as often, 2 = twice as often. Hits on a Target Drudge use it too.")),
                ("pvp_critrate_mod_void_cs", new Property<double>(1.0, "PvP crit chance, Void Magic spells: multiplies how often a Critical Strike wand crits against a player, on top of pvp_cs_critrate_mod. 1 = unchanged, 0.5 = half as often, 2 = twice as often. Hits on a Target Drudge use it too.")),
                ("pvp_critrate_mod_void_cb", new Property<double>(1.0, "PvP crit chance, Void Magic spells: multiplies how often a Crippling Blow wand crits against a player, on top of pvp_cb_critrate_mod. 1 = unchanged, 0.5 = half as often, 2 = twice as often. Hits on a Target Drudge use it too.")),
                ("pvp_void_hybrid_mod", new Property<double>(1.0, "Scales the amount of DOT damage when a player is a hybrid void.")),
                ("pvp_dmg_mod_void_dot_rating_reduction", new Property<double>(1.0, "Scales the amount of rating reduction received from a void DOT that's cast by a PK on another player.")),
                ("pvp_ratings_mod_dmg", new Property<double>(1.0, "Scales the bonus received from dmg and dmg reduction ratings during pvp")),
                ("pvp_ratings_mod_critdmg", new Property<double>(1.0, "Scales the bonus received from crit dmg and crit dmg reduction ratings during pvp")),
                ("cloak_max_proc_rate", new Property<double>(25.0, "Cap cloak proc chance to this percentage (100.0 will effectively use the standard ACE proc rate).")),
                ("town_control_trophy_chance", new Property<double>(0.25, "the change that a town control trophy is given to a player that is within the landblock of an active town control event with each player tick")),
                ("arena_corpse_rot_seconds", new Property<double>(900, "the number of seconds a corpse that is generated in an arena landblock takes to rot. Default 15 mins.")),
                ("arena_pk_respite_timer", new Property<double>(120, "the number of seconds that a player killer is set to non-player killer status after dying to another player killer in an arena match.  Should be a value less than pk_respite_timer, or else pk_respite_timer will override.")),
                ("arena_1v1_healkit_skill_bonus_cap", new Property<double>(150, "the maximum effective skill bonus applied from a healing kit during arena 1v1 events.")),
                ("arena_1v1_healkit_restoration_bonus_cap", new Property<double>(1.5, "the maximum effective restoration bonus applied from a healing kit during arena 1v1 events.")),
                ("arena_1v1_global_dmg_mod", new Property<double>(1.0, "a damage modifier applied across all melee, missile and war/void projectile damage during arena 1v1 events.")),
                ("arena_pvp_dmg_mod_war", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_war inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_war).")),
                ("arena_pvp_dmg_mod_war_variance", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_war_variance inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_war_variance).")),
                ("arena_pvp_dmg_mod_war_streak", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_war_streak inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_war_streak).")),
                ("arena_pvp_dmg_mod_war_blast", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_war_blast inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_war_blast).")),
                ("arena_pvp_dmg_mod_war_cb_crit", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_war_cb_crit inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_war_cb_crit).")),
                ("arena_pvp_dmg_mod_war_cs_crit", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_war_cs_crit inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_war_cs_crit).")),
                ("arena_pvp_dmg_mod_war_cs_dmg", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_war_cs_dmg inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_war_cs_dmg).")),
                ("arena_pvp_dmg_mod_void", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_void inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_void).")),
                ("arena_pvp_dmg_mod_void_streak", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_void_streak inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_void_streak).")),
                ("arena_pvp_dmg_mod_void_dot", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_void_dot inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_void_dot).")),
                ("arena_pvp_dmg_mod_void_crit", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_void_crit inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_void_crit).")),
                ("arena_pvp_dmg_mod_void_cb_crit", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_void_cb_crit inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_void_cb_crit).")),
                ("arena_pvp_dmg_mod_void_variance", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_void_variance inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_void_variance).")),
                ("arena_pvp_dmg_mod_phantom", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_phantom inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_phantom).")),
                ("arena_pvp_dmg_mod_hollow", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_hollow inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_hollow).")),
                ("arena_pvp_dmg_mod_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_cb inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_cb).")),
                ("arena_pvp_dmg_mod_ar", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_ar inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_ar).")),
                ("arena_pvp_dmg_mod_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_cs inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_cs).")),
                ("arena_pvp_dmg_mod_fw", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_fw inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_fw).")),
                ("arena_pvp_dmg_mod_fw_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_fw_cb inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_fw_cb).")),
                ("arena_pvp_dmg_mod_fw_cb_crit", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_fw_cb_crit inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_fw_cb_crit).")),
                ("arena_pvp_dmg_mod_fw_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_fw_cs inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_fw_cs).")),
                ("arena_pvp_dmg_mod_fw_ar", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_fw_ar inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_fw_ar).")),
                ("arena_pvp_dmg_mod_fw_hollow", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_fw_hollow inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_fw_hollow).")),
                ("arena_pvp_dmg_mod_fw_phantom", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_fw_phantom inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_fw_phantom).")),
                ("arena_pvp_dmg_mod_fw_triplestrike", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_fw_triplestrike inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_fw_triplestrike).")),
                ("arena_pvp_dmg_mod_fw_triplestrike_rend", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_fw_triplestrike_rend inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_fw_triplestrike_rend).")),
                ("arena_pvp_dmg_mod_fw_triplestrike_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_fw_triplestrike_cs inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_fw_triplestrike_cs).")),
                ("arena_pvp_dmg_mod_fw_triplestrike_ar", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_fw_triplestrike_ar inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_fw_triplestrike_ar).")),
                ("arena_pvp_dmg_mod_fw_triplestrike_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_fw_triplestrike_cb inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_fw_triplestrike_cb).")),
                ("arena_pvp_dmg_mod_lw", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_lw inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_lw).")),
                ("arena_pvp_dmg_mod_lw_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_lw_cb inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_lw_cb).")),
                ("arena_pvp_dmg_mod_lw_cb_crit", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_lw_cb_crit inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_lw_cb_crit).")),
                ("arena_pvp_dmg_mod_lw_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_lw_cs inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_lw_cs).")),
                ("arena_pvp_dmg_mod_lw_ar", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_lw_ar inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_lw_ar).")),
                ("arena_pvp_dmg_mod_lw_hollow", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_lw_hollow inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_lw_hollow).")),
                ("arena_pvp_dmg_mod_lw_phantom", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_lw_phantom inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_lw_phantom).")),
                ("arena_pvp_dmg_mod_lw_triplestrike", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_lw_triplestrike inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_lw_triplestrike).")),
                ("arena_pvp_dmg_mod_lw_cb_crit_triplestrike", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_lw_cb_crit_triplestrike inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_lw_cb_crit_triplestrike).")),
                ("arena_pvp_dmg_mod_hw", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_hw inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_hw).")),
                ("arena_pvp_dmg_mod_hw_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_hw_cb inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_hw_cb).")),
                ("arena_pvp_dmg_mod_hw_cb_crit", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_hw_cb_crit inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_hw_cb_crit).")),
                ("arena_pvp_dmg_mod_hw_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_hw_cs inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_hw_cs).")),
                ("arena_pvp_dmg_mod_hw_ar", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_hw_ar inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_hw_ar).")),
                ("arena_pvp_dmg_mod_hw_hollow", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_hw_hollow inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_hw_hollow).")),
                ("arena_pvp_dmg_mod_hw_phantom", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_hw_phantom inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_hw_phantom).")),
                ("arena_pvp_dmg_mod_hw_multistrike", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_hw_multistrike inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_hw_multistrike).")),
                ("arena_pvp_dmg_mod_hw_cb_crit_multistrike", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_hw_cb_crit_multistrike inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_hw_cb_crit_multistrike).")),
                ("arena_pvp_dmg_mod_fw_ua", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_fw_ua inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_fw_ua).")),
                ("arena_pvp_dmg_mod_fw_ua_ar", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_fw_ua_ar inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_fw_ua_ar).")),
                ("arena_pvp_dmg_mod_fw_ua_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_fw_ua_cb inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_fw_ua_cb).")),
                ("arena_pvp_dmg_mod_fw_ua_cb_crit", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_fw_ua_cb_crit inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_fw_ua_cb_crit).")),
                ("arena_pvp_dmg_mod_fw_ua_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_fw_ua_cs inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_fw_ua_cs).")),
                ("arena_pvp_dmg_mod_fw_ua_hollow", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_fw_ua_hollow inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_fw_ua_hollow).")),
                ("arena_pvp_dmg_mod_fw_ua_phantom", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_fw_ua_phantom inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_fw_ua_phantom).")),
                ("arena_pvp_dmg_mod_lw_ua", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_lw_ua inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_lw_ua).")),
                ("arena_pvp_dmg_mod_lw_ua_ar", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_lw_ua_ar inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_lw_ua_ar).")),
                ("arena_pvp_dmg_mod_lw_ua_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_lw_ua_cb inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_lw_ua_cb).")),
                ("arena_pvp_dmg_mod_lw_ua_cb_crit", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_lw_ua_cb_crit inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_lw_ua_cb_crit).")),
                ("arena_pvp_dmg_mod_lw_ua_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_lw_ua_cs inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_lw_ua_cs).")),
                ("arena_pvp_dmg_mod_lw_ua_hollow", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_lw_ua_hollow inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_lw_ua_hollow).")),
                ("arena_pvp_dmg_mod_lw_ua_phantom", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_lw_ua_phantom inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_lw_ua_phantom).")),
                ("arena_pvp_dmg_mod_hw_ua", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_hw_ua inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_hw_ua).")),
                ("arena_pvp_dmg_mod_hw_ua_ar", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_hw_ua_ar inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_hw_ua_ar).")),
                ("arena_pvp_dmg_mod_hw_ua_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_hw_ua_cb inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_hw_ua_cb).")),
                ("arena_pvp_dmg_mod_hw_ua_cb_crit", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_hw_ua_cb_crit inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_hw_ua_cb_crit).")),
                ("arena_pvp_dmg_mod_hw_ua_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_hw_ua_cs inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_hw_ua_cs).")),
                ("arena_pvp_dmg_mod_hw_ua_hollow", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_hw_ua_hollow inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_hw_ua_hollow).")),
                ("arena_pvp_dmg_mod_hw_ua_phantom", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_hw_ua_phantom inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_hw_ua_phantom).")),
                ("arena_pvp_dmg_mod_2h", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_2h inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_2h).")),
                ("arena_pvp_dmg_mod_2h_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_2h_cb inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_2h_cb).")),
                ("arena_pvp_dmg_mod_2h_cb_crit", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_2h_cb_crit inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_2h_cb_crit).")),
                ("arena_pvp_dmg_mod_2h_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_2h_cs inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_2h_cs).")),
                ("arena_pvp_dmg_mod_2h_ar", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_2h_ar inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_2h_ar).")),
                ("arena_pvp_dmg_mod_2h_hollow", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_2h_hollow inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_2h_hollow).")),
                ("arena_pvp_dmg_mod_2h_phantom", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_2h_phantom inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_2h_phantom).")),
                ("arena_pvp_dmg_mod_xbow", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_xbow inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_xbow).")),
                ("arena_pvp_dmg_mod_xbow_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_xbow_cb inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_xbow_cb).")),
                ("arena_pvp_dmg_mod_xbow_cb_crit", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_xbow_cb_crit inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_xbow_cb_crit).")),
                ("arena_pvp_dmg_mod_xbow_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_xbow_cs inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_xbow_cs).")),
                ("arena_pvp_dmg_mod_xbow_ar", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_xbow_ar inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_xbow_ar).")),
                ("arena_pvp_dmg_mod_xbow_hollow", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_xbow_hollow inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_xbow_hollow).")),
                ("arena_pvp_dmg_mod_xbow_phantom", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_xbow_phantom inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_xbow_phantom).")),
                ("arena_pvp_dmg_mod_bow", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_bow inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_bow).")),
                ("arena_pvp_dmg_mod_bow_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_bow_cb inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_bow_cb).")),
                ("arena_pvp_dmg_mod_bow_cb_crit", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_bow_cb_crit inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_bow_cb_crit).")),
                ("arena_pvp_dmg_mod_bow_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_bow_cs inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_bow_cs).")),
                ("arena_pvp_dmg_mod_bow_ar", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_bow_ar inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_bow_ar).")),
                ("arena_pvp_dmg_mod_bow_hollow", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_bow_hollow inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_bow_hollow).")),
                ("arena_pvp_dmg_mod_bow_phantom", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_bow_phantom inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_bow_phantom).")),
                ("arena_pvp_dmg_mod_tw", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_tw inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_tw).")),
                ("arena_pvp_dmg_mod_tw_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_tw_cb inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_tw_cb).")),
                ("arena_pvp_dmg_mod_tw_cb_crit", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_tw_cb_crit inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_tw_cb_crit).")),
                ("arena_pvp_dmg_mod_tw_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_tw_cs inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_tw_cs).")),
                ("arena_pvp_dmg_mod_tw_ar", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_tw_ar inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_tw_ar).")),
                ("arena_pvp_dmg_mod_tw_hollow", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_tw_hollow inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_tw_hollow).")),
                ("arena_pvp_dmg_mod_tw_phantom", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_tw_phantom inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_tw_phantom).")),
                ("arena_pvp_void_hybrid_mod", new Property<double>(-1.0, "JawnTide arenas: pvp_void_hybrid_mod inside an arena (every arena match). -1 = same as outside (pvp_void_hybrid_mod).")),
                ("arena_pvp_dmg_mod_void_dot_rating_reduction", new Property<double>(-1.0, "JawnTide arenas: pvp_dmg_mod_void_dot_rating_reduction inside an arena (every arena match). -1 = same as outside (pvp_dmg_mod_void_dot_rating_reduction).")),
                ("arena_pvp_ratings_mod_dmg", new Property<double>(-1.0, "JawnTide arenas: pvp_ratings_mod_dmg inside an arena (every arena match). -1 = same as outside (pvp_ratings_mod_dmg).")),
                ("arena_pvp_cs_critrate_mod", new Property<double>(-1.0, "JawnTide arenas: pvp_cs_critrate_mod inside an arena (every arena match). -1 = same as outside (pvp_cs_critrate_mod).")),
                ("arena_pvp_cb_critrate_mod", new Property<double>(-1.0, "JawnTide arenas: pvp_cb_critrate_mod inside an arena (every arena match). -1 = same as outside (pvp_cb_critrate_mod).")),
                ("arena_pvp_critrate_mod_hw_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_critrate_mod_hw_cs inside an arena (every arena match). -1 = same as outside (pvp_critrate_mod_hw_cs).")),
                ("arena_pvp_critrate_mod_hw_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_critrate_mod_hw_cb inside an arena (every arena match). -1 = same as outside (pvp_critrate_mod_hw_cb).")),
                ("arena_pvp_critrate_mod_lw_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_critrate_mod_lw_cs inside an arena (every arena match). -1 = same as outside (pvp_critrate_mod_lw_cs).")),
                ("arena_pvp_critrate_mod_lw_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_critrate_mod_lw_cb inside an arena (every arena match). -1 = same as outside (pvp_critrate_mod_lw_cb).")),
                ("arena_pvp_critrate_mod_fw_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_critrate_mod_fw_cs inside an arena (every arena match). -1 = same as outside (pvp_critrate_mod_fw_cs).")),
                ("arena_pvp_critrate_mod_fw_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_critrate_mod_fw_cb inside an arena (every arena match). -1 = same as outside (pvp_critrate_mod_fw_cb).")),
                ("arena_pvp_critrate_mod_2h_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_critrate_mod_2h_cs inside an arena (every arena match). -1 = same as outside (pvp_critrate_mod_2h_cs).")),
                ("arena_pvp_critrate_mod_2h_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_critrate_mod_2h_cb inside an arena (every arena match). -1 = same as outside (pvp_critrate_mod_2h_cb).")),
                ("arena_pvp_critrate_mod_bow_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_critrate_mod_bow_cs inside an arena (every arena match). -1 = same as outside (pvp_critrate_mod_bow_cs).")),
                ("arena_pvp_critrate_mod_bow_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_critrate_mod_bow_cb inside an arena (every arena match). -1 = same as outside (pvp_critrate_mod_bow_cb).")),
                ("arena_pvp_critrate_mod_xbow_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_critrate_mod_xbow_cs inside an arena (every arena match). -1 = same as outside (pvp_critrate_mod_xbow_cs).")),
                ("arena_pvp_critrate_mod_xbow_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_critrate_mod_xbow_cb inside an arena (every arena match). -1 = same as outside (pvp_critrate_mod_xbow_cb).")),
                ("arena_pvp_critrate_mod_tw_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_critrate_mod_tw_cs inside an arena (every arena match). -1 = same as outside (pvp_critrate_mod_tw_cs).")),
                ("arena_pvp_critrate_mod_tw_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_critrate_mod_tw_cb inside an arena (every arena match). -1 = same as outside (pvp_critrate_mod_tw_cb).")),
                ("arena_pvp_critrate_mod_war_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_critrate_mod_war_cs inside an arena (every arena match). -1 = same as outside (pvp_critrate_mod_war_cs).")),
                ("arena_pvp_critrate_mod_war_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_critrate_mod_war_cb inside an arena (every arena match). -1 = same as outside (pvp_critrate_mod_war_cb).")),
                ("arena_pvp_critrate_mod_void_cs", new Property<double>(-1.0, "JawnTide arenas: pvp_critrate_mod_void_cs inside an arena (every arena match). -1 = same as outside (pvp_critrate_mod_void_cs).")),
                ("arena_pvp_critrate_mod_void_cb", new Property<double>(-1.0, "JawnTide arenas: pvp_critrate_mod_void_cb inside an arena (every arena match). -1 = same as outside (pvp_critrate_mod_void_cb).")),
                ("arena_pvp_ratings_mod_critdmg", new Property<double>(-1.0, "JawnTide arenas: pvp_ratings_mod_critdmg inside an arena (every arena match). -1 = same as outside (pvp_ratings_mod_critdmg).")),
                ("dungeoncontrol_capturescore_mod", new Property<double>(1.0, "modifies the score needed to capture a dungeon in dungeon control, generally used for testing")),
                ("force_logout_materialization_duration", new Property<double>(1, "the number of seconds a player should materialize for before logging out")),
                ("force_teleport_materialization_duration", new Property<double>(10.0, "the number of seconds after teleporting that a player should force materialize")),
                ("force_login_materialization_duration", new Property<double>(10.0, "the number of seconds after logging in that a player should force materialize")),
                ("bounty_last_location_duration", new Property<double>(30.0, "the number of seconds before a player can use the bounty contract's location finder again")),
                ("bounty_weight_exponent", new Property<double>(0.75, "bounty weight tuning for selecting targets. More random selections when closer to 0.1, higher priority selections when closer to 1.0 for higher priority target selections")),
                ("bounty_weight_multiplier", new Property<double>(50.0, "bounty weight multiplier tuning, use in conjunction with bounty_weight_exponent")),
                ("bounty_weight_maxstack_scale", new Property<double>(0.2, "bounty weight max stack scale tuning this is used to apply an effective max stack")),
                ("bounty_npc_use_cooldown_seconds", new Property<double>(3.0, "the cooldown in seconds between bounty npc usage")),
                ("recent_teleport_threshold", new Property<double>(3.0, "the number of seconds after materializing that a player can teleport again")),
                ("skeletal_rynshay_loot_chance", new Property<double>(0.0, "JawnTide: when loot rolls a piece of armor, the chance (0 to 1) that it is a Skeletal Rynshay piece (any of the nine slots, any colour). It is an armor type of its own: no other type is singled out to make room. Its stats are rolled the way platemail's are. 0 = they never drop")),
                ("death_knight_loot_chance", new Property<double>(0.0, "JawnTide: when loot rolls a piece of armor, the chance (0 to 1) that it is a Death Knight piece (any slot, any of the seven colours; stats rolled like platemail). 0 = they never drop. Checked after skeletal_rynshay_loot_chance.")),
                ("hop_guard_ratio", new Property<double>(1.3, "JawnTide: hop_guard allows a character this many times its fastest run speed over the ground")),
                ("hop_guard_seconds", new Property<double>(1.5, "JawnTide: hop_guard banks this many seconds of travel while nothing arrives from a client, so positions held up by lag and arriving together are not counted as a hop. Higher = more tolerant of lag, and a larger single hop gets through while running")),
                ("hop_guard_standing_distance", new Property<double>(4, "JawnTide: hop_guard counts a move from a standstill as a hop when it is further than this many metres")),
                ("cheat_flag_speed_ratio", new Property<double>(1.3, "JawnTide: cheat_flag_log notes a travel speed above this many times the fastest the character can run (averaged over 15 seconds or more)")),
                ("cheat_flag_jump_ratio", new Property<double>(1.1, "JawnTide: cheat_flag_log notes a jump whose take-off speed is above this many times the most the character's Jump skill (upward) or Run skill (over the ground) allows")),
                ("cheat_flag_clock_seconds", new Property<double>(0.75, "JawnTide: cheat_flag_log notes a client whose clock gains this many seconds or more on real time within about a minute. 0 = no clock notes")),
                ("pk_silent_return_seconds", new Property<double>(0.0, "JawnTide: PKs only. When the client has sent no position for this many seconds and the server's own copy of the player has moved away from the last position the client reported, the server's copy is put back there and stopped. A moving client reports about once a second. 0 = off, try 4")),
                ("position_relay_seconds", new Property<double>(1.0, "JawnTide: least seconds between passing a player's position on to other players when it arrives with a key press or release (the once-a-second position report is always passed on). 1 = as before. Lower = other players are corrected more often during fast movement, at the cost of more network traffic")),

                // Open-world PK economy
                ("pvp_xp_modifier", new Property<double>(1.0, "JawnTide: scales all PvP XP: arena rewards, PK quest XP rewards and open-world PK kill XP (0.5 = half). Applied on top of xp_modifier and quest_xp_modifier")),
                ("pk_xp_level_diff_decay", new Property<double>(0.85, "per-level exponential decay applied to open-world PK-kill XP when the victim is below the killer's level (0.85 => ~20% reward at 10 levels below)")),
                ("pk_xp_kill_reward_min_pct", new Property<double>(0.05, "minimum open-world PK-kill XP reward as a fraction of the killer's XP-to-next-level")),
                ("pk_xp_kill_reward_max_pct", new Property<double>(0.10, "maximum open-world PK-kill XP reward as a fraction of the killer's XP-to-next-level")),
                ("pk_kill_window_hours", new Property<double>(1.0, "sliding-window length (hours) for same-target PK diminishing returns")),
                ("pk_kill_diminish_threshold", new Property<double>(3.0, "number of kills against the same victim (per character AND per account) within the window before rewards are suppressed")),
                ("pk_kill_diminish_hours", new Property<double>(3.0, "hours the diminishing-returns suppression lasts once the threshold is exceeded")),
                ("pk_farm_deaths_hours", new Property<double>(24.0, "JawnTide PK farm guard: the window, in hours, pk_farm_deaths_limit counts a victim's PK deaths over")),
                ("pk_farm_burst_minutes", new Property<double>(30.0, "JawnTide PK farm guard: the window, in minutes, pk_farm_burst_limit counts a victim's PK deaths over")),
                ("pk_farm_pair_hours", new Property<double>(24.0, "JawnTide PK farm guard: the window, in hours, pk_farm_pair_limit counts credits from the same victim over")),
                ("arena_1v1_pair_hours", new Property<double>(24.0, "JawnTide arenas: the window, in hours, arena_1v1_pair_limit counts matches between the same two players over")),

                // Season rolling XP cap
                ("rolling_xp_modifier_max", new Property<double>(3.0, "end-of-ramp value for xp_modifier when rolling_xp_modifier_enabled is true; the modifier curves from 0.25x at season start up to this")),
                ("catchup_xp_threshold", new Property<double>(0.70, "characters below this fraction of the current season XP cap earn boosted XP; at or above it they earn normally")),
                ("catchup_xp_max_multiplier", new Property<double>(5.0, "catch-up XP multiplier for a character at 0 XP")),
                ("catchup_xp_min_multiplier", new Property<double>(2.0, "catch-up XP multiplier for a character just below catchup_xp_threshold of the cap")),
                ("daily_monster_xp_category_ratio", new Property<double>(0.60, "fraction of the player's remaining season-cap headroom that can be filled from Monster-category XP (creature kills, fellowship, allegiance passup, proficiency) per cap window")),
                ("daily_quest_xp_category_ratio", new Property<double>(0.60, "fraction of the player's remaining season-cap headroom that can be filled from Quest-category XP (quests, exploration, emotes) per cap window")),
                ("daily_pvp_xp_category_ratio", new Property<double>(1.0, "fraction of the player's remaining season-cap headroom that can be filled from PvP-category XP per cap window")),
                ("fellow_kt_range", new Property<double>(600, "JawnTide: fellowship kill task sharing range in meters. A kill counts for every fellow with the task who is in the same landblock (the whole dungeon when underground) or, when both are outdoors, within this distance. 0 = stock ACE range (radar range, or fellow_kt_landblock)"))
                
                );

        public static readonly ReadOnlyDictionary<string, Property<string>> DefaultStringProperties =
            DictOf(
                ("content_folder", new Property<string>("Content", "for content creators to live edit weenies. defaults to Content folder found in same directory as ACE.Server.dll")),
                ("dat_older_warning_msg", new Property<string>("Your DAT files are incomplete.\nThis server does not support dynamic DAT updating at this time.\nPlease visit https://emulator.ac/how-to-play to download the complete DAT files.", "Warning message displayed (if show_dat_warning is true) to player if client attempts DAT download from server")),
                ("dat_newer_warning_msg", new Property<string>("Your DAT files are newer than expected.\nPlease visit https://emulator.ac/how-to-play to download the correct DAT files.", "Warning message displayed (if show_dat_warning is true) to player if client connects to this server")),
                ("popup_header", new Property<string>("Welcome to Asheron's Call!", "Welcome message displayed when you log in")),
                ("popup_welcome", new Property<string>("To begin your training, speak to the Society Greeter. Walk up to the Society Greeter using the 'W' key, then double-click on her to initiate a conversation.", "Welcome message popup in training halls")),
                ("popup_welcome_olthoi", new Property<string>("Welcome to the Olthoi hive! Be sure to talk to the Olthoi Queen to receive the Olthoi protections granted by the energies of the hive.", "Welcome message displayed on the first login for an Olthoi Player")),
                ("popup_motd", new Property<string>("", "Popup message of the day")),
                ("login_gift_quest", new Property<string>("ChristmasGift2026", "JawnTide gift: the stamp that marks an account as having had the gift. Use a new name for a new gift, or everyone who had the last one is skipped")),
                ("login_gift_message", new Property<string>("Merry Christmas from JawnTide!", "JawnTide gift: what the player is told when the gift arrives")),
                ("loot_bonus_profiles", new Property<string>("10006", "JawnTide: death treasure profile ids (comma separated) whose loot gets loot_bonus_stat_rolls and loot_bonus_rate_mult. 10006 = Hera's Vault. Empty = none")),
                ("loot_bonus_armor_sets", new Property<string>("", "JawnTide: the equipment sets armor can roll from the chests in loot_bonus_profiles and from the profiles listed by id in loot_armor_odds, by name, comma separated (Soldiers, Adepts, Archers, Defenders, Tinkers, Crafters, Hearty, Dexterous, Wise, Swift, Hardened, Reinforced, Interlocking, Flameproof, Acidproof, Coldproof, Lightningproof). Empty = any of them")),
                ("loot_armor_odds", new Property<string>("", "JawnTide: armor odds by loot profile, no spaces: 10006=0.25/0.25/0.34,10007=0.1/0.2/0.34,other=-/0.15/- Each entry is a death treasure profile id, or other for every profile without its own entry, then three chances from 0 to 1: armor has a gear rating / a rating is a 2 and not a 1 (below loot tier 9) / armor has an equipment set. A dash keeps the normal rule for that one. /loottarget fills an entry in for you")),
                ("loot_armor_jackpot", new Property<string>("", "JawnTide: jackpot armor by loot profile, no spaces: 10006=0.02,10007=0.003,other=0.0005 Each entry is a death treasure profile id, or other for every profile without its own entry, and the chance from 0 to 1 that one of its armor pieces (real armor, not cloth or leather, loot tier 7 or 8) is a jackpot piece: an equipment set, a gear rating of 2, at least one usable Epic cantrip and the top of the armor level range, all together. /loottarget fills an entry in for you")),
                ("server_motd", new Property<string>("", "Server message of the day")),
                ("turbine_chat_webhook", new Property<string>("", "Webhook to be used for turbine chat. This is for copying ingame general chat channels to a Discord channel.")),
                ("turbine_chat_webhook_audit", new Property<string>("", "Webhook to be used for ingame audit log.")),
                ("proxycheck_api_key", new Property<string>("", "API key for proxycheck.io service for VPN detection")),
                ("vpn_check_ip_whitelist", new Property<string>("", "JawnTide: comma-separated IP addresses that are never VPN-checked (for a player wrongly flagged as a VPN)")),
                ("season_leaderboard_webhook", new Property<string>("", "Discord webhook URL for the weekly season leaderboard milestone post")),
                ("ip_binding_ip_whitelist", new Property<string>("", "Comma-separated list of IP addresses exempt from the one-account-per-IP binding rule (e.g. a LAN or staff office IP). Accounts logging in from these IPs bypass conflict checks entirely (unlimited accounts).")),
                ("ip_binding_ip_allowance", new Property<string>("", "Comma-separated per-IP overrides for the number of distinct accounts allowed to bind to a single IP, formatted 'ip:count'. Example: '203.0.113.42:2, 198.51.100.7:2'. IPs not listed use the default allowance of 1 (one account per IP). Unlike ip_binding_ip_whitelist, this enforces a hard cap instead of unlimited.")),
                ("ip_session_allowance", new Property<string>("", "JawnTide: comma-separated per-IP overrides for how many game sessions (clients logged in at once) an IP may have, formatted 'ip:count'. Example: '203.0.113.42:6'. IPs not listed use MaximumAllowedSessionsPerIPAddress from Config.js. Set with /setipsessions")),
                ("event_boss_characters", new Property<string>("", "JawnTide live events: comma separated character IDs that become the event boss whenever they log in (set with @eventboss make / unmake)")),
                ("town_control_alleglist", new Property<string>("", "A comma separated list of MonarchID values to whitelist allegiances for participation in town control events")),
                ("town_control_globals_webhook", new Property<string>("", "Webhook to be send Town Control global messages.")),
                ("arenas_blacklist", new Property<string>("", "A comma separated list of CharacterID values that cannot participate in Arenas")),
                ("arena_globals_webhook", new Property<string>("", "Webhook to be send Arena global messages.")),
                ("rare_audit_webhook", new Property<string>("", "Webhook to be send rare audit messages.")),
                ("world_boss_webhook", new Property<string>("", "Webhook to be send world boss messages.")),
                ("globalchatgag_ip_list", new Property<string>("", "List of IPs that are global chat gagged")),
                ("pk_kills_webhook", new Property<string>("", "Webhook used for sending PK Kill messages.")),
                ("pk_farm_blocked", new Property<string>("", "JawnTide PK farm guard: character ids that never give PK quest credit when killed (set with /pkfarm block)")),
                ("pk_farm_exempt", new Property<string>("", "JawnTide PK farm guard: character ids that are never treated as farmed out (set with /pkfarm exempt)")),
                ("banned_name_words", new Property<string>("", "JawnTide: comma-separated words that may not appear in a character name (creation and /buyrename) or a custom title, on top of the game's own taboo table. A word is matched anywhere in the name, ignoring case, spaces and punctuation, so keep to whole words: a short one blocks every name that contains it"))
                );
    }
}
