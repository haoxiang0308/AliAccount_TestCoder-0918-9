import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface ApiResponse<T = any> {
  data?: T;
  error?: string;
  status?: number;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private baseUrl: string = '';

  constructor(private http: HttpClient) {}

  /**
   * GET request
   */
  getData<T>(url: string, options?: any): Observable<ApiResponse<T>> {
    return this.http.get<ApiResponse<T>>(url, options);
  }

  /**
   * POST request
   */
  postData<T>(url: string, body: any, options?: any): Observable<ApiResponse<T>> {
    return this.http.post<ApiResponse<T>>(url, body, options);
  }

  /**
   * PUT request
   */
  putData<T>(url: string, body: any, options?: any): Observable<ApiResponse<T>> {
    return this.http.put<ApiResponse<T>>(url, body, options);
  }

  /**
   * DELETE request
   */
  deleteData<T>(url: string, options?: any): Observable<ApiResponse<T>> {
    return this.http.delete<ApiResponse<T>>(url, options);
  }

  /**
   * Set base URL for all requests
   */
  setBaseUrl(url: string): void {
    this.baseUrl = url;
  }

  /**
   * GET request with base URL
   */
  getDataWithBaseUrl<T>(endpoint: string, options?: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url, options);
  }

  /**
   * POST request with base URL
   */
  postDataWithBaseUrl<T>(endpoint: string, body: any, options?: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.post<T>(url, body, options);
  }
}