Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846243;
	b=ZuLUPmXmdPm5w/ZtpPhvuqcxxs5VhTGgawPyY3s0F6hVs5rxRq5yh3YwExAZ0MFZnUGK
	 VqBoL7XO/QDI/Iz/RjI2j4Q30PhqZOY0Qr+Uqe5yoyQXXh/ZDFECVuPjgpMRNp/WaK86v
	 9AvQ711/I2PptVYl56GZexZfK2tdXOaayzHRfn4624eebl+NAP1fZ74z8SGYGvvcK67qG
	 aMkxZd2XNz8aNgvl5KVmJ60SacaYFW3MwYQZ/15T1DIBxBiCxiECuSHDJd7o+JY48HXX+
	 0cSkWlTJRN2clqhIPGkuhllsLvdz/R9hl3DwLQvnDENTw3Sa19y7VLHW6HNNvoVdVDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846243;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=leWkmQfbhIzH/h5I23OA9WP9cQ243YiSV8Y97DxouoY=;
	b=E/r1pfShEQsEjfeNmJyIhk2fXqb/CmbMdyYoZZAGk9wXLP/n4hT5CPLUmoY7M21HBeGt
	 BH5vqiE5kgvz649FLr/WTaa0TrSNKiq1kHxxa9afQYzyH/MEdNviNtgtDnc4sJvPUV3v8
	 7MVTgczUBcSNj8RfuAp7RRkoVx3iKYDOMT1zx74za8JaswtY8kmi2vCufQud3I58j1nbs
	 n1dhC/GdiMk1dQO5lDUh8/EXsRY9Uf/fp4kTxB7jAnnjyWg//dbsnvEK7kqz2JZjEvVFS
	 KNPkAcMIWb2j9YdLdNsYSWC6O8Gblua8EKOUBhPS0E6vIrnfmO94B/1YVwlnobsvC9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=Cmd2kfXC;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE2A6606A337
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 09:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE2A6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=Cmd2kfXC
DKIM2-Signature:  i=1; m=1; t=1797846240;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LW1tY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:TTVJo7xqUK+SlZqgsuDpcZi5wGn9
   /02Y/NbzXehmtMsv7/pREZFVcJKvcFlWUfM/+aCyRj5nVSXyWMJoZo25q/4l4Y6fX889ktezc5T
   ArdcbpXwzdQ+Xfh9Kdm8DliHbmKgR4jebYnnWTSOQwKyBMhRR/PAngeO/cPQYbfH+PN78YCV2mS
   QI93yoaC8Hmu0E4hUsXXR95wDxbWOIS04X4jJGQwzAJKv+3IhNu48Cq47f+UhJJT9KCy70beTL7
   XrlsEjOWzIxBhhHKca9y9sMwSttJyaGSsRWTumFU3P/ogouCQABKcEcgYcru2d7w8dzOTiDQpdF
   4zQ8BhJV92O9Uw==;
Message-Instance:  m=1;
 h=sha256:
   ePnm4QUruVLPPmV/RYV6bqSZG8ZgBz3G8ljACNvj21U=:
   leWkmQfbhIzH/h5I23OA9WP9cQ243YiSV8Y97DxouoY=,
  sha512:
   hL6CPJsARq4gUHOiyiyon81mT5qLzV4fwvKbnkZbRnY/zRrbYoV+j0oJdNr3gahN8bMiUnbyDZ6S+huxZFmyAw==:
   lAyUMIdDGDhCYuqBRwxbY+QgCvKOD70vBB5Jwabezbb0xGJAisIdMloEqONePlL1LkBYAFlwHZ6fwyWq6u+IjA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1797846219; x=1798451019; i=wahrenst@gmx.net;
	bh=leWkmQfbhIzH/h5I23OA9WP9cQ243YiSV8Y97DxouoY=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=Cmd2kfXCgHLUlPNeM9Pp1TrTFlQxBWavEXI77PPgvqJ+4VKKHWN+9C2FQKnRmhiR
	 w5SL7nVhvOtYnN/F8Z8/1O0QRkX+v9opaw7a1PT4EndHQfBxjUiuPQXcilhdxVaY2
	 9NuYg2QWl2R9k3X1xC3IoGSIdogmnNLOAbnTp79MIwlFso9ODi/B1zikSckBeOI4l
	 Dt6gzY+1T+JXC7/MQw2A+s7Pr1gVXNfpmAdpAnlV3KcTHKXptwAB2+9tu1dy8RuJo
	 i/q/4d7HFnISxVZgks+hC70P3qWxJMLTBu54r4Ki2yHhVG1HNnMlfAx4OaiEb3z2i
	 riPC5WaQtdxqhaUHgQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MzQg6-1yaYCg3Y9o-014ykN; Mon, 21
 Dec 2026 10:43:38 +0100
