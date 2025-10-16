#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "AIPlayerController.generated.h"

/**
 * A player controller class that handles player input in Unreal Engine
 */
UCLASS()
class AIPlayerController : public APlayerController
{
	GENERATED_BODY()

public:
	// Sets default values for this character's properties
	AIPlayerController();

protected:
	// Called when the game starts or when spawned
	virtual void BeginPlay() override;

public:	
	// Called every frame
	virtual void Tick(float DeltaTime) override;

	// Called to bind functionality to input
	virtual void SetupInputComponent() override;

	// Movement functions
	void MoveForward(float Value);
	void MoveRight(float Value);

	// Look functions
	void LookUp(float Value);
	void Turn(float Value);

	// Action functions
	void Jump();
	void Fire();

private:
	// Input mapping context
	UPROPERTY()
	class UInputMappingContext* DefaultMappingContext;

	// Input action references
	UPROPERTY()
	class UInputAction* MoveForwardAction;
	UPROPERTY()
	class UInputAction* MoveRightAction;
	UPROPERTY()
	class UInputAction* LookUpAction;
	UPROPERTY()
	class UInputAction* TurnAction;
	UPROPERTY()
	class UInputAction* JumpAction;
	UPROPERTY()
	class UInputAction* FireAction;
};