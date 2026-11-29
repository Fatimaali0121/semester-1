# Week 4, Session 2: Task 1

import calendar

# calendar is a module in the Python standard library. To use this module,
# we need to import it using the import keyword as shown above. One of the
# functions in calendar is the month function. This function returns a
# month's calendar in a multi-line string.

# For example, the following code prints the calendar month for October 2025.
# Run the program and observe the output.

print(calendar.month(2025, 10))                 # defualt values w=0, l=0

# Your task is to go to https://docs.python.org/3/library/calendar.html,
# and have a look at other optional arguments for the month function,
# namely the w and l parameters. Write code to made two more function calls
# to the month function with different values of w and l and observe the
# output.

print(calendar.month(2025, 10, 5, 5))            # w changes the width between each column, and l changes the vertical line spacing. 

# While at https://docs.python.org/3/library/calendar.html, explore
# the calendar function(calendar.calendar, yes the function is called
# calendar). The calendar function returns a 3-column calendar for an entire
# year as a multi-line string. For example print(calendar.calendar(2025))
# will print the calendar for 2025.

print(calendar.calendar(2025))             # defualt values is w=2, l=0, c=6, m=3

# Your task is to write code to make 3 functions calls to the calendar
# function with different values to the optional arguments (w, l, c, and m).
# Display the output to observe the differences.

# c changes the space between each month, and m changes the number of monthes printed in each row
print(calendar.calendar(2025, w=0, l=0, c=0, m=1))   
print(calendar.calendar(2025, w=2, l=2, c=2, m=2)) 
print(calendar.calendar(2025, w=1, l=1, c=3, m=3)) 
