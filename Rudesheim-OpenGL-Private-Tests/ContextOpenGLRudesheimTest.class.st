Class {
	#name : 'ContextOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
ContextOpenGLRudesheimTest >> testIsCurrent [
	|
		other
	|

	self
		assert:	self context isCurrent.

	other := Rudesheim OpenGL Context offscreen.
	[
		self
			deny:	self context isCurrent.

		self
			assert:	other isCurrent.
	]
		ensure:
		[
			other releaseRudesheim.
		].
]

{ #category : 'tests' }
ContextOpenGLRudesheimTest >> testNamespace [
	self
		assert:	Rudesheim OpenGL Context Wrapped name
		equals:	#WrappedContextOpenGLRudesheim.
]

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
