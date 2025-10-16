import { Component, OnInit } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  address?: {
    street: string;
    city: string;
    zipcode: string;
  };
  company?: {
    name: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile-container">
      <h2>User Profile</h2>
      <div class="profile-card" *ngIf="userProfile; else noUser">
        <div class="profile-header">
          <h3>{{ userProfile.firstName }} {{ userProfile.lastName }}</h3>
          <p class="username">@{{ userProfile.username }}</p>
        </div>
        <div class="profile-details">
          <div class="detail-item">
            <strong>Email:</strong> {{ userProfile.email }}
          </div>
          <div class="detail-item">
            <strong>Phone:</strong> {{ userProfile.phone }}
          </div>
          <div class="detail-item" *ngIf="userProfile.website">
            <strong>Website:</strong> 
            <a [href]="'http://' + userProfile.website" target="_blank">{{ userProfile.website }}</a>
          </div>
          <div class="detail-item" *ngIf="userProfile.address">
            <strong>Address:</strong>
            <div>{{ userProfile.address.street }}, {{ userProfile.address.city }} {{ userProfile.address.zipcode }}</div>
          </div>
          <div class="detail-item" *ngIf="userProfile.company">
            <strong>Company:</strong> {{ userProfile.company.name }}
          </div>
        </div>
      </div>
      <ng-template #noUser>
        <p>User profile not found.</p>
      </ng-template>
    </div>
  `,
  styles: [`
    .user-profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      font-family: Arial, sans-serif;
    }
    
    .profile-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      background-color: #f9f9f9;
    }
    
    .profile-header h3 {
      margin: 0 0 10px 0;
      color: #333;
    }
    
    .username {
      color: #666;
      font-style: italic;
      margin: 0 0 15px 0;
    }
    
    .profile-details {
      margin-top: 15px;
    }
    
    .detail-item {
      margin-bottom: 10px;
      padding-bottom: 10px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item:last-child {
      border-bottom: none;
    }
    
    a {
      color: #007bff;
      text-decoration: none;
    }
    
    a:hover {
      text-decoration: underline;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile | undefined;

  ngOnInit(): void {
    // In a real application, this would come from a service
    this.userProfile = {
      id: 1,
      firstName: 'John',
      lastName: 'Doe',
      email: 'john.doe@example.com',
      username: 'johndoe',
      phone: '+1-234-567-8900',
      website: 'johndoe.example.com',
      address: {
        street: '123 Main St',
        city: 'New York',
        zipcode: '10001'
      },
      company: {
        name: 'Example Corp'
      }
    };
  }
}