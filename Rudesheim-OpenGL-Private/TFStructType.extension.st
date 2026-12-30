Extension { #name : 'TFStructType' }

{ #category : '*Rudesheim-OpenGL-Private' }
TFStructType >> openGLElementTypeRudesheim [
	^ StructureElementTypeOpenGLRudesheim
		on:	self
		names:	#(  ).
]
