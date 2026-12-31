use framework "AppKit"
use scripting additions
on run argv
	set ca to current application
	set nsapp to ca's NSApplication's sharedApplication()
	nsapp's setActivationPolicy:1
	set lbl to ca's NSTextField's labelWithString:(item 1 of argv)
	lbl's setFont:(ca's NSFont's systemFontOfSize:14 weight:0.23)
	lbl's sizeToFit()
	set lw to (lbl's fittingSize())'s width as real
	set lh to (lbl's fittingSize())'s height as real
	set {w, h} to {lw + 40, 40}
	set vf to ca's NSScreen's mainScreen()'s visibleFrame()
	set x to (ca's NSMidX(vf)) - w / 2
	set y to (ca's NSMinY(vf)) + 80
	set win to ca's NSPanel's alloc()'s initWithContentRect:{{x, y}, {w, h}} styleMask:128 backing:2 defer:false
	win's setLevel:25
	win's setOpaque:false
	win's setBackgroundColor:(ca's NSColor's clearColor())
	win's setIgnoresMouseEvents:true
	win's setHidesOnDeactivate:false
	win's setCollectionBehavior:257
	set fx to ca's NSVisualEffectView's alloc()'s initWithFrame:{{0, 0}, {w, h}}
	fx's setMaterial:13
	fx's setState:1
	fx's setWantsLayer:true
	fx's layer()'s setCornerRadius:(h / 2)
	fx's layer()'s setMasksToBounds:true
	lbl's setFrame:{{20, (h - lh) / 2}, {lw, lh}}
	fx's addSubview:lbl
	win's setContentView:fx
	win's orderFrontRegardless()
	ca's NSRunLoop's currentRunLoop()'s runUntilDate:(ca's NSDate's dateWithTimeIntervalSinceNow:1.3)
	win's orderOut:(missing value)
end run
