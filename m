Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.32.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305396;
	b=aoPsG5k6l3ODSoTX96WE3uxnZPV/k2Z7yOCfqT8wtMhTcE31IMoORoCOrO4IiFH+zU9v
	 PEdTFSLIdlzgeHaaWUIwoJsHmoRmaZQh0RBr7q9plVRNUM7pCAaHSOqcQna/75L/Eh2OQ
	 JHP5Q4/Y9m+FvBt42bi2v468MLkbaud9fmJVCJA7lObTMg9sXSIHO085xI95MGs1YG/dT
	 eGfgtVg78WDhiCwLMjvRy1uXdpT26UZO6t8ApQEiyYH9pqU3fpD3omUIxHQjO/dDNYUEn
	 ZzjYKBKvBUWEvJ8FSZCAunT3GcHYreBfN3JGIs5CTuypXSwy6rioYKw9Jo0rZUtdvTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305396;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=p76QuZVCoRpfp3bNlJ67KzmBX075pu3cX04h0VzDteM=;
	b=kCo3T+7Gy1vMIKT5m7iVAT+IeW6uzqq6lCIsW6E2BRp3XAtasZqfUh+zO9VADGpR/LRa
	 +hU7n87sOOpiK+nNghjqI/LDyvQ9A8QYYeIPWFLAj0qJnGzueNN83bjtd3q0wH3aqatvD
	 w2HnpPUoUEdtnvrlv4di8di0nu1aOrRafP0qd9xJIBffaJFpEwYmsMSysLU20lno55J0v
	 dIg3jbqX4pSdBsNl8DpvlZd+20ACIk6iako71IZDWPiyMkCrrTj5o/y5zcOdaRmotBJsD
	 prIiZqTSus9AKoKT8R2ERswWNupP0ll2dxnnM4N1G7vjaUacTYz/8/C8Bu7PpGwNGhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=UdiIms5T;
	arc=none smtp.remote-ip=220.197.32.110
Received: from mail-m32110.qiye.163.com (mail-m32110.qiye.163.com [220.197.32.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E8F606A31D
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 03:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1E8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=UdiIms5T
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70efede2b;
	Tue, 15 Dec 2026 11:29:43 +0800 (GMT+08:00)
Message-ID: <c0b9fcc4-7cd1-4c09-a0bc-226805b891aa@rock-chips.com>
Date: Tue, 15 Dec 2026 11:29:40 +0800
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
Cc: shawn.lin@rock-chips.com, kernel-team@android.com,
 linux-mmc@vger.kernel.org
Subject: Re: [PATCH 2/3] mmc: dw_mmc: restore IOS on runtime resume whenever
 card power is on
To: Samuel Wu <wusamuel@google.com>, Ulf Hansson <ulfh@kernel.org>,
 Jaehoon Chung <jh80.chung@samsung.com>, Ben Dooks <ben-linux@fluff.org>,
 Adrian Hunter <adrian.hunter@intel.com>
References: <20261124182911.3886897-5-wusamuel@google.com>
 <20261124182911.3886897-7-wusamuel@google.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261124182911.3886897-7-wusamuel@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa277bfba9b03a4kunm60dbee414c227d
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGk5OVk5ISEJMTkNIQx9KHVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=UdiIms5Tl3b5BFOsf5dkJ3BntyVNCWJu/Nu9kU93Fk+ssR2DXyILE5pton7agW28iTsAKgYvmMWYDBVSnzJbAjBLB3qjcKixhzcMv2Y5oIw3r89JwBYHMsUqbw+mPnoxWEObSr7OZz617kSv9u6Y52tmPHxi4N5Pntg3HM6OjrY=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=p76QuZVCoRpfp3bNlJ67KzmBX075pu3cX04h0VzDteM=;
	h=date:mime-version:subject:message-id:from;

Hi

在 2026/11/25 星期三 2:29, Samuel Wu 写道:
> dw_mci_runtime_resume() resets the controller, so the I/O settings must

Yes, it resets the controller but dw_mci_ctrl_reset() doesn't clear
the io settings, instead, it only resets FIFO, DMA and controller status
machine. But if runtime suspend works together with genpd off, so all
the registers are cleared. This's a problem for !MMC_CAP_AGGRESSIVE_PM.

So, the change itself looks correct to me.

> be restored. It does this only when MMC_PM_KEEP_POWER is set. That flag
> is set for a system suspend and is cleared at the end of resume, so a
> runtime resume at any other time does not restore the I/O settings.
> 
> Restore the I/O settings whenever the card is powered, similar to
> sdhci_runtime_resume_host().
> 
> Signed-off-by: Samuel Wu <wusamuel@google.com>
> ---
>   drivers/mmc/host/dw_mmc.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/mmc/host/dw_mmc.c b/drivers/mmc/host/dw_mmc.c
> index 2f60bf8adeb5..9e920275868b 100644
> --- a/drivers/mmc/host/dw_mmc.c
> +++ b/drivers/mmc/host/dw_mmc.c
> @@ -3487,7 +3487,7 @@ int dw_mci_runtime_resume(struct device *dev)
>   	mci_writel(host, CTRL, SDMMC_CTRL_INT_ENABLE);
>   
>   
> -	if (host->mmc->pm_flags & MMC_PM_KEEP_POWER)
> +	if (host->mmc->ios.power_mode == MMC_POWER_ON)
>   		dw_mci_set_ios(host->mmc, &host->mmc->ios);
>   
>   	/* Force setup bus to guarantee available clock output */

