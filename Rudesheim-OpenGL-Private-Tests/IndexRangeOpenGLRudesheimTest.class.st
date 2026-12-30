Class {
	#name : 'IndexRangeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
IndexRangeOpenGLRudesheimTest >> testPartOfIndices [
	|
		indices
		target
	|

	indices :=
		self context
			newGLBufferWith:	#( 0 0 0 0 1 2 )
			elementType:	TFBasicType uint32.

	target := self newTarget.

	target
		clearColor:	Color black
		depth:	1.

	target
		draw:	Rudesheim OpenGL DrawMode Triangles
		elements:
		(
			indices
				copyFrom:	4
				to:	6
		)
		program:	self newProgramWithColor
		arguments:
		{
			Color red.
			self newPoints
		}
		state:	Rudesheim OpenGL RenderState default.

	self
		assertFirstPixelOf:	target
		is:	Color red.
]
