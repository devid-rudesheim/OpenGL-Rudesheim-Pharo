Class {
	#name : 'RenderbufferOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
RenderbufferOpenGLRudesheimTest >> testExtent [
	self
		assert:
		(
			self context
				newGLDepthRenderbufferExtent:	3 @ 5
		) extent
		equals:	3 @ 5.
]
