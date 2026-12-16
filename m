Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415240;
	b=RcqyV4zecG4Ku/C3p2laL3B+h7lqWDeVSG9J7bDYLyD6ZMjWl9t8uf2r8itvrHBdNqYA
	 Wnr9Y+ibK1fs2uaDd3+nPex2QDaRQraLUeKiHTkl+Q8q9uryphdCPQ8vjRNyTv2EsXLJF
	 UaeQMSX4OgKGFxkvgCPUyhmVXnMBswITzEjDuFiWeNXGL4A4PrNvNMuTJ1Q3LRBXgmITk
	 l2Tz6w+XX+YizFchvwH2bArowE6ex+fLwbBhuLEid3iTtoTVJJZiQILv1O2d18whv7rLn
	 cZvPcBm68MaBTIteAHr7MTx5PE6pNHvuxd6t56BQ/odNoukeP5V9VGNamV9NoUXm1rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415240;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ANhGxhZv4FLq0F//J9QKhER4R9Dt/lQmDiHfHwVOqBY=;
	b=Ai8DXAm/4hil4yYIV7K1RJVB+JgcfXOfFeWudw4KnpSbhAzGy930ppk4bSLEvYOx6+Ql
	 QtlZvHuKHea3bXotNvly8fUatpIFrKEjLnkXLEXG0CaaY7iY5V70wTSwRez/r5wF7y/HR
	 +LciH+Yr9nvv0nxIznY2LbTLc7gq+O0gdgvHZ88v7MiOFjJYVBAJ9gDZiBzBPXVBp/9Nd
	 LOUSqjrZERc+JImhENhm3OkyYm4dr2/taoPpumIhUhRSs/WOKyUcuS4WwvvfQNtMpVpxz
	 JXXrpin4q+vlrQQ8GZCM3fRcVAPeRTXxew9+ZFRDxmFULJ5C7ughw/wHYq9Sq5uYrgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eBwK2SUR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y6xU8ubq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDBE606A324
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 10:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFDBE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eBwK2SUR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y6xU8ubq
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BH1U3827995
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 10:00:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ANhGxhZv4FLq0F//J9QKhER4R9Dt/lQmDiHfHwVOqBY=; b=eBwK2SURUQe4H+0S
	cn2vMB42UsDOxWFI9rVqlVpo02VbNtCfSAIgBMxJ0CC5Il4NPmjwujvJ2U8VbY08
	bba1+fC6jc8tdP29nQUBlJNzT4ANa+PDnbSmj2fdyF/ZZroj7cPWdeYPGY5HvNTy
	0nkTUWfXQLVrZDfjwh4xz2ycc2nMI4SV8qjOwALe4gjpf4dWfbp8IVYRizFN0f/Y
	guLhetGnOHGLZWvQKSJoHr5dFx4k8MSPsluis3yVM9Zdt24cT78jN7m+lHjgMGEM
	BRR6hagfXCo/Zb4s1cFM7xBZvo4syv4EB/ayG+hHKeRZIKIA4vY3tFwTlf5HJuNx
	p0uuTw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f3a24-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 10:00:39 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602cdecf95so2705631cf.2
        for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 02:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415238; x=1798020038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ANhGxhZv4FLq0F//J9QKhER4R9Dt/lQmDiHfHwVOqBY=;
        b=Y6xU8ubqT9lQNHOY++5Gt7HRoSlYpQmuw4rTWbN7m9LfKBI3SRfTY5i9qoZNH7FwBz
         6T6DHD1bsJldDMTDYpfmM+1T1tpxwnxQRPuaq5eroFUrS7t6c2JffeMMwuLd2/18ruVe
         7FGblUM+c+S/EU6VmiMKVVdlFUaMKkckiaRIMmATo83eEVz3RYZxWvgT5rHPDWcReZpZ
         K9k9xwZJ37Avn4gabpTHGqt+U0hKqhItlBdQ8GF9u7u8awsq9/hXEfWauKc2p9m+V0dJ
         ge8w90gN2W7abjCfJegMKEM9ZiyWIMp5lP2YSd/jZrrncd8nWa/bjr3pfq1yEL2MSztD
         dhOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415238; x=1798020038;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ANhGxhZv4FLq0F//J9QKhER4R9Dt/lQmDiHfHwVOqBY=;
        b=Rm4h5f9wCaUws8SPFag5r5zlrMIeGL7fsjtqS6Ya/kC5hLRbfqP/yKdPdJcwUbbTYs
         sKFgRdctVgsRygNsNmzuTpOrN1ANTyaRxRaSoD7h+dCybQOAO92hNAjCXiIA9b4dsjum
         p4u+AFoeWCYLLjjJz+DV2OZEKXlej+qqcId81GKM+OY9m6TV1ZeBRcPXCR2p3Fb93thw
         MvQ3c84M3eEXp1AGxGI16KURb1AEwpxRmmQzWQiba0EE/kFgpXJNf4wSyovd0wQbzVjJ
         WDQQcbJxfje8enhlkBN5oZU/LhR8BXG4i/KmnTeF388++qPrcpHUH1dwd5fcaon+urgZ
         JXeA==
X-Forwarded-Encrypted: i=1; AL+hErFJ+5QnQN1O8M/qYJGJxy0vqJHRErMHXh2zo9qxm/1Y192ueJTgd2D8zHHD8B52S+AxXE8XVujv45k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjfhhRSr7X58HFjl0l3LSeHgjGb4gxIvPguBBWMpn2vYZIv9tm
	oXUswlo7571LTG6ZL+tKHbrS0qdSsSMQ3hSHb2Rkmvyrgzwh5pY7WYi/UwOg5cbfyocJeglV6S9
	nYvfYY3ERJz1nKq1dRsOM8BUtA1vfRFvdyb3OXemqyrJucTtgdskvXtIFB7VS2uo=