Message-ID: <f1043346-19fd-4c05-b67f-65dc813c710f@gmx.net>
Date: Mon, 21 Dec 2026 10:43:33 +0100
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mmc: sdhci-brcmstb: wait for forced card detect before
 power-on on BCM2712
To: Artem Martus <artemmartus2012@gmail.com>,
 Adrian Hunter <adrian.hunter@intel.com>, Kamal Dasu
 <kamal.dasu@broadcom.com>, Al Cooper <alcooperx@gmail.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Ulf Hansson <ulfh@kernel.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Andrea della Porta <andrea.porta@suse.com>
Cc: linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261221-bcm2712-emmc-cd-power-v3-1-042eb1f10b98@gmail.com>
Content-Language: en-US
From: Stefan Wahren <wahrenst@gmx.net>
Autocrypt: addr=wahrenst@gmx.net; keydata=
 xjMEZ1dOJBYJKwYBBAHaRw8BAQdA7H2MMG3q8FV7kAPko5vOAeaa4UA1I0hMgga1j5iYTTvN
 IFN0ZWZhbiBXYWhyZW4gPHdhaHJlbnN0QGdteC5uZXQ+wo8EExYIADcWIQT3FXg+ApsOhPDN
 NNFuwvLLwiAwigUCZ1dOJAUJB4TOAAIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEG7C8svCIDCK
 JQ4BAP4Y9uuHAxbAhHSQf6UZ+hl5BDznsZVBJvH8cZe2dSZ6AQCNgoc1Lxw1tvPscuC1Jd1C
 TZomrGfQI47OiiJ3vGktBc44BGdXTiQSCisGAQQBl1UBBQEBB0B5M0B2E2XxySUQhU6emMYx
 f5QR/BrEK0hs3bLT6Hb9WgMBCAfCfgQYFggAJhYhBPcVeD4Cmw6E8M000W7C8svCIDCKBQJn
 V04kBQkHhM4AAhsMAAoJEG7C8svCIDCKJxoA/i+kqD5bphZEucrJHw77ujnOQbiKY2rLb0pE
 aHMQoiECAQDVbj827W1Yai/0XEABIr8Ci6a+/qZ8Vz6MZzL5GJosAA==
