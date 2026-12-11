Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008206;
	b=ESmMnPVkvIESMTwkYykf2v81ljzWoWm76waVfouZQp2pD6ZZ0P02VJLLG9gTOA0CJCmS
	 HBZ9fdIjHIPSgz3FQ7BbANsu4f5H2iHiuCTlfLBbeeF3ZtyQAEbsij1Ay92GDGwXkLQT8
	 RH/JrIRwqKtdT4xq86SQ7mSf4YOg0GNWopqI7lTW2M37+8Yu+HlXcqoRPMJwE3+lSYdLU
	 jAH4e3WxZrSjVpb0IX8EX0m4QglaLMZMNiD5H3cjEwOdc6j85rLljuHqa0tqrwebRi695
	 zOR7AWJkm9NchbmCbTzcb7c4hpWCZvL+x7buT4qAGIEsVXF9q7SjLawgVJfk6FZP4iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008206;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=qUBVvYvl2QVQzPDh+sLAmHeHu93I02Oc4M/m7vslO8c=;
	b=CbvkKhuPkhEKhH8obaQnobmX+LI9tpStw37Kr95lHwGbUHgXyoFNgLacFwlhhGCvVwOp
	 lc/ypEfw6mfRSEjjMM3hHjCdcD+c9b2KL6HlvBwdgRhMuFCBfnfhQ2Gw43fmPLr+0hRcB
	 QtthCCX5rF7+hGhg34VePm21ZjIShQ8RY3oqNN27EIvpVbVTLl9979UEWyXcbht7z9ZQM
	 X2PJad7pVNS05PJhsYJlwR91ejptoshSnbIoMrdZGh2SuTtvanV63PyEvsGpE8zBE8zYq
	 m7XA9ro0cQuJuGAEtYsnmiGK6S07LQ24MaM+CUVgIFSnGCeIEWqNqxTAQBRel3V4v/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=GjHh1XZJ;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0A1606A335
	for <linux-mmc@vger.kernel.org>; Fri, 11 Dec 2026 16:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B0A1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=GjHh1XZJ
DKIM2-Signature:  i=1; m=1; t=1797008203;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LW1tY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:VMY7+lKkrpYYMiwMjCjKx6CnJtEK
   0h+QJo8dOMwgUsooiAxmFU/1uGIjnEbuxniEt8wtiySYXU0PsBldBIZ+XntAJzAmOzMhG5GHybw
   qwi4R7VpV+8bUFF+JtwLNsHMRjUihouAA0eK0+Vw7y63M/Ei6qXZvW3+3tft6yHZawe0xHB1z03
   4Qwpta78uK5/xiMs+YD1PUvaMkMOuEvO7KDhCemqzkPOihJlOuZsgotgfxNyDy0Xq/3oXqvpsS7
   X+nDE6YqM32dAA+OPBm6YlC9NXZW+EtRxcpEeOBkTz6JWDCkUXzUVvWySzDIL6Ib6JPb/ZXPV9g
   dEoLpMK0FSTMbw==;
Message-Instance:  m=1;
 h=sha256:
   CnFxUrHt4KvIVysnIhn/EYRegIZ5BJmand7DXzKq51g=:
   539OSOwtNqBFIl0B6uifuLqYcJ0qq860atMdwn0aIKE=,
  sha512:
   6sli7i9JRJYOsq+x2ozgPfU1mSt6Nk3YFm0nZRerbUI5uhxBdrXHM4PndA5HHGKVzDcvWh64XgksMXWitgZB2A==:
   8KlL2/y+9mvhkHWquLHp2ZDHujsDxIFe78arb6RWGj0JSCoDGKor5ElZnFdW/DWToevN3VMyRNOyL12MfPlXBA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1797008184; x=1797612984; i=wahrenst@gmx.net;
	bh=qUBVvYvl2QVQzPDh+sLAmHeHu93I02Oc4M/m7vslO8c=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=GjHh1XZJpyS0UU+rEuU5c1KKTL+QwCZqfbPb/jfEQcpqQ/CYlf0epRDsvIr1VJtF
	 QZGtOPJGKglqC+ZG9H+a6WPwuE1bT2ZMWYGU5RpAfqISr5o9Xog0BtcDmSpIj6SsP
	 h9XwTx1rh+ZkLNs0ilonAlM4mIsSYWd0Vr9hjdZfIQayGmAIbYiJw+czg1ZdwYco0
	 9gEf0mTmEf2BtNFxDVwwJQC/kaPUoaG72O5XUcJ/lZpK+ogIbA9JGGY+zVHB3kavS
	 C68FDAYmWDkf6g2NeKjJWqiSQ9g4/cF4LtpXH/pABSF/qTaIE4vvxRBa8pVtSDRSm
	 IMoW2pOQRpM1eA4VPQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MGQjH-1xdPkb1BXR-004OzG; Fri, 11
 Dec 2026 17:56:24 +0100
