.MODEL SMALL
.STACK 100h

; ---------------- field sizes ----------------
ID_SIZE           EQU 5
PASS_SIZE         EQU 8
NAME_SIZE         EQU 20
DEPT_CODE_SIZE    EQU 4
BATCH_SIZE        EQU 4
COURSE_CODE_SIZE  EQU 6
COURSE_TITLE_SIZE EQU 20
DAY_SIZE          EQU 3
TIME_SIZE         EQU 5
ROOM_SIZE         EQU 4
NUM_BUF_SIZE      EQU 3

; ---------------- course record (47 bytes) ----------------
OFF_C_CODE        EQU 0
OFF_C_TITLE       EQU 6
OFF_C_DEPT        EQU 26
OFF_C_TEACHER     EQU 30
OFF_C_DAY         EQU 35
OFF_C_TIME        EQU 38
OFF_C_ROOM        EQU 43
COURSE_REC_SIZE   EQU 47
MAX_COURSES       EQU 15

; ---------------- student record (41 bytes) ----------------
OFF_S_ID          EQU 0
OFF_S_PASS        EQU 5
OFF_S_NAME        EQU 13
OFF_S_DEPT        EQU 33
OFF_S_BATCH       EQU 37
STUDENT_REC_SIZE  EQU 41
MAX_STUDENTS      EQU 20

; ---------------- teacher record (37 bytes) ----------------
OFF_T_ID          EQU 0
OFF_T_PASS        EQU 5
OFF_T_NAME        EQU 13
OFF_T_DEPT        EQU 33
TEACHER_REC_SIZE  EQU 37
MAX_TEACHERS      EQU 8

; ---------------- enrollment record (11 bytes) ----------------
OFF_E_SID         EQU 0
OFF_E_CCODE       EQU 5
ENROLL_REC_SIZE   EQU 11
MAX_ENROLL        EQU 40

; ---------------- academic record (17 bytes) ----------------
OFF_R_SID         EQU 0
OFF_R_CCODE       EQU 5
OFF_R_PRESENT     EQU 11
OFF_R_TOTAL       EQU 13
OFF_R_MARKS       EQU 15
RECORD_REC_SIZE   EQU 17
MAX_RECORDS       EQU 40

.DATA
    AdminID   DB 'admin'
    AdminPass DB 'admin123'

    Courses     DB 'CSE101','Computer Science 1', 2 DUP(' '),'CSE ','T0001','MWF','10:00','301 '
                DB 658 DUP(' ')
    CourseCount DW 1

    StudentData DB 'S0001','12345678','John Doe', 12 DUP(' '),'CSE ','2024'
                DB 779 DUP(' ')
    StudentCount DW 1

    TeacherData DB 'T0001','teach123','Dr. Alan Turing', 5 DUP(' '),'CSE '
                DB 259 DUP(' ')
    TeacherCount DW 1

    Enrollments DB 'S0001','CSE101'
                DB 429 DUP(' ')
    EnrollCount DW 1

    RecordsData DB 'S0001','CSE101'
                DW 25, 30, 85
                DB 663 DUP(' ')
    RecordCount DW 1

    UserRole     DB 0
    CurrentIndex DW 0

    TempID     DB ID_SIZE DUP(' ')
    TempPass   DB PASS_SIZE DUP(' ')
    TempCourse DB COURSE_CODE_SIZE DUP(' ')
    NumBuf     DB NUM_BUF_SIZE DUP(' ')

    Idx            DW 0
    TargetIndex    DW 0
    IsNewRow       DB 0
    SumPoints      DW 0
    CountPoints    DW 0
    PresentTemp    DW 0
    TotalTemp      DW 0
    GradePointTemp DW 0
    GradeLabels    DB 'A+','A ','B ','C ','D ','F ' 

    DEL_TABLE_BASE DW 0
    DEL_REC_SIZE   DW 0
    DEL_COUNT_PTR  DW 0
    DEL_FILL_CHAR  DB ' '

    InputMax  DB 30
    InputLen  DB 0
    InputText DB 50 DUP(' ')

    FileName   DB 'STUDENT.DAT',0
    FileHandle DW 0

    MsgWelcome      DB 13,10,'===================================='
                    DB 13,10,'    UNIVERSITY MANAGEMENT SYSTEM    '
                    DB 13,10,'===================================='
                    DB 13,10,'Default Logins:'
                    DB 13,10,' Admin  : admin / admin123'
                    DB 13,10,' Teacher: T0001 / teach123'
                    DB 13,10,' Student: S0001 / 12345678'
                    DB 13,10,' (Enter 0 at ID prompt to Exit)'
                    DB 13,10,'------------------------------------',13,10,'$'
    MsgEnterID      DB 'Enter ID: $'
    MsgEnterPass    DB 'Enter Password: $'
    MsgInvalidLogin DB 13,10,'Invalid ID or Password!$'

    MsgAdminMenu    DB 13,10,'--- Admin Menu ---'
                    DB 13,10,'1. Dashboard'
                    DB 13,10,'2. Course Management'
                    DB 13,10,'3. Teacher Management'
                    DB 13,10,'4. Student Management'
                    DB 13,10,'5. Logout'
                    DB 13,10,'6. Exit'
                    DB 13,10,'Enter choice: $'

    MsgTeacherMenu  DB 13,10,'--- Teacher Menu ---'
                    DB 13,10,'1. Profile'
                    DB 13,10,'2. My Courses'
                    DB 13,10,'3. Add / Update Attendance & Marks'
                    DB 13,10,'4. Delete Attendance & Marks'
                    DB 13,10,'5. Logout'
                    DB 13,10,'6. Exit'
                    DB 13,10,'Enter choice: $'

    MsgStudentMenu  DB 13,10,'--- Student Menu ---'
                    DB 13,10,'1. Profile'
                    DB 13,10,'2. Course Registration (Add Course)'
                    DB 13,10,'3. Drop Course (Delete Course)'
                    DB 13,10,'4. Academic Record'
                    DB 13,10,'5. Logout'
                    DB 13,10,'6. Exit'
                    DB 13,10,'Enter choice: $'

    MsgCourseMenu   DB 13,10,'--- Course Management ---'
                    DB 13,10,'1. Add Course'
                    DB 13,10,'2. View All Courses'
                    DB 13,10,'3. Delete Course'
                    DB 13,10,'4. Update Course'
                    DB 13,10,'5. Back'
                    DB 13,10,'Enter choice: $'

    MsgTeacherMgMenu DB 13,10,'--- Teacher Management ---'
                    DB 13,10,'1. Add Teacher'
                    DB 13,10,'2. View All Teachers'
                    DB 13,10,'3. Delete Teacher'
                    DB 13,10,'4. Update Teacher'
                    DB 13,10,'5. Back'
                    DB 13,10,'Enter choice: $'

    MsgStudentMgMenu DB 13,10,'--- Student Management ---'
                    DB 13,10,'1. Add Student'
                    DB 13,10,'2. View All Students'
                    DB 13,10,'3. Delete Student'
                    DB 13,10,'4. Update Student'
                    DB 13,10,'5. Back'
                    DB 13,10,'Enter choice: $'

    MsgEnterName       DB 'Enter Name: $'
    MsgEnterDept       DB 'Enter Department Code (4 chars): $'
    MsgEnterBatch      DB 'Enter Batch (4 chars): $'
    MsgEnterCourseCode DB 'Enter Course Code (6 chars): $'
    MsgEnterTitle      DB 'Enter Course Title: $'
    MsgEnterTeacher    DB 'Enter Teacher ID (5 chars): $'
    MsgEnterDay        DB 'Enter Day (e.g. MWF): $'
    MsgEnterTime       DB 'Enter Time (e.g. 10:00): $'
    MsgEnterRoom       DB 'Enter Room (4 chars): $'
    MsgEnterPresent    DB 'Enter Classes Present: $'
    MsgEnterTotal      DB 'Enter Total Classes Held: $'
    MsgEnterMarks      DB 'Enter Marks (0-100): $'
    MsgRegisterPrompt  DB 13,10,'Enter Course Code to register (Enter to skip): $'
    MsgDropPrompt      DB 13,10,'Enter Course Code to drop (Enter to cancel): $'

    MsgAddSuccess      DB 13,10,'Record added successfully!$'
    MsgUpdateSuccess   DB 13,10,'Record updated successfully!$'
    MsgDeleteSuccess   DB 13,10,'Record deleted successfully!$'
    MsgStorageFull     DB 13,10,'Storage is full!$'
    MsgCourseNotFound  DB 13,10,'Course code not found!$'
    MsgStudentNotFound DB 13,10,'Student ID not found!$'
    MsgTeacherNotFound DB 13,10,'Teacher ID not found!$'
    MsgRecordNotFound  DB 13,10,'Record not found!$'
    MsgNotEnrolled     DB 13,10,'Not registered in this course!$'
    MsgNoRegCourses    DB 13,10,'You are not registered in any course.$'
    MsgAlreadyReg      DB 13,10,'Already registered for this course!$'
    MsgDuplicateID     DB 13,10,'ID or Code already exists!$'
    MsgNoRecords       DB 13,10,'No records found.$'

    MsgSearchID        DB 'Enter Student ID: $'
    MsgLabelID         DB 13,10,'ID         : $'
    MsgLabelName       DB 'Name       : $'
    MsgLabelDept       DB 'Department : $'
    MsgLabelBatch      DB 'Batch      : $'

    MsgDashHeader      DB 13,10,'--- University Statistics ---',13,10,'$'
    MsgDashStudents    DB 'Total Students    : $'
    MsgDashTeachers    DB 'Total Teachers    : $'
    MsgDashCourses     DB 'Total Courses     : $'
    MsgDashEnroll      DB 'Total Enrollments : $'

    MsgCourseListHeader DB 13,10,'CODE   TITLE                DEPT TCHID DAY TIME  ROOM'
                        DB 13,10,'------ -------------------- ---- ----- --- ----- ----',13,10,'$'
    MsgStudentListHeader DB 13,10,'ID    NAME                 DEPT BATCH'
                         DB 13,10,'----- -------------------- ---- -----',13,10,'$'
    MsgTeacherListHeader DB 13,10,'ID    NAME                 DEPT'
                         DB 13,10,'----- -------------------- ----',13,10,'$'
    MsgMyRegHeader      DB 13,10,'Your Registered Courses:'
                        DB 13,10,'CODE   DAY TIME  ROOM'
                        DB 13,10,'------ --- ----- ----',13,10,'$'
    MsgAcademicHeader   DB 13,10,'COURSE ATTENDANCE  PERCENT  MARKS  GRADE'
                        DB 13,10,'------ ----------- -------- ------ -----',13,10,'$'

    MsgGpaLabel     DB 13,10,'Overall GPA: $'
    MsgPercentSign  DB '%$'
    MsgSlash        DB '/$'
    MsgUpdatePrompt DB 13,10,'Enter updated details (press Enter to keep current):',13,10,'$'
    MsgAskEdit      DB 13,10,'Edit profile? (1=Yes, Any other key=Return): $'
    MsgFileError    DB 13,10,'File I/O error.$'
    MsgGoodbye      DB 13,10,'Data saved. Goodbye!',13,10,'$'
    MsgPressKey     DB 13,10,'Press any key to continue...$'
    CRLF            DB 13,10,'$'

