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
