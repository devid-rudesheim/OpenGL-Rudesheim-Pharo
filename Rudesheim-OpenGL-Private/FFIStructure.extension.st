Extension { #name : 'FFIStructure' }

{ #category : '*Rudesheim-OpenGL-Private' }
FFIStructure class >> openGLElementTypeRudesheim [
	^ StructureElementTypeOpenGLRudesheim
		on:
		(
			self
				asExternalTypeOn:	nil
		) tfExternalType
		names:	self fieldSpec fieldNames asArray.
]
