function scr_Hard_Coded_Item_Stats(itemVal, items_to_add = 1, reload = false) {
	
	var recoGroup = string_letters(itemVal);

	// Applied every time (including reload)
	switch (itemVal) {
		case "A01":
			global.soulpoweradd += 3;
			obj_Soul_Parent.spoweradd += 3;
		break;
		case "A02":
			global.soularmourpierce += 30;
			obj_Soul_Parent.sarmourpierce += 30;
		break;
		case "A03":
			global.soulpowerfactor += 1.5;
			obj_Soul_Parent.spowerfactor += 1.5;
		break;
		case "A04":
			global.soulshotpierce += 1;
			obj_Soul_Parent.sshotpierce += 1;
			global.soulpoweradd += 1;
			obj_Soul_Parent.spoweradd += 1;
		break;
		case "A06":
			global.soulshotknockback += 10;
			obj_Soul_Parent.sshotknockback += 10;
			global.soulshotspeed += 3;
			obj_Soul_Parent.sshotspeed += 3;
		break;
		case "A08":
			global.soulpowerfactor += 2.5;
			obj_Soul_Parent.spowerfactor += 2.5;
			global.soulshotlifefactor = ((global.soulshotlifefactor + 10) / 1.3) - 10;
			obj_Soul_Parent.sshotlifefactor = ((obj_Soul_Parent.sshotlifefactor + 10) / 1.3) - 10;
		break;
		case "A09":
			global.soulshotsizefactor += 0.33;
			obj_Soul_Parent.sshotsizefactor += 0.33;
			global.soulpowerfactor += 1;
			obj_Soul_Parent.spowerfactor += 1;
		break;
		case "A10":
			global.soulcritadd += 2;
			obj_Soul_Parent.scritadd += 2;
			global.soulcritaddchance += 7.5;
			obj_Soul_Parent.scritaddchance += 7.5;
		break;
		case "A12":
			global.soulenergyconservationfactor += 0.1;
			obj_Soul_Parent.senergyconservationfactor += 0.1;
			global.soulpowerfactor += 1;
			obj_Soul_Parent.spowerfactor += 1;
		break;
		case "A13":
			global.soulpoweradd += 1;
			obj_Soul_Parent.spoweradd += 1;
			global.soulpowerfactor += 1;
			obj_Soul_Parent.spowerfactor += 1;
		break;
    
		case "B01":
			global.soulhpadd += 6;
			obj_Soul_Parent.shpadd += 6;
			if !reload {
				var _i;
				var _max = array_length(Soul_Hearts_Control.heart);

				for(_i = 0; _i < _max; _i++) {
					Soul_Hearts_Control.heart[_i].health += 6;
					Soul_Hearts_Control.heart[_i].max_health += 6;
				}
			}
		break;
		case "B02":
			global.souldefenseadd += 2;
			obj_Soul_Parent.sdefenseadd += 2;
		break;
		case "B04":
			global.soulhpadd += 2;
			obj_Soul_Parent.shpadd += 2;
			if !reload {
				var _i;
				var _max = array_length(Soul_Hearts_Control.heart);

				for(_i = 0; _i < _max; _i++) {
					Soul_Hearts_Control.heart[_i].survival_hits++;
					Soul_Hearts_Control.heart[_i].max_survival_hits++;
					
					Soul_Hearts_Control.heart[_i].health += 2;
					Soul_Hearts_Control.heart[_i].max_health += 2;
				}
			}
		break;
		case "B06":
			global.soulheartboost += 0.4;
			obj_Soul_Parent.sheartboost += 0.4;
			var _heart_stats = Soul_Hearts_Control.current_heart_stats;
			
			scr_Modify_Soul_Stats_From_Heart(_heart_stats, 0.4);
			
			if !reload {
				global.B06HeartConversions += 1;
			}
		break;
		case "B08":
			global.soulhpadd += 2;
			obj_Soul_Parent.shpadd += 2;
			if !reload {
				var _i;
				var _max = array_length(Soul_Hearts_Control.heart);

				for(_i = 0; _i < _max; _i++) {
					Soul_Hearts_Control.heart[_i].health += 2;
					Soul_Hearts_Control.heart[_i].max_health += 2;
				}
			}
		break;
		case "B13":
			global.soulhpadd += 4;
			obj_Soul_Parent.shpadd += 4;
			global.soulhealthregenadd += 5;
			obj_Soul_Parent.shealthregenadd += 5;
			if !reload {
				var _i;
				var _max = array_length(Soul_Hearts_Control.heart);

				for(_i = 0; _i < _max; _i++) {
					Soul_Hearts_Control.heart[_i].health += 4;
					Soul_Hearts_Control.heart[_i].max_health += 4;
				}
			}
		break;
		case "C02":
			global.soulmaxenergy += 100;
			obj_Soul_Parent.smaxenergy += 100;
		break;
		case "C03":
			global.soulenergyregenfactor += 3;
			obj_Soul_Parent.senergyregenfactor += 3;
		break;
		case "C04":
			global.soulenergyconservation += 3;
			obj_Soul_Parent.senergyconservation += 3;
		break;
		case "C13":
			global.soulmaxenergy += 50;
			obj_Soul_Parent.smaxenergy += 50;
			global.soulenergyregenfactor += 1.5;
			obj_Soul_Parent.senergyregenfactor += 1.5;
		break;

		case "D01":
			global.soulmovementfactor += 5;
			obj_Soul_Parent.smovementfactor += 5;
			global.soulshotspeed += 5;
			obj_Soul_Parent.sshotspeed += 5;
		break;
		case "D02":
			global.souldelayconservationfactor += 0.25;
			obj_Soul_Parent.sdelayconservationfactor += 0.25;
		break;
		case "D04":
			global.souldelayconservation += 3;
			obj_Soul_Parent.sdelayconservation += 3;
		break;
		case "D08":
			global.souldelayconservationfactor += 0.45;
			obj_Soul_Parent.sdelayconservationfactor += 0.45;
			global.soulaccuracy = global.soulaccuracy * 0.5;
			obj_Soul_Parent.saccuracy = obj_Soul_Parent.saccuracy * 0.5;
		break;
		case "D09":
			global.soulshotamountaddchance += 20;
			obj_Soul_Parent.sshotamountaddchance += 20;
		break;
		case "D13":
			global.soulmovementfactor += 2;
			obj_Soul_Parent.smovementfactor += 2;
			global.souldelayconservationfactor += 0.2;
			obj_Soul_Parent.sdelayconservationfactor += 0.2;
		break;
		case "D14":
			global.soulmovementfactor += 3;
			obj_Soul_Parent.smovementfactor += 3;
		break;

		case "E01":
			global.soulenergyconservationfactor += 0.3;
			obj_Soul_Parent.senergyconservationfactor += 0.3;
		break;
		case "E02":
			global.teleportenergyconservationfactor += 0.33;
			obj_Soul_Parent.tenergyconservationfactor += 0.33;
			global.teleportdelayconservationfactor += 0.33;
			obj_Soul_Parent.tdelayconservationfactor += 0.33;
		break;
		case "E03":
			global.soulaccuracy += min(global.soulaccuracy, 1);
			obj_Soul_Parent.saccuracy += min(obj_Soul_Parent.saccuracy, 1);
			global.soulshotspeed += 2;
			obj_Soul_Parent.sshotspeed += 2;
			global.soulenergyconservationfactor += 0.15;
			obj_Soul_Parent.senergyconservationfactor += 0.15;
		break;
		case "E04":
			global.teleportboost += 0.5;
		break;
		case "E05":
			global.soulshotlifefactor += 10;
			obj_Soul_Parent.sshotlifefactor += 10;
		break;
		case "E12":
			global.teleportenergyconservationfactor += 0.3;
			obj_Soul_Parent.tenergyconservationfactor += 0.3;
			global.soulenergyconservationfactor += 0.2;
			obj_Soul_Parent.senergyconservationfactor += 0.2;
		break;

		case "F00":
			if !reload {
				global.soulstate += 8;
				obj_Soul_Parent.sstate += 8;
				global.soul_xp_threshold_mult = 1;
				scr_Soul_Level_Up_Threshold_Set();
			}
			global.staFields++;
		break;
		case "F01":
			global.soulstategainfactor += 0.4;
		break;
		case "F02":
			global.soulstatedrainslow += 0.4;
		break;
		case "F04":
			global.soulstateformboost += 0.25;
		break;
		case "F09":
			global.soulstateteleportfactor += 0.5;
			global.teleportboost += 0.25;
			global.soulstatedrainslow += 0.2;
		break;
		case "F10":
			global.soulstateformboost += 0.6;
			global.soulstatedrainrate -= 0.2;
		break;

		case "N01":
			global.extraitems += 1;
		break;

		case "OA01":
			global.extraitems += 1;
			global.extrarecalls += 1;
		break;

		case "OB01":
			global.soulhealthregenadd += 10;
			obj_Soul_Parent.shealthregenadd += 10;
			global.soulenergyregenfactor += 2.5;
		break;
		case "OB02":
			global.souldelayconservationfactor += 0.4;
			obj_Soul_Parent.sdelayconservationfactor += 0.4;
			global.soulenergyconservation += 5;
			obj_Soul_Parent.senergyconservation += 5;
		break;

		case "OC01":
			global.souldelayconservationfactor += 0.25;
			obj_Soul_Parent.sdelayconservationfactor += 0.25;
			global.souldefenseadd += 1;
			obj_Soul_Parent.sdefenseadd += 1;
			global.bossfireratefactor += 0.15;
			global.soulshotlifefactor -= 2.5;
			obj_Soul_Parent.sshotlifefactor -= 2.5;
			global.soulshotspeed += 1;
			obj_Soul_Parent.sshotspeed += 1;
		break;
		case "OC04":
			global.soulpowerfactor += 3;
			obj_Soul_Parent.spowerfactor += 3;
			global.soulshotsizefactor += 0.2;
			obj_Soul_Parent.sshotsizefactor += 0.2;
			global.soulsize += 0.2;
			obj_Soul_Parent.ssize += 0.2;
		break;

		case "P10":
			global.soulshotlifefactor += 5;
			obj_Soul_Parent.sshotlifefactor += 5;
			global.soulshotspeed -= 2;
			obj_Soul_Parent.sshotspeed -= 2;
			if !reload {
				global.soulbliss += 2;
			}
		break;
		case "P11":
			if !instance_exists(obj_Photographic_Memory) {
				instance_create_depth(x, y, depth, obj_Photographic_Memory);
			}
		break;

		case "Q04":
			global.soulshotlifefactor += 10;
			obj_Soul_Parent.sshotlifefactor += 10;
		break;

		case "S05":
			if !reload {
				global.soulparanoia += 2;
				global.soulassurance += 2;
			}
			scr_S05();
		break;

		case "U06":
			global.souldelayconservationfactor += 1.5;
			obj_Soul_Parent.sdelayconservationfactor += 1.5;
			global.soulaccuracy = global.soulaccuracy * 0.8;
			obj_Soul_Parent.saccuracy = obj_Soul_Parent.saccuracy * 0.8;
			global.soulpowerfactor -= 4;
			obj_Soul_Parent.spowerfactor -= 4;
			global.soulenergyconservationfactor += 0.4;
			obj_Soul_Parent.senergyconservationfactor += 0.4;
			global.soulshotsizefactor -= 0.2;
			obj_Soul_Parent.sshotsizefactor -= 0.2;
		break;

		case "XA01":
			global.soulpowerfactor += 2;
			obj_Soul_Parent.spowerfactor += 2;
			global.bossdamagefactor += 0.3;
			global.soulaccuracy = global.soulaccuracy * 0.6;
			obj_Soul_Parent.saccuracy = obj_Soul_Parent.saccuracy * 0.6;
		break;

		case "XB01":
			global.soulaccuracy = global.soulaccuracy * 0.5;
			obj_Soul_Parent.saccuracy = obj_Soul_Parent.saccuracy * 0.5;
			global.souldelayconservationfactor += 0.25;
			obj_Soul_Parent.sdelayconservationfactor += 0.25;
			global.bossaccuracyfactor -= 0.5;
			global.bossfireratefactor += 0.25;
		break;
		case "XB04":
			global.soulmovementfactor += 2;
			obj_Soul_Parent.smovementfactor += 2;
			global.souldelayconservationfactor += 0.2;
			obj_Soul_Parent.sdelayconservationfactor += 0.2;
			global.soulshotspeed += 3;
			obj_Soul_Parent.sshotspeed += 3;
		break;

		case "XC01":
			global.soulpowerfactor += 2;
			obj_Soul_Parent.spowerfactor += 2;
			global.bossdamagefactor += 0.3;
			global.bossdifficultyadd += 2;
			global.gamedarknessadd += 0.1;
			
			scr_Boss_Setup_Again();
		break;
	}


	// Only applied when the item is first obtained (not on reload)
	if !reload {

		switch (itemVal) {
			// Stat fields
			case "A00":
				global.soulstrength += 8;
				obj_Soul_Parent.sstrength += 8;
				global.soul_xp_threshold_mult = 1;
				scr_Soul_Level_Up_Threshold_Set();
			break;
			case "B00":
				global.soulvitality += 8;
				obj_Soul_Parent.svitality += 8;
				global.soul_xp_threshold_mult = 1;
				scr_Soul_Level_Up_Threshold_Set();
			break;
			case "C00":
				global.soulessence += 8;
				obj_Soul_Parent.sessence += 8;
				global.soul_xp_threshold_mult = 1;
				scr_Soul_Level_Up_Threshold_Set();
			break;
			case "D00":
				global.souldexterity += 8;
				obj_Soul_Parent.sdexterity += 8;
				global.soul_xp_threshold_mult = 1;
				scr_Soul_Level_Up_Threshold_Set();
			break;
			case "E00":
				global.soulperception += 8;
				obj_Soul_Parent.sperception += 8;
				global.soul_xp_threshold_mult = 1;
				scr_Soul_Level_Up_Threshold_Set();
			break;

			// Hearts
			case "H01": scr_Add_New_Heart(HEART_TYPE.NORMAL, 20); break;
			case "H02": scr_Add_New_Heart(HEART_TYPE.MINI, 20); break;
			case "H03": scr_Add_New_Heart(HEART_TYPE.SURVIVOR, 20, undefined, 2); break;
			case "H04": scr_Add_New_Heart(HEART_TYPE.JUMBO, 40); break;
			case "H05": scr_Add_New_Heart(HEART_TYPE.MECHANICAL, 20); break;
			case "H06": scr_Add_New_Heart(HEART_TYPE.UNDYING, 10); break;
			case "H07": scr_Add_New_Heart(HEART_TYPE.FART, 20); break;
			case "H08": scr_Add_New_Heart(HEART_TYPE.SPIKE, 20); break;
			case "H09": scr_Add_New_Heart(HEART_TYPE.BLEEDING, 20); break;
			case "H10": scr_Add_New_Heart(HEART_TYPE.MAGICIAN, 20); break;
			case "H11": scr_Add_New_Heart(HEART_TYPE.ROCKET, 20); break;
			case "H12": scr_Add_New_Heart(HEART_TYPE.LIGHTNING, 20); break;
			case "H13": scr_Add_New_Heart(HEART_TYPE.SCALEY, 20); break;
			case "H14": scr_Add_New_Heart(HEART_TYPE.BEAST, 25); break;
			case "H15": scr_Add_New_Heart(HEART_TYPE.RUBBER, 20); break;
			case "H16": scr_Add_New_Heart(HEART_TYPE.JELLO, 20); break;
			case "H17": scr_Add_New_Heart(HEART_TYPE.SOAPY, 20); break;

			// Heart + stat
			case "J01":
				scr_Add_New_Heart(HEART_TYPE.NORMAL, 20);
				global.soulstrength += 4;
				obj_Soul_Parent.sstrength += 4;
			break;
			case "J02":
				scr_Add_New_Heart(HEART_TYPE.NORMAL, 20);
				global.soulvitality += 4;
				obj_Soul_Parent.svitality += 4;
			break;
			case "J03":
				scr_Add_New_Heart(HEART_TYPE.NORMAL, 20);
				global.soulessence += 4;
				obj_Soul_Parent.sessence += 4;
			break;
			case "J04":
				scr_Add_New_Heart(HEART_TYPE.NORMAL, 20);
				global.souldexterity += 4;
				obj_Soul_Parent.sdexterity += 4;
			break;
			case "J05":
				scr_Add_New_Heart(HEART_TYPE.NORMAL, 20);
				global.soulperception += 4;
				obj_Soul_Parent.sperception += 4;
			break;
			case "J06":
				scr_Add_New_Heart(HEART_TYPE.NORMAL, 20);
				global.soulstate += 4;
				obj_Soul_Parent.sstate += 4;
			break;
			case "J07":
			case "J08":
				scr_Add_New_Heart(HEART_TYPE.NORMAL, 20);
			break;

			// Chapter-scaled stat ups
			case "K03":
				global.soulstrength += 2 * global.currentchapter;
				obj_Soul_Parent.sstrength += 2 * global.currentchapter;
				repeat(global.currentchapter) {
					scr_Stat_Up_Indication(1, false);
				}
			break;
			case "K04":
				global.soulvitality += 2 * global.currentchapter;
				obj_Soul_Parent.svitality += 2 * global.currentchapter;
				repeat(global.currentchapter) {
					scr_Stat_Up_Indication(2, false);
				}
			break;
			case "K05":
				global.soulessence += 2 * global.currentchapter;
				obj_Soul_Parent.sessence += 2 * global.currentchapter;
				repeat(global.currentchapter) {
					scr_Stat_Up_Indication(3, false);
				}
			break;
			case "K06":
				global.souldexterity += 2 * global.currentchapter;
				obj_Soul_Parent.sdexterity += 2 * global.currentchapter;
				repeat(global.currentchapter) {
					scr_Stat_Up_Indication(4, false);
				}
			break;
			case "K07":
				global.soulperception += 2 * global.currentchapter;
				obj_Soul_Parent.sperception += 2 * global.currentchapter;
				repeat(global.currentchapter) {
					scr_Stat_Up_Indication(5, false);
				}
			break;
			case "K08":
				global.soulstate += 2 * global.currentchapter;
				obj_Soul_Parent.sstate += 2 * global.currentchapter;
				repeat(global.currentchapter) {
					scr_Stat_Up_Indication(6, false);
				}
			break;

			case "L02":
				global.weaponslots++;
				scr_N03();
				if instance_exists(Soul_Weapons_Control) {
					scr_Weapon_Slot_Info_Update(Soul_Weapons_Control.weapon_slot_info);
				}
			break;
			case "L03":
				global.Weap[global.currentweapon]++;
			break;

			// Familiars
			case "M01": scr_spawn_familar(x, y, obj_Wandering_Soul); break;
			case "M02": scr_spawn_familar(x, y, obj_Friendly_Figment); break;
			case "M03": scr_spawn_familar(x, y, obj_Fighter_Soul); break;
			case "M04": scr_spawn_familar(x, y, obj_Butt_Of_Jokes); break;
			case "M05": scr_spawn_familar(x, y, obj_Blaze_Soul); break;
			case "M06": scr_spawn_familar(x, y, obj_Flash_Cannon); break;
			case "M07": scr_spawn_familar(x, y, obj_Fuse_Soul); break;
			case "M08": scr_spawn_familar(x, y, obj_Healthy_Thoughts); break;
			case "M09": scr_spawn_familar(x, y, obj_Spike_Soul); break;
			case "M10": scr_spawn_familar(x, y, obj_Corporeal_Chum); break;
			case "M11": scr_spawn_familar(x, y, obj_Hungry_Soul); break;
			case "M12": scr_spawn_familar(x, y, obj_Troubling_Thingo); break;
			case "M13": scr_spawn_familar(x, y, obj_Copy_Cat_Soul); break;
			case "M14": scr_spawn_familar(x, y, obj_Explosive_Manifesto); break;
			case "M15": scr_spawn_familar(x, y, obj_Poisonous_Soul); break;
			case "M16": scr_spawn_familar(x, y, obj_Cognition); break;
			case "M17": scr_spawn_familar(x, y, obj_Bleeding_Soul); break;
			case "M18": scr_spawn_familar(x, y, obj_Bullet_Eater); break;
			case "M19": scr_spawn_familar(x, y, obj_Magican_Soul); break;
			case "M20": scr_spawn_familar(x, y, obj_Positive_Thoughts); break;
			case "M21": scr_spawn_familar(x, y, obj_Electro_Soul); break;
			case "M22": scr_spawn_familar(x, y, obj_Glum_Chum); break;
			case "M23": scr_spawn_familar(x, y, obj_Barrier_Soul); break;
			case "M24": scr_spawn_familar(x, y, obj_Mello_Jello); break;
			case "M25": scr_spawn_familar(x, y, obj_Rattlesoul); break;

			case "N04":
				scr_N04();
				if instance_exists(Soul_Weapons_Control) {
					scr_Weapon_Slot_Info_Update(Soul_Weapons_Control.weapon_slot_info);
				}
			break;

			case "OA05":
				scr_OA05_Setup();
			break;

			case "OC02":
				scr_Add_New_Heart(HEART_TYPE.SECURE, 20);
			break;

			case "P02":
				global.soulstrength += 2;
				global.soulvitality += 2;
				global.soulessence += 2;
				global.souldexterity += 2;
				global.soulperception += 2;
				global.soulstate += 2;
				
				global.soulhope += 4;
				global.souldespair += 4;
			break;
			case "P03":
			case "P09":
				global.soulloathing += 4;
			break;
			case "P04":
				global.soulparanoia += 4;
			break;

			// Recall spirits
			case "R01":
				global.soul_recall += 55;
				global.soul_xp += 55;
				global.souldespair += 4;
				scr_Boss_Setup_Again();
			break;
			case "R02":
				global.soul_recall += 45;
				global.soul_xp += 45;
				global.soulparanoia += 4;
			break;
			case "R03":
				global.soul_recall += 35;
				global.soul_xp += 35;
				global.soulloathing += 4;
				scr_Boss_Setup_Again();
			break;
			case "R04":
				global.soul_recall += 20;
				global.soul_xp += 20;
				global.soulassurance += 4;
				scr_Boss_Setup_Again();
			break;
			case "R05":
				global.soul_recall += 15;
				global.soul_xp += 15;
				global.soulbliss += 4;
				scr_Boss_Setup_Again();
			break;
			case "R06":
				global.soul_recall += 10;
				global.soul_xp += 10;
				global.soulhope += 4;
				scr_Boss_Setup_Again();
				break;

			case "S01":
				global.soulparanoia += 2;
			break;

			case "V01":
				global.soulstrength += 2;
				global.soulvitality += 2;
				global.soulessence += 2;
				global.souldexterity += 2;
				global.soulperception += 2;
				global.soulstate += 2;
			break;
			case "V02":
				global.soulhope += 4;
			break;
			case "V03":
				repeat(global.currentchapter) {
					scr_V03();
				}
			break;
			case "V05":
				global.soulparanoia += 6;
				global.soulassurance += 2;
				scr_Stat_Up_Indication(9, false);
				scr_Stat_Up_Indication(11, false);
				scr_Stat_Up_Indication(11, false);
				scr_Stat_Up_Indication(11, false);
			break;
			case "V09":
				global.soulloathing += 4;
			break;
		}

		// Emotion fields ("I" items)
		if recoGroup = "I" {
		
			var emNum = string_digits(itemVal);
			var spirNum = 1 + ((emNum - 1) mod 6);
			global.soul_xp_threshold_mult = 1.6;
			
			var _repeat_amt = 1;
            
            switch (spirNum) {
                case 2: global.soul_xp_threshold_mult = 1.3 break;
                case 3: global.soul_xp_threshold_mult = 1.1 break;
                case 4: _repeat_amt = 2 global.soul_xp_threshold_mult = 0.9 break;
                case 5: _repeat_amt = 2 global.soul_xp_threshold_mult = 0.75 break;
                case 6: _repeat_amt = 2 global.soul_xp_threshold_mult = 0.55 break;
            }
			scr_Soul_Level_Up_Threshold_Set();
		
			if emNum > 0 and emNum <= 6 {
				repeat(_repeat_amt) {
					global.soul_field_queue[array_length(global.soul_field_queue)] = "Strength";
				}
			}
			if emNum > 6 and emNum <= 12 {
				repeat(_repeat_amt) {
					global.soul_field_queue[array_length(global.soul_field_queue)] = "Vitality";
				}
			}
			if emNum > 12 and emNum <= 18 {
				repeat(_repeat_amt) {
					global.soul_field_queue[array_length(global.soul_field_queue)] = "Essence";
				}
			}
			if emNum > 18 and emNum <= 24 {
				repeat(_repeat_amt) {
					global.soul_field_queue[array_length(global.soul_field_queue)] = "Dexterity";
				}
			}
			if emNum > 24 and emNum <= 30 {
				repeat(_repeat_amt) {
					global.soul_field_queue[array_length(global.soul_field_queue)] = "Perception";
				}
			}
			if emNum > 30 and emNum <= 36 {
				repeat(_repeat_amt) {
					global.soul_field_queue[array_length(global.soul_field_queue)] = "State";
				}
			}
		

           switch (spirNum) {
               case 1: global.soulhope += 8 break;
               case 2: global.soulbliss += 8 break;
               case 3: global.soulassurance += 8 break;
               case 4: global.soulloathing += 8 scr_Boss_Setup_Again() break;
               case 5: global.soulparanoia += 8 break;
               case 6: global.souldespair += 8 scr_Boss_Setup_Again() break;
           }
		
		}
	}

}