.CODE

MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    MOV ES, AX
    CALL LOAD_FROM_FILE
MAIN_LOOP:
    CALL LOGIN_SCREEN
    CMP UserRole, 0
    JE GO_ADMIN
    CMP UserRole, 1
    JE GO_TEACHER
    CALL STUDENT_MENU
    JMP MAIN_LOOP
GO_TEACHER:
    CALL TEACHER_MENU
    JMP MAIN_LOOP
GO_ADMIN:
    CALL ADMIN_MENU
    JMP MAIN_LOOP
MAIN ENDP

; ====================================================================
; LOGIN
; ====================================================================

LOGIN_SCREEN PROC
LOGIN_RETRY:
    CALL CLR_SCR
    LEA DI, TempID
    MOV CX, ID_SIZE
    CALL CLEAR_FIELD
    LEA DI, TempPass
    MOV CX, PASS_SIZE
    CALL CLEAR_FIELD

    MOV DX, OFFSET MsgWelcome
    MOV AH, 09h
    INT 21h
    MOV DX, OFFSET MsgEnterID
    LEA DI, TempID
    MOV CX, ID_SIZE
    CALL INPUT_FIELD
    CMP InputLen, 1
    JNE LS_NOT_EXIT
    CMP InputText, '0'
    JNE LS_NOT_EXIT
    CALL EXIT_PROGRAM
LS_NOT_EXIT:
    MOV DX, OFFSET MsgEnterPass
    LEA DI, TempPass
    MOV CX, PASS_SIZE
    CALL INPUT_FIELD

    LEA SI, TempID
    LEA DI, AdminID
    MOV CX, ID_SIZE
    CALL COMPARE_FIELD
    JNE CHECK_TEACHER_LOGIN
    LEA SI, TempPass
    LEA DI, AdminPass
    MOV CX, PASS_SIZE
    CALL COMPARE_FIELD
    JNE CHECK_TEACHER_LOGIN
    MOV UserRole, 0
    JMP LOGIN_DONE

CHECK_TEACHER_LOGIN:
    CALL FIND_TEACHER_BY_ID
    JC CHECK_STUDENT_LOGIN
    MOV CurrentIndex, AX
    CALL GET_TEACHER_ADDR
    MOV SI, BX
    ADD SI, OFF_T_PASS
    LEA DI, TempPass
    MOV CX, PASS_SIZE
    CALL COMPARE_FIELD
    JNE CHECK_STUDENT_LOGIN
    MOV UserRole, 1
    JMP LOGIN_DONE

CHECK_STUDENT_LOGIN:
    CALL FIND_STUDENT_BY_ID
    JC LOGIN_FAIL
    MOV CurrentIndex, AX
    CALL GET_STUDENT_ADDR
    MOV SI, BX
    ADD SI, OFF_S_PASS
    LEA DI, TempPass
    MOV CX, PASS_SIZE
    CALL COMPARE_FIELD
    JNE LOGIN_FAIL
    MOV UserRole, 2
    JMP LOGIN_DONE

LOGIN_FAIL:
    MOV DX, OFFSET MsgInvalidLogin
    MOV AH, 09h
    INT 21h
    MOV AH, 01h
    INT 21h
    JMP LOGIN_RETRY

LOGIN_DONE:
    RET
LOGIN_SCREEN ENDP

; ====================================================================
; BASIC HELPERS
; ====================================================================

CLR_SCR PROC
    MOV AH, 06h
    MOV AL, 0
    MOV BH, 07h
    MOV CX, 0000h
    MOV DX, 184Fh
    INT 10h
    MOV AH, 02h
    MOV BH, 0
    MOV DH, 0
    MOV DL, 0
    INT 10h
    RET
CLR_SCR ENDP

PRINT_NL PROC
    PUSH AX
    PUSH DX
    MOV DX, OFFSET CRLF
    MOV AH, 09h
    INT 21h
    POP DX
    POP AX
    RET
PRINT_NL ENDP

PRINT_SPACE PROC
    PUSH AX
    PUSH DX
    MOV DL, ' '
    MOV AH, 02h
    INT 21h
    POP DX
    POP AX
    RET
PRINT_SPACE ENDP

; CX = number of spaces to print
PRINT_SPACES PROC
    PUSH AX
    PUSH CX
    PUSH DX
PSP_LOOP:
    CMP CX, 0
    JE PSP_DONE
    MOV DL, ' '
    MOV AH, 02h
    INT 21h
    DEC CX
    JMP PSP_LOOP
PSP_DONE:
    POP DX
    POP CX
    POP AX
    RET
PRINT_SPACES ENDP

PAUSE_KEY PROC
    MOV DX, OFFSET MsgPressKey
    MOV AH, 09h
    INT 21h
    MOV AH, 01h
    INT 21h
    RET
PAUSE_KEY ENDP

; DX = message offset : prints it, then waits for a key
SHOW_MSG PROC
    MOV AH, 09h
    INT 21h
    CALL PAUSE_KEY
    RET
SHOW_MSG ENDP

; SI = source, CX = length
PRINT_FIELD PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
PF_LOOP:
    CMP CX, 0
    JE PF_DONE
    MOV DL, [SI]
    MOV AH, 02h
    INT 21h
    INC SI
    DEC CX
    JMP PF_LOOP
PF_DONE:
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_FIELD ENDP

; DI = destination, CX = length : fills with spaces
CLEAR_FIELD PROC
    PUSH AX
    PUSH CX
    PUSH DI
    MOV AL, ' '
    CLD
    REP STOSB
    POP DI
    POP CX
    POP AX
    RET
CLEAR_FIELD ENDP

; copies InputText into [DI] (max CX chars) if something was typed
STORE_FIELD PROC
    CMP InputLen, 0
    JE SF_DONE
    PUSH CX
    PUSH DI
    CALL CLEAR_FIELD
    POP DI
    POP CX
    MOV AL, InputLen
    MOV AH, 0
    CMP AX, CX
    JBE SF_COPY
    MOV AX, CX
SF_COPY:
    MOV CX, AX
    PUSH SI
    PUSH DI
    LEA SI, InputText
    CLD
    REP MOVSB
    POP DI
    POP SI
SF_DONE:
    RET
STORE_FIELD ENDP

READ_LINE PROC
    MOV DX, OFFSET InputMax
    MOV AH, 0Ah
    INT 21h
    CALL PRINT_NL
    RET
READ_LINE ENDP

; DX = prompt, DI = destination, CX = size
INPUT_FIELD PROC
    PUSH CX
    PUSH DI
    MOV AH, 09h
    INT 21h
    CALL READ_LINE
    POP DI
    POP CX
    PUSH DI
    PUSH CX
    CALL STORE_FIELD
    POP CX
    POP DI
    RET
INPUT_FIELD ENDP

; SI, DI, CX -> ZF=1 if equal (case-insensitive)
COMPARE_FIELD PROC
    PUSH SI
    PUSH DI
    PUSH CX
    PUSH AX
    PUSH BX
CF_LOOP:
    CMP CX, 0
    JE CF_MATCH
    MOV AL, [SI]
    MOV BL, [DI]
    CMP AL, 'a'
    JB CF_A1
    CMP AL, 'z'
    JA CF_A1
    SUB AL, 32
CF_A1:
    CMP BL, 'a'
    JB CF_B1
    CMP BL, 'z'
    JA CF_B1
    SUB BL, 32
CF_B1:
    CMP AL, BL
    JNE CF_DIFF
    INC SI
    INC DI
    DEC CX
    JMP CF_LOOP
CF_DIFF:
    MOV AX, 1
    OR AL, AL
    JMP CF_RET
CF_MATCH:
    XOR AX, AX
CF_RET:
    POP BX
    POP AX
    POP CX
    POP DI
    POP SI
    RET
COMPARE_FIELD ENDP

STR_TO_NUM PROC
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    MOV AX, 0
    MOV BL, InputLen
    MOV BH, 0
    CMP BX, 0
    JE STN_DONE
    LEA SI, InputText
STN_LOOP:
    MOV CL, [SI]
    CMP CL, ' '
    JE STN_SKIP
    CMP CL, '0'
    JB STN_DONE
    CMP CL, '9'
    JA STN_DONE
    SUB CL, '0'
    MOV CH, 0
    PUSH DX
    MOV DX, 10
    MUL DX
    POP DX
    ADD AX, CX
STN_SKIP:
    INC SI
    DEC BX
    JNZ STN_LOOP
STN_DONE:
    POP SI
    POP DX
    POP CX
    POP BX
    RET
STR_TO_NUM ENDP

NUM_TO_STR PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH DI
    MOV BX, AX
    LEA DI, NumBuf
    MOV CX, NUM_BUF_SIZE
    MOV AL, ' '
    CLD
    REP STOSB
    LEA DI, NumBuf
    ADD DI, NUM_BUF_SIZE
    MOV AX, BX
    CMP AX, 0
    JNE NTS_LOOP
    DEC DI
    MOV BYTE PTR [DI], '0'
    JMP NTS_DONE
NTS_LOOP:
    CMP AX, 0
    JE NTS_DONE
    CMP DI, OFFSET NumBuf
    JBE NTS_DONE
    MOV DX, 0
    MOV CX, 10
    DIV CX
    ADD DL, '0'
    DEC DI
    MOV [DI], DL
    JMP NTS_LOOP
NTS_DONE:
    POP DI
    POP DX
    POP CX
    POP BX
    POP AX
    RET
NUM_TO_STR ENDP

; DX = prompt ; returns AX = number
INPUT_NUMBER PROC
    MOV AH, 09h
    INT 21h
    CALL READ_LINE
    CALL STR_TO_NUM
    RET
INPUT_NUMBER ENDP

; AX = number
PRINT_NUMBER PROC
    CALL NUM_TO_STR
    PUSH SI
    PUSH CX
    LEA SI, NumBuf
    MOV CX, NUM_BUF_SIZE
    CALL PRINT_FIELD
    POP CX
    POP SI
    RET
PRINT_NUMBER ENDP

; AX = marks -> BX = grade point*100, CX = grade index
GET_GRADE PROC
    CMP AX, 80
    JL GG_CHECK70
    MOV BX, 400
    MOV CX, 0
    JMP GG_DONE
GG_CHECK70:
    CMP AX, 70
    JL GG_CHECK60
    MOV BX, 350
    MOV CX, 1
    JMP GG_DONE
