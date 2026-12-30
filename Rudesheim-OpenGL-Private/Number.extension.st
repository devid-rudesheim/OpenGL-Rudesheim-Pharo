Extension { #name : 'Number' }

{ #category : '*Rudesheim-OpenGL-Private' }
Number >> openGLAttributeSourceRudesheim: aComponentCountInteger [
	^ Rudesheim OpenGL Native Error ArgumentTypeMismatch
		signal:	'a buffer is needed'.
]

{ #category : '*Rudesheim-OpenGL-Private' }
Number >> openGLFlattenOn: aStream
components: aComponentCountInteger [
	aStream
		nextPut:	self.
]

{ #category : '*Rudesheim-OpenGL-Private' }
Number >> openGLTextureRudesheim [
	^ Rudesheim OpenGL Native Error ArgumentTypeMismatch
		signal:	'a texture is needed'.
]
