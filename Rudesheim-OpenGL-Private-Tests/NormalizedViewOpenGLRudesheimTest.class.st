Class {
	#name : 'NormalizedViewOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
NormalizedViewOpenGLRudesheimTest >> testSource [
	|
		buffer
	|

	buffer := self newPoints.

	self
		assert:	buffer normalized source
		identicalTo:	buffer.

	self
		assert:
		(
			buffer normalized
				openGLAttributeSourceRudesheim:	3
		) normalization
		equals:	1.
]
