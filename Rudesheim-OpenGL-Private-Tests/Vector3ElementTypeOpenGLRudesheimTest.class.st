Class {
	#name : 'Vector3ElementTypeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
Vector3ElementTypeOpenGLRudesheimTest >> testGlslName [
	self
		assert:	Rudesheim OpenGL ElementType Vector3 glslName
		equals:	'vec3'.
]
