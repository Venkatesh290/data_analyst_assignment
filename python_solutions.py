# Question 1: Convert minutes into human readable form

def convert_minutes_to_readable(minutes):
    """
    Convert minutes into human readable format
    Example: 130 -> "2 hrs 10 minutes"
             110 -> "1 hr 50 minutes"
    """
    if minutes < 0:
        return "Invalid input: Minutes cannot be negative"
    
    hours = minutes // 60
    remaining_minutes = minutes % 60
    
    # Handle singular/plural forms
    if hours == 0:
        return f"{remaining_minutes} minutes"
    elif hours == 1:
        if remaining_minutes == 0:
            return "1 hr"
        else:
            return f"1 hr {remaining_minutes} minutes"
    else:
        if remaining_minutes == 0:
            return f"{hours} hrs"
        else:
            return f"{hours} hrs {remaining_minutes} minutes"


# Test cases for Question 1
print("Question 1: Convert minutes to human readable form")
print("-" * 50)
print(f"130 minutes = {convert_minutes_to_readable(130)}")
print(f"110 minutes = {convert_minutes_to_readable(110)}")
print(f"60 minutes = {convert_minutes_to_readable(60)}")
print(f"45 minutes = {convert_minutes_to_readable(45)}")
print(f"150 minutes = {convert_minutes_to_readable(150)}")
print()


# Question 2: Remove duplicates from string using loop

def remove_duplicates(input_string):
    """
    Remove all duplicate characters from string and return unique string
    Uses loop as required
    """
    unique_string = ""
    
    # Loop through each character
    for char in input_string:
        # Check if character is not already in unique_string
        if char not in unique_string:
            unique_string += char
    
    return unique_string


# Alternative method - preserving order
def remove_duplicates_alt(input_string):
    """
    Alternative approach using a set to track seen characters
    """
    seen = set()
    result = ""
    
    for char in input_string:
        if char not in seen:
            seen.add(char)
            result += char
    
    return result


# Test cases for Question 2
print("\nQuestion 2: Remove duplicates from string")
print("-" * 50)

test_strings = [
    "programming",
    "hello world",
    "aabbccddee",
    "Data Analyst",
    "mississippi"
]

for test_str in test_strings:
    result = remove_duplicates(test_str)
    print(f"Original: '{test_str}'")
    print(f"Unique:   '{result}'")
    print()


# Interactive mode - you can uncomment these to test with user input
"""
print("\n" + "="*50)
print("INTERACTIVE MODE")
print("="*50)

# Question 1 Interactive
user_minutes = int(input("\nEnter minutes to convert: "))
print(f"Result: {convert_minutes_to_readable(user_minutes)}")

# Question 2 Interactive
user_string = input("\nEnter a string to remove duplicates: ")
print(f"Original: {user_string}")
print(f"Unique: {remove_duplicates(user_string)}")
"""