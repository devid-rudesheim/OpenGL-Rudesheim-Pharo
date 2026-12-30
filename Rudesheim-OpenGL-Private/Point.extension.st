Extension { #name : 'Point' }

{ #category : '*Rudesheim-OpenGL-Private' }
Point >> openGLAttributeSourceRudesheim: aComponentCountInteger [
	^ Rudesheim OpenGL Native Error ArgumentTypeMismatch
		signal:	'a buffer is needed'.
]

{ #category : '*Rudesheim-OpenGL-Private' }
Point >> openGLFlattenOn: aStream
components: aComponentCountInteger [
	aStream
		nextPut:	self x.

	aStream
		nextPut:	self y.
]

{ #category : '*Rudesheim-OpenGL-Private' }
Point >> openGLTextureRudesheim [
	^ Rudesheim OpenGL Native Error ArgumentTypeMismatch
		signal:	'a texture is needed'.
]
