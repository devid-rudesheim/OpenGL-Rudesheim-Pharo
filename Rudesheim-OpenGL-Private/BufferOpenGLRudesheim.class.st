Class {
	#name : 'BufferOpenGLRudesheim',
	#superclass : 'HandleNativeOpenGLRudesheim',
	#instVars : [
		'elementType',
		'count',
		'maximumIndex'
	],
	#category : 'Rudesheim-OpenGL-Private-Objects',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Objects'
}

{ #category : 'namespace' }
BufferOpenGLRudesheim class >> IndexRange [
	^ IndexRangeOpenGLRudesheim.
]

{ #category : 'namespace' }
BufferOpenGLRudesheim class >> MemberView [
	^ MemberViewOpenGLRudesheim.
]

{ #category : 'namespace' }
BufferOpenGLRudesheim class >> NormalizedView [
	^ NormalizedViewOpenGLRudesheim.
]

{ #category : 'instance creation' }
BufferOpenGLRudesheim class >> context: aContextOpenGLRudesheim
bytes: aDataByteArray
elementType: aTypeObject
usage: aBufferUsageOpenGLRudesheim [
	|
		buffer
	|

	aContextOpenGLRudesheim activate.
	buffer := self basicNew.

	buffer
		setContext:	aContextOpenGLRudesheim
		name:
		(
			self
				generateName:
				[ :bytes |
					Rudesheim OpenGL Native Functions
						generateBuffers:	1
						into:	bytes.
				]
		).

	buffer
		setElementType:	aTypeObject
		count:	aDataByteArray size // aTypeObject byteSize
		maximumIndex:
		(
			aTypeObject
				maximumIndexIn:	aDataByteArray
		).

	Rudesheim OpenGL Native Functions
		bindBuffer:	34962
		name:	buffer name.

	Rudesheim OpenGL Native Functions
		bufferData:	34962
		size:	aDataByteArray size
		data:	aDataByteArray
		usage:	aBufferUsageOpenGLRudesheim code.

	Rudesheim OpenGL Native Error BufferCreationFailed shouldSucceed.
	^ buffer.
]

{ #category : 'releasing' }
BufferOpenGLRudesheim class >> newDeletionOfName: aNameInteger [
	|
		bytes
	|

	bytes :=
		self
			bytesOfName:	aNameInteger.

	^
	[
		Rudesheim OpenGL Native Functions
			deleteBuffers:	1
			names:	bytes.
	].
]

{ #category : 'converting' }
BufferOpenGLRudesheim >> copyFrom: aStartInteger
to: aStopInteger [
	aStartInteger >= 1
		ifFalse:
		[
			Rudesheim OpenGL Native Error VertexOutOfRange
				signal:	'before the buffer'.
		].

	aStopInteger <= self count
		ifFalse:
		[
			Rudesheim OpenGL Native Error VertexOutOfRange
				signal:	'after the buffer'.
		].

	^ Rudesheim OpenGL Buffer IndexRange
		buffer:	self
		first:	aStartInteger - 1
		count:	aStopInteger - aStartInteger + 1.
]

{ #category : 'accessing' }
BufferOpenGLRudesheim >> count [
	^ count.
]

{ #category : 'accessing' }
BufferOpenGLRudesheim >> elementType [
	^ elementType.
]

{ #category : 'accessing' }
BufferOpenGLRudesheim >> maximumIndex [
	^ maximumIndex.
]

{ #category : 'accessing' }
BufferOpenGLRudesheim >> member: anObject [
	|
		member
	|

	member :=
		self elementType
			memberAt:	anObject.

	^ Rudesheim OpenGL Buffer MemberView
		buffer:	self
		offset:	member first
		elementType:	member second.
]

{ #category : 'converting' }
BufferOpenGLRudesheim >> normalized [
	^ Rudesheim OpenGL Buffer NormalizedView
		on:	self.
]

{ #category : 'drawing' }
BufferOpenGLRudesheim >> openGLAttributeSourceRudesheim: aComponentCountInteger [
	^ Rudesheim OpenGL AttributeSource
		buffer:	self
		offset:	0
		stride:
		(
			self elementType
				wholeStrideFor:	aComponentCountInteger
		)
		elementType:	self elementType componentElementType
		vertexCount:
		(
			self elementType
				wholeVertexCountFor:	aComponentCountInteger
				of:	self count
		).
]

{ #category : 'drawing' }
BufferOpenGLRudesheim >> openGLDrawRudesheim: aModeInteger [
	(
		self
			copyFrom:	1
			to:	self count
	)
		openGLDrawRudesheim:	aModeInteger.
]

{ #category : 'converting' }
BufferOpenGLRudesheim >> openGLFlattenOn: aStream
components: aComponentCountInteger [
	Rudesheim OpenGL Native Error ArgumentTypeMismatch
		signal:	'a buffer cannot be a uniform'.
]

{ #category : 'converting' }
BufferOpenGLRudesheim >> openGLTextureRudesheim [
	^ Rudesheim OpenGL Native Error ArgumentTypeMismatch
		signal:	'a texture is needed'.
]

{ #category : 'drawing' }
BufferOpenGLRudesheim >> openGLVertexCountRudesheim [
	self elementType indexTypeCode.
	^ self maximumIndex + 1.
]

{ #category : 'writing' }
BufferOpenGLRudesheim >> replaceFrom: aStartInteger
to: aStopInteger
with: aDataSequenceableCollection [
	|
		bytes
	|

	aStartInteger >= 1
		ifFalse:
		[
			Rudesheim OpenGL Native Error BufferTransferFailed
				signal:	'before the buffer'.
		].

	aStopInteger <= self count
		ifFalse:
		[
			Rudesheim OpenGL Native Error BufferTransferFailed
				signal:	'after the buffer'.
		].

	bytes :=
		aDataSequenceableCollection
			openGLBytesRudesheim:	self elementType.

	bytes size = ( ( aStopInteger - aStartInteger + 1 ) * self elementType byteSize )
		ifFalse:
		[
			Rudesheim OpenGL Native Error BufferTransferFailed
				signal:	'the data does not fill the range'.
		].

	self context activate.

	Rudesheim OpenGL Native Functions
		bindBuffer:	34962
		name:	self name.

	Rudesheim OpenGL Native Functions
		bufferSubData:	34962
		offset:	( aStartInteger - 1 ) * self elementType byteSize
		size:	bytes size
		data:	bytes.

	Rudesheim OpenGL Native Error BufferTransferFailed shouldSucceed.

	"never lowered, so that the range check of a draw stays on the safe side"
	self
		setMaximumIndex:
		(
			self maximumIndex
				max:
				(
					self elementType
						maximumIndexIn:	bytes
				)
		).
]

{ #category : 'initialization' }
BufferOpenGLRudesheim >> setElementType: aTypeObject
count: aCountInteger
maximumIndex: aMaximumInteger [
	elementType := aTypeObject.
	count := aCountInteger.
	maximumIndex := aMaximumInteger.
]

{ #category : 'initialization' }
BufferOpenGLRudesheim >> setMaximumIndex: aMaximumInteger [
	maximumIndex := aMaximumInteger.
]
