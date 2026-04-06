NAME        =   libasm.a
# Ajoute le nouveau fichier .s ici (séparés par un espace)
SRC         =   ft_strlen.s ft_strcpy.s ft_strcmp.s ft_write.s ft_read.s ft_strdup.s
OBJ         =   $(SRC:.s=.o)

NASM        =   nasm
NASM_FLAGS  =   -f elf64

all: $(NAME)

$(NAME): $(OBJ)
	ar rcs $(NAME) $(OBJ)

%.o: %.s
	$(NASM) $(NASM_FLAGS) $< -o $@

clean:
	rm -rf $(OBJ)

fclean: clean
	rm -rf $(NAME)
	rm -rf test_libasm
	rm -rf test_program

re: fclean all

test: all
	gcc -Wall -Wextra -Werror main.c libasm.a -o test_program
	./test_program