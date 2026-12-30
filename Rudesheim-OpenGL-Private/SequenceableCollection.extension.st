Extension { #name : 'SequenceableCollection' }

{ #category : '*Rudesheim-OpenGL-Private' }
SequenceableCollection >> openGLAttributeSourceRudesheim: aComponentCountInteger [
	^ Rudesheim OpenGL Native Error ArgumentTypeMismatch
		signal:	'a buffer is needed'.
]

{ #category : '*Rudesheim-OpenGL-Private' }
SequenceableCollection >> openGLBytesRudesheim: aTypeObject [
	|
		bytes
	|

	bytes :=
		ByteArray
			new:	self size * aTypeObject byteSize.

	self
		withIndexDo:
		[ :each :index |
			aTypeObject
				write:	each
				into:	bytes
				at:	( index - 1 ) * aTypeObject byteSize.
		].

	^ bytes.
]

{ #category : '*Rudesheim-OpenGL-Private' }
SequenceableCollection >> openGLFlattenOn: aStream
components: aComponentCountInteger [
	self
		do:
		[ :each |
			each
				openGLFlattenOn:	aStream
				components:	aComponentCountInteger.
		].
]

{ #category : '*Rudesheim-OpenGL-Private' }
SequenceableCollection >> openGLTextureRudesheim [
	^ Rudesheim OpenGL Native Error ArgumentTypeMismatch
		signal:	'a texture is needed'.
]
