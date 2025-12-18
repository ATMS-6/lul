#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>

#define MAX 100

// Structure for quadruples
typedef struct {
    char op[10];
    char arg1[50];
    char arg2[50];
    char res[50];
} Quadruple;

// Constant table
typedef struct {
    char name[50];
    char value[50];
} ConstEntry;

ConstEntry constTable[MAX];
int constCount = 0;

// ---------- Helper Functions ----------

int is_number(const char *s) {
    int dot_count = 0;
    if (*s == '-' || *s == '+') s++;
    if (!*s) return 0;
    while (*s) {
        if (*s == '.') dot_count++;
        else if (!isdigit((unsigned char)*s)) return 0;
        if (dot_count > 1) return 0;
        s++;
    }
    return 1;
}

char *get_const_value(const char *name) {
    for (int i = 0; i < constCount; i++) {
        if (strcmp(constTable[i].name, name) == 0)
            return constTable[i].value;
    }
    return NULL;
}

void set_const_value(const char *name, const char *value) {
    for (int i = 0; i < constCount; i++) {
        if (strcmp(constTable[i].name, name) == 0) {
            strcpy(constTable[i].value, value);
            return;
        }
    }
    strcpy(constTable[constCount].name, name);
    strcpy(constTable[constCount].value, value);
    constCount++;
}

void remove_const(const char *name) {
    for (int i = 0; i < constCount; i++) {
        if (strcmp(constTable[i].name, name) == 0) {
            for (int j = i; j < constCount - 1; j++)
                constTable[j] = constTable[j + 1];
            constCount--;
            return;
        }
    }
}

// ---------- Convert Expression to Quadruple ----------

Quadruple parse_expression(char *expr) {
    Quadruple q;
    char *lhs = strtok(expr, "=");
    char *rhs = strtok(NULL, "=");
    
    strcpy(q.res, lhs);
    q.op[0] = '\0';
    q.arg1[0] = '\0';
    q.arg2[0] = '\0';
    
    // Detect operator and split RHS
    if (rhs == NULL) {
        strcpy(q.op, "=");
        strcpy(q.arg1, "");
        strcpy(q.arg2, "");
        return q;
    }
    
    char op = 0;
    for (int i = 0; rhs[i]; i++) {
        if (rhs[i] == '+' || rhs[i] == '-' || rhs[i] == '*' || rhs[i] == '/') {
            op = rhs[i];
            break;
        }
    }
    
    if (op) {
        strcpy(q.op, (char[]){op, '\0'});
        char *token1 = strtok(rhs, "+-*/");
        char *token2 = strtok(NULL, "+-*/");
        strcpy(q.arg1, token1);
        strcpy(q.arg2, token2);
    } else {
        strcpy(q.op, "=");
        strcpy(q.arg1, rhs);
        strcpy(q.arg2, "");
    }
    
    // Trim spaces
    for (char *p = q.arg1; *p; p++) if (*p == ' ') *p = '\0';
    for (char *p = q.arg2; *p; p++) if (*p == ' ') *p = '\0';
    for (char *p = q.res; *p; p++) if (*p == ' ') *p = '\0';
    
    return q;
}

// ---------- Constant Folding & Propagation ----------

void constant_folding_and_propagation(Quadruple quads[], int n, Quadruple optimized[]) {
    constCount = 0;
    
    for (int i = 0; i < n; i++) {
        Quadruple q = quads[i];
        char arg1[50], arg2[50];
        strcpy(arg1, q.arg1);
        strcpy(arg2, q.arg2);
        
        // Replace known constants
        char *val1 = get_const_value(arg1);
        if (val1) strcpy(arg1, val1);
        char *val2 = get_const_value(arg2);
        if (val2) strcpy(arg2, val2);
        
        if (strcmp(q.op, "=") == 0) {
            if (is_number(arg1))
                set_const_value(q.res, arg1);
            else
                remove_const(q.res);
            
            strcpy(optimized[i].op, "=");
            strcpy(optimized[i].arg1, arg1);
            strcpy(optimized[i].arg2, "");
            strcpy(optimized[i].res, q.res);
        } else {
            double num1, num2, result = 0.0;
            if (is_number(arg1) && is_number(arg2)) {
                num1 = atof(arg1);
                num2 = atof(arg2);
                
                if (strcmp(q.op, "+") == 0) result = num1 + num2;
                else if (strcmp(q.op, "-") == 0) result = num1 - num2;
                else if (strcmp(q.op, "*") == 0) result = num1 * num2;
                else if (strcmp(q.op, "/") == 0) result = num2 != 0 ? num1 / num2 : 0.0;
                
                strcpy(optimized[i].op, "=");
                sprintf(optimized[i].arg1, "%g", result);
                strcpy(optimized[i].arg2, "");
                strcpy(optimized[i].res, q.res);
                
                char temp[50];
                sprintf(temp, "%g", result);
                set_const_value(q.res, temp);
            } else {
                strcpy(optimized[i].op, q.op);
                strcpy(optimized[i].arg1, arg1);
                strcpy(optimized[i].arg2, arg2);
                strcpy(optimized[i].res, q.res);
                remove_const(q.res);
            }
        }
    }
}

// ---------- MAIN ----------

int main() {
    int n;
    printf("Enter number of expressions: ");
    scanf("%d", &n);
    getchar();
    
    Quadruple quads[MAX], optimized[MAX];
    char expr[100];
    
    printf("\nEnter expressions (like a=5+12 or b=a+3):\n");
    for (int i = 0; i < n; i++) {
        printf("Expr %d: ", i + 1);
        fgets(expr, sizeof(expr), stdin);
        expr[strcspn(expr, "\n")] = 0; // remove newline
        quads[i] = parse_expression(expr);
    }
    
    printf("\nOriginal Quadruples:\n");
    for (int i = 0; i < n; i++) {
        printf("(%s,%s,%s,%s)\n", quads[i].op, quads[i].arg1, 
               quads[i].arg2, quads[i].res);
    }
    
    constant_folding_and_propagation(quads, n, optimized);
    
    printf("\nOptimized Quadruples (after Constant Folding & Propagation):\n");
    for (int i = 0; i < n; i++) {
        printf("(%s,%s,%s,%s)\n", optimized[i].op, optimized[i].arg1, 
               optimized[i].arg2, optimized[i].res);
    }
    
    return 0;
}