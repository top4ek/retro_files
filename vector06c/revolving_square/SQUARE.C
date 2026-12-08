
char d[17];
char b[17];
int j,k,l;
int m,s,m1;
int g;

main()
{
  int i;
	bdos(2,0x0c);
puts("At&T Technologies Software Sales and Marketing\n");
puts("P.O. Box 25000 Greensboro,NC 27420\n");
puts("\nREVOLVING  SQUARE\n");
/* instructions */
puts("\n  The board consists of 16 cells in a number:\n ");

	board();

puts("\n  The initial position of  cells on\n");
puts("board is arbitrary marked with letters from 'a' to 'p'\n");
puts("You are expected to place them in order. Any square that is formed by four\n");
puts("adjacent cells may be turned clockwise. You may turn any square on a board\n");
puts("by pointing out the number of the top lefthand cell of the square\n");
	pause();
	bdos(2,0x0c);
puts("The possible moves are 1,2,3,5,7,9,11. For example, if the letters on board\n");
puts("are in following order:");

	example();

puts("\nand you turn the square with a top lefthand cell number 2 \n");
puts(" the letters will stand in alphabetic order:");

	order();

puts("\n  You win !!!");  
	pause();
	bdos(2,0x0c);
puts("\nActually, you got an extra move to use once. You may transpose two adjusting\n");
puts("letters in one line. Enter '-1' and you will be inquired about\n");
puts("the numbers of the cells to be shifted\n");
puts("Mind, you have only one move like this!\n");
puts("  You may stop the game any time you like and start a new one\n");
puts("by pushing '0'\n");
/*      initial position on board    */
start: puts("\n  This is the initial position of the letters:\n");
   init();
   inita();
    print();
pp: move();
   for(i=1; i<17; i++)
     if (64+i != b[i]) 
	goto pp;
	printf("\nYou win in %d moves\n",m);
	m=m1+m;
	g=g+1;
	puts("\n Do you want another game? (Y/N) ");
	if (getchar() != 89) {
	printf("You played %d games and made\n",g);
        printf("an average number of %d moves in a game.",m1/g);
	exit();
	}
	goto start;
}

init()
{
   int i;
     for(i=1; i<17; i++)
	d[i] = 64 + i;
}

example()
{
int i;
for(i=1; i<17; i++)
   b[i] = 64 + i;
b[2] = 67;
b[3] = 71;
b[6] = 66;
b[7] = 70;
print();
}

order()
{
int i;
for(i=1; i<17; i++)
   b[i] = 64 + i;
print();
}

board()
{
   int i;
     for(i=1; i<17; i++)
	b[i] = i;
	printf("\n _______________ ");
	printf("\n| %d | %d | %d | %d |",b[1],b[2],b[3],b[4]);
	printf("\n|---|---|---|---|");
	printf("\n| %d | %d | %d | %d |",b[5],b[6],b[7],b[8]);
	printf("\n|---|---|---|---|");
	printf("\n| %d |%d |%d |%d |",b[9],b[10],b[11],b[12]);
	printf("\n|---|---|---|---|");
	printf("\n|%d |%d |%d |%d |",b[13],b[14],b[15],b[16]);
	printf("\n --------------- ");
	
}  	

print()
{
   printf("\n _______________");
   printf("\n| %c | %c | %c | %c |",b[1],b[2],b[3],b[4]);
   printf("\n|---|---|---|---|");
   printf("\n| %c | %c | %c | %c |",b[5],b[6],b[7],b[8]);
   printf("\n|---|---|---|---|");
   printf("\n| %c | %c | %c | %c |",b[9],b[10],b[11],b[12]);
   printf("\n|---|---|---|---|");
   printf("\n| %c | %c | %c | %c |",b[13],b[14],b[15],b[16]);
   printf("\n ---------------");
}

inita()
{
   int i;
    m = s = g = m1 = 0;
     k = 1;
     for(i=1; i<17; i++)
	b[i] = '-';
    for(i=1; i<17; i++) {
 mark: j = rand()%16+1;
         if (b[j] == '-')
	     read();
	 else
	     goto mark;
     }
}

read()
{
  b[j] = d[k];
   k += 1;
}

move()
{
   int i[1];
   puts("\n  Your move. Number of a lefthand cell  ");
    scanf("%d",i);
     l = (*i);
      switch (l) {
	case 0 :
		inita();
		print();
		break;
	case -1:
		shift();
		break;
	case 1 :
	case 2 :
	case 3 :
	case 5 :
	case 6 :
	case 7 :
	case 9 :
	case 10:
	case 11:
		revolve();
		print();
		break;
	default:
		puts("\nIncorrect !!!");
    }
}

revolve()
{
 char t;
   m += 1;
   t = b[l];
  b[l] = b[l+4];
  b[l+4] = b[l+5];
  b[l+5] = b[l+1];
  b[l+1] = t;
}

shift()
{
      if (s > 0) {
	  printf("\nYou have only one move !\n");
	   move();
	}


puts("\n Numbers of the cells to transpose ");

   char t;
     int x[1],y[1];
      scanf("%d",x);
      scanf("%d",y);
      if ((*x != *y+1) && (*x != *y-1)) {
	   printf("\nIncorrect !");
	     shift();
	}
      s = s + 1;
      t = b[*x];
       b[*x] = b[*y];
	b[*y] = t;
     print();
}


