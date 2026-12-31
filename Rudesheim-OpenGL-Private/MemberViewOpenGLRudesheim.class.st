Class {
	#name : 'MemberViewOpenGLRudesheim',
	#superclass : 'Object',
	#instVars : [
		'buffer',
		'offset',
		'elementType'
	],
	#category : 'Rudesheim-OpenGL-Private-Views',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Views'
}

{ #category : 'instance creation' }
MemberViewOpenGLRudesheim class >> buffer: aBufferOpenGLRudesheim
offset: anOffsetInteger
elementType: aTypeObject [
	^ self basicNew
		setBuffer:	aBufferOpenGLRudesheim
		offset:	anOffsetInteger
		elementType:	aTypeObject;
		yourself.
]

{ #category : 'accessing' }
MemberViewOpenGLRudesheim >> buffer [
	^ buffer.
]

{ #category : 'accessing' }
MemberViewOpenGLRudesheim >> elementType [
	^ elementType.
]

{ #category : 'converting' }
MemberViewOpenGLRudesheim >> normalized [
	^ Rudesheim OpenGL Buffer NormalizedView
		on:	self.
]

{ #category : 'accessing' }
MemberViewOpenGLRudesheim >> offset [
	^ offset.
]

{ #category : 'drawing' }
MemberViewOpenGLRudesheim >> openGLAttributeSourceRudesheim: aComponentCountInteger [
	self elementType componentCount = aComponentCountInteger
		ifFalse:
		[
			Rudesheim OpenGL Native Error ArgumentTypeMismatch
				signal:	'the member has ' , self elementType componentCount printString , ' values'.
		].

	^ Rudesheim OpenGL AttributeSource
		buffer:	self buffer
		offset:	self offset
		stride:	self buffer elementType byteSize
		elementType:	self elementType componentElementType
		vertexCount:	self buffer count.
]

{ #category : 'converting' }
MemberViewOpenGLRudesheim >> openGLFlattenOn: aStream
components: aComponentCountInteger [
	Rudesheim OpenGL Native Error ArgumentTypeMismatch
		signal:	'a buffer cannot be a uniform'.
]

{ #category : 'converting' }
MemberViewOpenGLRudesheim >> openGLTextureRudesheim [
	^ Rudesheim OpenGL Native Error ArgumentTypeMismatch
		signal:	'a texture is needed'.
]

{ #category : 'initialization' }
MemberViewOpenGLRudesheim >> setBuffer: aBufferOpenGLRudesheim
offset: anOffsetInteger
elementType: aTypeObject [
	buffer := aBufferOpenGLRudesheim.
	offset := anOffsetInteger.
	elementType := aTypeObject.
]
