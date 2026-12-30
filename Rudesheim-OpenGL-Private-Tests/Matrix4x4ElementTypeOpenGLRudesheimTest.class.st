Class {
	#name : 'Matrix4x4ElementTypeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
Matrix4x4ElementTypeOpenGLRudesheimTest >> testGlslName [
	self
		assert:	Rudesheim OpenGL ElementType Matrix4x4 glslName
		equals:	'mat4'.
]
