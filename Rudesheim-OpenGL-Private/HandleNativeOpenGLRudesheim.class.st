Class {
	#name : 'HandleNativeOpenGLRudesheim',
	#superclass : 'Object',
	#instVars : [
		'context',
		'names'
	],
	#category : 'Rudesheim-OpenGL-Private-Native',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Native'
}

{ #category : 'accessing' }
HandleNativeOpenGLRudesheim class >> bytesOfName: aNameInteger [
	|
		bytes
	|

	bytes :=
		ByteArray
			new:	4.

	bytes
		unsignedLongAt:	1
		put:	aNameInteger.

	^ bytes.
]

{ #category : 'releasing' }
HandleNativeOpenGLRudesheim class >> finalizeResourceData: aDataSequenceableCollection [
	"runs in the finalization process, so the deletion only waits for the context to be current"
	aDataSequenceableCollection first
		nextPut:	aDataSequenceableCollection second.
]

{ #category : 'accessing' }
HandleNativeOpenGLRudesheim class >> generateName: aBlockClosure [
	|
		bytes
	|

	bytes :=
		ByteArray
			new:	4.

	aBlockClosure
		value:	bytes.

	^ bytes
		unsignedLongAt:	1.
]

{ #category : 'releasing' }
HandleNativeOpenGLRudesheim class >> newDeletionOfName: aNameInteger [
	"the block must not refer to the handle, so that the handle can be collected"
	^ self subclassResponsibility.
]

{ #category : 'initialization' }
HandleNativeOpenGLRudesheim >> clearNames [
	names := #(  ).
]

{ #category : 'accessing' }
HandleNativeOpenGLRudesheim >> context [
	^ context.
]

{ #category : 'accessing' }
HandleNativeOpenGLRudesheim >> name [
	self names isEmpty
		ifTrue:
		[
			Rudesheim OpenGL Native Error ReleasedObject
				signal:	self class name , ' has been released'.
		].

	self context isReleased
		ifTrue:
		[
			Rudesheim OpenGL Native Error ReleasedObject
				signal:	'the context has been released'.
		].

	self context isCurrent
		ifFalse:
		[
			Rudesheim OpenGL Native Error ForeignContext
				signal:	self class name , ' belongs to another context'.
		].

	^ self names first.
]

{ #category : 'accessing' }
HandleNativeOpenGLRudesheim >> names [
	^ names.
]

{ #category : 'releasing' }
HandleNativeOpenGLRudesheim >> releaseRudesheim [
	self names isEmpty
		ifTrue:
		[
			^ self.
		].

	FFIExternalResourceManager uniqueInstance
		removeResourceOpenGLRudesheim:	self.

	self context deletions
		nextPut:
		(
			self class
				newDeletionOfName:	self names first
		).

	self clearNames.

	self context isReleased
		ifTrue:
		[
			^ self.
		].

	self context activate.
]

{ #category : 'releasing' }
HandleNativeOpenGLRudesheim >> resourceData [
	^
	{
		self context deletions.
		self class
			newDeletionOfName:	self names first
	}.
]

{ #category : 'initialization' }
HandleNativeOpenGLRudesheim >> setContext: aContextOpenGLRudesheim
name: aNameInteger [
	context := aContextOpenGLRudesheim.

	names :=
	{
		aNameInteger
	}.

	FFIExternalResourceManager
		addResource:	self.
]
