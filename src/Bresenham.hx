class Bresenham {
	/**
	 * Check whether for a given line, a condition holds. Returns `false` if at any time the condition fails. Otherwise, returns `true`.
	 *
	 * This can be used to check for line of sight for example, or whether the line intersects a specific tile.
	 *
	 * This function does diagonal jumps.
	 *
	 * @param x0 Start x coordinate
	 * @param y0 Start y coordinate
	 * @param x1 End x coordinate
	 * @param y1 End y coordinate
	 * @param rayCanPass A condition checked for each tile. If this returns `false`, the whole function returns `false`.
	 * @return Bool Only `true` if for the whole line `rayCanPass` returned `true` as well, otherwise `false`.
	 */
	public static inline function checkThinLine(x0:Int, y0:Int, x1:Int, y1:Int, rayCanPass:Int->Int->Bool) : Bool {
		if (!rayCanPass(x0, y0) || !rayCanPass(x1, y1)) {
			return false;
		} else {
			var swapXY = M.iabs(y1 - y0) > M.iabs(x1 - x0);
			var tmp : Int;
			if (swapXY) {
				// swap x and y
				tmp = x0; x0 = y0; y0 = tmp;
				tmp = x1; x1 = y1; y1 = tmp;
			}
			if (x0 > x1) {
				// make sure x0 < x1
				tmp = x0; x0 = x1; x1 = tmp;
				tmp = y0; y0 = y1; y1 = tmp;
			}
			var deltax = x1 - x0;
			var deltay = M.iabs(y1 - y0);
			var error = M.floor(deltax / 2);
			var y = y0;
			var ystep = if (y0 < y1) 1 else -1;
			var valid = true;

			for (x in x0...x1 + 1) {
				if (swapXY && !rayCanPass(y, x) || !swapXY && !rayCanPass(x, y)) {
					valid = false;
					break;
				}
				error -= deltay;
				if (error < 0) {
					y += ystep;
					error = error + deltax;
				}
			}
			return valid;
		}
	}
}
