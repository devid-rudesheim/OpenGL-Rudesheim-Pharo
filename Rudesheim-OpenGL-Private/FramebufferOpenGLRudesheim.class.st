Class {
	#name : 'FramebufferOpenGLRudesheim',
	#superclass : 'HandleNativeOpenGLRudesheim',
	#instVars : [
		'colors',
		'depth',
		'extent'
	],
	#category : 'Rudesheim-OpenGL-Private-Objects',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Objects'
}

{ #category : 'namespace' }
FramebufferOpenGLRudesheim class >> Window [
	^ WindowFramebufferOpenGLRudesheim.
]

{ #category : 'instance creation' }
FramebufferOpenGLRudesheim class >> context: aContextOpenGLRudesheim
colors: aColorsSequenceableCollection
depth: aDepthSequenceableCollection [
	|
		attachments
		framebuffer
		attachmentBytes
		status
	|

	attachments := aColorsSequenceableCollection asArray , aDepthSequenceableCollection asArray.

	attachments isEmpty
		ifTrue:
		[
			Rudesheim OpenGL Native Error FramebufferIncomplete
				signal:	'nothing to draw into'.
		].

	(
		attachments
			collect:
			[ :each |
				each extent.
			]
	) asSet size = 1
		ifFalse:
		[
			Rudesheim OpenGL Native Error FramebufferIncomplete
				signal:	'the extents differ'.
		].

	aContextOpenGLRudesheim activate.

	aColorsSequenceableCollection size <= self maximumColorCount
		ifFalse:
		[
			Rudesheim OpenGL Native Error FramebufferIncomplete
				signal:	'too many colors'.
		].

	framebuffer := self basicNew.

	framebuffer
		setContext:	aContextOpenGLRudesheim
		name:
		(
			self
				generateName:
				[ :bytes |
					Rudesheim OpenGL Native Functions
						generateFramebuffers:	1
						into:	bytes.
				]
		).

	framebuffer
		setColors:	aColorsSequenceableCollection asArray
		depth:	aDepthSequenceableCollection asArray
		extent:	attachments first extent.

	Rudesheim OpenGL Native Functions
		bindFramebuffer:	36160
		name:	framebuffer name.

	attachmentBytes :=
		ByteArray
			new:	aColorsSequenceableCollection size * 4.

	aColorsSequenceableCollection
		withIndexDo:
		[ :each :index |
			Rudesheim OpenGL Native Functions
				framebufferTexture:	36160
				attachment:	36063 + index
				texture:	each name.

			attachmentBytes
				unsignedLongAt:	( index - 1 ) * 4 + 1
				put:	36063 + index.
		].

	aDepthSequenceableCollection
		do:
		[ :each |
			Rudesheim OpenGL Native Functions
				framebufferRenderbuffer:	36160
				attachment:	36096
				renderbuffer:	each name.
		].

	Rudesheim OpenGL Native Functions
		drawBuffers:	aColorsSequenceableCollection size
		attachments:	attachmentBytes.

	aColorsSequenceableCollection
		ifEmpty:
		[
			Rudesheim OpenGL Native Functions
				readBuffer:	0.
		].

	status :=
		Rudesheim OpenGL Native Functions
			checkFramebufferStatus:	36160.

	status = 36053
		ifFalse:
		[
			framebuffer releaseRudesheim.

			Rudesheim OpenGL Native Error FramebufferIncomplete
				signal:
					'status 0x' ,
					(
						status
							printStringBase:	16
					).
		].

	^ framebuffer.
]

{ #category : 'accessing' }
FramebufferOpenGLRudesheim class >> maximumColorCount [
	|
		bytes
	|

	bytes :=
		ByteArray
			new:	4.

	Rudesheim OpenGL Native Functions
		integer:	36063
		value:	bytes.

	^ bytes
		unsignedLongAt:	1.
]

{ #category : 'releasing' }
FramebufferOpenGLRudesheim class >> newDeletionOfName: aNameInteger [
	|
		bytes
	|

	bytes :=
		self
			bytesOfName:	aNameInteger.

	^
	[
		Rudesheim OpenGL Native Functions
			deleteFramebuffers:	1
			names:	bytes.
	].
]

{ #category : 'drawing' }
FramebufferOpenGLRudesheim >> bind [
	self context activate.

	self colors
		do:
		[ :each |
			each name.
		].

	self depth
		do:
		[ :each |
			each name.
		].

	Rudesheim OpenGL Native Functions
		bindFramebuffer:	36160
		name:	self name.

	Rudesheim OpenGL Native Functions
		viewportWidth:	self extent x
		height:	self extent y.
]

{ #category : 'drawing' }
FramebufferOpenGLRudesheim >> clearColor: aColor [
	self bind.

	Rudesheim OpenGL Native Functions
		clearColorRed:	aColor red
		green:	aColor green
		blue:	aColor blue
		alpha:	aColor alpha.

	Rudesheim OpenGL Native Functions
		clear:	16384.

	Rudesheim OpenGL Native Error DrawFailed shouldSucceed.
]

{ #category : 'drawing' }
FramebufferOpenGLRudesheim >> clearColor: aColor
depth: aDepthNumber [
	self bind.

	Rudesheim OpenGL Native Functions
		depthMask:	1.

	Rudesheim OpenGL Native Functions
		clearDepth:	aDepthNumber asFloat.

	Rudesheim OpenGL Native Functions
		clearColorRed:	aColor red
		green:	aColor green
		blue:	aColor blue
		alpha:	aColor alpha.

	Rudesheim OpenGL Native Functions
		clear:	16640.

	Rudesheim OpenGL Native Error DrawFailed shouldSucceed.
]

{ #category : 'accessing' }
FramebufferOpenGLRudesheim >> colors [
	^ colors.
]

{ #category : 'accessing' }
FramebufferOpenGLRudesheim >> depth [
	^ depth.
]

{ #category : 'drawing' }
FramebufferOpenGLRudesheim >> draw: aModeDrawModeOpenGLRudesheim
elements: anElementsObject
program: aDrawingProgramOpenGLRudesheim
arguments: anArgumentsSequenceableCollection
state: aDrawingRenderStateOpenGLRudesheim [
	self bind.
	aDrawingRenderStateOpenGLRudesheim apply.

	aDrawingProgramOpenGLRudesheim
		draw:	aModeDrawModeOpenGLRudesheim
		elements:	anElementsObject
		arguments:	anArgumentsSequenceableCollection.
]

{ #category : 'accessing' }
FramebufferOpenGLRudesheim >> extent [
	^ extent.
]

{ #category : 'reading' }
FramebufferOpenGLRudesheim >> readPixels [
	"red, green, blue and alpha of the first color, the bottom row first"
	|
		pixels
	|

	self bind.

	pixels :=
		ByteArray
			new:	self extent x * self extent y * 4.

	Rudesheim OpenGL Native Functions
		readPixelsWidth:	self extent x
		height:	self extent y
		into:	pixels.

	Rudesheim OpenGL Native Error FramebufferReadFailed shouldSucceed.
	^ pixels.
]

{ #category : 'initialization' }
FramebufferOpenGLRudesheim >> setColors: aColorsSequenceableCollection
depth: aDepthSequenceableCollection
extent: anExtentPoint [
	colors := aColorsSequenceableCollection.
	depth := aDepthSequenceableCollection.
	extent := anExtentPoint.
]
