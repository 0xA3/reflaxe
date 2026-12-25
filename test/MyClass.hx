package;

@:native("MyNativeClass")
class MyClass {
	@:native("nativeMain")
	public static function main() {
		trace("Hello world.");

		var strLen = "string object".length;
		trace(strLen);

		untyped __testscript__("{0} *** {1}", 2 + 2, "Hello");
	}

	public static function testMod(): Int {
		return 0;
	}

	public static function testIfWithSideEffects(): Int {
		var value = 0;
		if(value == 0) {
			while(value < 3) value++;
		}
		if(value == 3) {
			for(i in 0...3) value += i;
		}
		if(value > 0) {
			value = 10;
		} else {
			value = 20;
		}
		return value;
	}

	public static function testContinue(): Int {
		var value = 0;
		for(i in 0...3) {
			if(i == 1) {
				value = 99;
				continue;
			}
			value++;
		}
		return value;
	}

	public static function testPureRemoved(): Int {
		var value = 1;
		value + 2;
		if(value == 1) {
			value + 3;
		}
		return value;
	}
}
