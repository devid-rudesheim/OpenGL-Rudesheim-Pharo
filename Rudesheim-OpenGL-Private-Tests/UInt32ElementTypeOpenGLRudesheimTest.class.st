Class {
	#name : 'UInt32ElementTypeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
UInt32ElementTypeOpenGLRudesheimTest >> testMaximumIndex [
	self
		assert:
		(
			Rudesheim OpenGL ElementType UInt32
				maximumIndexIn:
				(
					#( 3 5 4 )
						openGLBytesRudesheim:	Rudesheim OpenGL ElementType UInt32
				)
		)
		equals:	5.
]

{ #category : 'tests' }
UInt32ElementTypeOpenGLRudesheimTest >> testWrite [
	|
		bytes
	|

	bytes :=
		#( 3 5 )
			openGLBytesRudesheim:	Rudesheim OpenGL ElementType UInt32.

	self
		assert:	bytes size
		equals:	8.
]
