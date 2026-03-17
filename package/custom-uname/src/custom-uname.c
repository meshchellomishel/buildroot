#include <unistd.h>

#define UNAME_PATH "/bin/uname"

int main(void)
{
  return execl(UNAME_PATH, UNAME_PATH, "-a", NULL);
}
