use warnings;

my $count = 1;
my @tagStack = ();
print("Input XML File Here: \n");
while(<STDIN>){
   my $textLine = $_;
   chomp($textLine);
   my $tagName = "";
   if ($textLine eq ""){
      last;
   }
   if ($count eq 1){
      if ($textLine !~ m/<\?xml version="1\.0"\?>/){
         die("\nNot a Baby-XML file.\n");
      } else {
         print("\n");
      }
   } else {
      if (($textLine =~ m/<([^>]*)>/) and ($count gt 1)){
         $tagName = $1;
         if (substr($tagName, 0, 1) ne "/"){
            print($count, ": OPEN ", $tagName, "\n");
            push(@tagStack, $tagName);
         }
      }
      if ($textLine =~ m/<(\/[^>]*)>/){
         $tagName = substr($1, 1, length($1));
         if ($tagStack[$#tagStack] eq $tagName){
            print($count, ": CLOSE ", $tagName, "\n");
            pop(@tagStack);
         } else {
            die("Error at Line ", $count, ": Popped Tag \"", $tagName,
            "\" does not match Closing Tab \"", $tagStack[$#tagStack], "\"");
         }
      }
   }
   $count++;
}
$stackSize = @tagStack;
if ($stackSize gt 0){
   print("End of file with still-open tags: ");
   print(join(", ", @tagStack));
   print(".\n");
}