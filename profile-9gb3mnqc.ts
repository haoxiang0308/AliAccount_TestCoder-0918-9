import { Component, OnInit } from '@angular/core';

interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  dateOfBirth: Date;
  address: string;
  bio: string;
  avatar: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img [src]="userProfile.avatar || 'https://via.placeholder.com/150'" 
             alt="Profile Picture" 
             class="profile-avatar">
        <div class="profile-basic-info">
          <h1>{{ userProfile.firstName }} {{ userProfile.lastName }}</h1>
          <p class="profile-email">{{ userProfile.email }}</p>
          <p class="profile-phone">{{ userProfile.phone }}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-section">
          <h2>Personal Information</h2>
          <div class="info-item">
            <strong>Date of Birth:</strong> {{ userProfile.dateOfBirth | date }}
          </div>
          <div class="info-item">
            <strong>Address:</strong> {{ userProfile.address }}
          </div>
        </div>
        
        <div class="detail-section">
          <h2>About</h2>
          <p>{{ userProfile.bio }}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 800px;
      margin: 0 auto;
      padding: 20px;
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 30px;
      padding-bottom: 20px;
      border-bottom: 1px solid #eee;
    }
    
    .profile-avatar {
      width: 150px;
      height: 150px;
      border-radius: 50%;
      margin-right: 30px;
      object-fit: cover;
    }
    
    .profile-basic-info h1 {
      margin: 0 0 10px 0;
      color: #333;
    }
    
    .profile-email, .profile-phone {
      margin: 5px 0;
      color: #666;
    }
    
    .profile-details {
      margin-top: 20px;
    }
    
    .detail-section {
      margin-bottom: 25px;
    }
    
    .detail-section h2 {
      border-bottom: 2px solid #007bff;
      padding-bottom: 5px;
      margin-bottom: 15px;
      color: #333;
    }
    
    .info-item {
      margin: 10px 0;
      padding: 8px 0;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    dateOfBirth: new Date(1990, 5, 15),
    address: '123 Main Street, New York, NY 10001',
    bio: 'Software developer with 5 years of experience in web development. Passionate about creating user-friendly applications and learning new technologies.',
    avatar: 'https://via.placeholder.com/150'
  };

  constructor() { }

  ngOnInit(): void {
    // This is where you would typically load user data from a service
  }
}