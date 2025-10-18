#include "includes.h"
using namespace std;

UdpSocketSend::UdpSocketSend(QObject *parent) : QObject(parent){
    udpSocketSend = new QUdpSocket(this);

}

void UdpSocketSend::MessageBody(QByteArray DATAGRAM, QHostAddress DESTINE, int PORT, data_handler_16 ID, data_handler_64 VALUE){
    for(int i = 0; i<=18; i++){
        if(i < 2){
            DATAGRAM[i] = ID.array[i];
        }

        if(i >= 6 && i <= 13){
            DATAGRAM[i] = VALUE.array[i-6];
        }

        if(i == 18){
            udpSocketSend->writeDatagram(DATAGRAM, DESTINE, PORT);
        }
    }
    //Formato da mensagem
    /*datagram.resize(18);
    datagram[0] = 0x00;//Primeiro Byte do ID
    datagram[1] = 0x00;//Segundo Byte do ID
    datagram[2] = 0x00;//Não utilizado (offset de 4 bytes)
    datagram[3] = 0x00;//Não utilizado (offset de 4 bytes)
    datagram[4] = 0x00;//Não utilizado (offset de 4 bytes)
    datagram[5] = 0x00;//Não utilizado (offset de 4 bytes)
    datagram[6] = 0xFF;//Primeiro Byte do valor, deve ser interpretado como double
    datagram[7] = 0x00;
    datagram[8] = 0x00;
    datagram[9] = 0x00;
    datagram[10] = 0x00;
    datagram[11] = 0x00;
    datagram[12] = 0x3F;
    datagram[13] = 0x40;//Ultimo Byte do valor
    datagram[14] = 0x00;//Reservado
    datagram[15] = 0x00;//Reservado
    datagram[16] = 0x00;//Reservado
    datagram[17] = 0x00;//Reservado
    */
}

void UdpSocketSend::SendMessage(int carMode, QString IP, int Port){
    //Define variaveis relacionadas com a estrutura e endereço do pacote
    QByteArray datagram;
    QHostAddress destine(IP);
    quint16 port = Port;

    //Define as variaveis que serao enviadas
    data_handler_16 Id;
    data_handler_64 MaxSpeed;
    datagram.resize(18);

    switch(carMode){
        case 0 /*Sportivo*/:
            MaxSpeed._double = 200.0;

            break;
        case 1 /*Fora de Estrada*/:
            MaxSpeed._double = 80.0;

            break;

        case 2 /*Cidade*/:
            MaxSpeed._double = 120.0;
            break;
    }

    //Envia a mensagem contendo o valor da velocidade maxima do tipo double
    Id._uint16 = 0;
    MessageBody(datagram, destine, port, Id, MaxSpeed);

    cout << "Mensagem Enviada!" << endl;
}
