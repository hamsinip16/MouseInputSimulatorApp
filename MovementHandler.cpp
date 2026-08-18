#include "MovementHandler.h"

MovementHandler::MovementHandler(QObject *parent)
    : QObject{parent}
{

}

void MovementHandler::mouseMoveAbsolute(int x, int y)
{
    buffer->mi.dx = (x * (0xFFFF / screen_Width));
    buffer->mi.dy = (y * (0xFFFF / screen_Height));
    buffer->mi.dwFlags = (MOUSEEVENTF_ABSOLUTE | MOUSEEVENTF_MOVE);
    SendInput(1, buffer, sizeof(INPUT));
}

void MovementHandler::initFromQml(double screenWidth, double screenHeight)
{
    this->screen_Width = screenWidth;
    this->screen_Height = screenHeight;
    buffer->type = INPUT_MOUSE;
    buffer->mi.dx = (0 * (0xFFFF / screen_Width));
    buffer->mi.dy = (0 * (0xFFFF / screen_Height));
    buffer->mi.mouseData = 0;
    buffer->mi.dwFlags = MOUSEEVENTF_ABSOLUTE;
    buffer->mi.time = 0;
    buffer->mi.dwExtraInfo = 0;
}
