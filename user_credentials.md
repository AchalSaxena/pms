# NIM · PVAP — User Credentials Reference

> **Portal URL:** `file:///C:/Users/hp/Desktop/PMS/index.html`  
> **Universal Password:** `Password123` (all accounts)

---

## Role Hierarchy

```
Director General
    └── Additional DG
            └── Department Heads (IT, Finance, Training, Admin, Legal, Hostel, Mess)
                    └── Section Heads
                            └── Employees
```

---

## Users

### 👑 Executive Leadership

| Name | Email | Password | Role | Dept | Init |
|---|---|---|---|---|---|
| Ahmad Kamal | `a.kamal@nim.gov.pk` | Password123 | Director General | — | AK |
| Rehana Siddiqui | `r.siddiqui@nim.gov.pk` | Password123 | Additional DG | — | RS |

**RBAC Permissions:**
- **Director General** → Full CRUD on all goals, KPIs, actions, risks, reviews, users
- **Additional DG** → Full CRUD except cannot create new strategic goals

---

### 🏢 Department Heads

| Name | Email | Password | Role | Dept | Init |
|---|---|---|---|---|---|
| Farid Ansari | `f.ansari@nim.gov.pk` | Password123 | Department Head | Administration | FA |
| Nadia Malik | `n.malik@nim.gov.pk` | Password123 | Department Head | Finance | NM |
| Omar Farouk | `o.farouk@nim.gov.pk` | Password123 | Department Head | IT | OF |
| Khalid Hussain | `k.hussain@nim.gov.pk` | Password123 | Department Head | Training | KH |
| Sara Khan | `s.khan@nim.gov.pk` | Password123 | Department Head | Legal | SK |
| Amir Rashid | `a.rashid@nim.gov.pk` | Password123 | Department Head | Hostel Mgmt | AR |
| Bilal Ahmed | `b.ahmed@nim.gov.pk` | Password123 | Department Head | Mess Mgmt | BA |

**RBAC Permissions:**
- Can create/edit actions, KPIs, and risks for their own department only
- Attempting cross-department actions shows Permission Denied toast
- Cannot access User Management page
- Cannot create new strategic goals

---

### 📋 Section Heads

| Name | Email | Password | Role | Dept | Init |
|---|---|---|---|---|---|
| Noor Ahmed | `n.ahmed@nim.gov.pk` | Password123 | Section Head | Training | NA |
| Rashid Ali | `r.ali@nim.gov.pk` | Password123 | Section Head | IT | RA |
| Ayesha Baig | `a.baig@nim.gov.pk` | Password123 | Section Head | Finance | AB |
| Tariq Butt | `t.butt@nim.gov.pk` | Password123 | Section Head | Administration | TB |
| Sana Mirza | `s.mirza@nim.gov.pk` | Password123 | Section Head | Legal | SM |

**RBAC Permissions:** Same as Department Heads (dept-scoped write, no user management)

---

### 👤 Employees

| Name | Email | Password | Role | Dept | Init |
|---|---|---|---|---|---|
| Zara Iqbal | `z.iqbal@nim.gov.pk` | Password123 | Employee | Training | ZI |
| Hassan Raza | `h.raza@nim.gov.pk` | Password123 | Employee | IT | HR |
| Maryam Shah | `m.shah@nim.gov.pk` | Password123 | Employee | Finance | MS |
| Imran Qureshi | `i.qureshi@nim.gov.pk` | Password123 | Employee | Administration | IQ |
| Sadia Nasir | `s.nasir@nim.gov.pk` | Password123 | Employee | Legal | SN |
| Kamran Akhtar | `k.akhtar@nim.gov.pk` | Password123 | Employee | Hostel Mgmt | KA |
| Faisal Dogar | `f.dogar@nim.gov.pk` | Password123 | Employee | Mess Mgmt | FD |
| Asma Tariq | `a.tariq@nim.gov.pk` | Password123 | Employee | Training | AT |

**RBAC Permissions:**
- Read-only across all pages except the Data Entry (KPI Data) tab
- Create Action, Schedule Review, Add Risk, Add User buttons are hidden
- Can submit KPI progress scores in Data Entry tab

---

## Quick Login Shortcuts (Login Screen)

| Button | Email Used |
|---|---|
| 👑 Ahmad Kamal (Director General) | a.kamal@nim.gov.pk |
| 💻 Omar Farouk (Head of IT) | o.farouk@nim.gov.pk |
| 📈 Nadia Malik (Head of Finance) | n.malik@nim.gov.pk |
| 🎓 Zara Iqbal (Training Employee) | z.iqbal@nim.gov.pk |

---

## Supabase Database Setup Steps

1. Go to your Supabase project → SQL Editor
2. Paste and run the schema SQL shown in the Connect Supabase overlay
3. Open the app → enter your Project URL and Anon Key
4. Click Save and Connect
5. When prompted, click Seed Database with Mock Data
6. Login with any credentials above using password Password123
