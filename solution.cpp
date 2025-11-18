#include <iostream>
#include <vector>
#include <algorithm>
#include <cmath>

using namespace std;

int main()
{
    int n = 1000;
    int sum = 0;
    vector<int> list_a(n);
    vector<int> list_b(n);

    for (int i = 0; i < n; i++)
    {
        cin >> list_a[i] >> list_b[i];
    }

    for (int i = 0; i < n; i++)
    {
        int count = 0;
        for (int j = 0; j < n; j++)
        {
            if (list_a[i] == list_b[j])
            {
                count++;
            }
        }
        sum += (list_a[i]*count);
        
    }

    cout << sum << '\n';
    return 0;
}