GG_CHECK60:
    CMP AX, 60
    JL GG_CHECK50
    MOV BX, 300
    MOV CX, 2
    JMP GG_DONE
GG_CHECK50:
    CMP AX, 50
    JL GG_CHECK40
    MOV BX, 250
    MOV CX, 3
    JMP GG_DONE
GG_CHECK40:
    CMP AX, 40
    JL GG_FAIL
    MOV BX, 200
    MOV CX, 4
    JMP GG_DONE
GG_FAIL:
    MOV BX, 0
    MOV CX, 5
GG_DONE:
    RET
GET_GRADE ENDP

PRINT_GRADE_LETTER PROC
    PUSH DX
    PUSH SI
    PUSH AX
    PUSH CX
    MOV AX, CX
    MOV CX, 2
    MUL CX
    LEA SI, GradeLabels
    ADD SI, AX
    MOV CX, 2
    CALL PRINT_FIELD
    POP CX
    POP AX
    POP SI
    POP DX
    RET
PRINT_GRADE_LETTER ENDP

; AX = GPA*100
PRINT_GPA PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    MOV BX, AX
    MOV DX, 0
    MOV AX, BX
    MOV CX, 100
    DIV CX
    MOV BX, DX
    ADD AL, '0'
    MOV DL, AL
    MOV AH, 02h
    INT 21h
    MOV DL, '.'
    MOV AH, 02h
    INT 21h
    MOV AX, BX
    MOV AH, 0
    MOV DL, 10
    DIV DL
    ADD AL, '0'
    MOV DL, AL
    PUSH AX
    MOV AH, 02h
    INT 21h
    POP AX
    MOV DL, AH
    ADD DL, '0'
    MOV AH, 02h
    INT 21h
    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_GPA ENDP

; ====================================================================
; RECORD ADDRESS HELPERS  (AX = index -> BX = address)
; ====================================================================

GET_COURSE_ADDR PROC
    PUSH DX
    PUSH CX
    MOV CX, COURSE_REC_SIZE
    MUL CX
    LEA BX, Courses
    ADD BX, AX
    POP CX
    POP DX
    RET
GET_COURSE_ADDR ENDP

GET_STUDENT_ADDR PROC
    PUSH DX
    PUSH CX
    MOV CX, STUDENT_REC_SIZE
    MUL CX
    LEA BX, StudentData
    ADD BX, AX
    POP CX
    POP DX
    RET
GET_STUDENT_ADDR ENDP

GET_TEACHER_ADDR PROC
    PUSH DX
    PUSH CX
    MOV CX, TEACHER_REC_SIZE
    MUL CX
    LEA BX, TeacherData
    ADD BX, AX
    POP CX
    POP DX
    RET
GET_TEACHER_ADDR ENDP

GET_ENROLL_ADDR PROC
    PUSH DX
    PUSH CX
    MOV CX, ENROLL_REC_SIZE
    MUL CX
    LEA BX, Enrollments
    ADD BX, AX
    POP CX
    POP DX
    RET
GET_ENROLL_ADDR ENDP

GET_RECORD_ADDR PROC
    PUSH DX
    PUSH CX
    MOV CX, RECORD_REC_SIZE
    MUL CX
    LEA BX, RecordsData
    ADD BX, AX
    POP CX
    POP DX
    RET
GET_RECORD_ADDR ENDP

; ====================================================================
; FIND PROCEDURES  (CF=0 found, AX = index ; CF=1 not found)
; ====================================================================

FIND_STUDENT_BY_ID PROC
    PUSH DI
    MOV DX, 0
FSB_LOOP:
    CMP DX, StudentCount
    JGE FSB_NOTFOUND
    MOV AX, DX
    CALL GET_STUDENT_ADDR
    MOV SI, BX
    ADD SI, OFF_S_ID
    LEA DI, TempID
    MOV CX, ID_SIZE
    CALL COMPARE_FIELD
    JE FSB_FOUND
    INC DX
    JMP FSB_LOOP
FSB_FOUND:
    POP DI
    MOV AX, DX
    CLC
    RET
FSB_NOTFOUND:
    POP DI
    STC
    RET
FIND_STUDENT_BY_ID ENDP

FIND_TEACHER_BY_ID PROC
    PUSH DI
    MOV DX, 0
FTB_LOOP:
    CMP DX, TeacherCount
    JGE FTB_NOTFOUND
    MOV AX, DX
    CALL GET_TEACHER_ADDR
    MOV SI, BX
    ADD SI, OFF_T_ID
    LEA DI, TempID
    MOV CX, ID_SIZE
    CALL COMPARE_FIELD
    JE FTB_FOUND
    INC DX
    JMP FTB_LOOP
FTB_FOUND:
    POP DI
    MOV AX, DX
    CLC
    RET
FTB_NOTFOUND:
    POP DI
    STC
    RET
FIND_TEACHER_BY_ID ENDP

FIND_COURSE_BY_CODE PROC
    PUSH DI
    MOV DX, 0
FCB_LOOP:
    CMP DX, CourseCount
    JGE FCB_NOTFOUND
    MOV AX, DX
    CALL GET_COURSE_ADDR
    MOV SI, BX
    ADD SI, OFF_C_CODE
    LEA DI, TempCourse
    MOV CX, COURSE_CODE_SIZE
    CALL COMPARE_FIELD
    JE FCB_FOUND
    INC DX
    JMP FCB_LOOP
FCB_FOUND:
    POP DI
    MOV AX, DX
    CLC
    RET
FCB_NOTFOUND:
    POP DI
    STC
    RET
FIND_COURSE_BY_CODE ENDP

FIND_ENROLLMENT PROC
    PUSH DI
    MOV DX, 0
FEN_LOOP:
    CMP DX, EnrollCount
    JGE FEN_NOTFOUND
    MOV AX, DX
    CALL GET_ENROLL_ADDR
    MOV SI, BX
    ADD SI, OFF_E_SID
    LEA DI, TempID
    MOV CX, ID_SIZE
    CALL COMPARE_FIELD
    JNE FEN_NEXT
    MOV SI, BX
    ADD SI, OFF_E_CCODE
    LEA DI, TempCourse
    MOV CX, COURSE_CODE_SIZE
    CALL COMPARE_FIELD
    JE FEN_FOUND
FEN_NEXT:
    INC DX
    JMP FEN_LOOP
FEN_FOUND:
    POP DI
    MOV AX, DX
    CLC
    RET
FEN_NOTFOUND:
    POP DI
    STC
    RET
FIND_ENROLLMENT ENDP

FIND_RECORD PROC
    PUSH DI
    MOV DX, 0
FRC_LOOP:
    CMP DX, RecordCount
    JGE FRC_NOTFOUND
    MOV AX, DX
    CALL GET_RECORD_ADDR
    MOV SI, BX
    ADD SI, OFF_R_SID
    LEA DI, TempID
    MOV CX, ID_SIZE
    CALL COMPARE_FIELD
    JNE FRC_NEXT
    MOV SI, BX
    ADD SI, OFF_R_CCODE
    LEA DI, TempCourse
    MOV CX, COURSE_CODE_SIZE
    CALL COMPARE_FIELD
    JE FRC_FOUND
FRC_NEXT:
    INC DX
    JMP FRC_LOOP
FRC_FOUND:
    POP DI
    MOV AX, DX
    CLC
    RET
FRC_NOTFOUND:
    POP DI
    STC
    RET
FIND_RECORD ENDP

; ====================================================================
; UNIFIED DELETION PROCEDURES
; ====================================================================

DELETE_ITEM PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    PUSH DI

    MOV SI, DEL_COUNT_PTR
    MOV DX, [SI]
    CMP TargetIndex, DX
    JAE DI_DONE

    SUB DX, TargetIndex
    DEC DX
    JLE DI_DEC

    MOV AX, TargetIndex
    MOV CX, DEL_REC_SIZE
    MUL CX
    MOV DI, DEL_TABLE_BASE
    ADD DI, AX

    MOV SI, DI
    ADD SI, DEL_REC_SIZE

    MOV AX, DX
    MOV CX, DEL_REC_SIZE
    MUL CX
    MOV CX, AX

    CLD
    REP MOVSB

DI_DEC:
    MOV SI, DEL_COUNT_PTR
    DEC WORD PTR [SI]
    MOV AX, [SI]
    MOV CX, DEL_REC_SIZE
    MUL CX
    MOV DI, DEL_TABLE_BASE
    ADD DI, AX
    MOV CX, DEL_REC_SIZE
    MOV AL, DEL_FILL_CHAR
    CLD
    REP STOSB

DI_DONE:
    POP DI
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
    RET
DELETE_ITEM ENDP

DELETE_COURSE_AT_INDEX PROC
    MOV TargetIndex, AX
    LEA BX, Courses
    MOV DEL_TABLE_BASE, BX
    MOV DEL_REC_SIZE, COURSE_REC_SIZE
    LEA BX, CourseCount
    MOV DEL_COUNT_PTR, BX
    MOV DEL_FILL_CHAR, ' '
    CALL DELETE_ITEM
    RET
DELETE_COURSE_AT_INDEX ENDP

DELETE_STUDENT_AT_INDEX PROC
    MOV TargetIndex, AX
    LEA BX, StudentData
    MOV DEL_TABLE_BASE, BX
    MOV DEL_REC_SIZE, STUDENT_REC_SIZE
    LEA BX, StudentCount
    MOV DEL_COUNT_PTR, BX
    MOV DEL_FILL_CHAR, ' '
    CALL DELETE_ITEM
    RET
DELETE_STUDENT_AT_INDEX ENDP

DELETE_TEACHER_AT_INDEX PROC
    MOV TargetIndex, AX
    LEA BX, TeacherData
    MOV DEL_TABLE_BASE, BX
    MOV DEL_REC_SIZE, TEACHER_REC_SIZE
    LEA BX, TeacherCount
    MOV DEL_COUNT_PTR, BX
    MOV DEL_FILL_CHAR, ' '
    CALL DELETE_ITEM
    RET
DELETE_TEACHER_AT_INDEX ENDP

DELETE_ENROLL_AT_INDEX PROC
    MOV TargetIndex, AX
    LEA BX, Enrollments
    MOV DEL_TABLE_BASE, BX
    MOV DEL_REC_SIZE, ENROLL_REC_SIZE
    LEA BX, EnrollCount
    MOV DEL_COUNT_PTR, BX
    MOV DEL_FILL_CHAR, ' '
    CALL DELETE_ITEM
    RET
DELETE_ENROLL_AT_INDEX ENDP

DELETE_RECORD_AT_INDEX PROC
    MOV TargetIndex, AX
    LEA BX, RecordsData
    MOV DEL_TABLE_BASE, BX
    MOV DEL_REC_SIZE, RECORD_REC_SIZE
    LEA BX, RecordCount
    MOV DEL_COUNT_PTR, BX
    MOV DEL_FILL_CHAR, 0
    CALL DELETE_ITEM
    RET
