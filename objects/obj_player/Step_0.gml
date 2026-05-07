//get input
rightkey = keyboard_check(vk_right);
leftkey = keyboard_check(vk_left);

// move
	movedir = rightkey - leftkey;


	//get spd
	xspd = movedir * movespd;

	//x coll
	var _subpix = .5;
	if place_meeting(x + xspd, y, obj_wall)
	{
		var _pixcheck = _subpix * sign(xspd);
		while !place_meeting(x + _pixcheck, y, obj_wall)
		{
			x += _pixcheck;
		}
	
		xspd = 0;
	}


	//movex
	x += xspd;

