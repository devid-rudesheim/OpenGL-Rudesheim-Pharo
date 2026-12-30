Class {
	#name : 'RenderbufferOpenGLRudesheim',
	#superclass : 'HandleNativeOpenGLRudesheim',
	#instVars : [
		'extent'
	],
	#category : 'Rudesheim-OpenGL-Private-Objects',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Objects'
}

{ #category : 'instance creation' }
RenderbufferOpenGLRudesheim class >> context: aContextOpenGLRudesheim
extent: anExtentPoint [
	|
		renderbuffer
	|

	aContextOpenGLRudesheim activate.
	renderbuffer := self basicNew.

	renderbuffer
		setContext:	aContextOpenGLRudesheim
		name:
		(
			self
				generateName:
				[ :bytes |
					Rudesheim OpenGL Native Functions
						generateRenderbuffers:	1
						into:	bytes.
				]
		).

	renderbuffer
		setExtent:	anExtentPoint.

	Rudesheim OpenGL Native Functions
		bindRenderbuffer:	36161
		name:	renderbuffer name.

	Rudesheim OpenGL Native Functions
		renderbufferStorage:	36161
		format:	33190
		width:	anExtentPoint x
		height:	anExtentPoint y.

	Rudesheim OpenGL Native Error FramebufferIncomplete shouldSucceed.
	^ renderbuffer.
]

{ #category : 'releasing' }
RenderbufferOpenGLRudesheim class >> newDeletionOfName: aNameInteger [
	|
		bytes
	|

	bytes :=
		self
			bytesOfName:	aNameInteger.

	^
	[
		Rudesheim OpenGL Native Functions
			deleteRenderbuffers:	1
			names:	bytes.
	].
]

{ #category : 'accessing' }
RenderbufferOpenGLRudesheim >> extent [
	^ extent.
]

{ #category : 'initialization' }
RenderbufferOpenGLRudesheim >> setExtent: anExtentPoint [
	extent := anExtentPoint.
]
