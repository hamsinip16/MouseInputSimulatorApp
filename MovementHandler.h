#ifndef MOVEMENTHANDLER_H
#define MOVEMENTHANDLER_H

#include <QObject>
#include <Windows.h>

class MovementHandler : public QObject
{
    Q_OBJECT
    INPUT buffer[1];
    double screen_Width;
    double screen_Height;
public:
    explicit MovementHandler(QObject *parent = nullptr);

public slots:
    void mouseMoveAbsolute(int x, int y);
    void initFromQml(double screenWidth, double screenHeight);

signals:

};

#endif // MOVEMENTHANDLER_H
