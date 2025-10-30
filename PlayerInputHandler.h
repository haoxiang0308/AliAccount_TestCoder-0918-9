#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "PlayerInputHandler.generated.h"

UCLASS()
class UNREALINPUT_API APlayerInputHandler : public APlayerController
{
	GENERATED_BODY()

public:
	APlayerInputHandler();

protected:
	virtual void SetupInputComponent() override;
	virtual void BeginPlay() override;

private:
	// Input functions
	void MoveForward(float Value);
	void MoveRight(float Value);
	void LookUp(float Value);
	void Turn(float Value);
	void Jump();
	void Fire();

	// Input mapping context and action bindings
	UPROPERTY()
	class UInputMappingContext* InputMappingContext;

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