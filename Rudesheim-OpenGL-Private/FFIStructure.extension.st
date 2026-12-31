Extension { #name : 'FFIStructure' }

{ #category : '*Rudesheim-OpenGL-Private' }
FFIStructure class >> openGLElementTypeRudesheim [
	^ Rudesheim OpenGL ElementType Structure
		on:
		(
			self
				asExternalTypeOn:	nil
		) tfExternalType
		names:	self fieldSpec fieldNames asArray.
]
