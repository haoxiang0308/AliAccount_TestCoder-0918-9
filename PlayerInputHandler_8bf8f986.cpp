// Fill out your copyright notice in the Description page of Project Settings.

#include "AIPlayerController.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputActionValue.h"

// Sets default values
AIPlayerController::AIPlayerController()
{
	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void AIPlayerController::BeginPlay()
{
	Super::BeginPlay();
	
	// Add Input Mapping Context
	if (APlayerController* PlayerController = Cast<APlayerController>(GetController()))
	{
		if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(PlayerController->GetLocalPlayer()))
		{
			Subsystem->AddMappingContext(DefaultMappingContext, 0);
		}
	}
}

// Called every frame
void AIPlayerController::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);
}

// Called to bind functionality to input
void AIPlayerController::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Set up action bindings
	if (UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(InputComponent))
	{
		// Jumping
		EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Started, this, &AIPlayerController::Jump);

		// Moving
		EnhancedInputComponent->BindAction(MoveForwardAction, ETriggerEvent::Triggered, this, &AIPlayerController::MoveForward);
		EnhancedInputComponent->BindAction(MoveRightAction, ETriggerEvent::Triggered, this, &AIPlayerController::MoveRight);

		// Looking
		EnhancedInputComponent->BindAction(LookUpAction, ETriggerEvent::Triggered, this, &AIPlayerController::LookUp);
		EnhancedInputComponent->BindAction(TurnAction, ETriggerEvent::Triggered, this, &AIPlayerController::Turn);
		
		// Fire
		EnhancedInputComponent->BindAction(FireAction, ETriggerEvent::Started, this, &AIPlayerController::Fire);
	}
}

void AIPlayerController::MoveForward(float Value)
{
	// Handle forward/backward movement
	if (Value != 0.0f)
	{
		// Add movement in the forward direction
		AddMovementInput(GetActorForwardVector(), Value);
	}
}

void AIPlayerController::MoveRight(float Value)
{
	// Handle right/left movement
	if (Value != 0.0f)
	{
		// Add movement in the right direction
		AddMovementInput(GetActorRightVector(), Value);
	}
}

void AIPlayerController::LookUp(float Value)
{
	// Handle look up/down
	if (Value != 0.0f)
	{
		// Add pitch input to the controller
		AddControllerPitchInput(Value);
	}
}

void AIPlayerController::Turn(float Value)
{
	// Handle turning
	if (Value != 0.0f)
	{
		// Add yaw input to the controller
		AddControllerYawInput(Value);
	}
}

void AIPlayerController::Jump()
{
	// Handle jump action
	// You can add custom jump logic here
	ACharacter* Character = Cast<ACharacter>(GetPawn());
	if (Character)
	{
		Character->Jump();
	}
}

void AIPlayerController::Fire()
{
	// Handle fire action
	// You can add custom firing logic here
	UE_LOG(LogTemp, Log, TEXT("Fire action triggered!"));
}