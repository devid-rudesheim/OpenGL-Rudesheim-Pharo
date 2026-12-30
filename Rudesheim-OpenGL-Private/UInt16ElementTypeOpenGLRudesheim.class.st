Class {
	#name : 'UInt16ElementTypeOpenGLRudesheim',
	#superclass : 'Object',
	#traits : 'TIndexTypeOpenGLRudesheim',
	#classTraits : 'TIndexTypeOpenGLRudesheim classTrait',
	#category : 'Rudesheim-OpenGL-Private-ElementType',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'ElementType'
}

{ #category : 'accessing' }
UInt16ElementTypeOpenGLRudesheim class >> byteSize [
	^ 2.
]

{ #category : 'reading' }
UInt16ElementTypeOpenGLRudesheim class >> readFrom: aByteArray
at: anOffsetInteger [
	^ aByteArray
		uint16AtOffset:	anOffsetInteger.
]

{ #category : 'accessing' }
UInt16ElementTypeOpenGLRudesheim class >> typeCode [
	^ 5123.
]

{ #category : 'writing' }
UInt16ElementTypeOpenGLRudesheim class >> write: aNumber
into: aByteArray
at: anOffsetInteger [
	aByteArray
		uint16AtOffset:	anOffsetInteger
		put:	aNumber asInteger.
]
