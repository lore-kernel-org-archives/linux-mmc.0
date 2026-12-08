Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756569;
	b=QJUvpmmmN/DbOKXSjpLzDDsRFRoMiqf530FHH7SM8grdHhY316hByiu25RQP1f4iS6Hy
	 b3iPyot8wilPH3zBDMMG2SwNut+k0o3pA8BIWo1Q/2Brh7KFuR2EGZ5qNaVr1LD3cQc/8
	 HjOhOnH6BhwiIyhg2DEcv0QUM8BToFAd7c/k/j0CgSwbKGhyprGyjyRQRiqbUKh2PfWwE
	 TVd+4q7CEVo95lB/WIKLsQhv/DPCgKmcNFd9/rY/AUm2PpykoSCINsb2+5ey5TYulaYTp
	 jrW8yE0rPLHOTN3lD/5nER6NaiU5XiTiQDJNuGPiZiZMKNXtMK/ZJem2tMECcuY6Tmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756569;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=2JlBuiZtlRJRkGn/dZHJRzi/T1Y58mNnMUb5DdRZp4Y=;
	b=Nxl5YDQvJOYeAi26ScaL/V+eSXSd5XD1gFVPzo8pJp0a7LND0+RVeUxeYYHHtQ7E67kV
	 OHB32/A8y3anK9HvF4MXYMDl14s7fCaMMMLBzzd6uTp4joabcfF+W5oZQws92SIjCfGi6
	 gH8LzBqyRhTkyQ7RJcPwmsCcofHHgpBk0US/1KI4pzgYSkT7aeOiRJQ4RVpaX6ts14+Ne
	 I8FVFLr3jOZkEgh2YH4Wy/R4NwZ2MNRUt9wbKxPEOHUKcfdSbPXxjZld1E6EirqCq6nQD
	 IQFJ9jYOl1SIAx8vk0ARLMWRmGjAJgn2Ct8Xe8TRCMCU4f2KY3nowEGTZHVga5SgShQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=f37YqatX;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62DD606A339
	for <linux-mmc@vger.kernel.org>; Tue,  8 Dec 2026 19:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B62DD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=f37YqatX
DKIM2-Signature:  i=1; m=1; t=1796756566;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LW1tY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:KyxYKPUsm9IqLPyv94wHOP7n/Rom
   372NR8AX3bq688C4kE5RhoxAPTf1nAozEKNSOv+f7dYdHE8fkANPfOv3Z+2oesgDUym8n98gTQX
   nJXPIY7B9UdiqxEWErk8aQwtnct+1zeOWpr4kptYoXVAUaqU7YrHcdMkVhgueZiUPS0tY9XcqRN
   /FTcXUPGS1jLj2draiUdMSqH5FuAnnUFTM+4gOT5yn+o/2xBvMLjb3eI6ujkVbGvQ4kWiDEb/KM
   YlRreikJyn1xQOdS9p9he0Q/btZP+rF+ILc9Lx7HG8dTiZmzQhOXkNQkMOXGrW/y2f9Y4H9iuSU
   c0OytL7nZt/KOA==;
Message-Instance:  m=1;
 h=sha256:
   DiZMZjUfxoVyWNcFFeTDgSDTTk1QW61HTBGPieUPjW0=:
   M/4LFfD9tF8Dang5aPt96G3pnKcfjhNSugxKf5IKvV8=,
  sha512:
   4DLRvp5kYzI3xW8Nqr/9o0HEtjjHm2rZpXQkQjN4bcEMzS06G0MZrGrw2k9E5n5JxWZYPfeomIsnBbZjlp70BA==:
   z9KPDvBhr2Cz/G/qgFuSAvnaOg51fEIkE3UeeEoSUczpsj4dCXlHvZEO0zcSuKQ4dDWD1NuDYnkI/KYl0C5ZhQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1796756563; x=1797361363; i=wahrenst@gmx.net;
	bh=2JlBuiZtlRJRkGn/dZHJRzi/T1Y58mNnMUb5DdRZp4Y=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=f37YqatXXJ2zzUXd4ghbXnOdsIT+9MsHt6oXOqpPVTpFI5wpKFYmJ83ZFRyk30kd
	 fZpGlaZHy0fHVR8jDrJGd9JT1HHsDlwejgdI5BOKAmV5TWE8YLdyyAJsiqdyNpiXT
	 OnS1Fo3Kjorh4gwyL61/nmCgFXo12xRoGxSU52z+rPPI86L234IDzuAD6kHce6uAz
	 XBp6rhUPpkgD+XKVj0HvHNUEVTzKq1gl/Oy/Zl/0Y1W/fgtDF6zfnhwz8E7eS4/wB
	 2bTpJH4c94DI3Cjf6OXhUcIALKyqtoYZ4XpaPGp5B11T5MW7aG+PyCPWC7T/KwxsA
	 IpEzdN+KfT7VgHHeSg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mdeb5-1yAcOQ0At7-00lV9s; Tue, 08
 Dec 2026 20:02:43 +0100
