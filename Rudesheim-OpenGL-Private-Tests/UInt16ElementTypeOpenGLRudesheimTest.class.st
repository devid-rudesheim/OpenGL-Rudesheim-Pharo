Class {
	#name : 'UInt16ElementTypeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
UInt16ElementTypeOpenGLRudesheimTest >> testMaximumIndex [
	self
		assert:
		(
			Rudesheim OpenGL ElementType UInt16
				maximumIndexIn:
				(
					#( 3 5 4 )
						openGLBytesRudesheim:	Rudesheim OpenGL ElementType UInt16
				)
		)
		equals:	5.
]

{ #category : 'tests' }
UInt16ElementTypeOpenGLRudesheimTest >> testWrite [
	|
		bytes
	|

	bytes :=
		#( 3 5 )
			openGLBytesRudesheim:	Rudesheim OpenGL ElementType UInt16.

	self
		assert:	bytes size
		equals:	4.
]
