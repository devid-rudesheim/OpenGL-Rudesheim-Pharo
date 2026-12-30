Extension { #name : 'TFIntType' }

{ #category : '*Rudesheim-OpenGL-Private' }
TFIntType >> openGLElementTypeRudesheim [
	|
		types
	|

	types :=
	{
		Rudesheim OpenGL ElementType UInt8.
		Rudesheim OpenGL ElementType UInt16.
		Rudesheim OpenGL ElementType UInt32
	}.

	self signed
		ifTrue:
		[
			types :=
			{
				Rudesheim OpenGL ElementType SInt8.
				Rudesheim OpenGL ElementType SInt16.
				Rudesheim OpenGL ElementType SInt32
			}.
		].

	^ types
		detect:
		[ :each |
			each byteSize = self byteSize.
		]
		ifNone:
		[
			Rudesheim OpenGL Native Error NotSupported
				signal:	'integers of ' , self byteSize printString , ' bytes'.
		].
]
