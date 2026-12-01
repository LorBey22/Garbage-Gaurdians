audio_play_sound(Button_Click,2,false)
if room == Fight_3 and global.fight_three_done == true
{
	room_goto(End_Room)
}


else
{
	room_goto(Level_Select)
}
