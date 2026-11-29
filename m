Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981499;
	b=FSP98tSOs/GHxtGLUixJm6KS5Rfm8Rf7XadPQIFlZKAceeUrInHHlEzm1Zfy92S6ZfBF
	 mZjWTX33tVwqGKL1PJgqtsHp8t4jntI7fnQpkmszAioQZmdynvXAU9FmjuoaPKYQAsQr8
	 R+69LH+FCqNdV6jPZDZ+wGxcCl4umb21CwEjMx1/YaEAOgDgQ4ArKmimsQOAdBfiqYbUp
	 vm4w6+Wup9MZ4LCWOOoRVh1u//AVJVe5uC87fbutVo3VDM0Dd77QKm0Tgrda74dvbqRH4
	 wz5HX4ilhaPTchgYHOAobql8YISw5IHBxWdanEOq0JHHUZdyii+0tMHR0myy4EY7lgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981499;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=dpajgHNU4Ut8E6ybyiNV7ohX+wo7iSDxGOzcA4IzLxM=;
	b=5VPMuemDaTIgi7XBXpPQTE33zmiSEAxDGx2TpfML8V2G5co00ERP/WChMsJzMdTHtZ0E
	 dhHqkx54nqHCtiY9cn/c0x8G2ceTHNU8V9wEHloiMHmNB6NzgNa9vVWDwYlEla0O6QZtY
	 /ozx9LgjZkM+eXOXB9bOQ4Uz0EIICm9KXPOejnI9YdQwa7NbuxLz5CZGOkva3Xr/ZuMiv
	 IV7p5a+JnBVtsrPygU48qt1JEAmKJ7zhyXZ4g1I+Ohg8BTeCuZqzr+EefSl6M9sx4Tdyj
	 XYyCUtsQw+8ni0Mh3jLIz5iAU8efMAlgC719F9OlZqZ80XQplIlvyNX6blHjG+b57JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=uChNtTCB;
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB18E606A698
	for <linux-mmc@vger.kernel.org>; Sun, 29 Nov 2026 19:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB18E606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=uChNtTCB
DKIM2-Signature:  i=1; m=1; t=1795981496;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LW1tY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:b2nwA8hDVS7n98c0Yo5Ba83ucY2j
   zjjAuNIhnTh9N2yyU5Rn+C36O7J3HLwPXeuyqtP2ctX1PMi82itC8bBjpuF8plPhWhU40DtYwIH
   LlmJ78xFY6BGYrOQsYjg7rcuAGqeMsphxXDfTxIr3e53XVA25TWuHDhz41TlpT+UX/ReCTm0cMf
   iBJaDnUJKU1vZG2ctTEhwV/1imCdyiEgVAJJByHoHu5aBZMvdXNXXgMp1mc3bVQCsNzu8RQoaOt
   ZC7aiw5NAEW3oo1urv9OziJwDfjseQsIktLxl30qEorAGigCtXYhfmGmdaUx9A7DFr7SMguLG3L
   229pgBbvdAFi1w==;
Message-Instance:  m=1;
 h=sha256:
   uCkfuTMOrwydfkNBW+H64BeVH2XfUAf+DwgQfXaHIAE=:
   dpajgHNU4Ut8E6ybyiNV7ohX+wo7iSDxGOzcA4IzLxM=,
  sha512:
   T3620ei8ZzWnQeRzpWVEpFCIGIPjmeMpTraUYL+iT2Mhno+ozfQjBX6wNEgaFlKxp1kM2v9RHD2XCL1rnEANHQ==:
   YjN0ZrVbRsbZh5NwBHEYh0/3tVc8DkC3S7lsh2JlEiEuY2o89oZNlfDKPAMqybTxB70ykc7ZdqWFWtXp7lPvAA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1795981486; x=1796586286; i=markus.elfring@web.de;
	bh=dpajgHNU4Ut8E6ybyiNV7ohX+wo7iSDxGOzcA4IzLxM=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=uChNtTCBa+s8MXnNYlWq5Z1ugV22aW6Yi8V3gYX4T+/bhL5r5nHibcMApUavOgOb
	 41E8+COOY2OO5nGXzvoctQQX/wVIOR5NPlzj80aU6KPAfPLN2N+xllRoK1mAuXjhC
	 giAw5jWzJSxNba5+EZA6L8AvKxyZL+MJXz59MLwunI/SzLKVDlmueNB/bBjakx3nh
	 kpJ/c91sj3mOSpvDQ2y2uEqpFZSMHzdR6vtKIOgqKGR5I85d2p4dHKavZC49JZkNW
	 2L90mAZcQTR0PgJTPx+p1JLuP8TwbE/y9biEgDn1Sg6O2N4p2NC3sYp2CIJSxeVxM
	 pl3mohZHv4u55Fwm9w==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MqqPT-1yKLBX19Iv-00iHyU; Sun, 29
 Nov 2026 20:44:46 +0100
Message-ID: <84ab8db8-8766-418c-b0c5-447dda48d106@web.de>
Date: Sun, 29 Nov 2026 20:44:42 +0100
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
To: Jiawen Liu <1298662399@qq.com>, linux-mmc@vger.kernel.org,
 Adrian Hunter <adrian.hunter@intel.com>, Ben Dooks <ben-linux@fluff.org>,
 Jaehoon Chung <jh80.chung@samsung.com>, Ulf Hansson <ulfh@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Christophe Jaillet <christophe.jaillet@wanadoo.fr>,
 Fabio Estevam <festevam@gmail.com>, Florian Fainelli <f.fainelli@gmail.com>,
 Frank Li <Frank.Li@kernel.org>, "H. Nikolaus Schaller" <hns@goldelico.com>
References: <tencent_AD6918D0E637A7B2AD5EAA6810724C57C705@qq.com>
Subject: Re: [PATCH] mmc: sdhci-s3c: handle interface clock enable failures
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <tencent_AD6918D0E637A7B2AD5EAA6810724C57C705@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:GqIoDsJQkCfB6cviJTedpacxeZRze6ANZDrkcARfyPwwK+Hl81z
 X2ptE3Y3StJ336unAO6eC3HJfsn2kD4X4C7zOacwXbQU8ZsE2S4mwYiowSUN4e1NvYPmFrc
 6mWNnHGeshMFRfq7M1FTT5U58bmCM0HTuFrG1+m5GH84c+2y85WnauU1YhiaZFTAPeeOGaf
 zCVp93+ewTWZ56eTFtgDg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:tVCIcFPNRL0=;zLPVg7qVT4R5RMDvpOPj/liuIgf
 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
 BzdHgN5fi5PCWe3cwtt+k=

> sdhci_s3c_probe() ignores the result of enabling the hsmmc interface
> clock. The clock helper unwinds partial preparation on failure, but prob=
e
> continues into controller setup without a successful enable. A later
> probe error also reaches cleanup that assumes the clock was enabled.
>=20
> Propagate the original error immediately and leave the successful-enable
> cleanup labels for paths that actually acquired the reference.

Will the function =E2=80=9Cdevm_clk_get_enabled=E2=80=9D become applicable=
 once more?
https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/clk.h#L615-=
L632
https://elixir.bootlin.com/linux/v7.4-rc2/source/drivers/mmc/host/sdhci-s3=
c.c#L530-L537

Regards,
Markus
