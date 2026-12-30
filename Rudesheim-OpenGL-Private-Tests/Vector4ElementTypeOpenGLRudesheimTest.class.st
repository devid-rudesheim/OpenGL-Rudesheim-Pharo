Class {
	#name : 'Vector4ElementTypeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
Vector4ElementTypeOpenGLRudesheimTest >> testGlslName [
	self
		assert:	Rudesheim OpenGL ElementType Vector4 glslName
		equals:	'vec4'.
]
