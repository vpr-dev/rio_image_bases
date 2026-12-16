import os

c = get_config()  #noqa

c.ServerApp.ip = '0.0.0.0'
c.ServerApp.open_browser = False
c.ServerApp.allow_root = True

# It is a good idea to set a known, fixed port for server access
c.ServerApp.port = 8888

c.ServerApp.certfile = u'/root/.cert/cert.pem'
c.ServerApp.keyfile = u'/root/.cert/cert.key'

c.PasswordIdentityProvider.hashed_password = u'argon2:xxxxxx'

# c.ServerApp.base_url = '/jupyter'

# allow_origin allows requests from https://localhost:4430.
c.ServerApp.allow_origin = os.getenv('HOST')
# allow_credentials ensures cookies and credentials can be passed with cross-origin requests.
c.ServerApp.allow_credentials = True