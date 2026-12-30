Class {
	#name : 'VertexOutOfRangeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
VertexOutOfRangeOpenGLRudesheimTest >> testSignal [
	self
		should:
		[
			Rudesheim OpenGL Native Error VertexOutOfRange
				signal:	'reason'.
		]
		raise:	Rudesheim OpenGL Native Error VertexOutOfRange.
]
