from flask import Flask, jsonify, request
import json
from flask_cors import cross_origin
# from __future__ import print_function

import os.path

from google.auth.transport.requests import Request
from google.oauth2.credentials import Credentials
from google_auth_oauthlib.flow import InstalledAppFlow
from googleapiclient.discovery import build
from googleapiclient.errors import HttpError

rob3_sa3a=900000000000
#declared an empty variable for reassignment
response = ''
SCOPES = ['https://www.googleapis.com/auth/fitness.activity.read']

#creating the instance of our flask application
app = Flask(__name__)

#route to entertain our post and get request from flutter app
@app.route('/name', methods = ['GET', 'POST'])
@cross_origin()
def nameRoute():

    #fetching the global response variable to manipulate inside the function
    global response

    #checking the request type we get from the app
    if(request.method == 'POST'):
        request_data = request.data #getting the response data
        request_data = json.loads(request_data.decode('utf-8')) #converting it from json to key value pair
        name = request_data['name'] #assigning it to name
        response = f'Hi {name}! this is Python' #re-assigning response with the name we got from the user
        return " " #to avoid a type error 
    else:
        return jsonify({'name' : response}) #sending data back to your frontend app

if __name__ == "__main__":
    app.run(debug=True)

def Fit_APi():
    """Shows basic usage of the Docs API.
    Prints the title of a sample document.
    """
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
            flow = InstalledAppFlow.from_client_secrets_file(
                'credentials.json', SCOPES)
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
        respon = service2.users().dataSources().datasets().get(dataSourceId="raw:com.google.step_count.cumulative:HUAWEI:HRY-LX1MEB:39f2d6d7:step counter",datasetId='1672524000000000-1683420838371000',userId='me').execute()
        # print('The title of the document is: {}'.format(document.get('title')))
        print('The response of the request is: {}'.format(respon))
    except HttpError as err:
        print(err)
    # print(dir(respon))
    step=list(respon)
    print('the data itself : ',respon['point'])

