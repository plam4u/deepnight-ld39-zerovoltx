class Lang {
	public static function init(id:String) {
	}

	public static inline function untranslated(str:Dynamic) : LocaleString {
		return new LocaleString(Std.string(str));
	}
}