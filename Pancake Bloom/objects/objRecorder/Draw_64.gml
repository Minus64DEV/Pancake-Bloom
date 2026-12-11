draw_set_halign(fa_right)
draw_text(room_width-2, 2, timer)
draw_text(room_width-2, 20, "Time by now: "
+string_replace_all(string_format(hours, 4, 0), " ", "0")+":"
+string_replace_all(string_format(minutes, 2, 0), " ", "0")+":"
+string_replace_all(string_format(seconds, 2, 0), " ", "0"))