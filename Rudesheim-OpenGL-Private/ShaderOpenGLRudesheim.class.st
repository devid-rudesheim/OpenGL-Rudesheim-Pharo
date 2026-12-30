Class {
	#name : 'ShaderOpenGLRudesheim',
	#superclass : 'HandleNativeOpenGLRudesheim',
	#category : 'Rudesheim-OpenGL-Private-Objects',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Objects'
}

{ #category : 'instance creation' }
ShaderOpenGLRudesheim class >> context: aContextOpenGLRudesheim
kind: aKindInteger
source: aSourceString [
	|
		shader
		source
		holder
		status
	|

	shader := self basicNew.

	shader
		setContext:	aContextOpenGLRudesheim
		name:
		(
			Rudesheim OpenGL Native Functions
				createShader:	aKindInteger
		).

	shader name = 0
		ifTrue:
		[
			Rudesheim OpenGL Native Error ShaderCreationFailed
				signal:	'no shader'.
		].

	source :=
		ExternalAddress
			fromString:	aSourceString.

	holder :=
		ExternalAddress
			allocate:	8.
	[
		holder
			pointerAt:	1
			put:	source.

		Rudesheim OpenGL Native Functions
			shaderSource:	shader name
			strings:	holder.
	]
		ensure:
		[
			holder free.
			source free.
		].

	Rudesheim OpenGL Native Functions
		compileShader:	shader name.

	status :=
		ByteArray
			new:	4.

	Rudesheim OpenGL Native Functions
		shader:	shader name
		parameter:	35713
		value:	status.

	(
		status
			signedLongAt:	1
	) = 0
		ifTrue:
		[
			|
				log
			|

			log :=
				Rudesheim OpenGL BuildLog
					shaderNamed:	shader name.

			shader releaseRudesheim.

			Rudesheim OpenGL Native Error ShaderCompileFailed
				signal:	log.
		].

	^ shader.
]

{ #category : 'releasing' }
ShaderOpenGLRudesheim class >> newDeletionOfName: aNameInteger [
	^
	[
		Rudesheim OpenGL Native Functions
			deleteShader:	aNameInteger.
	].
]
