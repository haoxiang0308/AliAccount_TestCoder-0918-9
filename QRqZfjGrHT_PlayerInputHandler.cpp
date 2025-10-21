#include "QRqZfjGrHT_PlayerInputHandler.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputAction.h"
#include "InputMappingContext.h"

// Sets default values for this character's properties
AQRqZfjGrHT_PlayerInputHandler::AQRqZfjGrHT_PlayerInputHandler()
{
	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void AQRqZfjGrHT_PlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();

	// Get the enhanced input subsystem
	if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(GetLocalPlayer()))
	{
		// Add the input mapping context
		Subsystem->AddMappingContext(InputMappingContext, 0);
	}
}

// Called every frame
void AQRqZfjGrHT_PlayerInputHandler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);
}

// Called to bind functionality to input
void AQRqZfjGrHT_PlayerInputHandler::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Set up action bindings
	if (UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(InputComponent))
	{
		// Movement
		EnhancedInputComponent->BindAction(MoveForwardAction, ETriggerEvent::Triggered, this, &AQRqZfjGrHT_PlayerInputHandler::MoveForward);
		EnhancedInputComponent->BindAction(MoveRightAction, ETriggerEvent::Triggered, this, &AQRqZfjGrHT_PlayerInputHandler::MoveRight);

		// Look
		EnhancedInputComponent->BindAction(LookUpAction, ETriggerEvent::Triggered, this, &AQRqZfjGrHT_PlayerInputHandler::LookUp);
		EnhancedInputComponent->BindAction(TurnAction, ETriggerEvent::Triggered, this, &AQRqZfjGrHT_PlayerInputHandler::Turn);

		// Actions
		EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Started, this, &AQRqZfjGrHT_PlayerInputHandler::Jump);
		EnhancedInputComponent->BindAction(FireAction, ETriggerEvent::Started, this, &AQRqZfjGrHT_PlayerInputHandler::Fire);
	}
}

// Movement input functions
void AQRqZfjGrHT_PlayerInputHandler::MoveForward(float Value)
{
	// Add forward movement logic here
	if (Value != 0.0f)
	{
		// Forward movement
		AddMovementInput(GetActorForwardVector(), Value);
	}
}

void AQRqZfjGrHT_PlayerInputHandler::MoveRight(float Value)
{
	// Add right movement logic here
	if (Value != 0.0f)
	{
		// Right movement
		AddMovementInput(GetActorRightVector(), Value);
	}
}

// Look input functions
void AQRqZfjGrHT_PlayerInputHandler::LookUp(float Value)
{
	// Add look up/down logic here
	if (Value != 0.0f)
	{
		// Look up/down
		AddControllerPitchInput(Value);
	}
}

void AQRqZfjGrHT_PlayerInputHandler::Turn(float Value)
{
	// Add turn logic here
	if (Value != 0.0f)
	{
		// Turn left/right
		AddControllerYawInput(Value);
	}
}

// Action input functions
void AQRqZfjGrHT_PlayerInputHandler::Jump()
{
	// Add jump logic here
	// Example: ACharacter::Jump();
}

void AQRqZfjGrHT_PlayerInputHandler::Fire()
{
	// Add fire logic here
	// Example: Implement shooting functionality
}