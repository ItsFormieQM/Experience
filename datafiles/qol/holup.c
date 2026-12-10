#include <stdio.h>
#include <stdlib.h>
struct IntArray {
    int* data;
    int len;

};
struct IntArray *IntArray_New() {
    struct IntArray *temp = malloc(sizeof(*temp));
    if (!temp) {
        return NULL;
    }
    temp->data = NULL;
    temp->len = 0;
    return temp;
}
void IntArray_Push(struct IntArray *inta, int numb) {
    inta->len++;
    inta->data = realloc(inta->data,sizeof(int)*inta->len);
    inta->data[inta->len-1] = numb;
}
void IntArray_Delete(struct IntArray) {

}
int main() {
    // alloc 
    struct IntArray *newarr = IntArray_New();
    IntArray_Push(newarr,600);
    printf("Here: %d", newarr->data[0]);
    return 0;
}