Message-ID: <dc374caa-d62a-48f8-9ed8-2804965ff7e0@gmx.net>
Date: Fri, 11 Dec 2026 17:56:22 +0100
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
Subject: Re: [PATCH] mmc: sdhci-brcmstb: wait for forced card detect before
 power-on on BCM2712
To: Artem Martus <artemmartus2012@gmail.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>,
 Kamal Dasu <kamal.dasu@broadcom.com>, Al Cooper <alcooperx@gmail.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Ulf Hansson <ulfh@kernel.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Andrea della Porta <andrea.porta@suse.com>, linux-mmc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>
References: <b3c587c9-49d0-4974-a75a-e6216326e719@gmx.net>
 <20261211103317.215117-1-artemmartus2012@gmail.com>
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
In-Reply-To: <20261211103317.215117-1-artemmartus2012@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:soPNo2kBRun1gAiGWYsgV73BCJhyx1bHA7K2LJPwdTAYO8FQlGy
 vQaf2LpGGZ1ESakCzk9H4f6c11zeTfjV5eTu/bbQmqfe+N/BKmTuL6m/VFPJgKnxmXINsTc
 Q/SMhG2jD+kEVsC3jWkbfP66f0bMn98MIBSmSeD9NK6p/0zp+O/kiEcFCaOIUApddUtL6jg
 Aj88X8BbjmXN+MWDYNlkQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:7P9WRi+Cegk=;XwLhpS1rO0pwixtge8FvDzY7cpr
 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

Hi Artem,

Am 11.12.26 um 11:33 schrieb Artem Martus:
> Hi Stefan,
>
> thanks for the review.
>
> On 08.12.26 20:02, Stefan Wahren wrote:
>> Try to make it easier to read for reviewers by dropping unnecessary
>> informations (e.g. timings, magic hex values, downstream stuff, AI note=
).
> Will do in v2: the commit message keeps only the mechanism and the fix,
> and the test results move below the --- line. I'd like to keep one
> sentence about the AI assistance, though, because
> Documentation/process/generated-content.rst asks for a tool that helped
> find the problem to be noted in the changelog. If Ulf prefers it below
> the --- line, I'll move it.
Personally I would prefer a simple

Assisted-by: LLM

instead of this paragraph.
>
>>> +		dev_warn(mmc_dev(host->mmc),
>> Is this safe against a possible log flood?
> No. It needs card detect to stay unsettled for 50 ms although presence
> is forced, which never happened in 100 test boots, but on a polled slot
> the core retries the power-up on every poll, so it could repeat. v2
> uses dev_warn_once().
>
>> This approach looks similar to SDHCI_ARASAN_QUIRK_ENSURE_CD_STABLE.
>> Should we move the SDIO_CFG_CTRL_SDCD_N_TEST_LEV handling into a reset
>> callback like sdhci_arasan_reset() ?
> The wait is the same idea as that quirk; v2 mentions it in the commit
> message.
>
> For the override itself, I don't think moving it would fix this bug. On
> Arasan the CDTEST bits are in the standard SDHCI_HOST_CONTROL register,
> and sdhci_arasan_reset() sets them again after every reset. On BCM2712
> the override is in the SDIO_CFG block, and a reset-all leaves it alone:
> on the CM5, SDIO_CFG_CTRL reads the same value before and after both
> reset-alls during probe. Card detect starts debouncing when cfginit
> first enables the override, and the first power-on follows within a
> millisecond or two, so the wait would still be needed if the override
> were written from .reset. Because the wait sits in .set_power, it also
> covers a reset that restarts debouncing, as the Arasan commit describes
> for its controller.
>
> Where a .reset hook would help is resume. On 2712, mainline's
> sdhci_brcmstb_resume() neither runs cfginit again nor restores the
> SDIO_CFG registers, so if they lose their state in suspend, the
> override is gone; the Raspberry Pi kernel calls cfginit again on
> resume. I'd rather handle that in a separate patch, with a .reset hook
> or by calling cfginit from resume. Would that work for you?
Yes. The vendor kernel have some interesting improvements regarding=20
suspend/resume. Sorry, it was a little bit out of scope of this bug fix.
> I tried resume on the CM5 with the Raspberry Pi kernel. It offers no
> sleep states unless the bootloader advertises suspend-to-RAM, which the
> bootloader on my CM5 doesn't, so I removed that check locally. In ten
> pm_test=3Ddevices cycles each with and without this patch, card detect
> was already stable when the eMMC was powered up again, and with the
> patch the wait returned at once. pm_test does not power the SoC down,
> though, so this doesn't show whether SDIO_CFG keeps its state over a
> real suspend, and without a mainline device tree for the CM5 I can't
> test mainline.
Providing bugfixes for boards without mainline support isn't great,=20
because it's harded to verify. Since you have access to a CM5, it would=20
be cool, if you can send a small series for initial CM5 support. There=20
is no need to support all features. This is currently more valueable=20
than BCM2712 suspend/resume support.

Best regards
>
> Best regards,
> Artem

