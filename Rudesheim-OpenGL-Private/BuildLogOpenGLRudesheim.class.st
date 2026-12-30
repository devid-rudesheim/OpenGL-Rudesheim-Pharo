Class {
	#name : 'BuildLogOpenGLRudesheim',
	#superclass : 'Object',
	#category : 'Rudesheim-OpenGL-Private-Defines',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Defines'
}

{ #category : 'accessing' }
BuildLogOpenGLRudesheim class >> capacity [
	^ 4096.
]

{ #category : 'accessing' }
BuildLogOpenGLRudesheim class >> programNamed: aNameInteger [
	|
		log
	|

	log :=
		ByteArray
			new:	self capacity.

	Rudesheim OpenGL Native Functions
		programInformationLog:	aNameInteger
		capacity:	log size
		into:	log.

	^
	(
		log
			copyUpTo:	0
	) asString.
]

{ #category : 'accessing' }
BuildLogOpenGLRudesheim class >> shaderNamed: aNameInteger [
	|
		log
	|

	log :=
		ByteArray
			new:	self capacity.

	Rudesheim OpenGL Native Functions
		shaderInformationLog:	aNameInteger
		capacity:	log size
		into:	log.

	^
	(
		log
			copyUpTo:	0
	) asString.
]
