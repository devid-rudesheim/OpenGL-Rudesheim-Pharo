Class {
	#name : 'UInt8ElementTypeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
UInt8ElementTypeOpenGLRudesheimTest >> testMaximumIndex [
	self
		assert:
		(
			Rudesheim OpenGL ElementType UInt8
				maximumIndexIn:
				(
					#( 3 5 4 )
						openGLBytesRudesheim:	Rudesheim OpenGL ElementType UInt8
				)
		)
		equals:	5.
]

{ #category : 'tests' }
UInt8ElementTypeOpenGLRudesheimTest >> testWrite [
	|
		bytes
	|

	bytes :=
		#( 3 5 )
			openGLBytesRudesheim:	Rudesheim OpenGL ElementType UInt8.

	self
		assert:	bytes size
		equals:	2.
]
