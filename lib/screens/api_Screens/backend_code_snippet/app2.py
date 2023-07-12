from flask import Flask, jsonify, request
import json
import firebase_admin
from flask_cors import cross_origin
from firebase_admin import credentials , db , firestore
# from __future__ import print_function
import time
import os.path

from google.auth.transport.requests import Request
from google.oauth2.credentials import Credentials
from google_auth_oauthlib.flow import InstalledAppFlow
from googleapiclient.discovery import build
from googleapiclient.errors import HttpError
startTimeMillis_heart=1689049620000
endTimeMillis_heart= 1689074820000
zz=0
rob3_sa3a=900000000000
hr = []
#declared an empty variable for reassignment
# response = ''
# global response
SCOPES = ['https://www.googleapis.com/auth/fitness.activity.read','https://www.googleapis.com/auth/fitness.heart_rate.read']
def real_timeHW():
    cred = credentials.Certificate('key2.json')
    firebase_admin.initialize_app(cred, {
    'databaseURL': 'https://elderhome-25df1-default-rtdb.firebaseio.com/'
    })

    ref1 = db.reference('guest1/TempHW')
    TempHW = ref1.get()
    ref2 = db.reference('guest1/HRHW')
    HRHW = ref2.get()
    ref3 = db.reference('guest1/SPO2HW')
    SPO2HW = ref3.get()
    ref4 = db.reference('guest1/fallHW')
    fallHW = ref4.get()
    # print(TempHW)
    return  TempHW,HRHW,SPO2HW,fallHW

def Fit_API():
    """Shows basic usage of the Docs API.
    Prints the title of a sample document.
    """
    sum_of_data=0
    no_of_minutes = 15
    interval = no_of_minutes*60*1000
    current_millis = int(time.time_ns()/1000000)
    past_millis= int(current_millis - interval)
    creds = None
    # The file token.json stores the user's access and refresh tokens, and is
    # created automatically when the authorization flow completes for the first
    # time.
    if os.path.exists('token.json'):
        creds = Credentials.from_authorized_user_file('token.json', SCOPES)
    # If there are no (valid) credentials available, let the user log in.
    if not creds or not creds.valid:
        if creds and creds.expired and creds.refresh_token:
            creds.refresh(Request())
        else:
            flow = InstalledAppFlow.from_client_secrets_file('credentials.json', SCOPES)
            print(dir(flow))
            creds = flow.run_local_server(port=0)
        # Save the credentials for the next run
        with open('token.json', 'w') as token:
            token.write(creds.to_json())

    try:
        service = build('docs', 'v1', credentials=creds)
        service2 = build('fitness', 'v1', credentials=creds)
        # Retrieve the documents contents from the Docs service.
        # document = service.documents().get(documentId=DOCUMENT_ID).execute()
        # step = service2.users().get(userId='me').execute()
        # respon = service2.users().dataSources().datasets().get(
        #     dataSourceId="derived:com.google.step_count.delta:com.google.android.fit:HMD Global:Nokia 1.4:24a64d0:top_level",
        #     datasetId='0-1684617040860000000',
        #     userId='me').execute()
        body_of={"aggregateBy": [{
            "dataTypeName": "com.google.heart_rate.bpm",
            "dataSourceId": "raw:com.google.heart_rate.bpm:com.huami.watch.hmwatchmanager:heartbeat_data_source"
        }],
        "bucketByTime": { "durationMillis": 300000 },
        "startTimeMillis": startTimeMillis_heart,
        "endTimeMillis": endTimeMillis_heart

}
        estek = service2.users().dataset().aggregate(userId='me',body=body_of).execute()
        # print(type(body_of))
        # print(dir(estek))S
        # members = [attr for attr in dir(estek) if not callable(getattr(estek, attr)) and not attr.startswith("__")]
        
        

        # print(este k[0]['bucket'][0]['dataset'][0]['point'])
        # print(estek['bucket'][6])
        for bucket in estek['bucket']:
            # print (len(bucket[0]))
            points = bucket['dataset'][0]['point']
            if len(points) >> 0:
                values = bucket['dataset'][0]['point'][0]['value']
                for value in values:
                    val = value['fpVal']
                    hr.append(val)
            # print (estek['bucket']['dataset'][0]['point'][0]['value'][0]['fpVal'])
            else :
                continue
            
            # print(bucket['dataset'][0]['point'][0]['value'][0])
            # sum_of_data+=bucket['dataset'][0]['point'][0]['value'][0]['intVal']
        #     sum_of_data+=bucket['dataset'][0]['point'][0]['value'][0]['fpVal']
        print(hr, len(hr))
        # print(sum_of_data)
        
        # print('The title of the document is: {}'.format(document.get('title')))
        # print('The response of the request is: {}'.format(respon))
    except HttpError as err:
        print(err)
    return sum_of_data,0,0
    # print(dir(respon))
    # step=list(respon)
    # print('the data itself : ',respon['point'])

StepsAPI, TempAPI, HRAPI = Fit_API()
TempHW,HRHW,SPO2HW,fallHW = real_timeHW()
response = {
                       'TempHW': TempHW,
                       'HRHW': HRHW,
                       'SPO2HW':SPO2HW,
                       'fallHW':fallHW,
                       'TempAPI': TempAPI,
                       'HRAPI': HRAPI,
                       'StepsAPI':StepsAPI,
                   }
# SCOPES = ['https://www.googleapis.com/auth/fitness.activity.read']
# cred = credentials.Certificate('serviceAccountKey2.json')
# firebase_admin.initialize_app(cred, {
    # 'databaseURL': 'https://elderhome-25df1-default-rtdb.firebaseio.com/'
# },name = 'roma')
#creating the instance of our flask application
app = Flask(__name__)

#route to entertain our post and get request from flutter app
@app.route('/name', methods = ['GET'])
@cross_origin()
def nameRoute():
    global the_th_d5ol
    the_th_d5ol = 0

    #fetching the global response variable to manipulate inside the function
    

    #checking the request type we get from the app
    if(request.method == 'GET'):
        the_th_d5ol = the_th_d5ol+1
        zz = 1
        if the_th_d5ol == len(hr) :
            print(zz)
            the_th_d5ol = 0
        response = hr[the_th_d5ol]
#         request_data = request.data #getting the response data
#         request_data = json.loads(request_data.decode('utf-8')) #converting it from json to key value pair
#         name = request_data['name'] #assigning it to name
        
        return jsonify({'response' : response}) #sending data back to your frontend app


if __name__ == "__main__":
    app.run(debug=True)


