import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';
import { environment } from '../environments/environment';

@Injectable({
  providedIn: 'root'
})
export class ApiService {
  private baseUrl = environment.apiBaseUrl;
  private token = localStorage.getItem('jwtToken');

  private getAuthHeaders(): HttpHeaders {
    let headers = new HttpHeaders({ 'Content-Type': 'application/json' });
    if (this.token) {
      headers = headers.set('Authorization', `Bearer ${this.token}`);
    }
    return headers;
  }

  // Patient endpoints
  getPatients(firstName?: string, lastName?: string, page?: number, size?: number): Observable<any> {
    let params = '';
    if (firstName) params += `firstName=${firstName}&`;
    if (lastName) params += `lastName=${lastName}&`;
    if (page) params += `page=${page}&`;
    if (size) params += `size=${size}`;
    return this.http.get(`${this.baseUrl}/patients?${params}`, { headers: this.getAuthHeaders() });
  }

  getPatientById(id: string): Observable<any> {
    return this.http.get(`${this.baseUrl}/patients/${id}`, { headers: this.getAuthHeaders() });
  }

  createPatient(patient: any): Observable<any> {
    return this.http.post(`${this.baseUrl}/patients`, patient, { headers: this.getAuthHeaders() });
  }

  updatePatient(id: string, patient: any): Observable<any> {
    return this.http.put(`${this.baseUrl}/patients/${id}`, patient, { headers: this.getAuthHeaders() });
  }

  deletePatient(id: string): Observable<any> {
    return this.http.delete(`${this.baseUrl}/patients/${id}`, { headers: this.getAuthHeaders() });
  }

  // Doctor endpoints
  getDoctors(): Observable<any> {
    return this.http.get(`${this.baseUrl}/doctors`, { headers: this.getAuthHeaders() });
  }

  getDoctorById(id: string): Observable<any> {
    return this.http.get(`${this.baseUrl}/doctors/${id}`, { headers: this.getAuthHeaders() });
  }

  createDoctor(doctor: any): Observable<any> {
    return this.http.post(`${this.baseUrl}/doctors`, doctor, { headers: this.getAuthHeaders() });
  }

  updateDoctor(id: string, doctor: any): Observable<any> {
    return this.http.put(`${this.baseUrl}/doctors/${id}`, doctor, { headers: this.getAuthHeaders() });
  }

  // Appointment endpoints
  bookAppointment(appointment: any): Observable<any> {
    return this.http.post(`${this.baseUrl}/appointments`, appointment, { headers: this.getAuthHeaders() });
  }

  getAppointments(status?: string, date?: string, patientId?: string, doctorId?: string): Observable<any> {
    let params = '';
    if (status) params += `status=${status}&`;
    if (date) params += `date=${date}&`;
    if (patientId) params += `patientId=${patientId}&`;
    if (doctorId) params += `doctorId=${doctorId}`;
    return this.http.get(`${this.baseUrl}/appointments?${params}`, { headers: this.getAuthHeaders() });
  }

  getAppointmentsByPatient(patientId: string): Observable<any> {
    return this.http.get(`${this.baseUrl}/appointments/patient/${patientId}`, { headers: this.getAuthHeaders() });
  }

  completeAppointment(id: string): Observable<any> {
    return this.http.put(`${this.baseUrl}/appointments/${id}/status`, { status: 'COMPLETED' }, { headers: this.getAuthHeaders() });
  }

  cancelAppointment(id: string): Observable<any> {
    return this.http.put(`${this.baseUrl}/appointments/${id}/status`, { status: 'CANCELLED' }, { headers: this.getAuthHeaders() });
  }

  // Medical Record endpoints
  createRecord(record: any): Observable<any> {
    return this.http.post(`${this.baseUrl}/records`, record, { headers: this.getAuthHeaders() });
  }

  getRecordsByPatient(patientId: string): Observable<any> {
    return this.http.get(`${this.baseUrl}/records/patient/${patientId}`, { headers: this.getAuthHeaders() });
  }

  // Bill endpoints
  getBills(patientId?: string): Observable<any> {
    let params = '';
    if (patientId) params += `patientId=${patientId}`;
    return this.http.get(`${this.baseUrl}/bills${params ? '?' + params : ''}`, { headers: this.getAuthHeaders() });
  }

  createBill(bill: any): Observable<any> {
    return this.http.post(`${this.baseUrl}/bills`, bill, { headers: this.getAuthHeaders() });
  }

  updateBillStatus(billId: string, status: string): Observable<any> {
    return this.http.put(`${this.baseUrl}/bills/${billId}/status`, { status }, { headers: this.getAuthHeaders() });
  }

  // Dashboard stats
  getDashboardStats(): Observable<any> {
    return this.http.get(`${this.baseUrl}/dashboard/stats`, { headers: this.getAuthHeaders() });
  }

  // Auth endpoints
  login(credentials: any): Observable<any> {
    return this.http.post(`${this.baseUrl}/auth/login`, credentials);
  }

  register(patient: any): Observable<any> {
    return this.http.post(`${this.baseUrl}/auth/register`, patient);
  }

  logout(): void {
    localStorage.removeItem('jwtToken');
  }

  isLoggedIn(): boolean {
    return this.token !== null;
  }
}