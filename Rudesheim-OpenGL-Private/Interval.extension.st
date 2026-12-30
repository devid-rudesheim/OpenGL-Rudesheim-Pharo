Extension { #name : 'Interval' }

{ #category : '*Rudesheim-OpenGL-Private' }
Interval >> openGLDrawRudesheim: aModeInteger [
	Rudesheim OpenGL Native Functions
		drawArrays:	aModeInteger
		first:	self first - 1
		count:	self size.
]

{ #category : '*Rudesheim-OpenGL-Private' }
Interval >> openGLVertexCountRudesheim [
	self increment = 1
		ifFalse:
		[
			Rudesheim OpenGL Native Error VertexOutOfRange
				signal:	'vertices are counted one by one'.
		].

	self first >= 1
		ifFalse:
		[
			Rudesheim OpenGL Native Error VertexOutOfRange
				signal:	'vertices are counted from 1'.
		].

	^ self last.
]