Message-ID: <b3c587c9-49d0-4974-a75a-e6216326e719@gmx.net>
Date: Tue, 8 Dec 2026 20:02:40 +0100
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
To: Artem Martus <artemmartus2012@gmail.com>,
 Adrian Hunter <adrian.hunter@intel.com>, Kamal Dasu
 <kamal.dasu@broadcom.com>, Al Cooper <alcooperx@gmail.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Ulf Hansson <ulfh@kernel.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Andrea della Porta <andrea.porta@suse.com>
Cc: linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261208-bcm2712-emmc-cd-power-v1-1-15c56ffe6e74@gmail.com>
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
In-Reply-To: <20261208-bcm2712-emmc-cd-power-v1-1-15c56ffe6e74@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:DRjgIfHkQaY44Zumowvym6ROC1rf3QeYPH5lU/mR3FHzzeJRZUx
 u1UDjRZ/QANuBRb+1hM3B4qSaeGiA5UQIGtpBjrriHj7bvZCKJxZdEz+e6ZyWkrUoBq9ob+
 FFh61t2o3gbUFkj87dP99ORtke5k/QTQInsszoLSqNyYyID9lk3oMKcbYmHTSbKqsFXkuzz
 jUb2avj5QyxUJpxjA6fZA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:XYpT+izSVIY=;pXmMOTP/vkjlWwepOK1m4Xbbste
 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

Hi,

