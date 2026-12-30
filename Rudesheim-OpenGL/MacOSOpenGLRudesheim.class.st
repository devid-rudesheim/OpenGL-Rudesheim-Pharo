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
		attributes
		pixelFormat
		count
		handle
		code
	|

	functions := Rudesheim OpenGL Native Functions.

	"accelerated, 32 bit colour"
	attributes :=
		ByteArray
			new:	16.

	#( 73 8 32 0 )
		withIndexDo:
		[ :each :index |
			attributes
				int32AtOffset:	( index - 1 ) * 4
				put:	each.
		].

	pixelFormat :=
		ByteArray
			new:	8.

	count :=
		ByteArray
			new:	4.

	code :=
		functions
			choosePixelFormat:	attributes
			format:	pixelFormat
			count:	count.

	code = 0
		ifFalse:
		[
			Rudesheim OpenGL Native Error ContextCreationFailed
				signal:	'choose pixel format: ' , code printString.
		].

	handle :=
		ByteArray
			new:	8.
	[
		code :=
			functions
				createContext:
				(
					ExternalAddress
						fromAddress:
						(
							pixelFormat
								unsignedLongLongAt:	1
						)
				)
				share:	ExternalAddress null
				handle:	handle.
	]
		ensure:
		[
			functions
				destroyPixelFormat:
				(
					ExternalAddress
						fromAddress:
						(
							pixelFormat
								unsignedLongLongAt:	1
						)
				).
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