In-Reply-To: <20261221-bcm2712-emmc-cd-power-v3-1-042eb1f10b98@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:Al2CZggMhmpjbhPWjAsbkLMBLRmmC4hi9qqJRo2ki6Imp7bFPGq
 N+KgAJ23V3TGd6PFmS+p06iy/IXIEqf5THeS1IThUm9pkvfyhVgPrSfjomXi+PG6xv0xktg
 KlZ9rx27JEMTp+3blMH9Ej/aM8hkog8WWBhJXRAKOJbf791BGixqL5AxfANpfXk/NvnDJkh
 T5usxMB4+b5g41PTllsMg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:jsynr5jAPzE=;/yvYov7jX7tPFZBNuC3kSdBbTaG
 XU8YxX+2kS+Xk2tUzcpW4MV+15y6STG85Y0RT0BAHQnzfLyPmungnmT3/I8gLnJLmJp34z9iq
 aiARGU9U6sv6B+w48ajYKpU7ZZKmt8Ny/XxEmQkoUGumId0wmx1v8WRFYgGg5zE4X4mXIIcRX
 iIaVAOqzFDmVpm/7Y124e9ipX0Vzg8KziTQYRBL224vLRtM2dZshuSepCz/T4392O+jM7bDrw
 LKfX+Z0bjjjcnjLove63wwBdudHzzPiLwU92kTPahDzCAKnY6ZI7FiQYncMlc8jeD+NCAr7rb
 GaAlOu/4LIQx1rvEoCVHnA1whMhsrXiJjOX8Pkq+PUtMAxdp0plOemPGKceT2QpzUJRcG8RDP
 ZTREnuMj6K2feSIIf5wqlRQoa5+4y4VKXTxT4ZbkJi7ou1yhhOQx5qarybSmRsx1udzN/RJsb
 AmqkPcLh2JEpw5R8kxKjSSUDdY+lMSOVJXoHdXmDc5OsDckwFZp9L7siGmbOh1L3rJtWU9YLm
 j9sa5ajtRwsAY4+ujpBw21aQ+V1L1RQOkfzYVjJxYL5z5X6czOfQKzb8DLbdNge4OKuebsfgI
 fV04B4rTmO1XHU7lCH2KkAfh3efISK/kkj1/0KtK6SY9KCDcNIpMh7w6FP6IryElQxyhdXluJ
 2EEGK/12Q9NUuqBT27+HlMw+vk06R8gtoJKOwpGKnnnOZMJbVi1bSO7kQHvpvT40W8GT0qqhl
 U7qqIWjuDDoM2NC/fZKqEsdR43A3Zs5a8ba61w/N4JOiRGyw3YJzjrstS0Emm/FC2Zpep+cjD
 V0CC6USW7OCMTj6RAzWjhawRWH8b4ukY2XX0AEYJZc3dx2TsUHLarVwYfR5wIzCmlt76lo7gR
 kupE78n4QmDRvVOORVLGN2o6kRBTWFVO3PfvP9gMUkUYQIOlIUaJkccdNUEtYEemcd8oI43yp
 noCFTa/5FCiwcJO5oq/zFdLL1XQ7NC9yiD6XaIHvkB/YN7SxsLJXwxmQaujHKSAMP4Cz4/oMt
 PMLJv0WLS99i/K7RbqT/ITmTSABPEBip8uYOkhqfb/oL5IrKO1ShGs7nRhXOtqJqC6KVCXh7x
 X+G70TDI95HoG5BVRmmRrC0UFOJDidjCFiu6aTS+CA2o46GPKs1LT/dGvNoC08Rjd95tH0zEt
 AgFD9ajUStSVzPLlBOsYfeB++Q2J7RcmkLS127ZMI+CJp5N1+sFeUFfCcDAeh4i0XxWjVEHZr
 gulJG7KykorhrPnRrgNIROgk1lPwQzfTegQ5ETOG2GR51BTwWIxju0uxZuElHpW90dhK7hVLT
 B8xGt6hGGJbvy3GDknmxf3/BICWf7NMWLtGPGkO2GUj4I4zMRM+cmWIiYjmpidMVpCFpe5U2d
 Tiu0MNq9mKv8Ay3KqTDUH6/qHgDehQb6P1L4FjprkpqLpbg6l+qHy9SKl/UWLg2vKYe/4FT9W
 AXnagXqtZajkD9uLjQzVIuoBZFYkUFhq93Rep17cTP5gv55QuLlS+lpjC8pnjopTyna8DC5Tj
 7YnREDV0j55vvUjaIw7sVDrWoLFiFv/L7k31mfq6gfeetGCiJhw87YZtnAJikMLb2AODfeato
 rFm2VmJofVtUTLdZn8PhXHG72yzMfyxPeVPYqFpq4sAL2AzolnTzrOvAYRN8PTaC5/ogNXAcw
 +2jJgFzuonXlC+ns+FMx22ExuuuV5THRiwFO+8x06WBYm0mSZuzYltZWrHrsp2NqpSi4U1qwl
 Br3//P8HJVpCRODLtM7gBxHoeD9poUHLMSMCOKqvxWuXtwjDBKySbPRRq/AuloSzikhbURie0
 PFbjbloSXduXPApuxHRLCU6FzjzhV9DQJs8aLdigmFaBwCM5Cq8+D+hRyZdcxGFIgFOGwKBNZ
 deE1qOt+IgW/sY/ujZeRsikFDPDDNyjHv6zcjVi0pdDayGpm/N8hLogVhcLAmgWnwqAo3Agu1
 +TSKzzYO93Lo6XxfCsJddMXfuSBjMq2GZH5S0Yu/7sbMMJbA4/5qwv+qWYWfsrcxUjq3u1sf8
 sbm527TUV4dBsu3PtMF2CsGszspzat+g1lYxxUHlk1C1c0wjF4FsNoOOR7WsB1O1oqHTFNUyK
 UGoqYAs+xSNDbSvu3a7wYYP9tJSMn9wSke3Uxez6Ju30LL+TqPLHal0jjkCBPaZABk06hN0vR
 tpbAuJcoBWSlydpmNT0EWsm1e3oGqbty+4ODq6tvieAAxamAd1oHqo3DHgaVtYWVPrIE5JbhI
 S30XCGodUqlEbxZ39QykPHfQd8rw1x0sHwo2uj3kWLncDv0p7RCE+0aZi4+YHYP7K0ewbjruw
 27pqvDkzO5CVGwIRplqASfRT943fyhtlt6JQwHWZ8tCIeBITfv7eK6vEijKBHPTLYdMFMI6WP
 b0NThwGsDpcFKHsNz1iinqrctVVQiojfimaDoh9Tld7COobB1DIGx4z/KSofIu3xfc+9VXSTa
 rC9UVHXeAr2OgbwIvQeQrhPeM0Bc2RF7hxyJZeb3xmJw+LqVWA2ZNB0oPsFSTBpoiQjTitKol
 OnYGaLCCXzDKYE+uhV8pCypu2UlRgHYtmJR3PMVLEw06+YkQK+j4yNgbXnk5N5nVbQoCVn0Fq
 76G3Af0LgXqjMe084ibKExrYmIzrnY3AyHF/kEyFXQP5T36L+RQl6Gkq4Tm+J3KPksJ1iiq25
 Bx9dXtopeWzWxNs/nf6lfn6wAlETpv90E5zhbuiayRp7CCjqCIa4H1AgNrlCc+aMZynVcXlG7
 QNduNslk0LGVin0OW+lWgua4ZBpTHvsRkxhihShGkuniSwmRw99/1U02BTr3EMhmFKivuJZXA
 yPL1rmVXVL7tEegRANmeAN8uwW/LGfbbTuzo8ItNg1W/A/AoiVGkgYH9/swNS2Uik7515icPo
 WAkC78VfT8pN0mDDddELpSNSf7iD00aDk4oiw1kf3AgXqpLMYlXdZwu3W+eZsuSQwYKLgtlFC
 zoUGwP2X3M4Yykq0MEeR8k366E32UYtPfwc4pMfpR60FIU5yvb1yZAtWDEDKWJRGlL4xx7gD2
 DGMjOuWl8vyg9qeb9cY+zEobanZXEMsM7Wz+cRRjoyDob476Cq/dqJGfn27IX18egYzcjvgkd
 rdJ1vrGA6xC1pQd4uOiZOy/xMqa5bu/IuNAOBB7Pn/yG/V9ibQmKFTthaGwEVACRcuitFq3OE
 jrR4wlxCWkp9JMaa1WBTCpS7k5klmgx1MAjgGY5bv29stUonDXrGkmgUfiQB+J70o5401a8QL
 17hrXgETQfsqvmF3uoTjK3YXSKh6PiEBdvYCwTwINcLuPsoCMlgM/R101PpCQxNjkBcnSQAG9
 b4/GuaBzqsjPnipXEnF8T/gbeTGiBSdW4cwWezCXps5OdYYwXpgVxXAk03aRGo0XtHs/Dnwgv
 lmtewPfQVNrDae3CbXT74eCDJmMepGWvl0c0we71YN4VA/53eWE97hSz5jOJJgjRiQG9tQuYc
 S/da6/ieVNxeZpE/Oz6zUGyeRg07DS1t9MvH809YhLNhrZKAgXDC2o2j4KpBxi8GifSiXC/GI
 4Ulyj6KcsHXgJeR+DBJdKtz7tEwKABirZylNZ7Vkyqqxso5m+0JR2yt63MhgOLwTQVqVmW7bt
 SzBQYVmA3D6jZ38Sij2oZBSkAN3SSnVtqR2dLF9KTrRuQmX82g/VWRqJ8d0SKzTb5fEmaFuRp
 WKy+06Nky+1A5fbQYCvb+UgsGct72t+k4LOLMa/y5UoydONk0HmVQgtWEspc3/TKp0W8gkka6
 TkmLjoV3RKUHLkdtvceuM6Rw+u92lURe2IzbZWNyURK/slpM3nrFZLejvFHbETDPkxu0UZCYC
 1W5Ld/IshXfqFmKLitH7S/0Cwjc6hLq+JR72QrlTCZfVXdOjQbt/GIY8zowGDj2NOuZ1Twam+
 dVJG1zKDSiheyBa4LIMKodPCIfGOr7U7J8vv09G57ilMrf19OyKWHVOt6PmRChzhCqITfAlhS
 kIkM60bzsKoisrUmT6ZcKIaKZNM0XijiIuAv8rE5rclV6ArbbV43V5pPn38CKf2v1a+8tykS9
 1F4HGLomBAYr8+2HWuYkeZzSqeiFU+lPhdYRqIK2uVlAuwbSD3bFX+3fooj3cEs60AoSChilB
 pE4f5+LVsOjDYern6FaTq3/QaqXhhqw5B1priTVhg10JQB8LBlc4nVqoMj9wgqUv8wRnIDoy3
 SAX3Yw5fdqVhyxSeKrxa4+lLyNdwPPugugYSEhH8cpyA94/9TjQTRSf70L+5U5X80rETc+TKq
 K+LGdaSNglifiwAbRxnvAAfQh4nN4q0LpM6KOD9aquJeHtgjCd5idGDR/N/7Wo1qhSQvvIQKj
 4q0QVIdl63zxZZ/+cI78pFjWlu3E13rmO4PlKKuEDdOJBZQOMC0Qjei4RBn33YcSb0Sv8gu4v
 QenG+9ZAKowPnF+0/v3gVQUizWtLVPz4WvMiY40pW3okzJ6me9Q3k/7BIAr/fla14Gi2DLU9q
 F4/Xmh6i4bFtvhvfi8ZA/BRimU6aUValdOD7oL5Vx7GMZECr5W3j5paAhV4ZIV6ZcT3lrNPNM
 rmL2NJVeUv/nKLll9hYmBvldu6aBzIpo0YDFF9hmgSshFeUcbnbznUpjwvBi5G4aVlVt+wgSj
 yCOEaIWDpPuucs/o5qI4Y4j4us56rLIjjpOmhruJIrtn8qrsimODmuSMBORmUlc3ZPCEyx4Vc
 89BtuP+qO/TxBY3TvZoOg0xv999kNIPO/SV2sK/MFCMru0DwHVLAqD2VWzQB7yrYLP26wGyIQ
 +FWnkTQ9VjGnDX925b75zzfWmJMGvPkUxTZq4Qb2lNXEA2F5WKZsE/+G0d0JwD33GaMIuoJe9
 H9RQ/S/SQDf0X8S3SpwHu4mbBvOHRzOiWJ2wtshA/Wko6JJ+dz7jozWBNo2TiPP36XiFnzp2h
 4q8tDsg/1S3wZfiEH6+9cC/1azKCX0vP7OkadqLgmx3yjEUnxp5t1tkQCR5KceAWIJ8Qi00hx
 PssF/HhIx1jUHH4JbZqb09fOXJAWy0X9ZDUgFNvToBFrAMMw91ihh/GpEotN7yOQR4Fx+oXaK
 xoafPuGKAMKVJV9A/UHjUWc995YJJbST1uLAN5o1dfexaRThtpVzvBDa/rh+GyoRptDuGr1Er
 wIgZx+u4Wtx0twlZYbbHdD2DVUbEpAMjrQSYUfdrOVV2qBZ869QDzEb+BXxAtepDSMhPiz5iy
 07+kvfWqz9N0w4+o2DGZXEdhHgKBMm0ZdklAoTvZRmgKKwEzeT8C939NF13QqjBzJSEsLhZvl
 gtvwFusrAGO2Q98sIrxlTIrTs7bxnSugk+3iK7NTBMlh5vlF1OY6rHDyPfpYv/2lu6UnC/YDD
 oVVCAgBK6wZANHx7iuKuZW0PYFWyn7KrbF9p3Z8v/IQQUu0hGasVESy3XDU8BkPxajK1E/FsU
 puIMzk9nNnkPWgWvRaKHC0syQihrnhob+rrQChXIOFGHGFhd6K9tvXkTjclnJ++uDHdviZ6q5
 iWOlTRJzjulidcez/mx17rRZcr8MOydwLwZRSV9LlHqYUP6+2A9Buzk2DTmE1Rj7mTZITyvv1
 MRlnr68ASPx9sE5SmUWvZeDU7O7CBfw0LxbVUEAMFjBUUNfpahpp+JpkAapFxO2iuUoLvTlj1
 RrwHScy3xAAqOrbwElgkLFk7sXEQtrlrlIIw2UYZaJ3UOtz0Xmhbujbt23Au8+9vrkqDwwXLL
 3eGVNW30alykKC2CDHCIsUAJUB8nawXaudEJk2j7IHn+oN2k+UTSx/raVjROy0n5LmtLLD/4n
 8ZQ2MCl1UYOzUbv5ZdrSACDB1Joa1xuLGdlVk+ee5nFcqIHqjcUXyvjiG0H84GhsuaqkHLccN
 /xI8YSArhUEk9CCFvhhSGllSC/C8qaP90QISlyi9aSORSsNhqQxZhDJbHXH9fuf/R+KSenzkO
 ErdSETAnYz/zQ0+l93KwEnuGhkNA9IxS3N/KNIHuQM0MNqi9k6CdTIFEMfgf7ND+xNteNybBu
 xEaQxee89Tpln8HXnQvutWV178E5zKiMBQgcWQj+nygkgpITToVLF6/4vGThAH3BdCC3AA2WY
 ko0zpA/qFk5+yzfrmG0UCeKA6VWmBS9xJ6kwSrQDks7lFouT9dSy6l5XTJ2F4XN1eAUSqg1Aq
 yaYbNvrVRrNJdbJe8yR+falUP2c7RgOldmH+1UUHVE+DQEupFwZ91GoYLBZV4GjsjAvXxIV0n
 WjIFROiMVf88CdG8Enl8oF00/XiaEK9dRty3Rl2ZqtKjWVDrGthtriwVexohO0pZZWJ2rMOzf
 DhP4nI/WXDHjD3zmvH/Vh8KF7JopZaAxkrNeNI5YrHHi+HNJHjbO6sqq67Wo0cqxtoeLoQQky
 pE0mgz6TAiAmebLN0SpouViMIRAPYsHOhNYSPMho5Je0t8WWPr8eLK6tMTJOF5AbRiOqRhtxG
 aLWss9wMZUESAEkgK7orxYdAcABrsY2x2QdsHLQKsu5pzN0NmVmL1Fp/c0zCmCwkJsYaqkFfq
 Nxkm2BUUbWvLFTIPizaUj+Cu3uRQse0cjsygc4qj8+NDUb8dIO3Z16in0Xn3UfAPExLuCsBuH
 70jFNcENlcunrWQmBOZu6i9uZGrh9LMbHOfGdn6m2n9bDv6v7er23QFCS9pJJckkT5VbzGLZl
 2Eil1ZNFpcnl0Vl7BJN6V2oiHYvFgsFOZp9qotcjJub/kdk97nan21c9uyaF0EDv8Ic3eYOvQ
 CCP2Er01BkhVnO0W1v6av+i3tNs4fPdmArVd4LTYKhk8hG//gqdqRI68trZ+4ydTNHjj1z6Ij
 mamlX7gKw5fJd3Q5UP0JgUhgOT4JfqlMHn3GHGLhhK2FFgv9lqZbgFe8r1Kmc1PEQZARmgxNY
 FAM+pCK8PtfdTRhWdvS9yxPlqDfkyjcM3W9p0B1brN2ukI5lw30VYVLbs02Y+HpDKeUGMkqrA
 1F/RKhAdoghscnCSjHwGaE3jHOsSUv+KKcytw88yUKovryGJGk9IeMW37h/Diz91S8DHtNl/F
 ig+zSSNVCVslbAmGqYB+8bK9OctqjgC81vEesWVjk/PsNBSL9yH4JwZuKuG2t+lkE4reV36UJ
 iNTrBk8sDizZ82f0JZemIeIzEbhJcs1tn7N/74SpXR8nyqvKN0FWyKo++DZvETSD8GHVVc+5o
 PW9hfxtxEoR4mG/N4v+05FVi3Uw6QCTmUkCjjIgoBkW8PmyB1CQ6eSWXHWP+xyE3z2+AgBHae
 0tOB3ddZeFwgmerbHrpdKLOhD5xvYCgjxw7Cu/DI1sE4SmWPHbIELgVf4ZRtHY5F3t4S7NAOA
 a93pz1BYBv2egOZiVGY7a72lxBrHQAny1LYoH5y698s3SwcIGUR97tkH/jemY07oYGKbk0y2b
 HJVD6GVrHmXNnUsdNsL2kUVOdaWIFtlua8CS80iHFM9eFFiNI0RnaoaJPebRnNiPF6+kQqBMi
 jwZdIXUtijSUpsTxK7E0WNwTAa6A==

