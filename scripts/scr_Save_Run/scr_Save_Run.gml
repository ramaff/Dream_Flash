function scr_Save_Run() {
	if global.currentheart < 0 {
		exit;	
	}
	
	var i = 0;
	var j = 0;
	
	for(i = 0; i <= 39; i++) {
		if !(sprite_exists(global.floor[i,FLOOR_VALUES.BACKGROUND])) {
			exit;	
		}
	}
	
	var _save_file = "saverun.sav"
	var _backup_save_file = "saverun_backup.sav"

	scr_Handle_File_Backup(_save_file, _backup_save_file)

	ini_open(_backup_save_file)
	
	var _full_version_string = scr_Build_Full_Version()

	ini_write_real("Run", "GAME_VERSION", GAME_VERSION);
	ini_write_real("Run", "GAME_MINOR_VERSION", real(GAME_MINOR_VERSION));
	ini_write_real("Run", "GAME_VERSION_BETA", GAME_VERSION_BETA);
	
	ini_write_real("Run", "currentchapter", global.currentchapter);
	ini_write_real("Run", "currentroom", global.currentroom);
	ini_write_real("Run", "strFieldSpawn", global.strFieldSpawn);
	ini_write_real("Run", "vitFieldSpawn", global.vitFieldSpawn);
	ini_write_real("Run", "essFieldSpawn", global.essFieldSpawn);
	ini_write_real("Run", "dexFieldSpawn", global.dexFieldSpawn);
	ini_write_real("Run", "perFieldSpawn", global.perFieldSpawn);
	ini_write_real("Run", "staFieldSpawn", global.staFieldSpawn);
	
	ini_write_real("Run", "hopFieldSpawn", global.hopFieldSpawn);
	ini_write_real("Run", "blsFieldSpawn", global.blsFieldSpawn);
	ini_write_real("Run", "assFieldSpawn", global.assFieldSpawn);
	ini_write_real("Run", "loaFieldSpawn", global.loaFieldSpawn);
	ini_write_real("Run", "parFieldSpawn", global.parFieldSpawn);
	ini_write_real("Run", "desFieldSpawn", global.desFieldSpawn);
	
	ini_write_real("Run", "totalFieldSpawn", global.totalFieldSpawn);
	ini_write_real("Run", "emoteFieldSpawn", global.emoteFieldSpawn);

	ini_write_real("Run", "weaponslots", global.weaponslots);
	ini_write_real("Run", "soulstrength", global.soulstrength);
	ini_write_real("Run", "soulvitality", global.soulvitality);
	ini_write_real("Run", "soulessence", global.soulessence);
	ini_write_real("Run", "souldexterity", global.souldexterity);
	ini_write_real("Run", "soulperception", global.soulperception);
	ini_write_real("Run", "soulstate", global.soulstate);

	ini_write_real("Run", "souldespair", global.souldespair);
	ini_write_real("Run", "soulparanoia", global.soulparanoia);
	ini_write_real("Run", "soulloathing", global.soulloathing);
	ini_write_real("Run", "soulassurance", global.soulassurance);
	ini_write_real("Run", "soulbliss", global.soulbliss);
	ini_write_real("Run", "soulhope", global.soulhope);

	ini_write_real("Run", "soul_recall", global.soul_recall);
	ini_write_real("Run", "soul_xp", global.soul_xp);
	ini_write_real("Run", "soul_level", global.soul_level);
	ini_write_real("Run", "soul_xp_threshold", global.soul_xp_threshold);
	ini_write_real("Run", "soul_xp_threshold_mult", global.soul_xp_threshold_mult);
	ini_write_real("Run", "chaptertime", global.chaptertime);
	ini_write_real("Run", "glasstime", global.glasstime);

	ini_write_real("Run", "spiritRoom", global.spiritRoom);
	ini_write_real("Run", "evilSpiritRoom", global.evilSpiritRoom);
	
	ini_write_real("Run", "soulstatecharge", global.soulstatecharge);
	ini_write_string("Run", "soultransformedstate", global.soultransformedstate);
	ini_write_string("Run", "currentstate", global.currentstate);
	
	ini_write_real("Run", "maxrooms", global.maxRooms);
	ini_write_real("Run", "extrarooms", global.extraRooms);
	
	ini_write_real("Run", "snakeprogress", global.snakeprogress);
	ini_write_real("Run", "beastprogress", global.beastprogress);
	ini_write_real("Run", "mechprogress", global.mechprogress);
	ini_write_real("Run", "scrubprogress", global.scrubprogress);
	ini_write_real("Run", "dragonprogress", global.dragonprogress);
	ini_write_real("Run", "spikeprogress", global.spikeprogress);
	ini_write_real("Run", "bleedingprogress", global.bleedingprogress);
	ini_write_real("Run", "castingprogress", global.castingprogress);
	ini_write_real("Run", "ascendingprogress", global.ascendingprogress);
	
	ini_write_real("Run", "H06refill", global.H06refill);

	for(i = 0; i <= 699; i++) {
	    ini_write_real("Run", "Weap" + string(i), global.Weap[i]);
	}
	for(i = 0; i <= 39; i++) {
	ini_write_string("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.TYPE), string(global.floor[i,FLOOR_VALUES.TYPE]));
	ini_write_real("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.X_POS), global.floor[i,FLOOR_VALUES.X_POS]);
	ini_write_real("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.Y_POS), global.floor[i,FLOOR_VALUES.Y_POS]);
	ini_write_real("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.SIZE), global.floor[i,FLOOR_VALUES.SIZE]);
	ini_write_string("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.BACKGROUND), sprite_get_name(global.floor[i,FLOOR_VALUES.BACKGROUND]));
	ini_write_real("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.X_OFFSET), global.floor[i,FLOOR_VALUES.X_OFFSET]);
	ini_write_real("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.Y_OFFSET), global.floor[i,FLOOR_VALUES.Y_OFFSET]);
	ini_write_string("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.ITEM_X_BOSS), string(global.floor[i,FLOOR_VALUES.ITEM_X_BOSS]));
	ini_write_string("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.ITEM_SECOND_X_CHAMP), string(global.floor[i,FLOOR_VALUES.ITEM_SECOND_X_CHAMP]));
	ini_write_string("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.ITEM_THIRD_X_BBOOST), string(global.floor[i,FLOOR_VALUES.ITEM_THIRD_X_BBOOST]));
	ini_write_string("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.ITEM_REWARD_X_WEAPON), string(global.floor[i,FLOOR_VALUES.ITEM_REWARD_X_WEAPON]));
	ini_write_string("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.ITEM_MISC), string(global.floor[i,FLOOR_VALUES.ITEM_MISC]));
	ini_write_string("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.ITEM_MISC_2), string(global.floor[i,FLOOR_VALUES.ITEM_MISC_2]));
	ini_write_string("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.ITEM_MISC_3), string(global.floor[i,FLOOR_VALUES.ITEM_MISC_3]));
	ini_write_string("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.IREM_SHOP), string(global.floor[i,FLOOR_VALUES.IREM_SHOP]));
	ini_write_string("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.ITEM_SHOP_2), string(global.floor[i,FLOOR_VALUES.ITEM_SHOP_2]));
	ini_write_string("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.ITEM_SHOP_3), string(global.floor[i,FLOOR_VALUES.ITEM_SHOP_3]));
	//ini_write_string("Run", "floor" + string(i) + "-" + string(17), string(global.floor[i,17]));
	//ini_write_string("Run", "floor" + string(i) + "-" + string(18), string(global.floor[i,18]));
	ini_write_string("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.STAT_UP), string(global.floor[i,FLOOR_VALUES.STAT_UP]));
	//ini_write_string("Run", "floor" + string(i) + "-" + string(20), string(global.floor[i,20]));
	ini_write_real("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.BOSS), global.floor[i,FLOOR_VALUES.BOSS]);
	ini_write_real("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.CHAMPION), global.floor[i,FLOOR_VALUES.CHAMPION]);
	ini_write_real("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.BOSS_BOOST), global.floor[i,FLOOR_VALUES.BOSS_BOOST]);
	ini_write_real("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.DIFFICULTY), global.floor[i,FLOOR_VALUES.DIFFICULTY]);
	ini_write_real("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.GOOD_SPIRIT), global.floor[i,FLOOR_VALUES.GOOD_SPIRIT]);
	ini_write_real("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.BAD_SPIRIT), global.floor[i,FLOOR_VALUES.BAD_SPIRIT]);
	//ini_write_real("Run", "floor" + string(i) + "-" + string(27), global.floor[i,27]);
	ini_write_real("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.BOSS_2), global.floor[i,FLOOR_VALUES.BOSS_2]);
	ini_write_real("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.CHAMPION_2), global.floor[i,FLOOR_VALUES.CHAMPION_2]);
	ini_write_real("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.BOSS_BOOST_2), global.floor[i,FLOOR_VALUES.BOSS_BOOST_2]);
	ini_write_real("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.BOSS_3), global.floor[i,FLOOR_VALUES.BOSS_3]);
	ini_write_real("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.CHAMPION_3), global.floor[i,FLOOR_VALUES.CHAMPION_3]);
	ini_write_real("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.BOSS_BOOST_3), global.floor[i,FLOOR_VALUES.BOSS_BOOST_3]);
	ini_write_real("Run", "floor" + string(i) + "-" + string(FLOOR_VALUES.VISITED), global.floor[i,FLOOR_VALUES.VISITED]);
	}
	for(i = 0; i <= 39; i++) {
	    ini_write_real("Run", "A" + string(i), global.A[i]);
	    ini_write_real("Run", "B" + string(i), global.B[i]);
	    ini_write_real("Run", "C" + string(i), global.C[i]);
	    ini_write_real("Run", "D" + string(i), global.D[i]);
	    ini_write_real("Run", "E" + string(i), global.E[i]);
	    ini_write_real("Run", "F" + string(i), global.F[i]);
	    ini_write_real("Run", "G" + string(i), global.G[i]);
	    ini_write_real("Run", "H" + string(i), global.H[i]);
		ini_write_real("Run", "I" + string(i), global.I[i]);
	    ini_write_real("Run", "J" + string(i), global.J[i]);
	    ini_write_real("Run", "K" + string(i), global.K[i]);
		ini_write_real("Run", "L" + string(i), global.L[i]);
	    ini_write_real("Run", "M" + string(i), global.M[i]);
		ini_write_real("Run", "N" + string(i), global.N[i]);
		ini_write_real("Run", "OA" + string(i), global.OA[i]);
		ini_write_real("Run", "OB" + string(i), global.OB[i]);
		ini_write_real("Run", "OC" + string(i), global.OC[i]);
		ini_write_real("Run", "P" + string(i), global.P[i]);
		ini_write_real("Run", "S" + string(i), global.S[i]);
	    ini_write_real("Run", "Q" + string(i), global.Q[i]);
		ini_write_real("Run", "R" + string(i), global.R[i]);
		ini_write_real("Run", "T" + string(i), global.T[i]);
		ini_write_real("Run", "U" + string(i), global.U[i]);
		ini_write_real("Run", "V" + string(i), global.V[i]);
		ini_write_real("Run", "W" + string(i), global.W[i]);
		ini_write_real("Run", "XA" + string(i), global.XA[i]);
		ini_write_real("Run", "XB" + string(i), global.XB[i]);
		ini_write_real("Run", "XC" + string(i), global.XC[i]);
    
	    //ini_write_real("Run", "recollectionA" + string(i), global.recollectionA[i]);
	}
	
	// Item Pools
	var aa = 0;
	var bb = 0;
	var cc = 0;
	var dd = 0;
	var ee = 0;
	var ff = 0;
	var pools = scr_Get_Item_Pools(false)
	for(j = 0; j < array_length(pools); j++) {
		var pool = pools[j];
		var psize = ds_list_size(pool);
		//var psize = array_length(pool);
		for(i = 0; i < psize; i++) {
			var it = ds_list_find_value(pool, i);
			//var it = pool[i]
			if it = "A00" || it = "B00" || it = "C00" || it = "D00" || it = "E00" || it = "F00" {
				if it = "A00" {
					aa++;
					ini_write_real("Run", "Pool" + string(it), aa);
				}
				if it = "B00" {
					bb++;
					ini_write_real("Run", "Pool" + string(it), bb);
				}
				if it = "C00" {
					cc++;
					ini_write_real("Run", "Pool" + string(it), cc);
				}
				if it = "D00" {
					dd++;
					ini_write_real("Run", "Pool" + string(it), dd);
				}
				if it = "E00" {
					ee++;
					ini_write_real("Run", "Pool" + string(it), ee);
				}
				if it = "F00" {
					ff++;
					ini_write_real("Run", "Pool" + string(it), ff);
				}
				continue;
			}
			ini_write_real("Run", "Pool" + string(it), 1);
		}
	}
	
	// Item Variables
	

	
	ini_write_real("Run", "clarityBomb", global.clarityBomb);
	ini_write_real("Run", "OC4Debuff", global.OC4Debuff);
	ini_write_real("Run", "downwardSpiralBoost", global.downwardSpiralBoost);
	ini_write_real("Run", "B06HeartConversions", global.B06HeartConversions);
	
	ini_write_string("Run", "OA5rooms", string_replace_all(json_stringify(global.OA5rooms), "\"", "'"));
	ini_write_string("Run", "weapon", string_replace_all(json_stringify(Soul_Weapons_Control.weapon), "\"", "'"));
	ini_write_string("Run", "heart", string_replace_all(json_stringify(Soul_Hearts_Control.heart), "\"", "'"));
	
	//var _heart_stats = Soul_Hearts_Control.current_heart_stats;
	//ini_write_string("Run", "heart_stats", string_replace_all(json_stringify(_heart_stats), "\"", "'"));
	
	ini_write_string("Run", "items", string_replace_all(json_stringify(global.items), "\"", "'"));
	
	ini_write_string("Run", "soul_field_queue", string_replace_all(json_stringify(global.soul_field_queue), "\"", "'"));
	//}
	
	
	
	ini_close();
	
	scr_copy_backup_to_save(_save_file, _backup_save_file)



}
