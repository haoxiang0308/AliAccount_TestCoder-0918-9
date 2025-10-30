#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "PlayerInputHandler.generated.h"

/**
 * APlayerInputHandler - Handles player input for Unreal Engine games
 * This class extends PlayerController to manage various input events
 */
UCLASS()
class APlayerInputHandler : public APlayerController
{
	GENERATED_BODY()

public:
	// Sets default values for this character's properties
	APlayerInputHandler();

protected:
	// Called when the game starts or when spawned
	virtual void BeginPlay() override;

public:	
	// Called every frame
	virtual void Tick(float DeltaTime) override;

	// Called to bind functionality to input
	virtual void SetupInputComponent() override;

	// Movement Input Functions
	void MoveForward(float Value);
	void MoveRight(float Value);

	// Look Input Functions
	void LookUp(float Value);
	void Turn(float Value);

	// Action Input Functions
	void Jump();
	void Shoot();
	void Interact();

private:
	// Variables to store input values
	float MoveForwardValue;
	float MoveRightValue;
};