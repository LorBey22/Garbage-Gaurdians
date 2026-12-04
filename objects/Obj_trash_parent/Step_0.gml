if (dragging)
{
    if (mouse_check_button(mb_left))
    {
		if (!global.explantion_up)
        {
		x = mouse_x + offset_x;
        y = mouse_y + offset_y;
		}
    }
    else
    {
        dragging = false;

        if (place_meeting(x, y, Obj_trash_bin))
        {
            if (!global.game_won)
            {
                // Reduce monster health for a correctly sorted item
                if (instance_exists(Obj_Trash_Monster))
                {
                    with (Obj_Trash_Monster)
                    {
                        mon_health -= 10;

                        if (mon_health <= 0)
                        {
                            mon_health = 0;
                            global.game_won = true;
                            instance_destroy();
							//room_goto_next()
                        }
                    }
                }
			}
			// Spawn a new random trash item if the monster is alive
			if (!global.game_won and room == Fight_1)
			{
				var trash_choice = choose(
					Obj_candy_wrapper,
				    Obj_Chip_Bag,
					Obj_Styrofoam_Cup,
					Obj_Used_Tissue
				);

				instance_create_layer(
					650,
					125,
					"Trash_Instances",
					trash_choice
				);
				global.trash_sorted += 1
				global.trash_picked = trash_choice
					//global.show_tutorial = false
			}
			else if (!global.game_won and room == Fight_2)
			{
				var trash_choice = choose(
					Obj_candy_wrapper,
				    Obj_Chip_Bag,
					Obj_Styrofoam_Cup,
					Obj_Used_Tissue,
					Obj_Can,
					Obj_Cardboard_Box,
					Obj_Glass_Bottle,
					Obj_Newspaper,
					Obj_Platic_Bottle
				);
				
				instance_create_layer(
					650,
					125,
					"Trash_Instances",
					trash_choice
				);
				global.trash_sorted += 1	
				global.trash_picked = trash_choice
			}
			else if (!global.game_won and room == Fight_3)
			{
				var trash_choice = choose(
					Obj_candy_wrapper,
				    Obj_Chip_Bag,
					Obj_Styrofoam_Cup,
					Obj_Used_Tissue,
					Obj_Can,
					Obj_Cardboard_Box,
					Obj_Glass_Bottle,
					Obj_Newspaper,
					Obj_Platic_Bottle,
					Obj_Apple_Core,
					Obj_Potato_Skins,
					Obj_Banana_Peel,
					Obj_Egg_Shell,
					Obj_Garden_Weeds
				);
				
				instance_create_layer(
					650,
					125,
					"Trash_Instances",
					trash_choice
				);
				global.trash_sorted += 1
				global.trash_picked = trash_choice
			}
			// Remove the item that was sorted
			audio_play_sound(Trash_Sound,2,false)
			instance_destroy();
		}
        else if (place_meeting(x, y, Obj_recycling_bin))
        {
			

            if (!global.game_won)
            {
				// Increases monster health for a incorrectly sorted item
                if (instance_exists(Obj_Trash_Monster))
                {
                    with (Obj_Trash_Monster)
                    {
                        mon_health += 5;
						
						if mon_health >= 100
						{
							mon_health = 100;
						}
						

                        if (mon_health <= 0)
                        {
                            mon_health = 0;
                            global.game_won = true;
                            instance_destroy();
							room_goto_next()
                        }
                    }
                }
				//Add explanation exit button
					instance_create_layer
					(
					640,610,
					"Diagram_Instance",
					Obj_Explanation_Button
					)
					///Wrong Answer Explanation
					instance_create_layer
					(
					640,400,
					"Diagram_Instance",
					Obj_Explanation
					)				
		
			}
			//instance_destroy();
			// Spawn a new random trash item if the monster is alive	
			if (!global.game_won and room == Fight_2)
			{

				var trash_choice = choose(
					Obj_candy_wrapper,
				    Obj_Chip_Bag,
					Obj_Styrofoam_Cup,
					Obj_Used_Tissue,
					Obj_Can,
					Obj_Cardboard_Box,
					Obj_Glass_Bottle,
					Obj_Newspaper,
					Obj_Platic_Bottle
				);

				instance_create_layer(
					650,
					125,
					"Trash_Instances",
					trash_choice
				);
				global.trash_sorted += 1
				global.trash_picked = trash_choice
			}
			else if (!global.game_won and room == Fight_3)
			{
				var trash_choice = choose(
					Obj_candy_wrapper,
				    Obj_Chip_Bag,
					Obj_Styrofoam_Cup,
					Obj_Used_Tissue,
					Obj_Can,
					Obj_Cardboard_Box,
					Obj_Glass_Bottle,
					Obj_Newspaper,
					Obj_Platic_Bottle,
					Obj_Apple_Core,
					Obj_Potato_Skins,
					Obj_Banana_Peel,
					Obj_Egg_Shell,
					Obj_Garden_Weeds
				);
				
				instance_create_layer(
					650,
					125,
					"Trash_Instances",
					trash_choice
				);
				global.trash_sorted += 1
				global.trash_picked = trash_choice
			}
			audio_play_sound(Trash_Sound,2,false)
			instance_destroy();
		}
		else if (place_meeting(x, y, Obj_compost_bin))
        {
            if (!global.game_won)
            {
				// Increases monster health for a incorrectly sorted item
                if (instance_exists(Obj_Trash_Monster))
                {
                    with (Obj_Trash_Monster)
                    {
                        mon_health += 5;
						
						if mon_health > 100
						{
							mon_health = 100;
						}
						

                        if (mon_health <= 0)
                        {
                            mon_health = 0;
                            global.game_won = true;
                            instance_destroy();
							room_goto_next()
                        }
                    }
					//explantion for wrong answer
					instance_create_layer
					(
					640,610,
					"Diagram_Instance",
					Obj_Explanation_Button
					)
					///Wrong Answer Explanation
					instance_create_layer
					(
					640,400,
					"Diagram_Instance",
					Obj_Explanation
					)
                }
		
			}
			audio_play_sound(Trash_Sound,2,false)
			instance_destroy();
			// Spawn a new random trash item if the monster is alive
			if (!global.game_won and room == Fight_3)
			{
				var trash_choice = choose(
					Obj_candy_wrapper,
				    Obj_Chip_Bag,
					Obj_Styrofoam_Cup,
					Obj_Used_Tissue,
					Obj_Can,
					Obj_Cardboard_Box,
					Obj_Glass_Bottle,
					Obj_Newspaper,
					Obj_Platic_Bottle,
					Obj_Apple_Core,
					Obj_Potato_Skins,
					Obj_Banana_Peel,
					Obj_Egg_Shell,
					Obj_Garden_Weeds
				);
				
				instance_create_layer(
					650,
					125,
					"Trash_Instances",
					trash_choice
				);
				global.trash_sorted += 1
				global.trash_picked = trash_choice
			}
		
		}
    }

}