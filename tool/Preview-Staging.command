#!/usr/bin/env python3
"""Double-click to serve a stamped Flutter staging build. Stop with Ctrl-C."""
import functools
import http.server
from pathlib import Path
import re
from urllib.parse import urlsplit

from web_serve import Handler

ROOT = (Path(__file__).resolve().parents[1] / 'build/staging-web').resolve()
STAGING = 'https://kute-staging-backend-ams-zykl3.ondigitalocean.app'
PORT = 5173


def check_build():
    if not (ROOT / 'index.html').is_file():
        raise SystemExit('Missing build/staging-web. Build the staging wallet first.')
    config = (ROOT / 'assets/.env').read_text().splitlines()
    hosts = [s.partition('=')[2].strip().strip('"\'').rstrip('/')
             for s in config if s.startswith('BACKEND=')]
    if hosts != [STAGING] or STAGING not in (ROOT / 'index.html').read_text():
        raise SystemExit('This launcher only serves the Kute staging wallet.')
    worker = (ROOT / 'sw.js').read_text()
    build = re.search(r'const BUILD = "([0-9a-f]{20})"', (ROOT / 'flutter_bootstrap.js').read_text())
    if not build or f"const BUILD = '{build[1]}'" not in worker:
        raise SystemExit('Missing or mismatched web build stamp.')
    return build[1]


class Preview(Handler):
    def send_head(self):
        if self.headers.get('Host') not in {f'localhost:{PORT}', f'127.0.0.1:{PORT}'}:
            return self.send_error(403)
        target = Path(self.translate_path(self.path)).resolve()
        if not target.is_relative_to(ROOT):
            return self.send_error(403)
        # Replacing a build twice within one second can otherwise produce 304s.
        for key in ('If-Modified-Since', 'If-None-Match'):
            if key in self.headers:
                del self.headers[key]
        return super().send_head()

    def end_headers(self):
        self.send_header('Referrer-Policy', 'no-referrer')
        self.send_header('Cache-Control', 'no-store')
        self.send_header('X-Content-Type-Options', 'nosniff')
        http.server.SimpleHTTPRequestHandler.end_headers(self)

    def list_directory(self, path):
        return self.send_error(404)

    def log_request(self, code='-', size='-'):
        # Never log wallet links, query strings, pairing codes or credentials.
        path = urlsplit(self.path).path
        if path in ('/', '/index.html', '/flutter_bootstrap.js', '/main.dart.js', '/sw.js'):
            print(code, path, flush=True)


if __name__ == '__main__':
    stamp = check_build()
    handler = functools.partial(Preview, directory=str(ROOT))
    try:
        server = http.server.ThreadingHTTPServer(('127.0.0.1', PORT), handler)
    except OSError as err:
        raise SystemExit(f'Could not start the staging preview on port {PORT}: {err}')
    with server:
        print(f'Kute staging {stamp} at http://localhost:{PORT}/', flush=True)
        print('Leave this window open while testing. Press Control-C to stop.', flush=True)
        try:
            server.serve_forever()
        except KeyboardInterrupt:
            pass
