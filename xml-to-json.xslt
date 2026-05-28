<?xml version="1.0" encoding="UTF-8"?>
<xsl:transform version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
xmlns:ns="urn:zdraviplus:schema"
exclude-result-prefixes="ns">

<xsl:output method="text" encoding="UTF-8"/>

<xsl:template match="/">
{
    "logo":"<xsl:value-of select='ns:ZdravotniData/ns:Logo'/>",
    "sluzby":{
        "sekce":"Naše služby",
        "sluzba":[
            <xsl:for-each select="ns:ZdravotniData/ns:Sluzby/ns:Sluzba">
            <xsl:sort select="@Pozice" data-type="number" order="ascending"/>
            {
                "id":"<xsl:value-of select='@id'/>",
                "pozice":"<xsl:value-of select='@Pozice'/>",
                "nazev":"<xsl:value-of select='ns:Nazev'/>",
                "popis":"<xsl:value-of select='ns:Popis'/>",
                "poskytovatel":"<xsl:value-of select='ns:Poskytovatel'/>",
                "testy":[
                    <xsl:for-each select="ns:Testy/ns:Test">
                    {
                        "kod":"<xsl:value-of select='@Kod'/>",
                        "povinne":"<xsl:value-of select='@Povinne'/>",
                        "nazevTestu":"<xsl:value-of select='ns:NazevTestu'/>",
                        "trvani":"<xsl:value-of select='ns:Trvani'/>",
                        "cena":"<xsl:value-of select='ns:Cena'/>"
                    }
                    <xsl:if test="position() != last()">,</xsl:if>
                    </xsl:for-each>
                ]
            }
            <xsl:if test="position()!=last()">,</xsl:if>
            </xsl:for-each>
        ]
    },
    "ordinace":{
        "sekce":"Ordinační doba",
        "ordinacnidoba":[
            <xsl:for-each select="ns:ZdravotniData/ns:Ordinace/ns:OrdinacniDoba">
            <xsl:sort select="(@Den='Pondeli')*1+(@Den='Utery')*2+(@Den='Streda')*3+(@Den='Ctvrtek')*4+(@Den='Patek')*5" data-type="number" order="ascending"/>
            {
                "den":"<xsl:value-of select='@Den'/>",
                "otevreno":"<xsl:value-of select='@OteviraciCas'/>",
                "zavreno":"<xsl:value-of select='@ZaviraciCas'/>"
            }
            <xsl:if test="position()!=last()">,</xsl:if>
            </xsl:for-each>
        ]
        <xsl:choose>
            <xsl:when test="ns:ZdravotniData/ns:Ordinace/ns:Poznamka">
                <xsl:text>, "poznamka":"</xsl:text>
                <xsl:value-of select="normalize-space(ns:ZdravotniData/ns:Ordinace/ns:Poznamka/ns:Text)"/>
                <xsl:text>"</xsl:text>
            </xsl:when>
            <xsl:otherwise/>
        </xsl:choose>
    },
    "novinky":{
        "sekce":"Novinky",
        "novinka":[
            <xsl:for-each select="ns:ZdravotniData/ns:Novinky/ns:Novinka">
            <xsl:sort select="boolean(@Priorita)" order="descending"/>
            <xsl:sort select="number(@Priorita)" data-type="number" order="ascending"/>
            {
                "id":"<xsl:value-of select='@id'/>",
                <xsl:if test="@Priorita">"priorita":"<xsl:value-of select='@Priorita'/>",</xsl:if>
                <xsl:if test="@Autor">"autor":"<xsl:value-of select='@Autor'/>",</xsl:if>
                "nadpis":"<xsl:value-of select='ns:Nadpis'/>",
                "datum":"<xsl:value-of select='ns:Datum'/>",
                "text":"<xsl:value-of select='ns:Text'/>"
            }
            <xsl:if test="position()!=last()">,</xsl:if>
            </xsl:for-each>
        ]
        <xsl:choose>
            <xsl:when test="ns:ZdravotniData/ns:Novinky/ns:Aktualita">
                <xsl:text>, "aktualita":"</xsl:text>
                <xsl:value-of select="normalize-space(ns:ZdravotniData/ns:Novinky/ns:Aktualita/ns:Text)"/>
                <xsl:text>"</xsl:text>
            </xsl:when>
            <xsl:otherwise/>
        </xsl:choose>
    },
    "onas":{
        "sekce":"O nás",
        "popis":"<xsl:value-of select='ns:ZdravotniData/ns:Onas/ns:Popis'/>",
        "tym":[
        <xsl:for-each select="ns:ZdravotniData/ns:Onas/ns:Tym/ns:Zamestnanec">
        {
            "id":"<xsl:value-of select='@id'/>",
            <xsl:if test="@DatumNastupu">"datumNastupu":"<xsl:value-of select='@DatumNastupu'/>",
            </xsl:if>
            <xsl:if test="@TypUvazku">"typUVazku":"<xsl:value-of select='@TypUvazku'/>",
            </xsl:if>
            <xsl:if test="@Oddeleni">"oddeleni":"<xsl:value-of select='@Oddeleni'/>",</xsl:if>
            "fotografie":"<xsl:value-of select='ns:Fotografie'/>",
            <xsl:text>"jmeno":"</xsl:text><xsl:value-of select="concat(ns:Titul,' ',ns:Jmeno,' ',ns:Prijmeni)"/><xsl:text>",</xsl:text>
            "specializace":"<xsl:value-of select='ns:Specializace'/>",
            "popis":"<xsl:value-of select='ns:Popis'/>",
            "telefon":"<xsl:value-of select='ns:KontaktInfo/ns:Telefon'/>",
            "email":"<xsl:value-of select='ns:KontaktInfo/ns:Email'/>"
        }
        <xsl:if test="position()!=last()">,</xsl:if>
        </xsl:for-each>
        ]
    },
    "kontakt":{
        "sekce":"Kontakt",
        "organizace":"<xsl:value-of select='ns:ZdravotniData/ns:Kontakt/ns:Organizace'/>",
        "adresa":
        {
            "ulice":"<xsl:value-of select='ns:ZdravotniData/ns:Kontakt/ns:Adresa/ns:Ulice'/>",
            "psc":"<xsl:value-of select='ns:ZdravotniData/ns:Kontakt/ns:Adresa/ns:PSC'/>",
            "mesto":"<xsl:value-of select='ns:ZdravotniData/ns:Kontakt/ns:Adresa/ns:Mesto'/>",
            "telefon":"<xsl:value-of select='ns:ZdravotniData/ns:Kontakt/ns:Adresa/ns:Telefon'/>",
            "email":"<xsl:value-of select='ns:ZdravotniData/ns:Kontakt/ns:Adresa/ns:Email'/>"
        }
        <xsl:if test="ns:ZdravotniData/ns:Kontakt/ns:Logo">, "logo":"<xsl:value-of select='ns:ZdravotniData/ns:Kontakt/ns:Logo'/>"</xsl:if>
        <xsl:if test="ns:ZdravotniData/ns:Kontakt/ns:Url">, "url":"<xsl:value-of select='ns:ZdravotniData/ns:Kontakt/ns:Url'/>"</xsl:if>
    }
}
</xsl:template>
</xsl:transform>