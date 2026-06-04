<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:s="http://www.sitemaps.org/schemas/sitemap/0.9">
<xsl:output method="html" encoding="UTF-8" indent="yes"/>

<xsl:template match="/">
<html lang="ru">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Карта сайта (XML) | Viasna.Travel</title>
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; }
    body {
      font-family: "Segoe UI", Tahoma, sans-serif;
      background: #f0f4f2;
      color: #1a3330;
      line-height: 1.5;
      padding: 24px;
    }
    .wrap { max-width: 900px; margin: 0 auto; background: #fff; border-radius: 12px;
      box-shadow: 0 4px 20px rgba(0,0,0,0.08); overflow: hidden; }
    header {
      background: linear-gradient(135deg, #1a4d3e, #0d2818);
      color: #fff;
      padding: 28px 32px;
    }
    header h1 { font-size: 1.6rem; margin-bottom: 8px; }
    header p { opacity: 0.9; font-size: 0.95rem; }
    header a { color: #86efac; }
    main { padding: 24px 32px 32px; }
    table { width: 100%; border-collapse: collapse; margin-top: 16px; }
    th, td { text-align: left; padding: 12px 14px; border-bottom: 1px solid #e2e8e6; }
    th { background: #e8f5ef; color: #1a4d3e; font-weight: 600; }
    tr:hover td { background: #f8fcfa; }
    a { color: #1a4d3e; font-weight: 500; }
    a:hover { color: #4ade80; }
    .badge {
      display: inline-block;
      background: #1a4d3e;
      color: #fff;
      font-size: 0.75rem;
      padding: 2px 8px;
      border-radius: 4px;
    }
    footer {
      padding: 16px 32px;
      background: #f8f9fa;
      font-size: 0.85rem;
      color: #666;
      border-top: 1px solid #eee;
    }
  </style>
</head>
<body>
  <div class="wrap">
    <header>
      <h1>Viasna.Travel — карта сайта (XML)</h1>
      <p>Отображение файла <strong>sitemap.xml</strong> в браузере.
         <a href="sitemap.html">Открыть HTML-версию</a> ·
         <a href="index.html">На главную</a></p>
    </header>
    <main>
      <p><span class="badge">Sitemap 0.9</span> Всего страниц: <xsl:value-of select="count(s:urlset/s:url)"/></p>
      <table>
        <thead>
          <tr>
            <th>№</th>
            <th>URL</th>
            <th>Приоритет</th>
          </tr>
        </thead>
        <tbody>
          <xsl:for-each select="s:urlset/s:url">
            <tr>
              <td><xsl:value-of select="position()"/></td>
              <td><a href="{s:loc}"><xsl:value-of select="s:loc"/></a></td>
              <td><xsl:value-of select="s:priority"/></td>
            </tr>
          </xsl:for-each>
        </tbody>
      </table>
    </main>
    <footer>© Viasna.Travel — учебный проект, Судник А.Н., группа 377</footer>
  </div>
</body>
</html>
</xsl:template>
</xsl:stylesheet>