DELETE_RECORD_AT_INDEX ENDP

; ====================================================================
; CASCADE DELETION PROCEDURES
; ====================================================================

CASCADE_DEL_STUDENT_ENROLL PROC
    PUSH DX
    MOV DX, 0
CDSE_LOOP:
    CMP DX, EnrollCount
    JGE CDSE_DONE
    MOV AX, DX
    CALL GET_ENROLL_ADDR
    MOV SI, BX
    ADD SI, OFF_E_SID
    LEA DI, TempID
    MOV CX, ID_SIZE
    CALL COMPARE_FIELD
    JNE CDSE_NEXT
    MOV AX, DX
    CALL DELETE_ENROLL_AT_INDEX
    JMP CDSE_LOOP
CDSE_NEXT:
    INC DX
    JMP CDSE_LOOP
CDSE_DONE:
    POP DX
    RET
CASCADE_DEL_STUDENT_ENROLL ENDP

CASCADE_DEL_STUDENT_RECORDS PROC
    PUSH DX
    MOV DX, 0
CDSR_LOOP:
    CMP DX, RecordCount
    JGE CDSR_DONE
    MOV AX, DX
    CALL GET_RECORD_ADDR
    MOV SI, BX
    ADD SI, OFF_R_SID
    LEA DI, TempID
    MOV CX, ID_SIZE
    CALL COMPARE_FIELD
    JNE CDSR_NEXT
    MOV AX, DX
    CALL DELETE_RECORD_AT_INDEX
    JMP CDSR_LOOP
CDSR_NEXT:
    INC DX
    JMP CDSR_LOOP
CDSR_DONE:
    POP DX
    RET
CASCADE_DEL_STUDENT_RECORDS ENDP

CASCADE_DEL_COURSE_ENROLL PROC
    PUSH DX
    MOV DX, 0
CDCE_LOOP:
    CMP DX, EnrollCount
    JGE CDCE_DONE
    MOV AX, DX
    CALL GET_ENROLL_ADDR
    MOV SI, BX
    ADD SI, OFF_E_CCODE
    LEA DI, TempCourse
    MOV CX, COURSE_CODE_SIZE
    CALL COMPARE_FIELD
    JNE CDCE_NEXT
    MOV AX, DX
    CALL DELETE_ENROLL_AT_INDEX
    JMP CDCE_LOOP
CDCE_NEXT:
    INC DX
    JMP CDCE_LOOP
CDCE_DONE:
    POP DX
    RET
CASCADE_DEL_COURSE_ENROLL ENDP

CASCADE_DEL_COURSE_RECORDS PROC
    PUSH DX
    MOV DX, 0
CDCR_LOOP:
    CMP DX, RecordCount
    JGE CDCR_DONE
    MOV AX, DX
    CALL GET_RECORD_ADDR
    MOV SI, BX
    ADD SI, OFF_R_CCODE
    LEA DI, TempCourse
    MOV CX, COURSE_CODE_SIZE
    CALL COMPARE_FIELD
    JNE CDCR_NEXT
    MOV AX, DX
    CALL DELETE_RECORD_AT_INDEX
    JMP CDCR_LOOP
CDCR_NEXT:
    INC DX
    JMP CDCR_LOOP
CDCR_DONE:
    POP DX
    RET
CASCADE_DEL_COURSE_RECORDS ENDP

CASCADE_UNASSIGN_TEACHER PROC
    PUSH DX
    MOV DX, 0
CUT_LOOP:
    CMP DX, CourseCount
    JGE CUT_DONE
    MOV AX, DX
    CALL GET_COURSE_ADDR
    MOV SI, BX
    ADD SI, OFF_C_TEACHER
    LEA DI, TempID
    MOV CX, ID_SIZE
    CALL COMPARE_FIELD
    JNE CUT_NEXT
    MOV DI, BX
    ADD DI, OFF_C_TEACHER
    MOV CX, ID_SIZE
    MOV AL, ' '
    CLD
    REP STOSB
CUT_NEXT:
    INC DX
    JMP CUT_LOOP
CUT_DONE:
    POP DX
    RET
CASCADE_UNASSIGN_TEACHER ENDP

; ====================================================================
; USER MENUS
; ====================================================================

STUDENT_MENU PROC
STUM_LOOP:
    CALL CLR_SCR
    MOV DX, OFFSET MsgStudentMenu
    MOV AH, 09h
    INT 21h
    MOV AH, 01h
    INT 21h
    CALL PRINT_NL
    CMP AL, '1'
    JNE STUM_C2
    CALL STU_PROFILE
    JMP STUM_LOOP
STUM_C2:
    CMP AL, '2'
    JNE STUM_C3
    CALL STU_COURSE_REG
    JMP STUM_LOOP
STUM_C3:
    CMP AL, '3'
    JNE STUM_C4
    CALL STU_COURSE_DROP
    JMP STUM_LOOP
STUM_C4:
    CMP AL, '4'
    JNE STUM_C5
    CALL STU_ACADEMIC_VIEW
    JMP STUM_LOOP
STUM_C5:
    CMP AL, '5'
    JNE STUM_C6
    CALL SAVE_TO_FILE
    RET
STUM_C6:
    CMP AL, '6'
    JNE STUM_LOOP
    CALL EXIT_PROGRAM
    RET
STUDENT_MENU ENDP

TEACHER_MENU PROC
TCHM_LOOP:
    CALL CLR_SCR
    MOV DX, OFFSET MsgTeacherMenu
    MOV AH, 09h
    INT 21h
    MOV AH, 01h
    INT 21h
    CALL PRINT_NL
    CMP AL, '1'
    JNE TCHM_C2
    CALL TCH_PROFILE
    JMP TCHM_LOOP
TCHM_C2:
    CMP AL, '2'
    JNE TCHM_C3
    CALL TCH_MY_COURSES
    JMP TCHM_LOOP
TCHM_C3:
    CMP AL, '3'
    JNE TCHM_C4
    CALL TCH_UPDATE_RECORD
    JMP TCHM_LOOP
TCHM_C4:
    CMP AL, '4'
    JNE TCHM_C5
    CALL TCH_DELETE_RECORD
    JMP TCHM_LOOP
TCHM_C5:
    CMP AL, '5'
    JNE TCHM_C6
    CALL SAVE_TO_FILE
    RET
TCHM_C6:
    CMP AL, '6'
    JNE TCHM_LOOP
    CALL EXIT_PROGRAM
    RET
TEACHER_MENU ENDP

ADMIN_MENU PROC
ADMM_LOOP:
    CALL CLR_SCR
    MOV DX, OFFSET MsgAdminMenu
    MOV AH, 09h
    INT 21h
    MOV AH, 01h
    INT 21h
    CALL PRINT_NL
    CMP AL, '1'
    JNE ADMM_C2
    CALL ADM_DASHBOARD
    JMP ADMM_LOOP
ADMM_C2:
    CMP AL, '2'
    JNE ADMM_C3
    CALL ADM_COURSE_MENU
    JMP ADMM_LOOP
ADMM_C3:
    CMP AL, '3'
    JNE ADMM_C4
    CALL ADM_TEACHER_MENU
    JMP ADMM_LOOP
ADMM_C4:
    CMP AL, '4'
    JNE ADMM_C5
    CALL ADM_STUDENT_MENU
    JMP ADMM_LOOP
ADMM_C5:
    CMP AL, '5'
    JNE ADMM_C6
    CALL SAVE_TO_FILE
    RET
ADMM_C6:
    CMP AL, '6'
    JNE ADMM_LOOP
    CALL EXIT_PROGRAM
    RET
ADMIN_MENU ENDP

; ====================================================================
; SHARED PRINT HELPERS FOR COURSES
; ====================================================================

; BX = course record : prints DAY TIME ROOM
PRINT_SCHED PROC
    PUSH SI
    PUSH CX
    MOV SI, BX
    ADD SI, OFF_C_DAY
    MOV CX, DAY_SIZE
    CALL PRINT_FIELD
    CALL PRINT_SPACE
    MOV SI, BX
    ADD SI, OFF_C_TIME
    MOV CX, TIME_SIZE
    CALL PRINT_FIELD
    CALL PRINT_SPACE
    MOV SI, BX
    ADD SI, OFF_C_ROOM
    MOV CX, ROOM_SIZE
    CALL PRINT_FIELD
    POP CX
    POP SI
    RET
PRINT_SCHED ENDP

; BX = course record : prints one full row
PRINT_COURSE_ROW PROC
    PUSH SI
    PUSH CX
    MOV SI, BX
    ADD SI, OFF_C_CODE
    MOV CX, COURSE_CODE_SIZE
    CALL PRINT_FIELD
    CALL PRINT_SPACE
    MOV SI, BX
    ADD SI, OFF_C_TITLE
    MOV CX, COURSE_TITLE_SIZE
    CALL PRINT_FIELD
    CALL PRINT_SPACE
    MOV SI, BX
    ADD SI, OFF_C_DEPT
    MOV CX, DEPT_CODE_SIZE
    CALL PRINT_FIELD
    CALL PRINT_SPACE
    MOV SI, BX
    ADD SI, OFF_C_TEACHER
    MOV CX, ID_SIZE
    CALL PRINT_FIELD
    CALL PRINT_SPACE
    CALL PRINT_SCHED
    CALL PRINT_NL
    POP CX
    POP SI
    RET
PRINT_COURSE_ROW ENDP

PRINT_ALL_COURSES PROC
    MOV DX, OFFSET MsgCourseListHeader
    MOV AH, 09h
    INT 21h
    MOV Idx, 0
PAC_LOOP:
    MOV AX, Idx
    CMP AX, CourseCount
    JGE PAC_DONE
    CALL GET_COURSE_ADDR
    CALL PRINT_COURSE_ROW
    INC Idx
    JMP PAC_LOOP
PAC_DONE:
    RET
PRINT_ALL_COURSES ENDP

; prints the current student's registered courses, CountPoints = how many
PRINT_MY_COURSES PROC
    MOV CountPoints, 0
    MOV Idx, 0
PMC_LOOP:
    MOV AX, Idx
    CMP AX, EnrollCount
    JL PMC_BODY
    JMP PMC_DONE