X-Gm-Gg: AZFdTZdp3IksViDmTy5FleKSDgNlbBde//26rUbswPM9cEY5Emj+PxeD2wxd4ZBylnC
	qg6v/KeI8t8lRGE9x37g3K17NEfE2pORL0nkmDkXRws7/wT0Ci4jgLTQtjcNfugbnsQRHU/BV4L
	SsO4rigg/ho2a574pmkwzd7SeV0DNj2cJzB+XGlvaJPuS5leEMqP7uhZTl3BADdOWnjSLDNgTDE
	qF0uWutFDN6KAogVBt9PqFyW2Xh3KaC6x6ox0daSq17Un8qfMrkcZchBGZDsNjzNCVN8KwNIS2L
	bWxHTBzCJ11gI2n1T/Rc7LVjA6lJEmOsLTQXo6biBId0vHT0WDdQ9RINMrll36D9/lGHck2ERRV
	2B5Nl4mQs8TZYt3g06nG60TtiqW3TMNdHwp18G8zHwGUM7FXmwr8MLQuKOdzm3IfG68/CNzJYpU
	7x9DFD3g==
X-Received: by 2002:a05:622a:4c8a:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-5603de29513mr34330491cf.4.1797415237842;
        Wed, 16 Dec 2026 02:00:37 -0800 (PST)
X-Received: by 2002:a05:622a:4c8a:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-5603de29513mr34329771cf.4.1797415237125;
        Wed, 16 Dec 2026 02:00:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e246sm5046791fa.35.2026.12.16.02.00.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:00:35 -0800 (PST)
Message-ID: <74775cd2-27b7-4b3b-9dd8-29fc68911522@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:00:33 +0100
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
Subject: Re: [PATCH] mmc: sdhci-msm: resume the controller before removing the
 host
To: arapaille@atlr-engineering.com, Adrian Hunter <adrian.hunter@intel.com>,
        Ulf Hansson <ulfh@kernel.org>
Cc: Pramod Gurav <pramod.gurav@linaro.org>, Georgi Djakov
 <djakov@kernel.org>,
        linux-mmc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
References: <20261216-sdhci-msm-remove-rpm-v1-1-57d8069574a4@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-sdhci-msm-remove-rpm-v1-1-57d8069574a4@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: llOGPsieGrTXRzB4PGpx_ccXd-AMnmtk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX/aqOvnoLTsSl
 Io1aGUk9LXrvbizxvrSFKTBJdAF8qCK/OxkzZwh0I+PjNqTgpYIAik6NgHgbwEw3RU8z4dCBQfn
 /d4Dx/hBKcCpvb2LSmxb+zUyxG04jzyNng5EkpIw1yy3QLUopoTZN44S2pjhAdGjSJFo3BDPMLo
 z77tuh9DC2wxRhmoIFnJU2zJW8eBf4bKnorv2I9UffFKJQKeFvOH3wuIL/19voN2EAQb+N4ZOfS
 s+cUMd6qmDaffzDHD2l4K+Fu0YDQfzF/3/FZf9CJpUdhwVDmfz45oI6s79PmpzkOSS3wWwfzDuU
 Vjc0znUW/LsI9ZZ7bySR0ausZr+9+dSx/X75PyYMqwa+l0CHBZwYGNc8rqswoLlbuNm3IF2fn8Q
 VRDjG3XK3wz2e4LlnGmMoJAKJWn9iEI6eovUMUEb/DccxNS4miuMC8z4FEzXmzZP8YG29LD0M7g
 AerkWn6N3g1WDkydFJw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX9wVCDqXzINEx
 /sUy1EfRiDRp5ccVUGKZWjiYqSjePalHoF/QKs4mgmijXgOi/uZJh5Vyosbm8k/t1gp7yRn/j8Y
 dj/jBxeXD+in6NOmBL7Y02JZ/tZJLYc=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b226147 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=Knk3v0qlAAAA:8 a=VwQbUJbxAAAA:8 a=fd4saZVfZm9wnyv43DEA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-GUID: llOGPsieGrTXRzB4PGpx_ccXd-AMnmtk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160039

On 12/16/26 7:37 AM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> The driver core drops its runtime PM reference before ->remove(), so an
> idle host can be suspended, clocks off, when sdhci_msm_remove() reads
> SDHCI_INT_STATUS and resets the controller. On msm8974 this unclocked
> access warm-resets the SoC.
> 
> Take the runtime PM reference first.
> 
> Fixes: 67e6db113c90 ("mmc: sdhci-msm: Add pm_runtime and system PM support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---
> Tested on a Fairphone 2 (msm8974) with next-20261127, whose sdhci-msm.c
> is identical to next-20261214. The test unbinds and rebinds the driver
> of the empty, polled SD slot every 0.5 s: without the patch the board
> reset within 5 s in 3 runs out of 3; with it, 3 runs of 10 minutes
> (1574 cycles) completed with no reset and no warning.
> ---
>  drivers/mmc/host/sdhci-msm.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
> index 32b1bcba47d6..58c7aa52165a 100644
> --- a/drivers/mmc/host/sdhci-msm.c
> +++ b/drivers/mmc/host/sdhci-msm.c
> @@ -2925,12 +2925,13 @@ static void sdhci_msm_remove(struct platform_device *pdev)
>  	struct sdhci_host *host = platform_get_drvdata(pdev);
>  	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
>  	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
> -	int dead = (readl_relaxed(host->ioaddr + SDHCI_INT_STATUS) ==
> -		    0xffffffff);
> +	int dead;
>  
> +	pm_runtime_get_sync(&pdev->dev);

This can fail, but if it does we're sort of dead in the water..
we should at least skip the read if it does

Konrad
