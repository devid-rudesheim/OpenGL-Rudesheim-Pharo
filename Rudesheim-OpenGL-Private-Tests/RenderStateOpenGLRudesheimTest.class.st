Class {
	#name : 'RenderStateOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
RenderStateOpenGLRudesheimTest >> testBlending [
	|
		target
	|

	target := self newTarget.

	target
		clearColor:	Color blue
		depth:	1.

	self
		fill:	target
		color:
		(
			Color red
				alpha:	0
		)
		state:	Rudesheim OpenGL RenderState default blending.

	self
		assertFirstPixelOf:	target
		is:	Color blue.
]

{ #category : 'tests' }
RenderStateOpenGLRudesheimTest >> testCulling [
	|
		target
	|

	target := self newTarget.

	target
		clearColor:	Color black
		depth:	1.

	self
		fill:	target
		color:	Color red
		state:	Rudesheim OpenGL RenderState default cullingFrontFaces.

	self
		assertFirstPixelOf:	target
		is:	Color black.

	self
		fill:	target
		color:	Color red
		state:	Rudesheim OpenGL RenderState default cullingBackFaces frontFaceClockwise.

	self
		assertFirstPixelOf:	target
		is:	Color black.

	self
		fill:	target
		color:	Color red
		state:	Rudesheim OpenGL RenderState default cullingBackFaces.

	self
		assertFirstPixelOf:	target
		is:	Color red.
]

{ #category : 'tests' }
RenderStateOpenGLRudesheimTest >> testDepthReadOnly [
	|
		target
	|

	target := self newTarget.

	target
		clearColor:	Color black
		depth:	1.

	self
		fill:	target
		color:	Color red
		state:	Rudesheim OpenGL RenderState default depthTested depthReadOnly.

	self
		fill:	target
		color:	Color green
		state:	Rudesheim OpenGL RenderState default depthTested.

	self
		assertFirstPixelOf:	target
		is:	Color green.
]

{ #category : 'tests' }
RenderStateOpenGLRudesheimTest >> testImmutable [
	|
		state
	|

	state := Rudesheim OpenGL RenderState default.
	state depthTested blending depthReadOnly.

	self
		assert:	state capabilities
		equals:	#(  ).

	self
		assert:	state depthMask
		equals:	1.
]
