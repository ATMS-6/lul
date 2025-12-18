#include <stdio.h>
#include <string.h>

#define MAX 50

struct Quadruple {
    char op[5];
    char arg1[10];
    char arg2[10];
    char result[10];
};

int main() {
    struct Quadruple q[MAX];
    int n;
    
    printf("Enter number of quadruples: ");
    scanf("%d", &n);
    
    printf("\nEnter quadruples in format: op arg1 arg2 result\n");
    printf("(Use '_' if unary operation or no second argument)\n");
    
    for (int i = 0; i < n; i++) {
        printf("Quadruple %d: ", i + 1);
        scanf("%s %s %s %s", q[i].op, q[i].arg1, q[i].arg2, q[i].result);
    }
    
    printf("\n--- Before Optimization ---\n");
    printf("Op\tArg1\tArg2\tResult\n");
    for (int i = 0; i < n; i++)
        printf("%s\t%s\t%s\t%s\n", q[i].op, q[i].arg1, q[i].arg2, q[i].result);
    
    // Common Subexpression Elimination
    for (int i = 0; i < n; i++) {
        for (int j = i + 1; j < n; j++) {
            // Check for same operation and operands
            if (strcmp(q[i].op, q[j].op) == 0 && 
                strcmp(q[i].arg1, q[j].arg1) == 0 && 
                strcmp(q[i].arg2, q[j].arg2) == 0) {
                
                printf("\nEliminating common subexpression: (%s %s %s)\n", 
                       q[j].op, q[j].arg1, q[j].arg2);
                
                // Replace result of jth with ith result
                strcpy(q[j].op, "=");
                strcpy(q[j].arg1, q[i].result);
                strcpy(q[j].arg2, "_");
            }
        }
    }
    
    printf("\n--- After Common Subexpression Elimination ---\n");
    printf("Op\tArg1\tArg2\tResult\n");
    for (int i = 0; i < n; i++)
        printf("%s\t%s\t%s\t%s\n", q[i].op, q[i].arg1, q[i].arg2, q[i].result);
    
    return 0;
}