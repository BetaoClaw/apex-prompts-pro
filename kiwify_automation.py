#!/usr/bin/env python3
# KIWIFY AUTOMATION - Standard Library Only
import urllib.request
import urllib.parse
import json
import ssl

# Disable SSL verification for testing
ctx = ssl.create_default_context()
ctx.check_hostname = False
ctx.verify_mode = ssl.CERT_NONE

# Kiwify credentials
EMAIL = "julin50cents@gmail.com"
PASSWORD = "Jjpl4041%"

# Login
login_data = urllib.parse.urlencode({
    'email': EMAIL,
    'password': PASSWORD
}).encode()

req = urllib.request.Request(
    'https://api.kiwify.com.br/v1/auth/login',
    data=login_data,
    headers={'Content-Type': 'application/x-www-form-urlencoded'},
    method='POST'
)

try:
    response = urllib.request.urlopen(req, context=ctx, timeout=30)
    print(f"Status: {response.status}")
    data = json.loads(response.read().decode())
    print(f"Response: {json.dumps(data, indent=2)}")
except Exception as e:
    print(f"Error: {e}")