Class {
	#name : 'MacOSOpenGLRudesheim',
	#superclass : 'OSOpenGLRudesheim',
	#category : 'Rudesheim-OpenGL-OS',
	#package : 'Rudesheim-OpenGL',
	#tag : 'OS'
}

{ #category : 'invoking' }
MacOSOpenGLRudesheim class >> activate: anExternalAddress [
	|
		code
	|

	code :=
		Rudesheim OpenGL Native Functions
			currentContext:	anExternalAddress.

	code = 0
		ifFalse:
		[
			Rudesheim OpenGL Native Error ContextCreationFailed
				signal:	'activate context: ' , code printString.
		].
]

{ #category : 'invoking' }
MacOSOpenGLRudesheim class >> currentHandle [
	|
		handle
	|

	handle := Rudesheim OpenGL Native Functions currentContext.

	handle isNull
		ifTrue:
		[
			Rudesheim OpenGL Native Error ContextCreationFailed
				signal:	'no current context'.
		].

	^ handle.
]

{ #category : 'invoking' }
MacOSOpenGLRudesheim class >> destroy: anExternalAddress [
	Rudesheim OpenGL Native Functions
		currentContext:	ExternalAddress null.

	Rudesheim OpenGL Native Functions
		destroyContext:	anExternalAddress.
]

{ #category : 'invoking' }
MacOSOpenGLRudesheim class >> newOffscreenHandle [
	|
		functions
		pixelFormat
		handle
		code
	|

	functions := Rudesheim OpenGL Native Functions.

	pixelFormat :=
		self
			newPixelFormatFrom:	self pixelFormatAttributes.

	handle :=
		ByteArray
			new:	8.
	[
		code :=
			functions
				createContext:	pixelFormat
				share:	ExternalAddress null
				handle:	handle.
	]
		ensure:
		[
			functions
				destroyPixelFormat:	pixelFormat.
		].

	code = 0
		ifFalse:
		[
			Rudesheim OpenGL Native Error ContextCreationFailed
				signal:	'create context: ' , code printString.
		].

	^ ExternalAddress
		fromAddress:
		(
			handle
				unsignedLongLongAt:	1
		).
]

{ #category : 'invoking' }
MacOSOpenGLRudesheim class >> newPixelFormatFrom: anAttributesSequenceableCollection [
	"the first of the attributes that this machine can satisfy"
	|
		pixelFormat
		count
	|

	pixelFormat :=
		ByteArray
			new:	8.

	count :=
		ByteArray
			new:	4.

	anAttributesSequenceableCollection
		do:
		[ :each |
			|
				attributes
			|

			attributes :=
				ByteArray
					new:	each size * 4.

			each
				withIndexDo:
				[ :eachValue :index |
					attributes
						int32AtOffset:	( index - 1 ) * 4
						put:	eachValue.
				].

			Rudesheim OpenGL Native Functions
				choosePixelFormat:	attributes
				format:	pixelFormat
				count:	count.

			(
				pixelFormat
					unsignedLongLongAt:	1
			) = 0
				ifFalse:
				[
					^ ExternalAddress
						fromAddress:
						(
							pixelFormat
								unsignedLongLongAt:	1
						).
				].
		].

	^ Rudesheim OpenGL Native Error ContextCreationFailed
		signal:	'no pixel format'.
]

{ #category : 'instance creation' }
MacOSOpenGLRudesheim class >> pixelFormatAttributes [
	"32 bit colour: accelerated, or else any renderer, for example the software one of a virtual machine"
	^ #( #(73 8 32 0) #(8 32 0) ).
]
