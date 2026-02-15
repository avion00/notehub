module.exports = {
  apps: [{
    name: 'notehub-backend',
    script: './venv/bin/gunicorn',
    args: '--workers 4 --bind 127.0.0.1:8002 config.wsgi:application',
    cwd: '/root/apex-tech/projects/Notehub/backend',
    interpreter: 'none',
    exec_mode: 'fork',
    instances: 1,
    autorestart: true,
    watch: false,
    max_memory_restart: '1G',
    env: {
      DJANGO_SETTINGS_MODULE: 'config.settings'
    },
    error_file: '/var/log/notehub-backend-error.log',
    out_file: '/var/log/notehub-backend-out.log',
    log_file: '/var/log/notehub-backend.log',
    time: true
  }]
};
