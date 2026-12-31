Class {
	#name : 'HandleNativeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
HandleNativeOpenGLRudesheimTest >> testNameInSameContextWrappedAgain [
	|
		buffer
	|

	buffer := self newPoints.
	Rudesheim OpenGL Context current activate.

	self
		assert:	buffer name > 0.
]

{ #category : 'tests' }
HandleNativeOpenGLRudesheimTest >> testNameWhileAnotherContextIsCurrent [
	|
		buffer
		other
	|

	buffer := self newPoints.
	other := Rudesheim OpenGL Context offscreen.
	[
		self
			should:
			[
				buffer name.
			]
			raise:	Rudesheim OpenGL Native Error ForeignContext.
	]
		ensure:
		[
			other releaseRudesheim.
		].
]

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