PMC_BODY:
    MOV AX, CurrentIndex
    CALL GET_STUDENT_ADDR
    MOV DI, BX
    ADD DI, OFF_S_ID
    MOV AX, Idx
    CALL GET_ENROLL_ADDR
    MOV SI, BX
    ADD SI, OFF_E_SID
    MOV CX, ID_SIZE
    CALL COMPARE_FIELD
    JNE PMC_NEXT
    INC CountPoints
    MOV SI, BX
    ADD SI, OFF_E_CCODE
    MOV CX, COURSE_CODE_SIZE
    CALL PRINT_FIELD
    CALL PRINT_SPACE
    MOV SI, BX
    ADD SI, OFF_E_CCODE
    LEA DI, TempCourse
    MOV CX, COURSE_CODE_SIZE
    CLD
    REP MOVSB
    CALL FIND_COURSE_BY_CODE
    JC PMC_NOSCHED
    CALL GET_COURSE_ADDR
    CALL PRINT_SCHED
PMC_NOSCHED:
    CALL PRINT_NL
PMC_NEXT:
    INC Idx
    JMP PMC_LOOP
PMC_DONE:
    RET
PRINT_MY_COURSES ENDP

; ====================================================================
; STUDENT PROCEDURES
; ====================================================================

STU_PROFILE PROC
    CALL CLR_SCR
    MOV AX, CurrentIndex
    CALL GET_STUDENT_ADDR
    MOV DX, OFFSET MsgLabelID
    MOV AH, 09h
    INT 21h
    MOV SI, BX
    ADD SI, OFF_S_ID
    MOV CX, ID_SIZE
    CALL PRINT_FIELD
    CALL PRINT_NL
    MOV DX, OFFSET MsgLabelName
    MOV AH, 09h
    INT 21h
    MOV SI, BX
    ADD SI, OFF_S_NAME
    MOV CX, NAME_SIZE
    CALL PRINT_FIELD
    CALL PRINT_NL
    MOV DX, OFFSET MsgLabelDept
    MOV AH, 09h
    INT 21h
    MOV SI, BX
    ADD SI, OFF_S_DEPT
    MOV CX, DEPT_CODE_SIZE
    CALL PRINT_FIELD
    CALL PRINT_NL
    MOV DX, OFFSET MsgLabelBatch
    MOV AH, 09h
    INT 21h
    MOV SI, BX
    ADD SI, OFF_S_BATCH
    MOV CX, BATCH_SIZE
    CALL PRINT_FIELD
    CALL PRINT_NL
    MOV DX, OFFSET MsgAskEdit
    MOV AH, 09h
    INT 21h
    MOV AH, 01h
    INT 21h
    CALL PRINT_NL
    CMP AL, '1'
    JNE SP_DONE
    MOV DX, OFFSET MsgUpdatePrompt
    MOV AH, 09h
    INT 21h
    MOV AX, CurrentIndex
    CALL GET_STUDENT_ADDR
    MOV DX, OFFSET MsgEnterName
    MOV DI, BX
    ADD DI, OFF_S_NAME
    MOV CX, NAME_SIZE
    CALL INPUT_FIELD
    MOV AX, CurrentIndex
    CALL GET_STUDENT_ADDR
    MOV DX, OFFSET MsgEnterDept
    MOV DI, BX
    ADD DI, OFF_S_DEPT
    MOV CX, DEPT_CODE_SIZE
    CALL INPUT_FIELD
    MOV AX, CurrentIndex
    CALL GET_STUDENT_ADDR
    MOV DX, OFFSET MsgEnterBatch
    MOV DI, BX
    ADD DI, OFF_S_BATCH
    MOV CX, BATCH_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgUpdateSuccess
    CALL SHOW_MSG
SP_DONE:
    RET
STU_PROFILE ENDP

STU_COURSE_REG PROC
    CALL CLR_SCR
    MOV DX, OFFSET MsgMyRegHeader
    MOV AH, 09h
    INT 21h
    CALL PRINT_MY_COURSES
    CALL PRINT_ALL_COURSES
    MOV DX, OFFSET MsgRegisterPrompt
    LEA DI, TempCourse
    MOV CX, COURSE_CODE_SIZE
    CALL INPUT_FIELD
    CMP InputLen, 0
    JNE SCR_GO
    RET
SCR_GO:
    MOV AX, CurrentIndex
    CALL GET_STUDENT_ADDR
    MOV SI, BX
    ADD SI, OFF_S_ID
    LEA DI, TempID
    MOV CX, ID_SIZE
    CLD
    REP MOVSB
    CALL FIND_COURSE_BY_CODE
    JNC SCR_COURSE_OK
    MOV DX, OFFSET MsgCourseNotFound
    CALL SHOW_MSG
    RET
SCR_COURSE_OK:
    CALL FIND_ENROLLMENT
    JC SCR_NEW
    MOV DX, OFFSET MsgAlreadyReg
    CALL SHOW_MSG
    RET
SCR_NEW:
    MOV AX, EnrollCount
    CMP AX, MAX_ENROLL
    JL SCR_ROOM
    MOV DX, OFFSET MsgStorageFull
    CALL SHOW_MSG
    RET
SCR_ROOM:
    MOV AX, EnrollCount
    CALL GET_ENROLL_ADDR
    MOV DI, BX
    ADD DI, OFF_E_SID
    LEA SI, TempID
    MOV CX, ID_SIZE
    CLD
    REP MOVSB
    MOV DI, BX
    ADD DI, OFF_E_CCODE
    LEA SI, TempCourse
    MOV CX, COURSE_CODE_SIZE
    CLD
    REP MOVSB
    INC EnrollCount
    MOV AX, RecordCount
    CMP AX, MAX_RECORDS
    JL SCR_MAKE_REC
    JMP SCR_DONE_REG
SCR_MAKE_REC:
    CALL GET_RECORD_ADDR
    MOV DI, BX
    ADD DI, OFF_R_SID
    LEA SI, TempID
    MOV CX, ID_SIZE
    CLD
    REP MOVSB
    MOV DI, BX
    ADD DI, OFF_R_CCODE
    LEA SI, TempCourse
    MOV CX, COURSE_CODE_SIZE
    CLD
    REP MOVSB
    MOV DI, BX
    ADD DI, OFF_R_PRESENT
    MOV WORD PTR [DI], 0
    MOV DI, BX
    ADD DI, OFF_R_TOTAL
    MOV WORD PTR [DI], 0
    MOV DI, BX
    ADD DI, OFF_R_MARKS
    MOV WORD PTR [DI], 0
    INC RecordCount
SCR_DONE_REG:
    MOV DX, OFFSET MsgAddSuccess
    CALL SHOW_MSG
    RET
STU_COURSE_REG ENDP

STU_COURSE_DROP PROC
    CALL CLR_SCR
    MOV DX, OFFSET MsgMyRegHeader
    MOV AH, 09h
    INT 21h
    CALL PRINT_MY_COURSES
    CMP CountPoints, 0
    JNE SCD_PROMPT
    MOV DX, OFFSET MsgNoRegCourses
    CALL SHOW_MSG
    RET
SCD_PROMPT:
    MOV DX, OFFSET MsgDropPrompt
    LEA DI, TempCourse
    MOV CX, COURSE_CODE_SIZE
    CALL INPUT_FIELD
    CMP InputLen, 0
    JNE SCD_GO
    RET
SCD_GO:
    MOV AX, CurrentIndex
    CALL GET_STUDENT_ADDR
    MOV SI, BX
    ADD SI, OFF_S_ID
    LEA DI, TempID
    MOV CX, ID_SIZE
    CLD
    REP MOVSB
    CALL FIND_ENROLLMENT
    JNC SCD_ENR
    MOV DX, OFFSET MsgNotEnrolled
    CALL SHOW_MSG
    RET
SCD_ENR:
    CALL DELETE_ENROLL_AT_INDEX
    CALL FIND_RECORD
    JC SCD_FINISH
    CALL DELETE_RECORD_AT_INDEX
SCD_FINISH:
    MOV DX, OFFSET MsgDeleteSuccess
    CALL SHOW_MSG
    RET
STU_COURSE_DROP ENDP

; BX = record : prints one academic row and adds to GPA totals
PRINT_ACADEMIC_ROW PROC
    MOV SI, BX
    ADD SI, OFF_R_CCODE
    MOV CX, COURSE_CODE_SIZE
    CALL PRINT_FIELD
    CALL PRINT_SPACE
    MOV DI, BX
    ADD DI, OFF_R_PRESENT
    MOV AX, [DI]
    MOV PresentTemp, AX
    MOV DI, BX
    ADD DI, OFF_R_TOTAL
    MOV AX, [DI]
    MOV TotalTemp, AX
    MOV AX, PresentTemp
    CALL PRINT_NUMBER
    MOV DX, OFFSET MsgSlash
    MOV AH, 09h
    INT 21h
    MOV AX, TotalTemp
    CALL PRINT_NUMBER
    MOV CX, 5
    CALL PRINT_SPACES
    CMP TotalTemp, 0
    JE PAR_ZERO
    MOV AX, PresentTemp
    MOV CX, 100
    MUL CX
    MOV CX, TotalTemp
    DIV CX
    JMP PAR_PCT
PAR_ZERO:
    MOV AX, 0
PAR_PCT:
    CALL PRINT_NUMBER
    MOV DX, OFFSET MsgPercentSign
    MOV AH, 09h
    INT 21h
    MOV CX, 5
    CALL PRINT_SPACES
    MOV DI, BX
    ADD DI, OFF_R_MARKS
    MOV AX, [DI]
    CALL PRINT_NUMBER
    MOV CX, 4
    CALL PRINT_SPACES
    MOV DI, BX
    ADD DI, OFF_R_MARKS
    MOV AX, [DI]
    CALL GET_GRADE
    MOV GradePointTemp, BX
    CALL PRINT_GRADE_LETTER
    CALL PRINT_NL
    MOV AX, SumPoints
    ADD AX, GradePointTemp
    MOV SumPoints, AX
    INC CountPoints
    RET
PRINT_ACADEMIC_ROW ENDP

STU_ACADEMIC_VIEW PROC
    CALL CLR_SCR
    MOV DX, OFFSET MsgAcademicHeader
    MOV AH, 09h
    INT 21h
    MOV SumPoints, 0
    MOV CountPoints, 0
    MOV Idx, 0
SAV_LOOP:
    MOV AX, Idx
    CMP AX, RecordCount
    JGE SAV_DONE
    MOV AX, CurrentIndex
    CALL GET_STUDENT_ADDR
    MOV DI, BX
    ADD DI, OFF_S_ID
    MOV AX, Idx
    CALL GET_RECORD_ADDR
    MOV SI, BX
    ADD SI, OFF_R_SID
    MOV CX, ID_SIZE
    CALL COMPARE_FIELD
    JNE SAV_NEXT
    CALL PRINT_ACADEMIC_ROW
SAV_NEXT:
    INC Idx
    JMP SAV_LOOP
SAV_DONE:
    CMP CountPoints, 0
    JNE SAV_CALCGPA
    MOV DX, OFFSET MsgNoRecords
    MOV AH, 09h
    INT 21h
    CALL PRINT_NL