Am 21.12.26 um 09:24 schrieb Artem Martus:
> For non-removable and polled slots, sdhci_brcmstb_cfginit_2712() forces
> card presence through the SDCD test override. If the bootloader left
> the override disabled, as U-Boot releases before v2026.07 do for the
> Compute Module 5 eMMC, card detect still has to debounce after cfginit
> enables it. If SD Bus Power is switched on before card detect reports
> the card, the controller clears the power bit again, and
> sdhci_set_power_noreg(), which caches host->pwr, does not write it a
> second time. Every command then times out until the core power-cycles
> the card, which delays eMMC detection by more than two minutes.
>
> Before powering up a slot whose card presence is forced, wait for
> PRESENT_STATE to report the card present and stable, similar to
> SDHCI_ARASAN_QUIRK_ENSURE_CD_STABLE in sdhci-of-arasan. Check the
> override in SDIO_CFG_CTRL rather than the host caps: the core adds
> MMC_CAP_NEEDS_POLL after probe for a card-detect GPIO without an
> interrupt, as on the Raspberry Pi 5 SD slot, where card presence is not
> forced.
>
> Fixes: 78d08697e393 ("mmc: sdhci-brcmstb: Add BCM2712 support")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Acked-by: Adrian Hunter <adrian.hunter@intel.com>
> Signed-off-by: Artem Martus <artemmartus2012@gmail.com>
Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
