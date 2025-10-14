#include <iostream>
#include "calculator.h"

using namespace std;
int main() {
    Calculator calculator;
    double a = 10.5, b = 5.2;
    
    cout << "Addition: x + y = " << calculator.Add(a, b) << endl;
    cout << "Subtraction: x - y = " << calculator.Sub(a, b) << endl;
    
    return 0;
}