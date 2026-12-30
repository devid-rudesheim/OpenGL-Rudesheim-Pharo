Class {
	#name : 'UInt8ElementTypeOpenGLRudesheim',
	#superclass : 'Object',
	#traits : 'TIndexTypeOpenGLRudesheim',
	#classTraits : 'TIndexTypeOpenGLRudesheim classTrait',
	#category : 'Rudesheim-OpenGL-Private-ElementType',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'ElementType'
}

{ #category : 'accessing' }
UInt8ElementTypeOpenGLRudesheim class >> byteSize [
	^ 1.
]

{ #category : 'reading' }
UInt8ElementTypeOpenGLRudesheim class >> readFrom: aByteArray
at: anOffsetInteger [
	^ aByteArray
		uint8AtOffset:	anOffsetInteger.
]

{ #category : 'accessing' }
UInt8ElementTypeOpenGLRudesheim class >> typeCode [
	^ 5121.
]

{ #category : 'writing' }
UInt8ElementTypeOpenGLRudesheim class >> write: aNumber
into: aByteArray
at: anOffsetInteger [
	aByteArray
		uint8AtOffset:	anOffsetInteger
		put:	aNumber asInteger.
]
