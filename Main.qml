//importa as bibliotecas necessárias//
import QtQuick 2.8
import QtQuick.Window 2.2
import QtQuick.Controls 2.3
import QtQuick.Controls.Imagine 2.3
import QtQuick.Layouts
import udpSocketSend 1.0

//cria uma janela onde vão ser disposto os componentes//
Window {
     id: appWindow
     visible: true
     width: 800
     height: 445
     color: "#000000"
     //title: qsTr("SIMTerface")
    // através das propriedades conseguimos transferir os dados do programa c++ para o qml onde são declarados//
     property double speed: 0.0
     property double rpm: 0.0
     property string gear: "N"
     property double lateral_acceleration: 0.0
     property double longitudinal_acceleration: 0.0
     property double throttle_pedal: 0.0
     property double brake_pedal: 0.0
     property double sine: 0.0
     property double cosine: 0.0

     property double engine_power: 10.0
     property double suspension_damp: 0.0
     property double tire_height: 0.0
     property double suspension_stiffness: 100.0
     property double engine_maxtorq: 100.0
     property double car_height: 0.0
     property double car_width: 0.0
     property string car_model: "Ergonomico"

     property double minSpeed: 0.0
     property double maxSpeed: 240.0
     property double minRPM: 0.0
     property double maxRPM: 8000.0
     property var    carModes: ["Esportivo", "Fora de Estrada", "Ergonomico"]
     property real   carMode: 0
     property string ip:"192.168.0.13"
     property string ipSend:"192.168.0.13"
     property int port: 25001
     //Cria a classe udpSocketSend no qml baseado na classe definida nos arquivos .h e .cpp
     UdpSocketSend{
         id: udpSocketSend
     }

     Text {//texto engine power
         id: enginepower
         x: 630
         y: 400
         width: 80
         height: 40
         color: "#ffffff"
         text: engine_power.valueOf().toFixed(0) + " kW"
         verticalAlignment: Text.AlignVCenter
         font.pixelSize: 24
         font.bold: true
         horizontalAlignment: Text.AlignHCenter
     }
     Text {
         //texto Engine Power
         id: enginepowerText
         width: 70
         height: 30
         color: "#ffffff"
         text: qsTr("Potência do Motor: ")
         anchors.centerIn: enginepower
         anchors.horizontalCenterOffset: -230
         anchors.verticalCenterOffset: -2
         font.bold: true
         font.pixelSize: 24
     }
     Text {//texto supension damp
         id: suspensiondamp
         x: 700
         y: 400
         width: 80
         height: 40
         anchors.centerIn: enginepower
         anchors.horizontalCenterOffset: -9
         anchors.verticalCenterOffset: -40
         color: "#ffffff"
         text: suspension_damp.valueOf().toFixed(2)
         verticalAlignment: Text.AlignVCenter
         font.pixelSize: 24
         font.bold: true
         horizontalAlignment: Text.AlignHCenter
     }
     Text {
         //texto suspension damp
         id: suspension_dampText
         width: 70
         height: 30
         color: "#ffffff"
         text: qsTr("Amortecimento da Suspensão: ")
         anchors.centerIn: suspensiondamp
         anchors.horizontalCenterOffset: -349
         anchors.verticalCenterOffset: -2
         font.bold: true
         font.pixelSize: 24
     }
     Text {//texto tire height
         id: tireheight
         x: 700
         y: 400
         width: 80
         height: 40
         anchors.centerIn: enginepower
         anchors.horizontalCenterOffset: -1
         anchors.verticalCenterOffset: -80
         color: "#ffffff"
         text: tire_height.valueOf().toFixed(1) + " m"
         verticalAlignment: Text.AlignVCenter
         font.pixelSize: 24
         font.bold: true
         horizontalAlignment: Text.AlignHCenter
     }
     Text {
         //texto tire height
         id: tireheightText
         width: 70
         height: 30
         color: "#ffffff"
         text: qsTr("Altura do Pneu: ")
         anchors.centerIn: tireheight
         anchors.horizontalCenterOffset: -188
         anchors.verticalCenterOffset: -2
         font.bold: true
         font.pixelSize: 24
     }
     Text {//texto suspension stiffness
         id: suspensionstiffness
         x: 700
         y: 400
         width: 80
         height: 40
         anchors.centerIn: enginepower
         anchors.horizontalCenterOffset: 45
         anchors.verticalCenterOffset: -120
         color: "#ffffff"
         text: suspension_stiffness.valueOf().toFixed(2) + " N/mm"
         verticalAlignment: Text.AlignVCenter
         font.pixelSize: 24
         font.bold: true
         horizontalAlignment: Text.AlignHCenter
     }
     Text {
         //texto suspension stiffness
         id: suspensionstiffnessText
         width: 70
         height: 30
         color: "#ffffff"
         text: qsTr("Rigidez da Suspensão: ")
         anchors.centerIn: suspensionstiffness
         anchors.horizontalCenterOffset: -308
         anchors.verticalCenterOffset: -2
         font.bold: true
         font.pixelSize: 24
     }
     Text {//texto engine max torque
         id: enginemaxtorq
         x: 700
         y: 400
         width: 80
         height: 40
         anchors.centerIn: enginepower
         anchors.horizontalCenterOffset: 17
         anchors.verticalCenterOffset: -160
         color: "#ffffff"
         text: engine_maxtorq.valueOf().toFixed(0) + " N/m"
         verticalAlignment: Text.AlignVCenter
         font.pixelSize: 24
         font.bold: true
         horizontalAlignment: Text.AlignHCenter
     }
     Text {
         //texto engine max torque
         id: enginemaxtorqText
         width: 70
         height: 30
         color: "#ffffff"
         text: qsTr("Torque Máximo: ")
         anchors.centerIn: enginemaxtorq
         anchors.horizontalCenterOffset: -211
         anchors.verticalCenterOffset: -2
         font.bold: true
         font.pixelSize: 24
     }
     Text {//texto car height
         id: carheight
         x: 700
         y: 400
         width: 80
         height: 40
         anchors.centerIn: enginepower
         anchors.horizontalCenterOffset: 6
         anchors.verticalCenterOffset: -200
         color: "#ffffff"
         text: car_height.valueOf().toFixed(2) + " m"
         verticalAlignment: Text.AlignVCenter
         font.pixelSize: 24
         font.bold: true
         horizontalAlignment: Text.AlignHCenter
     }
     Text {
         //texto car height
         id: carheightText
         width: 70
         height: 30
         color: "#ffffff"
         text: qsTr("Altura do Carro: ")
         anchors.centerIn: carheight
         anchors.horizontalCenterOffset: -199
         anchors.verticalCenterOffset: -2
         font.bold: true
         font.pixelSize: 24
     }
     Text {//texto car width
         id: carwidth
         x: 700
         y: 400
         width: 80
         height: 40
         anchors.centerIn: enginepower
         anchors.horizontalCenterOffset: 6
         anchors.verticalCenterOffset: -240
         color: "#ffffff"
         text: car_width.valueOf().toFixed(2) + " m"
         verticalAlignment: Text.AlignVCenter
         font.pixelSize: 24
         font.bold: true
         horizontalAlignment: Text.AlignHCenter
     }
     Text {
         //texto car width
         id: carwidthText
         width: 70
         height: 30
         color: "#ffffff"
         text: qsTr("Largura do Carro: ")
         anchors.centerIn: carwidth
         anchors.horizontalCenterOffset: -214
         anchors.verticalCenterOffset: -2
         font.bold: true
         font.pixelSize: 24
     }
     Text {//texto car mode
         id: carmode
         x: 360
         y: 20
         width: 80
         height: 40
         color: "#ffffff"
         text: car_model
         verticalAlignment: Text.AlignVCenter
         font.pixelSize: 36
         font.bold: true
         horizontalAlignment: Text.AlignHCenter
     }
     //Definicao do IP
     Rectangle{
         id: ipRectangleText
         width: 100
         height: 24
         anchors.centerIn: ipRectangleTextUser
         anchors.verticalCenterOffset: 50
         visible: true
              TextInput{
                  id: ipdefineText
                  text: ipSend
                  color:"black"
                  font.bold: true
                  anchors.centerIn: ipRectangleText
                  onAccepted: {
                           ipSend = text
                  }
              }
     }
     Text {
         //texto IP
         id: ipLabel
         x: 575
         y: 260
         width: 70
         height: 30
         color: "#ffffff"
         text: qsTr("IP de Destino: ")
         anchors.centerIn: ipRectangleText
         anchors.horizontalCenterOffset: -90
         anchors.verticalCenterOffset: 4
         font.bold: true
         font.pixelSize: 12
     }
     Rectangle{
         id: ipRectangleTextUser
         width: 100
         height: 24
         x: 120
         y: 350
         visible: true
              TextInput{
                  id: ipdefineTextUser
                  text: ip
                  color:"black"
                  font.bold: true
                  anchors.centerIn: ipRectangleTextUser
                  onAccepted: {
                           ip  = text
                           properties.ip = text
                  }
              }
     }
     Text {
         //texto IP
         id: ipLabelUser
         x: 575
         y: 260
         width: 70
         height: 30
         color: "#ffffff"
         text: qsTr("IP do Dispositivo: ")
         anchors.centerIn: ipRectangleTextUser
         anchors.horizontalCenterOffset: -110
         anchors.verticalCenterOffset: 4
         font.bold: true
         font.pixelSize: 12
     }
     //Cria botao para troca de modo do carro
     /*Button{
         id: button
         width: 100
         height: 100
         background: Rectangle {
                  id: buttonBackground
                  radius: 5
                  color: "#eeeeee"
         }
         Text {
                  id: buttonText
                  anchors.centerIn: parent
                  text: "TROCA \n DE \n MODO"
                  horizontalAlignment: Text.AlignHCenter
                  verticalAlignment: Text.AlignVCenter
                  font.pixelSize: 24
                  font.bold: true
         }
         onPressed: {
                  buttonBackground.color = "#888888";
         }
         onReleased: {
                  buttonBackground.color = "#ffffff";
         }
         onClicked: {
                  if(carMode == carModes.length - 1){
                           carMode = 0;
                  }
                  else{
                           carMode += 1;
                  }
                  udpSocketSend.SendMessage(carMode, ipSend, port);

         }
         anchors.centerIn: carModeText
         anchors.verticalCenterOffset: 85
     }
     */
}
