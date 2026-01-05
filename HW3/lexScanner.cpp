/*
# Your program will read a single character at a time from an input file 
# "input.txt" which will contain several lines with different strings to be 
# tested. Then, your program will an output file (<YOUR_CAMPUS_ID>.txt) where 
# each line will contain the result for each string (i.e., whether the strings 
# is accepted as an Anaconda integer or not).
# Each line in input.txt will contain a string.
# Each line in output.txt will correspond to what type of Anaconda number 
# the string in the same line in the input file is. Use the following acronyms 
# to specify whether the strings corresponds to:
# D - Decimal
# O - Octal
# H - Hexadecimal
# N - NONSENSE --anything that is not an Anaconda integer--
# To test your program use the input file at the end of the assignment 
# (input.txt) which contains the following lines:
# +123
# 0xg
# 0347
# 0xf
# Your program should write an output file <YOUR_CAMPUS_ID.txt> 
# (e.g., AB12345.txt at the end of the assignment) with the following lines 
# for the previous input:
# D
# N
# O
# H
# The first line contains D, because the first line in input.txt (+123) is a 
# Decimal number, the Second line is N, as 0xg is NONSENSE string, and so on.
*/
#include <iostream>
#include <fstream>
#include <string>
#include <vector>
using namespace std;

bool isHexadecimal(string code){
    /*
    A hexadecimal number starts with a zero and is followed by an 
    upper or lower case "x", and either a single zero or a non-zero 
    hexadecimal digit and a sequence of zero or more hexadecimal digits. 
    Hexadecimal digits include the decimal digits 
    and the letters a, b, c, d, e and f and their uppercase versions.
    */
    int start = 0;
    int wordLength = code.size();
    if (code.size() < 3){
      return false;
    }
    if ((code[0] == '+') or (code[0] == '-')){
      start++;
    }
    if ((code[start+1] != 'x') and (code[start+1] != 'X')){
      return false;
    }
    start++;
    if ((code[start+1] == '0') and (code.size() != 3)){
      return false;
    }
    start++;
    for (int i = start; i < wordLength; i++){
        if ((code[i] != '1') and (code[i] != '2') and		\
	    (code[i] != '3') and (code[i] != '4') and		\
	    (code[i] != '5') and (code[i] != '6') and		\
	    (code[i] != '7') and (code[i] != '8') and		\
	    (code[i] != '9') and (code[i] != '0') and \
	    (code[i] != 'A') and (code[i] != 'a') and \
	    (code[i] != 'B') and (code[i] != 'b') and \
	    (code[i] != 'C') and (code[i] != 'c') and \
	    (code[i] != 'D') and (code[i] != 'd') and \
	    (code[i] != 'E') and (code[i] != 'e') and \
	    (code[i] != 'F') and (code[i] != 'f')){
	    return false;
	}
    }
    return true;
}
bool isDecimal(string code){
    /*
     A decimal integer can be a single zero or a sequence of one or more
     decimal digits that starts with a non-zero decimal digit. 
     The decimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, and 9.
    */
    int start = 0;
    int wordLength = code.size();
    if (wordLength == 1){
      if ((code[0] == '1') or (code[0] == '2') or \
	  (code[0] == '3') or (code[0] == '4') or \
	  (code[0] == '5') or (code[0] == '6') or \
	  (code[0] == '7') or (code[0] == '8') or \
	  (code[0] == '9') or (code[0] == '0')){
	return true;
      }
    }
    if ((code[0] == '+') or (code[0] == '-')){
        start++;
    }
    if ((code[start] == '0') and (wordLength != 2)){
      return false;
    }
    start++;
    for (int i = start; i < wordLength; i++){
      if ((code[i] != '1') and (code[i] != '2') and \
	  (code[i] != '3') and (code[i] != '4') and \
	  (code[i] != '5') and (code[i] != '6') and \
	  (code[i] != '7') and (code[i] != '8') and \
	  (code[i] != '9') and (code[i] != '0')){
	return false;
      }
    }
    return true;
}
bool isOctal(string code){
    /*
    An octal number starts with a zero and is followed by a single zero 
    or a non-empty sequence of octal digits that starts with a 
    non-zero octal digit. An octal digit is one of 0, 1, 2, 3, 4, 5, 6 or 7.
    */
    int start = 0;
    int wordLength = code.size();
    if (code.size() < 2){
      return false;
    }
    if ((code[0] == '+') or (code[0] == '-')){
        start++;
    }
    if (code[start] != '0'){
        return false;
    }
    if ((code[start+1] == '0') and (wordLength == 2)){
      return true;
    } else if ((code[start+1] == '0') and (wordLength > 2)){
      return false;
    }
    start++;
    for (int i = start; i < wordLength; i++){
      if ((code[i] != '1') and (code[i] != '2') and           \
	  (code[i] != '3') and (code[i] != '4') and           \
	  (code[i] != '5') and (code[i] != '6') and           \
	  (code[i] != '7') and (code[i] != '0')){
	return false;
      }
    }
    return true;
}

int main(){
    ifstream numberFile("input.txt");
    ofstream outputFile("AL99657.txt");
    vector<string> numCodes;
    bool numFound = false;
    string newCode = "";
    int listSize = 0;
    while (getline (numberFile, newCode)) {
      // Output the text from the file
      numCodes.push_back(newCode);
      listSize++;
    }
    numberFile.close();
    for (int i = 0; i < listSize; i++){
        while (!numFound) {
            string theInt = numCodes.at(i);
            if (isHexadecimal(theInt)){
                outputFile << "H" << endl;
                numFound = true;
            } else if (isOctal(theInt)){
                outputFile << "O" << endl;
                numFound = true;
            } else if (isDecimal(theInt)){
                outputFile << "D" << endl;
                numFound = true;
            } else {
                outputFile << "N" << endl;
                numFound = true;
            }
        }
        numFound = false;
    }
    outputFile.close();
    return 0;
}
