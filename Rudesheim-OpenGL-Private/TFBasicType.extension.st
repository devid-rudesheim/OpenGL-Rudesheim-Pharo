Extension { #name : 'TFBasicType' }

{ #category : '*Rudesheim-OpenGL-Private' }
TFBasicType >> openGLElementTypeRudesheim [
	^ Rudesheim OpenGL Native Error NotSupported
		signal:	'element type ' , self printString.
]
