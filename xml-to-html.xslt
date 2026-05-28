<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
xmlns:ns="urn:zdraviplus:schema" exclude-result-prefixes="ns">

<xsl:template match="/">
  <html lang="cs">
    <head>
      <meta charset="UTF-8"/>
      <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
      <title>ZdravíPlus - Centrum moderní zdravotní péče</title>
      <link rel="stylesheet" href="style.css"/>
    </head>
    <body>
      <header>
        <h1>ZdravíPlus</h1>
        <p>Centrum moderní zdravotní péče</p>
        <nav>
          <ul>
            <li><a href="#sluzby">Služby</a></li>
            <li><a href="#ordinace">Ordinační doba</a></li>
            <li><a href="#novinky">Novinky</a></li>
            <li><a href="#onas">O nás</a></li>
            <li><a href="#kontakt">Kontakt</a></li>
          </ul>
        </nav>
      </header>
      <main>
        <img class="logo" src="{ns:ZdravotniData/ns:Logo}" alt="ZdravíPlus logo" width="220"/>
        <section id="sluzby">
          <h2>Naše služby</h2>
          <ul>
            <xsl:for-each select="ns:ZdravotniData/ns:Sluzby/ns:Sluzba">
              <xsl:sort select="@Pozice" data-type="number" order="ascending"/>
              <li>
                <strong><xsl:value-of select="ns:Nazev"/></strong>
                <p><xsl:value-of select="ns:Popis"/></p>
              </li>
            </xsl:for-each>
          </ul>
        </section>

        <section id="ordinace">
          <h2>Ordinační doba</h2>
          <table>
            <tr><th>Den</th><th>Čas</th></tr>
            <xsl:for-each select="ns:ZdravotniData/ns:Ordinace/ns:OrdinacniDoba">
              <xsl:sort select="(@Den='Pondeli')*1+(@Den='Utery')*2+(@Den='Streda')*3+(@Den='Ctvrtek')*4+(@Den='Patek')*5" data-type="number" order="ascending"/>
              <tr>
                <td><xsl:value-of select="@Den"/></td>
                <td>
                  <time datetime="{@OteviraciCas}">
                    <xsl:value-of select="@OteviraciCas"/>
                  </time>
                  <xsl:text> - </xsl:text>
                  <time datetime="{@ZaviraciCas}">
                    <xsl:value-of select="@ZaviraciCas"/>
                  </time>
                </td>
              </tr>
            </xsl:for-each>
          </table>
          <xsl:if test="ns:ZdravotniData/ns:Ordinace/ns:Poznamka">
            <p>
              <xsl:for-each select="ns:ZdravotniData/ns:Ordinace/ns:Poznamka/node()">
                <xsl:choose>
                  <xsl:when test="self::ns:Odkaz">
                    <a href="{@href}"><xsl:value-of select="."/></a>
                  </xsl:when>
                  <xsl:otherwise>
                    <xsl:value-of select="."/>
                  </xsl:otherwise>
                </xsl:choose>
              </xsl:for-each>
            </p>
          </xsl:if>
        </section>

        <section id="novinky">
          <h2>Novinky</h2>
          <xsl:for-each select="ns:ZdravotniData/ns:Novinky/ns:Novinka">
            <xsl:sort select="number(@priorita)" data-type="number" order="ascending"/>
            <article>
              <h3>
                <xsl:value-of select="ns:Nadpis"/>
              </h3>
              <time datetime="{ns:Datum}">
                <xsl:value-of select="ns:Datum"/>
              </time>
              <p>
                <xsl:value-of select="ns:Text"/>
              </p>
            </article>
          </xsl:for-each>
          <xsl:if test="ns:ZdravotniData/ns:Novinky/ns:Aktualita">
            <aside>
              <h3>Aktualita</h3>
              <p>
                <xsl:for-each select="ns:ZdravotniData/ns:Novinky/ns:Aktualita/node()">
                  <xsl:choose>
                    <xsl:when test="self::ns:Odkaz">
                      <a href="{@href}"><xsl:value-of select="."/></a>
                    </xsl:when>
                    <xsl:otherwise>
                      <xsl:value-of select="."/>
                    </xsl:otherwise>
                  </xsl:choose>
                </xsl:for-each>
              </p>
            </aside>
          </xsl:if>
        </section>

        <section id="onas">
          <h2>O nás</h2>
          <p>
            <xsl:value-of select="ns:ZdravotniData/ns:Onas/ns:Popis"/>
          </p>
          <h3>Tým</h3>
          <xsl:for-each select="ns:ZdravotniData/ns:Onas/ns:Tym/ns:Zamestnanec">
            <article>
              <img src="{ns:Fotografie}" alt="{concat(ns:Titul,' ',ns:Jmeno,' ',ns:Prijmeni)}" width="150"/>
              <h4>
                <xsl:value-of select="concat(ns:Titul,' ',ns:Jmeno,' ',ns:Prijmeni)"/>
              </h4>
              <p>
                <em><xsl:value-of select="ns:Specializace"/></em>
              </p>
              <p>
                <xsl:value-of select="ns:Popis"/>
              </p>
              <p>
                Tel: <a href="tel:{ns:KontaktInfo/ns:Telefon}"><xsl:value-of select="ns:KontaktInfo/ns:Telefon"/></a>
              </p>
              <p>
                E-mail: <a href="mailto:{ns:KontaktInfo/ns:Email}"><xsl:value-of select="ns:KontaktInfo/ns:Email"/></a>
              </p>
            </article>
          </xsl:for-each>
        </section>

        <section id="kontakt">
          <h2>Kontakt</h2>
          <p><xsl:value-of select="ns:ZdravotniData/ns:Kontakt/ns:Organizace"/></p>
          <address>
            <p><xsl:value-of select="ns:ZdravotniData/ns:Kontakt/ns:Adresa/ns:Ulice"/></p>
            <p><xsl:value-of select="ns:ZdravotniData/ns:Kontakt/ns:Adresa/ns:PSC"/></p>
            <p><xsl:value-of select="ns:ZdravotniData/ns:Kontakt/ns:Adresa/ns:Mesto"/></p>
            <p>
              Tel: <a href="tel:{ns:ZdravotniData/ns:Kontakt/ns:Adresa/ns:Telefon}"><xsl:value-of select="ns:ZdravotniData/ns:Kontakt/ns:Adresa/ns:Telefon"/></a>
            </p>
            <p>
              E-mail: <a href="mailto:{ns:ZdravotniData/ns:Kontakt/ns:Adresa/ns:Email}"><xsl:value-of select="ns:ZdravotniData/ns:Kontakt/ns:Adresa/ns:Email"/></a>
            </p>
          </address>
          <xsl:if test="ns:ZdravotniData/ns:Kontakt/ns:Logo">
            <p>
              <img src="{ns:ZdravotniData/ns:Kontakt/ns:Logo}" alt="ZdravíPlus logo" width="150"/>
            </p>
          </xsl:if>
          <xsl:if test="ns:ZdravotniData/ns:Kontakt/ns:Url">
            <p>
              <a href="{ns:ZdravotniData/ns:Kontakt/ns:Url}"><xsl:value-of select="ns:ZdravotniData/ns:Kontakt/ns:Url"/></a>
            </p>
          </xsl:if>
        </section>
      </main>
      <footer>
        <p>&#169; 2025 ZdravíPlus - Všechna práva vyhrazena.</p>
        <p>
          Sledujte nás:
          <a href="https://www.facebook.com/zdraviplus"><img src="assets/facebook_icon.png" alt="Facebook" width="24" height="24"/></a>
          <a href="https://www.instagram.com/zdraviplus"><img src="assets/instagram_icon.png" alt="Instagram" width="24" height="24"/></a>
          <a href="https://x.com/zdraviplus"><img src="assets/x_icon.png" alt="X" width="24" height="24"/></a>
        </p>
      </footer>
    </body>
  </html>
</xsl:template>

</xsl:stylesheet>