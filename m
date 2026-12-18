Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.129.254.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561170;
	b=gV84qBoA+H6FDhAOceBAv2JMaXLEnrPq7szCJHNyZMKBOgSU3398vqXYlEgJP6NBmPDr
	 nZrJj+vQ/2++FThFSjXTkrvaqehY0B0DELoEg6ljNLmAiIPJoUVRaICeEfj48J4BvtZTB
	 ZTxW/uG2lP1QEOymkcIGrE/6QnP6kKMaQNb7Eq1vxMu0ggOoN1YaC/XVqSCMNVQU8h9Ne
	 kDXrwveI8neNGeHIfRhe3LTYKLOUevDOHZOlUI1UQnJrnOz1xQ82EBcBVtoHB+LnyAtNy
	 6CltMhr9Wx1EXTgdY4FR+FlapYrvnoWYM2+Be405ImV8OQsa6SSoqSxNOYAugk4le8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561170;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=EvmbWw/Hg2WmqONQ85PBMKWCg2O5cHPOXbRZoMxo8sc=;
	b=gCMVn+3I4HN0QJSgqsl2bqYatly2C8qWH2Uko41eLmPcO/EX+ias2hEqImIksseLFU+7
	 A5IlJzUm7TCdwnImQN/Ko/9iWyldNe2MuChZGFrCMa1hw6gIX+hoE59sdCT1QtE9o4Tyx
	 96dIqtTTEP01JrOnGC4bawxcoaCXhvuryjdnZe5ADJOvP31Bz1M9zjHOsMzLrqbE2Bw5K
	 EvZxovH9SB9l7Ueem4b90Vgdx+48FgxHu70n1noTp9BCFja2bjZ1EynW8+uKsRL3ccgWb
	 y9V98S03cEfuuSOcIsQokCkpKUIAC0fIBiuAwMIeYEAwAn2PSF/LAq24yKzqiH0C3Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=T174W8nv;
	arc=none smtp.remote-ip=103.129.254.87
Received: from mail-m25487.xmail.ntesmail.com (mail-m25487.xmail.ntesmail.com [103.129.254.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CC8606A31D;
	Fri, 18 Dec 2026 02:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73CC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=T174W8nv
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 715ed598f;
	Fri, 18 Dec 2026 10:32:37 +0800 (GMT+08:00)
Message-ID: <7598fbf4-8e86-4e74-8549-fa04b780cb19@rock-chips.com>
Date: Fri, 18 Dec 2026 10:32:34 +0800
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
Cc: shawn.lin@rock-chips.com, Ivan Semenov <ivan@semenov.dev>,
 Alex Hu <alexyh@google.com>, linux-mmc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH] mmc: core: Gate HS200 on 4/8-bit hosts and reject 1-bit
 fallback
To: Mo Elbadry <elbadrym@google.com>
References: <1797533676.series_3_mmc_hs200.00.elbadrym@google.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <1797533676.series_3_mmc_hs200.00.elbadrym@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa286fe885f03a4kunmb41156d3505b1
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGk0eSVZLQx5OH09JSU
	9MT0JWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=T174W8nvQOPdNV1KAXRrzd9V7jusIwDcFRCUPWbObVwnCJW1xHT6FmTaVmLJsd3SzaPbGrvmXwHBpRHsUbOSGKckbmlprbGUd5YdRDFgiRAT6FDlxUrvjV8lL0Bqjux1wwhBZonswB9hm152FwAo0IoASnV8frVw0Oh23W+XOeg=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=EvmbWw/Hg2WmqONQ85PBMKWCg2O5cHPOXbRZoMxo8sc=;
	h=date:mime-version:subject:message-id:from;



在 2026/12/18 星期五 2:54, Mo Elbadry 写道:
> JEDEC eMMC HS200 requires a 4-bit or 8-bit data bus, but
> mmc_select_timing() invokes mmc_select_hs200() even on 1-bit-only hosts,
> and mmc_select_hs200() treats a 0 return from mmc_select_bus_width()
> (1-bit fallback after 8-bit and 4-bit tests fail) as success. When that
> happens, mmc_select_hs200() returns 0 without restoring the previous
> signal voltage, and mmc_select_timing() skips clearing
> EXT_CSD_CARD_TYPE_HS200 and skips falling back to mmc_select_hs().
> 
> Gate HS200 selection in mmc_select_timing() on MMC_CAP_4_BIT_DATA or
> MMC_CAP_8_BIT_DATA so 1-bit-only hosts skip HS200 cleanly without
> logging spurious errors, and convert a 0 return from
> mmc_select_bus_width() inside mmc_select_hs200() to -EBADMSG so
> mmc_select_hs200() restores the prior signal voltage and
> mmc_select_timing() clears EXT_CSD_CARD_TYPE_HS200 and falls back to
> High Speed or legacy mode.
> 

Reviewed-by: Shawn Lin <shawn.lin@rock-chips.com>

> Fixes: ff3206d2186d ("mmc: core: Fix eMMC initialization with 1-bit bus connection")
> Signed-off-by: Mo Elbadry <elbadrym@google.com>
> ---
> Testing: compile-tested only on mainline v7.4-rc7 (ARM64 and ARM32,
> W=1 with -Werror, CONFIG_PM=y + CONFIG_UBSAN_BOUNDS=y and CONFIG_PM=n).
> Runtime testing on a 1-bit-only eMMC host has not been performed yet.
> 
> Disclosure: An AI coding assistant (Gemini) assisted with drafting and
> compile verification; the patch was reviewed by the author.
> 
>   drivers/mmc/core/mmc.c | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/mmc/core/mmc.c b/drivers/mmc/core/mmc.c
> index a02b04938..3d82e1e4e 100644
> --- a/drivers/mmc/core/mmc.c
> +++ b/drivers/mmc/core/mmc.c
> @@ -1502,6 +1502,8 @@ static int mmc_select_hs200(struct mmc_card *card)
>   	 * switch to HS200 mode if bus width is set successfully.
>   	 */
>   	err = mmc_select_bus_width(card);
> +	if (err == 0)
> +		err = -EBADMSG;
>   	if (err > 0) {
>   		val = EXT_CSD_TIMING_HS200 |
>   		      card->drive_strength << EXT_CSD_DRV_STR_SHIFT;
> @@ -1566,7 +1568,8 @@ static int mmc_select_timing(struct mmc_card *card)
>   		goto out;
>   	}
>   
> -	if (card->mmc_avail_type & EXT_CSD_CARD_TYPE_HS200) {
> +	if ((card->mmc_avail_type & EXT_CSD_CARD_TYPE_HS200) &&
> +	    (card->host->caps & (MMC_CAP_4_BIT_DATA | MMC_CAP_8_BIT_DATA))) {
>   		err = mmc_select_hs200(card);
>   		if (err == -EBADMSG)
>   			card->mmc_avail_type &= ~EXT_CSD_CARD_TYPE_HS200;
> 
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2