SAV_CALCGPA:
    MOV DX, OFFSET MsgGpaLabel
    MOV AH, 09h
    INT 21h
    MOV AX, CountPoints
    CMP AX, 0
    JE SAV_NOGPA
    MOV AX, SumPoints
    MOV DX, 0
    MOV BX, CountPoints
    DIV BX
    CALL PRINT_GPA
    JMP SAV_GPADONE
SAV_NOGPA:
    MOV AX, 0
    CALL PRINT_GPA
SAV_GPADONE:
    CALL PRINT_NL
    CALL PAUSE_KEY
    RET
STU_ACADEMIC_VIEW ENDP

; ====================================================================
; TEACHER PROCEDURES
; ====================================================================

TCH_PROFILE PROC
    CALL CLR_SCR
    MOV AX, CurrentIndex
    CALL GET_TEACHER_ADDR
    MOV DX, OFFSET MsgLabelID
    MOV AH, 09h
    INT 21h
    MOV SI, BX
    ADD SI, OFF_T_ID
    MOV CX, ID_SIZE
    CALL PRINT_FIELD
    CALL PRINT_NL
    MOV DX, OFFSET MsgLabelName
    MOV AH, 09h
    INT 21h
    MOV SI, BX
    ADD SI, OFF_T_NAME
    MOV CX, NAME_SIZE
    CALL PRINT_FIELD
    CALL PRINT_NL
    MOV DX, OFFSET MsgLabelDept
    MOV AH, 09h
    INT 21h
    MOV SI, BX
    ADD SI, OFF_T_DEPT
    MOV CX, DEPT_CODE_SIZE
    CALL PRINT_FIELD
    CALL PRINT_NL
    MOV DX, OFFSET MsgAskEdit
    MOV AH, 09h
    INT 21h
    MOV AH, 01h
    INT 21h
    CALL PRINT_NL
    CMP AL, '1'
    JNE TP_DONE
    MOV DX, OFFSET MsgUpdatePrompt
    MOV AH, 09h
    INT 21h
    MOV AX, CurrentIndex
    CALL GET_TEACHER_ADDR
    MOV DX, OFFSET MsgEnterName
    MOV DI, BX
    ADD DI, OFF_T_NAME
    MOV CX, NAME_SIZE
    CALL INPUT_FIELD
    MOV AX, CurrentIndex
    CALL GET_TEACHER_ADDR
    MOV DX, OFFSET MsgEnterDept
    MOV DI, BX
    ADD DI, OFF_T_DEPT
    MOV CX, DEPT_CODE_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgUpdateSuccess
    CALL SHOW_MSG
TP_DONE:
    RET
TCH_PROFILE ENDP

TCH_MY_COURSES PROC
    CALL CLR_SCR
    MOV DX, OFFSET MsgCourseListHeader
    MOV AH, 09h
    INT 21h
    MOV CountPoints, 0
    MOV Idx, 0
TMC_LOOP:
    MOV AX, Idx
    CMP AX, CourseCount
    JGE TMC_CHECK
    MOV AX, CurrentIndex
    CALL GET_TEACHER_ADDR
    MOV DI, BX
    ADD DI, OFF_T_ID
    MOV AX, Idx
    CALL GET_COURSE_ADDR
    MOV SI, BX
    ADD SI, OFF_C_TEACHER
    MOV CX, ID_SIZE
    CALL COMPARE_FIELD
    JNE TMC_NEXT
    CALL PRINT_COURSE_ROW
    INC CountPoints
TMC_NEXT:
    INC Idx
    JMP TMC_LOOP
TMC_CHECK:
    CMP CountPoints, 0
    JNE TMC_DONE
    MOV DX, OFFSET MsgNoRecords
    MOV AH, 09h
    INT 21h
    CALL PRINT_NL
TMC_DONE:
    CALL PAUSE_KEY
    RET
TCH_MY_COURSES ENDP

TCH_UPDATE_RECORD PROC
    CALL CLR_SCR
    MOV DX, OFFSET MsgSearchID
    LEA DI, TempID
    MOV CX, ID_SIZE
    CALL INPUT_FIELD
    CMP InputLen, 0
    JNE TUR_S1
    RET
TUR_S1:
    CALL FIND_STUDENT_BY_ID
    JNC TUR_S2
    MOV DX, OFFSET MsgStudentNotFound
    CALL SHOW_MSG
    RET
TUR_S2:
    MOV DX, OFFSET MsgEnterCourseCode
    LEA DI, TempCourse
    MOV CX, COURSE_CODE_SIZE
    CALL INPUT_FIELD
    CMP InputLen, 0
    JNE TUR_C1
    RET
TUR_C1:
    CALL FIND_COURSE_BY_CODE
    JNC TUR_C2
    MOV DX, OFFSET MsgCourseNotFound
    CALL SHOW_MSG
    RET
TUR_C2:
    CALL FIND_ENROLLMENT
    JNC TUR_C3
    MOV DX, OFFSET MsgNotEnrolled
    CALL SHOW_MSG
    RET
TUR_C3:
    CALL FIND_RECORD
    JC TUR_NEW
    MOV TargetIndex, AX
    MOV IsNewRow, 0
    JMP TUR_HAVE
TUR_NEW:
    MOV AX, RecordCount
    CMP AX, MAX_RECORDS
    JL TUR_ROOM
    MOV DX, OFFSET MsgStorageFull
    CALL SHOW_MSG
    RET
TUR_ROOM:
    MOV TargetIndex, AX
    MOV IsNewRow, 1
TUR_HAVE:
    MOV AX, TargetIndex
    CALL GET_RECORD_ADDR
    MOV DI, BX
    ADD DI, OFF_R_SID
    LEA SI, TempID
    MOV CX, ID_SIZE
    CLD
    REP MOVSB
    MOV DI, BX
    ADD DI, OFF_R_CCODE
    LEA SI, TempCourse
    MOV CX, COURSE_CODE_SIZE
    CLD
    REP MOVSB
    MOV DX, OFFSET MsgEnterPresent
    CALL INPUT_NUMBER
    MOV CX, AX
    MOV AX, TargetIndex
    CALL GET_RECORD_ADDR
    MOV DI, BX
    ADD DI, OFF_R_PRESENT
    MOV [DI], CX
    MOV DX, OFFSET MsgEnterTotal
    CALL INPUT_NUMBER
    MOV CX, AX
    MOV AX, TargetIndex
    CALL GET_RECORD_ADDR
    MOV DI, BX
    ADD DI, OFF_R_TOTAL
    MOV [DI], CX
    MOV DX, OFFSET MsgEnterMarks
    CALL INPUT_NUMBER
    CMP AX, 100
    JBE TUR_MARKS_OK
    MOV AX, 100
TUR_MARKS_OK:
    MOV CX, AX
    MOV AX, TargetIndex
    CALL GET_RECORD_ADDR
    MOV DI, BX
    ADD DI, OFF_R_MARKS
    MOV [DI], CX
    CMP IsNewRow, 1
    JNE TUR_DONE
    INC RecordCount
TUR_DONE:
    MOV DX, OFFSET MsgUpdateSuccess
    CALL SHOW_MSG
    RET
TCH_UPDATE_RECORD ENDP

TCH_DELETE_RECORD PROC
    CALL CLR_SCR
    CMP RecordCount, 0
    JNE TDR_HAS
    MOV DX, OFFSET MsgNoRecords
    CALL SHOW_MSG
    RET
TDR_HAS:
    MOV DX, OFFSET MsgSearchID
    LEA DI, TempID
    MOV CX, ID_SIZE
    CALL INPUT_FIELD
    CMP InputLen, 0
    JNE TDR_C1
    RET
TDR_C1:
    MOV DX, OFFSET MsgEnterCourseCode
    LEA DI, TempCourse
    MOV CX, COURSE_CODE_SIZE
    CALL INPUT_FIELD
    CMP InputLen, 0
    JNE TDR_C2
    RET
TDR_C2:
    CALL FIND_RECORD
    JNC TDR_FOUND
    MOV DX, OFFSET MsgRecordNotFound
    CALL SHOW_MSG
    RET
TDR_FOUND:
    CALL DELETE_RECORD_AT_INDEX
    MOV DX, OFFSET MsgDeleteSuccess
    CALL SHOW_MSG
    RET
TCH_DELETE_RECORD ENDP

; ====================================================================
; ADMIN PROCEDURES
; ====================================================================

ADM_DASHBOARD PROC
    CALL CLR_SCR
    MOV DX, OFFSET MsgDashHeader
    MOV AH, 09h
    INT 21h
    MOV DX, OFFSET MsgDashStudents
    MOV AH, 09h
    INT 21h
    MOV AX, StudentCount
    CALL PRINT_NUMBER
    CALL PRINT_NL
    MOV DX, OFFSET MsgDashTeachers
    MOV AH, 09h
    INT 21h
    MOV AX, TeacherCount
    CALL PRINT_NUMBER
    CALL PRINT_NL
    MOV DX, OFFSET MsgDashCourses
    MOV AH, 09h
    INT 21h
    MOV AX, CourseCount
    CALL PRINT_NUMBER
    CALL PRINT_NL
    MOV DX, OFFSET MsgDashEnroll
    MOV AH, 09h
    INT 21h
    MOV AX, EnrollCount
    CALL PRINT_NUMBER
    CALL PRINT_NL
    CALL PAUSE_KEY
    RET
ADM_DASHBOARD ENDP

; ---------------- COURSE MANAGEMENT ----------------

ADM_COURSE_MENU PROC
ADMC_LOOP:
    CALL CLR_SCR
    MOV DX, OFFSET MsgCourseMenu
    MOV AH, 09h
    INT 21h
    MOV AH, 01h
    INT 21h
    CALL PRINT_NL
    CMP AL, '1'
    JNE ADMC_C2
    CALL ADM_COURSE_ADD
    JMP ADMC_LOOP
ADMC_C2:
    CMP AL, '2'
    JNE ADMC_C3
    CALL ADM_COURSE_VIEW
    JMP ADMC_LOOP
ADMC_C3:
    CMP AL, '3'
    JNE ADMC_C4
    CALL ADM_COURSE_DEL
    JMP ADMC_LOOP
ADMC_C4:
    CMP AL, '4'
    JNE ADMC_C5
    CALL ADM_COURSE_UPD
    JMP ADMC_LOOP
ADMC_C5:
    CMP AL, '5'
    JNE ADMC_LOOP
    RET
ADM_COURSE_MENU ENDP

ADM_COURSE_ADD PROC
    CALL CLR_SCR
    MOV AX, CourseCount
    CMP AX, MAX_COURSES
    JL ACA_OK
    MOV DX, OFFSET MsgStorageFull
    CALL SHOW_MSG
    RET
ACA_OK:
    MOV DX, OFFSET MsgEnterCourseCode
    LEA DI, TempCourse
    MOV CX, COURSE_CODE_SIZE
    CALL INPUT_FIELD
    CMP InputLen, 0
    JNE ACA_GO
    RET
