Class {
	#name : 'Sampler2DElementTypeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
Sampler2DElementTypeOpenGLRudesheimTest >> testGlslName [
	self
		assert:	Rudesheim OpenGL ElementType Sampler2D glslName
		equals:	'sampler2D'.
]
