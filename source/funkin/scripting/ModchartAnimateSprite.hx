package funkin.scripting;

#if flxanimate
class ModchartAnimateSprite extends FlxAnimate
{
	public var animOffsets:Map<String, Array<Float>> = new Map<String, Array<Float>>();
	public var curAnimName:String = '';

	public function new(?x:Float = 0, ?y:Float = 0, ?path:String, ?settings:FlxAnimate.Settings)
	{
		super(x, y, null, settings);
		antialiasing = ClientPrefs.data.antialiasing;

		if (path != null)
		{
			try Paths.loadAnimateAtlas(this, path)
			catch(e:Dynamic) trace('Could not load atlas "$path": $e');
		}
	}

	public function addAnim(name:String, symbol:String, fps:Float = 24, loop:Bool = false, ?indices:Array<Int>, matX:Float = 0, matY:Float = 0)
	{
		if (indices != null && indices.length > 0)
			anim.addBySymbolIndices(name, symbol, indices, fps, loop, matX, matY);
		else
			anim.addBySymbol(name, symbol, fps, loop, matX, matY);
	}

	public function playAnim(name:String, forced:Bool = false, ?reverse:Bool = false, ?startFrame:Int = 0)
	{
		anim.play(name, forced, reverse, startFrame);
		curAnimName = name;

		if (animOffsets.exists(name))
		{
			var daOffset = animOffsets.get(name);
			offset.set(daOffset[0], daOffset[1]);
		}
	}

	public function addOffset(name:String, x:Float, y:Float)
	{
		animOffsets.set(name, [x, y]);
	}
}
#end
