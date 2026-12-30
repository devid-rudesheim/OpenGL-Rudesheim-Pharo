Class {
	#name : 'WindowFramebufferOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
WindowFramebufferOpenGLRudesheimTest >> testExtent [
	"the offscreen context has no window framebuffer, so only its shape is checked"
	|
		target
	|

	target :=
		self context
			windowFramebufferExtent:	8 @ 6.

	self
		assert:	target extent
		equals:	8 @ 6.

	target releaseRudesheim.

	self
		assert:	target name
		equals:	0.
]
