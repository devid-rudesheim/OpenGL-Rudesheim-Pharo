Class {
	#name : 'DoubleElementTypeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
DoubleElementTypeOpenGLRudesheimTest >> testWrite [
	|
		bytes
	|

	bytes :=
		#( 3 5 )
			openGLBytesRudesheim:	Rudesheim OpenGL ElementType Double.

	self
		assert:	bytes size
		equals:	16.
]
