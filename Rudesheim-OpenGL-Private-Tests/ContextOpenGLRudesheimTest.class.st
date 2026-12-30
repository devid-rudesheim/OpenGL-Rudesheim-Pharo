Class {
	#name : 'ContextOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
ContextOpenGLRudesheimTest >> testRelease [
	self context releaseRudesheim.

	self
		assert:	self context isReleased.

	self context releaseRudesheim.

	self
		should:
		[
			self context activate.
		]
		raise:	Rudesheim OpenGL Native Error ReleasedObject.
]

{ #category : 'tests' }
ContextOpenGLRudesheimTest >> testTwoContexts [
	|
		other
		target
	|

	target := self newTarget.
	other := Rudesheim OpenGL Context offscreen.
	[
		target
			clearColor:	Color red
			depth:	1.

		self
			assertFirstPixelOf:	target
			is:	Color red.
	]
		ensure:
		[
			other releaseRudesheim.
		].
]
