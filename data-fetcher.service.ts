import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface ApiResponse {
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetcherService {
  private baseUrl: string = 'https://jsonplaceholder.typicode.com'; // Example API base URL

  constructor(private http: HttpClient) { }

  /**
   * GET request method
   * @param endpoint API endpoint to fetch data from
   * @returns Observable of the API response
   */
  getData<T = ApiResponse>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url);
  }

  /**
   * POST request method
   * @param endpoint API endpoint to post data to
   * @param data Data to be sent in the request body
   * @returns Observable of the API response
   */
  postData<T = ApiResponse>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.post<T>(url, data, { headers });
  }

  /**
   * PUT request method
   * @param endpoint API endpoint to update data at
   * @param data Data to be sent in the request body
   * @returns Observable of the API response
   */
  putData<T = ApiResponse>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.put<T>(url, data, { headers });
  }

  /**
   * DELETE request method
   * @param endpoint API endpoint to delete data from
   * @returns Observable of the API response
   */
  deleteData<T = ApiResponse>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<T>(url);
  }

  /**
   * Generic request method with custom headers
   * @param endpoint API endpoint
   * @param options Custom options for the request
   * @returns Observable of the API response
   */
  customRequest<T = ApiResponse>(endpoint: string, options?: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.request<T>(options?.method || 'GET', url, options);
  }
}