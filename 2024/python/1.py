# Part 1
N = 1000
sum = 0
a_list = []
b_list = []
for i in range(N):
    a, b = map(int, input().split())
    a_list.append(a)
    b_list.append(b)

a_list.sort()
b_list.sort()
paired_list = list(zip(a_list, b_list))

for pair in paired_list:
    sum += abs(pair[0] - pair[1])

print(sum)


# Part 2
N = 1000
sum = 0
a_list = []
b_list = []
for i in range(N):
    a, b = map(int, input().split())
    a_list.append(a)
    b_list.append(b)

for i in a_list:
    count = 0
    for j in b_list:
        if i==j:
            count += 1
    sum += (i*count)

print(sum)