Class {
	#name : 'BufferOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
BufferOpenGLRudesheimTest >> testCollected [
	|
		name
	|

	name := self newPoints name.
	Smalltalk garbageCollect.

	100
		timesRepeat:
		[
			self context deletions isEmpty
				ifTrue:
				[
					10 milliSeconds wait.
				].
		].

	self
		deny:	self context deletions isEmpty.

	self context activate.

	self
		assert:
		(
			Rudesheim OpenGL Native Functions
				isBuffer:	name
		)
		equals:	0.
]

{ #category : 'tests' }
BufferOpenGLRudesheimTest >> testMissingMember [
	|
		pair
	|

	pair :=
		TFStructType
			forClass:	nil
			withMembers:
			{
				TFBasicType float.
				TFBasicType float
			}.

	self
		should:
		[
			(
				self context
					newGLBufferWith:	#( #(1 2) )
					elementType:	pair
			)
				member:	3.
		]
		raise:	Rudesheim OpenGL Native Error ArgumentTypeMismatch.
]

{ #category : 'tests' }
BufferOpenGLRudesheimTest >> testNamespace [
	self
		assert:	Rudesheim OpenGL Buffer IndexRange name
		equals:	#IndexRangeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Buffer MemberView name
		equals:	#MemberViewOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Buffer NormalizedView name
		equals:	#NormalizedViewOpenGLRudesheim.
]

{ #category : 'tests' }
BufferOpenGLRudesheimTest >> testReleaseDeletes [
	|
		buffer
		name
	|

	buffer := self newPoints.
	name := buffer name.
	buffer releaseRudesheim.

	self
		assert:	self context deletions isEmpty.

	self
		assert:
		(
			Rudesheim OpenGL Native Functions
				isBuffer:	name
		)
		equals:	0.
]

{ #category : 'tests' }
BufferOpenGLRudesheimTest >> testReplace [
	|
		buffer
		target
	|

	buffer :=
		self context
			newGLBufferForElementCount:	9
			elementType:	TFBasicType float.

	buffer
		replaceFrom:	1
		to:	9
		with:	#( -1 -1 0 3 -1 0 -1 3 0 ).

	target := self newTarget.

	target
		clearColor:	Color black
		depth:	1.

	target
		draw:	Rudesheim OpenGL DrawMode Triangles
		elements:
		(
			1
				to:	3
		)
		program:	self newProgramWithColor
		arguments:
		{
			Color red.
			buffer
		}
		state:	Rudesheim OpenGL RenderState default.

	self
		assertFirstPixelOf:	target
		is:	Color red.
]

{ #category : 'tests' }
BufferOpenGLRudesheimTest >> testReplaceOutOfRange [
	self
		should:
		[
			self newPoints
				replaceFrom:	9
				to:	10
				with:	#( 1 2 ).
		]
		raise:	Rudesheim OpenGL Native Error BufferTransferFailed.
]
