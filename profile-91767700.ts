import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  address: string;
  bio: string;
  avatarUrl?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img 
          *ngIf="user.avatarUrl" 
          [src]="user.avatarUrl" 
          [alt]="'Profile of ' + user.firstName + ' ' + user.lastName"
          class="avatar"
        >
        <div class="no-avatar" *ngIf="!user.avatarUrl">
          <span>{{ user.firstName.charAt(0) }}{{ user.lastName.charAt(0) }}</span>
        </div>
        <div class="profile-name">
          <h1>{{ user.firstName }} {{ user.lastName }}</h1>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <strong>Email:</strong>
          <span>{{ user.email }}</span>
        </div>
        <div class="detail-item">
          <strong>Phone:</strong>
          <span>{{ user.phone }}</span>
        </div>
        <div class="detail-item">
          <strong>Address:</strong>
          <span>{{ user.address }}</span>
        </div>
        <div class="detail-item">
          <strong>Bio:</strong>
          <p class="bio">{{ user.bio }}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      background-color: #f9f9f9;
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
      padding-bottom: 15px;
      border-bottom: 1px solid #ddd;
    }
    
    .avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      margin-right: 20px;
      object-fit: cover;
    }
    
    .no-avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      background-color: #007bff;
      display: flex;
      align-items: center;
      justify-content: center;
      color: white;
      font-size: 24px;
      font-weight: bold;
      margin-right: 20px;
    }
    
    .profile-name h1 {
      margin: 0;
      color: #333;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      margin-bottom: 15px;
      display: flex;
      flex-direction: column;
    }
    
    .detail-item strong {
      margin-bottom: 5px;
      color: #555;
    }
    
    .detail-item span, .detail-item p {
      margin: 0;
      color: #666;
    }
    
    .bio {
      white-space: pre-wrap;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}