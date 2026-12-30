Class {
	#name : 'WindowFramebufferOpenGLRudesheim',
	#superclass : 'FramebufferOpenGLRudesheim',
	#category : 'Rudesheim-OpenGL-Private-Objects',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Objects'
}

{ #category : 'instance creation' }
WindowFramebufferOpenGLRudesheim class >> context: aContextOpenGLRudesheim
extent: anExtentPoint [
	|
		framebuffer
	|

	framebuffer := self basicNew.

	framebuffer
		setContext:	aContextOpenGLRudesheim
		name:	0.

	framebuffer
		setColors:	#(  )
		depth:	#(  )
		extent:	anExtentPoint.

	^ framebuffer.
]

{ #category : 'releasing' }
WindowFramebufferOpenGLRudesheim >> releaseRudesheim [
	"the window owns its framebuffer"
]
