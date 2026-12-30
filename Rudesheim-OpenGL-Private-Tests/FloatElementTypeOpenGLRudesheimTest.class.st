Class {
	#name : 'FloatElementTypeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
FloatElementTypeOpenGLRudesheimTest >> testWrite [
	|
		bytes
	|

	bytes :=
		#( 3 5 )
			openGLBytesRudesheim:	Rudesheim OpenGL ElementType Float.

	self
		assert:	bytes size
		equals:	8.
]