ACA_GO:
    CALL FIND_COURSE_BY_CODE
    JC ACA_NEW
    MOV DX, OFFSET MsgDuplicateID
    CALL SHOW_MSG
    RET
ACA_NEW:
    MOV AX, CourseCount
    CALL GET_COURSE_ADDR
    MOV DI, BX
    MOV CX, COURSE_REC_SIZE
    CALL CLEAR_FIELD
    MOV DI, BX
    ADD DI, OFF_C_CODE
    LEA SI, TempCourse
    MOV CX, COURSE_CODE_SIZE
    CLD
    REP MOVSB
    MOV DX, OFFSET MsgEnterTitle
    MOV DI, BX
    ADD DI, OFF_C_TITLE
    MOV CX, COURSE_TITLE_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgEnterDept
    MOV DI, BX
    ADD DI, OFF_C_DEPT
    MOV CX, DEPT_CODE_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgEnterTeacher
    MOV DI, BX
    ADD DI, OFF_C_TEACHER
    MOV CX, ID_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgEnterDay
    MOV DI, BX
    ADD DI, OFF_C_DAY
    MOV CX, DAY_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgEnterTime
    MOV DI, BX
    ADD DI, OFF_C_TIME
    MOV CX, TIME_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgEnterRoom
    MOV DI, BX
    ADD DI, OFF_C_ROOM
    MOV CX, ROOM_SIZE
    CALL INPUT_FIELD
    INC CourseCount
    MOV DX, OFFSET MsgAddSuccess
    CALL SHOW_MSG
    RET
ADM_COURSE_ADD ENDP

ADM_COURSE_VIEW PROC
    CALL CLR_SCR
    CMP CourseCount, 0
    JNE ACV_HAS
    MOV DX, OFFSET MsgNoRecords
    CALL SHOW_MSG
    RET
ACV_HAS:
    CALL PRINT_ALL_COURSES
    CALL PAUSE_KEY
    RET
ADM_COURSE_VIEW ENDP

ADM_COURSE_DEL PROC
    CALL CLR_SCR
    CMP CourseCount, 0
    JNE ACD_HAS
    MOV DX, OFFSET MsgNoRecords
    CALL SHOW_MSG
    RET
ACD_HAS:
    MOV DX, OFFSET MsgEnterCourseCode
    LEA DI, TempCourse
    MOV CX, COURSE_CODE_SIZE
    CALL INPUT_FIELD
    CMP InputLen, 0
    JNE ACD_GO
    RET
ACD_GO:
    CALL FIND_COURSE_BY_CODE
    JNC ACD_FOUND
    MOV DX, OFFSET MsgCourseNotFound
    CALL SHOW_MSG
    RET
ACD_FOUND:
    CALL DELETE_COURSE_AT_INDEX
    CALL CASCADE_DEL_COURSE_ENROLL
    CALL CASCADE_DEL_COURSE_RECORDS
    MOV DX, OFFSET MsgDeleteSuccess
    CALL SHOW_MSG
    RET
ADM_COURSE_DEL ENDP

ADM_COURSE_UPD PROC
    CALL CLR_SCR
    CMP CourseCount, 0
    JNE ACU_HAS
    MOV DX, OFFSET MsgNoRecords
    CALL SHOW_MSG
    RET
ACU_HAS:
    MOV DX, OFFSET MsgEnterCourseCode
    LEA DI, TempCourse
    MOV CX, COURSE_CODE_SIZE
    CALL INPUT_FIELD
    CMP InputLen, 0
    JNE ACU_GO
    RET
ACU_GO:
    CALL FIND_COURSE_BY_CODE
    JNC ACU_FOUND
    MOV DX, OFFSET MsgCourseNotFound
    CALL SHOW_MSG
    RET
ACU_FOUND:
    CALL GET_COURSE_ADDR
    MOV DX, OFFSET MsgUpdatePrompt
    MOV AH, 09h
    INT 21h
    MOV DX, OFFSET MsgEnterTitle
    MOV DI, BX
    ADD DI, OFF_C_TITLE
    MOV CX, COURSE_TITLE_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgEnterDept
    MOV DI, BX
    ADD DI, OFF_C_DEPT
    MOV CX, DEPT_CODE_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgEnterTeacher
    MOV DI, BX
    ADD DI, OFF_C_TEACHER
    MOV CX, ID_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgEnterDay
    MOV DI, BX
    ADD DI, OFF_C_DAY
    MOV CX, DAY_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgEnterTime
    MOV DI, BX
    ADD DI, OFF_C_TIME
    MOV CX, TIME_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgEnterRoom
    MOV DI, BX
    ADD DI, OFF_C_ROOM
    MOV CX, ROOM_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgUpdateSuccess
    CALL SHOW_MSG
    RET
ADM_COURSE_UPD ENDP

; ---------------- TEACHER MANAGEMENT ----------------

ADM_TEACHER_MENU PROC
ADMT_LOOP:
    CALL CLR_SCR
    MOV DX, OFFSET MsgTeacherMgMenu
    MOV AH, 09h
    INT 21h
    MOV AH, 01h
    INT 21h
    CALL PRINT_NL
    CMP AL, '1'
    JNE ADMT_C2
    CALL ADM_TEACHER_ADD
    JMP ADMT_LOOP
ADMT_C2:
    CMP AL, '2'
    JNE ADMT_C3
    CALL ADM_TEACHER_VIEW
    JMP ADMT_LOOP
ADMT_C3:
    CMP AL, '3'
    JNE ADMT_C4
    CALL ADM_TEACHER_DEL
    JMP ADMT_LOOP
ADMT_C4:
    CMP AL, '4'
    JNE ADMT_C5
    CALL ADM_TEACHER_UPD
    JMP ADMT_LOOP
ADMT_C5:
    CMP AL, '5'
    JNE ADMT_LOOP
    RET
ADM_TEACHER_MENU ENDP

ADM_TEACHER_ADD PROC
    CALL CLR_SCR
    MOV AX, TeacherCount
    CMP AX, MAX_TEACHERS
    JL ATA_OK
    MOV DX, OFFSET MsgStorageFull
    CALL SHOW_MSG
    RET
ATA_OK:
    MOV DX, OFFSET MsgEnterID
    LEA DI, TempID
    MOV CX, ID_SIZE
    CALL INPUT_FIELD
    CMP InputLen, 0
    JNE ATA_GO
    RET
ATA_GO:
    CALL FIND_TEACHER_BY_ID
    JC ATA_NEW
    MOV DX, OFFSET MsgDuplicateID
    CALL SHOW_MSG
    RET
ATA_NEW:
    MOV AX, TeacherCount
    CALL GET_TEACHER_ADDR
    MOV DI, BX
    MOV CX, TEACHER_REC_SIZE
    CALL CLEAR_FIELD
    MOV DI, BX
    ADD DI, OFF_T_ID
    LEA SI, TempID
    MOV CX, ID_SIZE
    CLD
    REP MOVSB
    MOV DX, OFFSET MsgEnterPass
    MOV DI, BX
    ADD DI, OFF_T_PASS
    MOV CX, PASS_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgEnterName
    MOV DI, BX
    ADD DI, OFF_T_NAME
    MOV CX, NAME_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgEnterDept
    MOV DI, BX
    ADD DI, OFF_T_DEPT
    MOV CX, DEPT_CODE_SIZE
    CALL INPUT_FIELD
    INC TeacherCount
    MOV DX, OFFSET MsgAddSuccess
    CALL SHOW_MSG
    RET
ADM_TEACHER_ADD ENDP

ADM_TEACHER_VIEW PROC
    CALL CLR_SCR
    CMP TeacherCount, 0
    JNE ATV_HAS
    MOV DX, OFFSET MsgNoRecords
    CALL SHOW_MSG
    RET
ATV_HAS:
    MOV DX, OFFSET MsgTeacherListHeader
    MOV AH, 09h
    INT 21h
    MOV Idx, 0
ATV_LOOP:
    MOV AX, Idx
    CMP AX, TeacherCount
    JGE ATV_DONE
    CALL GET_TEACHER_ADDR
    MOV SI, BX
    ADD SI, OFF_T_ID
    MOV CX, ID_SIZE
    CALL PRINT_FIELD
    CALL PRINT_SPACE
    MOV SI, BX
    ADD SI, OFF_T_NAME
    MOV CX, NAME_SIZE
    CALL PRINT_FIELD
    CALL PRINT_SPACE
    MOV SI, BX
    ADD SI, OFF_T_DEPT
    MOV CX, DEPT_CODE_SIZE
    CALL PRINT_FIELD
    CALL PRINT_NL
    INC Idx
    JMP ATV_LOOP
ATV_DONE:
    CALL PAUSE_KEY
    RET
ADM_TEACHER_VIEW ENDP

ADM_TEACHER_DEL PROC
    CALL CLR_SCR
    CMP TeacherCount, 0
    JNE ATD_HAS
    MOV DX, OFFSET MsgNoRecords
    CALL SHOW_MSG
    RET
ATD_HAS:
    MOV DX, OFFSET MsgEnterID
    LEA DI, TempID
    MOV CX, ID_SIZE
    CALL INPUT_FIELD
    CMP InputLen, 0
    JNE ATD_GO
    RET
ATD_GO:
    CALL FIND_TEACHER_BY_ID
    JNC ATD_FOUND
    MOV DX, OFFSET MsgTeacherNotFound
    CALL SHOW_MSG
    RET
ATD_FOUND:
    CALL DELETE_TEACHER_AT_INDEX
    CALL CASCADE_UNASSIGN_TEACHER
    MOV DX, OFFSET MsgDeleteSuccess
    CALL SHOW_MSG
    RET
ADM_TEACHER_DEL ENDP

ADM_TEACHER_UPD PROC
    CALL CLR_SCR
    CMP TeacherCount, 0
    JNE ATU_HAS
    MOV DX, OFFSET MsgNoRecords
    CALL SHOW_MSG
    RET
ATU_HAS:
    MOV DX, OFFSET MsgEnterID
    LEA DI, TempID
    MOV CX, ID_SIZE
    CALL INPUT_FIELD
    CMP InputLen, 0
    JNE ATU_GO
    RET
ATU_GO:
    CALL FIND_TEACHER_BY_ID
    JNC ATU_FOUND
    MOV DX, OFFSET MsgTeacherNotFound
    CALL SHOW_MSG
    RET
ATU_FOUND:
    CALL GET_TEACHER_ADDR
    MOV DX, OFFSET MsgUpdatePrompt
    MOV AH, 09h
    INT 21h
    MOV DX, OFFSET MsgEnterPass
    MOV DI, BX
    ADD DI, OFF_T_PASS
    MOV CX, PASS_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgEnterName
    MOV DI, BX
    ADD DI, OFF_T_NAME
    MOV CX, NAME_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgEnterDept
    MOV DI, BX
    ADD DI, OFF_T_DEPT
    MOV CX, DEPT_CODE_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgUpdateSuccess
    CALL SHOW_MSG
    RET
