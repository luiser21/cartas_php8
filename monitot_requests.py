import requests

# Configuración de Telegram
## Se actualiza id
## https://api.telegram.org/bot8450461325:AAEEZw_Ah-_WSRPvNQy1WTiLCovLQBjJDk0/getUpdates
## Se elimina informacion
## https://api.telegram.org/bot8450461325:AAEEZw_Ah-_WSRPvNQy1WTiLCovLQBjJDk0/deleteWebhook

TELEGRAM_TOKEN = '8450461325:AAEEZw_Ah-_WSRPvNQy1WTiLCovLQBjJDk0'
## TELEGRAM_CHAT_ID = '7862350253'   ## id chat de individual
TELEGRAM_CHAT_ID = '-1002970906173'   ## id chat de grupo

def send_telegram_message(message):
    url = f"https://api.telegram.org/bot{TELEGRAM_TOKEN}/sendMessage"
    data = {
        "chat_id": TELEGRAM_CHAT_ID,
        "text": message
    }
    try:
        resp = requests.post(url, data=data)
        if resp.status_code == 200:
            print("Mensaje enviado a Telegram.")
        else:
            print(f"Error enviando a Telegram: {resp.text}")
    except Exception as e:
        print(f"Error enviando a Telegram: {e}")

# Lista de URLs a monitorear
urls = {
    "Balanceador: https://190.127.251.150/Gevenue/Beesion.Core.WebServicesPublisher/WsFullStack.svc?Wsdl": "https://190.127.251.150/Gevenue/Beesion.Core.WebServicesPublisher/WsFullStack.svc?Wsdl",
    "WCGEVENUEPR01: http://100.123.40.72/Gevenue/Beesion.Core.WebServicesPublisher/WsFullStack.svc?Wsdl": "http://100.123.40.72/Gevenue/Beesion.Core.WebServicesPublisher/WsFullStack.svc?Wsdl",
    "WCGEVENUEPR02: http://100.123.40.123/Gevenue/Beesion.Core.WebServicesPublisher/WsFullStack.svc?Wsdl": "http://100.123.40.123/Gevenue/Beesion.Core.WebServicesPublisher/WsFullStack.svc?Wsdl",
    "WCGEVENUEPR03: http://100.123.40.175/Gevenue/Beesion.Core.WebServicesPublisher/WsFullStack.svc?Wsdl": "http://100.123.40.175/Gevenue/Beesion.Core.WebServicesPublisher/WsFullStack.svc?Wsdl",
    "WCGEVENUEPR04: http://100.123.40.48/Gevenue/Beesion.Core.WebServicesPublisher/WsFullStack.svc?Wsdl": "http://100.123.40.48/Gevenue/Beesion.Core.WebServicesPublisher/WsFullStack.svc?Wsdl"
}

for nombre, url in urls.items():
    try:
        response = requests.get(url, timeout=10, verify=False)
        if response.status_code == 200:
            print(f"✅ {nombre}: Servicio disponible (HTTP {response.status_code})")
            send_telegram_message(f"✅ {nombre}: Servicio disponible (HTTP {response.status_code})")
        else:
            msg = (
                f"⚠️ {nombre}: Servicio responde pero con código {response.status_code}"
                
            )
            print(msg)
            send_telegram_message(msg)
    except requests.exceptions.RequestException as e:
        msg = f"❌ {nombre}: Error al conectar: {e}\n"
        msg += "Se debe solicitar el reinicio de los IIS al grupo de Windows de los nodos WCGEVENUEPR01/WCGEVENUEPR02 o Reiniciar por la aplicación Gevenue"
        print(msg)
        send_telegram_message(msg)