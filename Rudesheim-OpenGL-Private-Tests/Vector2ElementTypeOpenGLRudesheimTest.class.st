Class {
	#name : 'Vector2ElementTypeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
Vector2ElementTypeOpenGLRudesheimTest >> testGlslName [
	self
		assert:	Rudesheim OpenGL ElementType Vector2 glslName
		equals:	'vec2'.
]
