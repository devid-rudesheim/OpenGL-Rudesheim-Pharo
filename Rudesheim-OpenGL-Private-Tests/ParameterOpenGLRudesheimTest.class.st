Class {
	#name : 'ParameterOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
ParameterOpenGLRudesheimTest >> testConversion [
	|
		parameter
	|

	parameter :=
		Rudesheim OpenGL ElementType Vector3
			named:	'position'.

	self
		assert:	parameter asAttribute class
		identicalTo:	AttributeOpenGLRudesheim.

	self
		assert:	parameter asUniform class
		identicalTo:	UniformOpenGLRudesheim.

	self
		assert:	parameter count
		equals:	1.
]

{ #category : 'tests' }
ParameterOpenGLRudesheimTest >> testDeclaration [
	self
		assert:
		(
			(
				Rudesheim OpenGL ElementType Vector4
					named:	'tints'
					count:	3
			)
				declarationWith:	'uniform'
		)
		equals:
		(
			String
				streamContents:
				[ :stream |
					stream
						<< 'uniform vec4 tints[3];';
						lf.
				]
		).
]
