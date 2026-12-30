Extension { #name : 'Color' }

{ #category : '*Rudesheim-OpenGL-Private' }
Color >> openGLAttributeSourceRudesheim: aComponentCountInteger [
	^ Rudesheim OpenGL Native Error ArgumentTypeMismatch
		signal:	'a buffer is needed'.
]

{ #category : '*Rudesheim-OpenGL-Private' }
Color >> openGLFlattenOn: aStream
components: aComponentCountInteger [
	aStream
		nextPut:	self red.

	aStream
		nextPut:	self green.

	aStream
		nextPut:	self blue.

	aComponentCountInteger = 4
		ifTrue:
		[
			aStream
				nextPut:	self alpha.
		].
]

{ #category : '*Rudesheim-OpenGL-Private' }
Color >> openGLTextureRudesheim [
	^ Rudesheim OpenGL Native Error ArgumentTypeMismatch
		signal:	'a texture is needed'.
]
