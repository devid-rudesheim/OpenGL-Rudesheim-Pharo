Class {
	#name : 'HandleNativeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
HandleNativeOpenGLRudesheimTest >> testReleaseAfterContext [
	|
		buffer
	|

	buffer := self newPoints.
	self context releaseRudesheim.

	self
		should:
		[
			buffer name.
		]
		raise:	Rudesheim OpenGL Native Error ReleasedObject.

	buffer releaseRudesheim.
]
