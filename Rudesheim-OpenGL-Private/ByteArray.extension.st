Extension { #name : 'ByteArray' }

{ #category : '*Rudesheim-OpenGL-Private' }
ByteArray >> openGLBytesRudesheim: aTypeObject [
	"raw bytes, laid out as the element type says"
	self size \\ aTypeObject byteSize = 0
		ifFalse:
		[
			Rudesheim OpenGL Native Error BufferTransferFailed
				signal:	'the bytes do not fill whole elements'.
		].

	^ self.
]

{ #category : '*Rudesheim-OpenGL-Private' }
ByteArray >> openGLSentValuesRudesheim [
	"a copy, so writing into the same array later is seen as a change"
	^
	{
		self copy
	}.
]

{ #category : '*Rudesheim-OpenGL-Private' }
ByteArray >> openGLUniformBytesRudesheim: aTypeObject
count: aCountInteger [
	"packed 32 bit components, sent as they are"
	self size = ( aTypeObject shaderComponentCount * aCountInteger * 4 )
		ifFalse:
		[
			Rudesheim OpenGL Native Error ArgumentTypeMismatch
				signal:	aTypeObject glslName , ' needs ' , ( aTypeObject shaderComponentCount * aCountInteger * 4 ) printString , ' bytes'.
		].

	^ self.
]
