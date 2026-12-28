async function check() {
  const status = document.querySelector('.status');
  try {
    const [health, version] = await Promise.all(['/healthz', '/version'].map(async path => {
      const response = await fetch(path, {cache:'no-store', signal:AbortSignal.timeout(5000)});
      if (!response.ok) throw new Error(path);
      return (await response.text()).trim();
    }));
    if (health !== 'ok' || !/^(local|[a-f0-9]{40})$/.test(version)) throw new Error('version');
    document.querySelector('#sha').textContent = version.slice(0, 10);
    const link = document.querySelector('#revision');
    if (version !== 'local') {
      link.href = 'https://github.com/Anton-Sergeev-EA/yc-diploma-app/commit/' + version;
      link.textContent = 'Открыть коммит ↗';
    }
    status.textContent = 'Деплой выполнен · HTTP 200';
    status.className = 'status online';
  } catch {
    status.textContent = 'Сервис недоступен';
    status.className = 'status offline';
  }
}
check();
setInterval(check, 30000);
