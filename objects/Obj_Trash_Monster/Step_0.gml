if (mon_health > 0)
{
    // Fight 1
    if (room == Fight_1)
    {
        if (mon_health <= 30 && roar_stage < 1)
        {
            audio_play_sound(Monster_Sound, 3, false);
            roar_stage = 1;
        }
        else if (mon_health <= 10 && roar_stage < 2)
        {
            audio_play_sound(Monster_Sound, 3, false);
            roar_stage = 2;
        }
    }

    // Fight 2
    if (room == Fight_2 or room == Fight_3)
    {
        if (mon_health <= 80 && roar_stage < 1)
        {
            audio_play_sound(Monster_Sound, 3, false);
            roar_stage = 1;
        }
        else if (mon_health <= 50 && roar_stage < 2)
        {
            audio_play_sound(Monster_Sound, 3, false);
            roar_stage = 2;
        }
        else if (mon_health <= 25 && roar_stage < 3)
        {
            audio_play_sound(Monster_Sound, 3, false);
            roar_stage = 3;
        }
    }
}