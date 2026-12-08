NAME = ft_lex

# make -p = def
# make -B = re start

CC = gcc
CFLAGS = -Wall -Werror -Wextra -g -pedantic -ansi -std=c89

SRC_C = $(wildcard *.c)
OBJ_C = $(SRCS_C:.c=.o)

all: $(NAME)

$(NAME): $(OBJ_C)
	$(CC) -o $@ $^

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

re: fclean all

clean:
	rm -f $(OBJ_C) $(NAME)

fclean: clean
	rm -f $(NAME)

.PHONY: all clean fclean re
