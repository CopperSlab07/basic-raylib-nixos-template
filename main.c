#include <raylib.h>

int main(void){
    InitWindow(800, 600, "title");

    while(!WindowShouldClose()){
        BeginDrawing();
        ClearBackground(BLACK);
        EndDrawing();
    }

    CloseWindow();
    return 0;
}