ADM_TEACHER_UPD ENDP

; ---------------- STUDENT MANAGEMENT ----------------

ADM_STUDENT_MENU PROC
ADMS_LOOP:
    CALL CLR_SCR
    MOV DX, OFFSET MsgStudentMgMenu
    MOV AH, 09h
    INT 21h
    MOV AH, 01h
    INT 21h
    CALL PRINT_NL
    CMP AL, '1'
    JNE ADMS_C2
    CALL ADM_STUDENT_ADD
    JMP ADMS_LOOP
ADMS_C2:
    CMP AL, '2'
    JNE ADMS_C3
    CALL ADM_STUDENT_VIEW
    JMP ADMS_LOOP
ADMS_C3:
    CMP AL, '3'
    JNE ADMS_C4
    CALL ADM_STUDENT_DEL
    JMP ADMS_LOOP
ADMS_C4:
    CMP AL, '4'
    JNE ADMS_C5
    CALL ADM_STUDENT_UPD
    JMP ADMS_LOOP
ADMS_C5:
    CMP AL, '5'
    JNE ADMS_LOOP
    RET
ADM_STUDENT_MENU ENDP

ADM_STUDENT_ADD PROC
    CALL CLR_SCR
    MOV AX, StudentCount
    CMP AX, MAX_STUDENTS
    JL ASA_OK
    MOV DX, OFFSET MsgStorageFull
    CALL SHOW_MSG
    RET
ASA_OK:
    MOV DX, OFFSET MsgEnterID
    LEA DI, TempID
    MOV CX, ID_SIZE
    CALL INPUT_FIELD
    CMP InputLen, 0
    JNE ASA_GO
    RET
ASA_GO:
    CALL FIND_STUDENT_BY_ID
    JC ASA_NEW
    MOV DX, OFFSET MsgDuplicateID
    CALL SHOW_MSG
    RET
ASA_NEW:
    MOV AX, StudentCount
    CALL GET_STUDENT_ADDR
    MOV DI, BX
    MOV CX, STUDENT_REC_SIZE
    CALL CLEAR_FIELD
    MOV DI, BX
    ADD DI, OFF_S_ID
    LEA SI, TempID
    MOV CX, ID_SIZE
    CLD
    REP MOVSB
    MOV DX, OFFSET MsgEnterPass
    MOV DI, BX
    ADD DI, OFF_S_PASS
    MOV CX, PASS_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgEnterName
    MOV DI, BX
    ADD DI, OFF_S_NAME
    MOV CX, NAME_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgEnterDept
    MOV DI, BX
    ADD DI, OFF_S_DEPT
    MOV CX, DEPT_CODE_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgEnterBatch
    MOV DI, BX
    ADD DI, OFF_S_BATCH
    MOV CX, BATCH_SIZE
    CALL INPUT_FIELD
    INC StudentCount
    MOV DX, OFFSET MsgAddSuccess
    CALL SHOW_MSG
    RET
ADM_STUDENT_ADD ENDP

ADM_STUDENT_VIEW PROC
    CALL CLR_SCR
    CMP StudentCount, 0
    JNE ASV_HAS
    MOV DX, OFFSET MsgNoRecords
    CALL SHOW_MSG
    RET
ASV_HAS:
    MOV DX, OFFSET MsgStudentListHeader
    MOV AH, 09h
    INT 21h
    MOV Idx, 0
ASV_LOOP:
    MOV AX, Idx
    CMP AX, StudentCount
    JGE ASV_DONE
    CALL GET_STUDENT_ADDR
    MOV SI, BX
    ADD SI, OFF_S_ID
    MOV CX, ID_SIZE
    CALL PRINT_FIELD
    CALL PRINT_SPACE
    MOV SI, BX
    ADD SI, OFF_S_NAME
    MOV CX, NAME_SIZE
    CALL PRINT_FIELD
    CALL PRINT_SPACE
    MOV SI, BX
    ADD SI, OFF_S_DEPT
    MOV CX, DEPT_CODE_SIZE
    CALL PRINT_FIELD
    CALL PRINT_SPACE
    MOV SI, BX
    ADD SI, OFF_S_BATCH
    MOV CX, BATCH_SIZE
    CALL PRINT_FIELD
    CALL PRINT_NL
    INC Idx
    JMP ASV_LOOP
ASV_DONE:
    CALL PAUSE_KEY
    RET
ADM_STUDENT_VIEW ENDP

ADM_STUDENT_DEL PROC
    CALL CLR_SCR
    CMP StudentCount, 0
    JNE ASD_HAS
    MOV DX, OFFSET MsgNoRecords
    CALL SHOW_MSG
    RET
ASD_HAS:
    MOV DX, OFFSET MsgEnterID
    LEA DI, TempID
    MOV CX, ID_SIZE
    CALL INPUT_FIELD
    CMP InputLen, 0
    JNE ASD_GO
    RET
ASD_GO:
    CALL FIND_STUDENT_BY_ID
    JNC ASD_FOUND
    MOV DX, OFFSET MsgStudentNotFound
    CALL SHOW_MSG
    RET
ASD_FOUND:
    CALL DELETE_STUDENT_AT_INDEX
    CALL CASCADE_DEL_STUDENT_ENROLL
    CALL CASCADE_DEL_STUDENT_RECORDS
    MOV DX, OFFSET MsgDeleteSuccess
    CALL SHOW_MSG
    RET
ADM_STUDENT_DEL ENDP

ADM_STUDENT_UPD PROC
    CALL CLR_SCR
    CMP StudentCount, 0
    JNE ASU_HAS
    MOV DX, OFFSET MsgNoRecords
    CALL SHOW_MSG
    RET
ASU_HAS:
    MOV DX, OFFSET MsgEnterID
    LEA DI, TempID
    MOV CX, ID_SIZE
    CALL INPUT_FIELD
    CMP InputLen, 0
    JNE ASU_GO
    RET
ASU_GO:
    CALL FIND_STUDENT_BY_ID
    JNC ASU_FOUND
    MOV DX, OFFSET MsgStudentNotFound
    CALL SHOW_MSG
    RET
ASU_FOUND:
    CALL GET_STUDENT_ADDR
    MOV DX, OFFSET MsgUpdatePrompt
    MOV AH, 09h
    INT 21h
    MOV DX, OFFSET MsgEnterPass
    MOV DI, BX
    ADD DI, OFF_S_PASS
    MOV CX, PASS_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgEnterName
    MOV DI, BX
    ADD DI, OFF_S_NAME
    MOV CX, NAME_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgEnterDept
    MOV DI, BX
    ADD DI, OFF_S_DEPT
    MOV CX, DEPT_CODE_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgEnterBatch
    MOV DI, BX
    ADD DI, OFF_S_BATCH
    MOV CX, BATCH_SIZE
    CALL INPUT_FIELD
    MOV DX, OFFSET MsgUpdateSuccess
    CALL SHOW_MSG
    RET
ADM_STUDENT_UPD ENDP

; ====================================================================
; FILE I/O PROCEDURES
; ====================================================================

SAVE_TABLE PROC
    PUSH CX
    MOV DX, SI
    MOV CX, 2
    MOV BX, FileHandle
    MOV AH, 40h
    INT 21h
    POP CX
    MOV AX, [SI]
    CMP AX, 0
    JE ST_DONE
    MUL CX
    MOV CX, AX
    MOV DX, DI
    MOV BX, FileHandle
    MOV AH, 40h
    INT 21h
ST_DONE:
    RET
SAVE_TABLE ENDP

LOAD_TABLE PROC
    PUSH CX
    MOV DX, SI
    MOV CX, 2
    MOV BX, FileHandle
    MOV AH, 3Fh
    INT 21h
    POP CX
    MOV AX, [SI]
    CMP AX, 0
    JE LT_DONE
    MUL CX
    MOV CX, AX
    MOV DX, DI
    MOV BX, FileHandle
    MOV AH, 3Fh
    INT 21h
LT_DONE:
    RET
LOAD_TABLE ENDP

SAVE_TO_FILE PROC
    MOV AH, 3Ch
    MOV CX, 0
    MOV DX, OFFSET FileName
    INT 21h
    JNC SVF_OK
    MOV DX, OFFSET MsgFileError
    MOV AH, 09h
    INT 21h
    RET
SVF_OK:
    MOV FileHandle, AX
    LEA SI, CourseCount
    LEA DI, Courses
    MOV CX, COURSE_REC_SIZE
    CALL SAVE_TABLE
    LEA SI, StudentCount
    LEA DI, StudentData
    MOV CX, STUDENT_REC_SIZE
    CALL SAVE_TABLE
    LEA SI, TeacherCount
    LEA DI, TeacherData
    MOV CX, TEACHER_REC_SIZE
    CALL SAVE_TABLE
    LEA SI, EnrollCount
    LEA DI, Enrollments
    MOV CX, ENROLL_REC_SIZE
    CALL SAVE_TABLE
    LEA SI, RecordCount
    LEA DI, RecordsData
    MOV CX, RECORD_REC_SIZE
    CALL SAVE_TABLE
    MOV BX, FileHandle
    MOV AH, 3Eh
    INT 21h
    RET
SAVE_TO_FILE ENDP

LOAD_FROM_FILE PROC
    MOV AH, 3Dh
    MOV AL, 0
    MOV DX, OFFSET FileName
    INT 21h
    JNC LFF_OK
    RET
LFF_OK:
    MOV FileHandle, AX
    LEA SI, CourseCount
    LEA DI, Courses
    MOV CX, COURSE_REC_SIZE
    CALL LOAD_TABLE
    LEA SI, StudentCount
    LEA DI, StudentData
    MOV CX, STUDENT_REC_SIZE
    CALL LOAD_TABLE
    LEA SI, TeacherCount
    LEA DI, TeacherData
    MOV CX, TEACHER_REC_SIZE
    CALL LOAD_TABLE
    LEA SI, EnrollCount
    LEA DI, Enrollments
    MOV CX, ENROLL_REC_SIZE
    CALL LOAD_TABLE
    LEA SI, RecordCount
    LEA DI, RecordsData
    MOV CX, RECORD_REC_SIZE
    CALL LOAD_TABLE
    MOV BX, FileHandle
    MOV AH, 3Eh
    INT 21h
    RET
LOAD_FROM_FILE ENDP

EXIT_PROGRAM PROC
    CALL SAVE_TO_FILE
    MOV DX, OFFSET MsgGoodbye
    MOV AH, 09h
    INT 21h
    MOV AH, 4Ch
    INT 21h
    RET
EXIT_PROGRAM ENDP

END MAIN
