Class {
	#name : 'UniformOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
UniformOpenGLRudesheimTest >> testDeclarations [
	|
		uniform
	|

	uniform :=
	(
		Rudesheim OpenGL ElementType Float
			named:	'scale'
	) asUniform.

	self
		assert:	uniform vertexDeclaration
		equals:	uniform fragmentDeclaration.
]
