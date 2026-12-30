Class {
	#name : 'AttributeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
AttributeOpenGLRudesheimTest >> testFragmentDeclaration [
	self
		assert:
		(
			Rudesheim OpenGL ElementType Float
				named:	'scale'
		) asAttribute fragmentDeclaration
		equals:	''.
]