Am 08.12.26 um 10:41 schrieb Artem Martus:
> On a BCM2712 Compute Module 5 the eMMC is sometimes found only after
> ~134 seconds. Until then every command gets no interrupt and is ended
> by the 10 s software timer; err_stats shows 13 request timeouts.
>
> sdhci_brcmstb_cfginit_2712() forces card presence through the SDCD test
> override (SDIO_CFG_CTRL_SDCD_N_TEST_EN) for non-removable and polled
> slots. A bootloader may hand the controller over with the override off.
> U-Boot releases before v2026.07 do so for the CM5 eMMC, leaving
> SD_PIN_SEL in SD mode and PRESENT_STATE reporting no card; U-Boot fixed
> its side in "mmc: bcmstb: Fix non-removable check in bcm2712 init"
> (8de24e226d74 in the U-Boot tree). After cfginit turns the override on,
> card detect debounces for one to two milliseconds. The core switches SD
> Bus Power on roughly 1 ms after the reset, and if card detect still
> reads absent at that moment the controller clears the power bit again:
> POWER_CONTROL reads back 0x0e instead of 0x0f. sdhci_set_power_noreg()
> caches host->pwr and never writes the same value twice, so the bus
> stays unpowered until mmc_rescan_try_freq() runs out of retries at the
> first frequency and power-cycles the card.
>
> Before switching power on for a forced-present card, wait up to 50 ms
> for PRESENT_STATE to report the card present and stable.
>
> Tested on a Compute Module 5 whose U-Boot predates the fix above, with
> this change backported to the Raspberry Pi 6.13 kernel: 40 of 40 warm
> reboots found the eMMC at 0.9-1.2 s; without it, the stall recurred
> within a few reboots. The tested build also re-wrote the power bit if
> it read back clear after the write; that never triggered in the 40
> boots and is left out here. A diagnostic build caught the drop on a
> stall-prone boot (POWER_CONTROL 0x0e right after writing 0x0f, card
> detect not yet present); after waiting for card detect and writing the
> bit again it brought the card up at 0.92 s instead of 133.9 s. Mainline
> has no CM5 device tree yet; on mainline this patch has been
> build-tested only (arm64 defconfig, W=3D1).
>
> The diagnosis and this patch were produced with the help of an AI
> coding assistant (Claude, by Anthropic) and reviewed by the submitter,
> who ran the hardware tests described above.
Try to make it easier to read for reviewers by dropping unnecessary=20
informations (e.g. timings, magic hex values, downstream stuff, AI note).
>
> Link: https://github.com/home-assistant/operating-system/pull/3700#issue=
comment-4430229511
> Fixes: 78d08697e393 ("mmc: sdhci-brcmstb: Add BCM2712 support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Artem Martus <artemmartus2012@gmail.com>
> ---
> Mainline was build-tested only (arm64 defconfig, W=3D1). The hardware re=
sults
> in the changelog come from the same change on the Raspberry Pi 6.13 kern=
el;
> a pull request for the Raspberry Pi kernel will follow.
> ---
>   drivers/mmc/host/sdhci-brcmstb.c | 34 ++++++++++++++++++++++++++++++++=
+-
>   1 file changed, 33 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/sdhci-brcmstb.c b/drivers/mmc/host/sdhci-b=
rcmstb.c
> index 7c17a3cd6a6c..90474b08e9e8 100644
> --- a/drivers/mmc/host/sdhci-brcmstb.c
> +++ b/drivers/mmc/host/sdhci-brcmstb.c
> @@ -293,6 +293,38 @@ static void sdhci_brcmstb_cfginit_2712(struct sdhci=
_host *host)
>   	}
>   }
>  =20
> +/*
> + * sdhci_brcmstb_cfginit_2712() forces card presence through the SDCD t=
est
> + * override for non-removable and polled slots, and card detect then ta=
kes a
> + * millisecond or two to report the card. If SD Bus Power is switched o=
n
> + * before that, the controller clears the bit again, and
> + * sdhci_set_power_noreg(), which caches host->pwr, never writes it a s=
econd
> + * time: every command then times out until the core power-cycles the c=
ard.
> + */
> +static void sdhci_brcmstb_wait_cd_2712(struct sdhci_host *host)
> +{
> +	u32 want =3D SDHCI_CARD_PRESENT | SDHCI_CD_STABLE;
> +	u32 present;
> +
> +	if (!(host->mmc->caps & (MMC_CAP_NONREMOVABLE | MMC_CAP_NEEDS_POLL)))
> +		return;
> +
> +	if (read_poll_timeout(sdhci_readl, present, (present & want) =3D=3D wa=
nt,
> +			      100, 50000, false, host, SDHCI_PRESENT_STATE))
> +		dev_warn(mmc_dev(host->mmc),
> +			 "forced card detect not settled before power-on (present %08x)\n",
> +			 present);
Is this safe against a possible log flood?

This approach looks similar to SDHCI_ARASAN_QUIRK_ENSURE_CD_STABLE.=20
Should we move the SDIO_CFG_CTRL_SDCD_N_TEST_LEV handling into a reset=20
callback like sdhci_arasan_reset() ?

Best regards
> +}
> +
> +static void sdhci_brcmstb_set_power_2712(struct sdhci_host *host,
> +					 unsigned char mode, unsigned short vdd)
> +{
> +	if (mode !=3D MMC_POWER_OFF && !host->pwr)
> +		sdhci_brcmstb_wait_cd_2712(host);
> +
> +	sdhci_set_power_and_bus_voltage(host, mode, vdd);
> +}
> +
>   static void sdhci_brcmstb_set_72116_uhs_signaling(struct sdhci_host *h=
ost, unsigned int timing)
>   {
>   	struct sdhci_pltfm_host *pltfm_host =3D sdhci_priv(host);
> @@ -342,7 +374,7 @@ static struct sdhci_ops sdhci_brcmstb_ops =3D {
>  =20
>   static struct sdhci_ops sdhci_brcmstb_ops_2712 =3D {
>   	.set_clock =3D sdhci_set_clock,
> -	.set_power =3D sdhci_set_power_and_bus_voltage,
> +	.set_power =3D sdhci_brcmstb_set_power_2712,
>   	.set_bus_width =3D sdhci_set_bus_width,
>   	.reset =3D sdhci_reset,
>   	.set_uhs_signaling =3D sdhci_set_uhs_signaling,
>
> ---
> base-commit: 7aa13b7bc3a4d1efc0cbe3d24233db2c033cbf01
> change-id: 20261208-bcm2712-emmc-cd-power-378bb7c4b99d
>
> Best regards,

