Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263258;
	b=ME/4QNImznHp3fbX8LcdLHC5B+P9+Ub3omjZkrf/5zd0/nfopCyN/h23I8YKRwQfixpM
	 qlxEVjVZVJynnA0F4F53ubI4WLFnQCd9fi3LZa+C/mQFCW8/6M7/OMrdwaoFnVzTUO6jA
	 eRdNNJKGRBWey18LXcrCc+mRHTlR5z7BMZ8/Gm7dOd10jHjhngub+4UjA2BauA1Lu+NKw
	 L2TJEUKYtHqbhLtK9Y7K5iWVJQr9n3kbaOAfpspLWyp7mXMnuI8aVYF7wCVWB5ZgMBcrE
	 vBAkMOUpUbvisFCa1Fv3UTn5RHY0yv9wRbflLG0wU0ekQaEsTvPzGAIh5/3SxSJkOTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=31DuUxu6gKFmGbQaea60n+yuIxcy3IvIuFHmZJpCdAo=;
	b=JECu3NrV1VVcLutK7yYsvQnzFbPS6jVVYQy0w4sKsDyM1wsKEiDu6OA/2eCyeE9CscTo
	 yLuWPSkJ7eQbBYK8lqIMZb5qekiNiPYUC0SwI8OPpAW77a4f2WJTGPsq1I2zIoP6/TLKt
	 aybx2f7/iKkBT0BqrVXxXBct50rFbtddTAAwBsjUzx2pMej7iI72IqQYFGhQkW+18s9Hm
	 AkKUcCzWQXau7NWfUf4AngutktJ88t6aPtzzsjneCme0QMUzn7LriQp1koOWYImk4AuLF
	 oRJmGTC5AZaZMigH5H5AG/x9cAFc8mZz9ZOg8oqZudfXiELEFJuGwm7WXzW71njdQyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AFIbLFJN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZPKeb3uh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B1F1606A31D
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 15:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B1F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AFIbLFJN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZPKeb3uh
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjqno2324216
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 15:47:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	31DuUxu6gKFmGbQaea60n+yuIxcy3IvIuFHmZJpCdAo=; b=AFIbLFJNvOSbRhAO
	JEw/Yb2XED3YNBI+AQNNY7ZPKizkO7FO2jtrs+nKqn6gO/hd96JDBTl1BXE5WEWy
	bkfEvSVV8xrBSyVRP7V9DG8WN2VPAqXoXaBUELu7GpW3V/RC6C2GAo3fZJy4kGl8
	Kvd395Y3G1hNmx4RxWOeB0J4zh8lwMDWUJ50u9VNgnvrU1m/T0MiIXv8zuBoJFLi
	RyLrNgeA4Z+OhCDIY1/UnGNT3Oss8UKNV73k3ElowUTbug3sVA8wDBuMRxUkfIeL
	q0bAoTIYvHSclSGDZYqvGSwIT+dqIXr/6E21u67FAXyW5A8mQG3qVnGlIaBGAPVP
	sPUP2w==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw1t0s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 15:47:37 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f01662579cso182058e0c.1
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 07:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263257; x=1797868057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=31DuUxu6gKFmGbQaea60n+yuIxcy3IvIuFHmZJpCdAo=;
        b=ZPKeb3uhVW3lLA6XofEpJ0wah5VS8IxLvAoDo+HdRkUHJsyz4f8MSdTm6AMXN4c8ZM
         Zd5XaIgRzOybexM1eP0sKmKQuuHKyqC0nMkBF5DLgPP466bR3MZH8RNmqYXH8nqquCa4
         NcKu8k5PF4IxmmlyGyZq1fo/QhW9s1/Qq849GetbapSg02y3YaP6aIv//qK1PgGDgEtH
         VuvjbMgxNS431mqYPNa9Qg8WQWhnub3TshhY5oJMPv8WpW9hahTuNj4Q45AT9UC2QwV7
         FG2K++iIlzVbh8UuxOQPDveZdawxZsj0SM/1m6ku1+KLpGiwqLH4AZGNJWjo5j5/TQ3I
         h7Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263257; x=1797868057;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=31DuUxu6gKFmGbQaea60n+yuIxcy3IvIuFHmZJpCdAo=;
        b=oAWaHCfBvYAyYC6gzJ0nRNXZVz0nD4yNRaxiI1dg/rpVenq+KGjEvrgpHB+pH0uiFU
         qZ+dyAmFFtB545TONIsAUdnIk6GgpyhJ56BMsK4lszioNvFVDu0UeypyB3ekRERt0QYq
         TRyrVKqLfwWhQZGQsEdtv1AJx+FTB0BLhdbQhBhjq+KpksX8wLjnHRBd63W1stdo1zJG
         qIhENWxw+7qRC9cDIfRfqckLtpnAyYC6rEMgHlq/QP53z0Tvbx9u8TDVC0JbeRwL/d+L
         jHzVUPhFVRw8wTiBt/SoOuXJRgxbIM+oz/JS7///XEQl8FJwg8ywC3OUVyOXRbrltOn/
         Vz7Q==
X-Forwarded-Encrypted: i=1; AL+hErGp5drZ0oy9XMJbEZ9O2sDZkuQvoUA0UkSBy0LVLCcfycgJwxBsR2bFtCUGXRb9EENIQpBWU7r4iEE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQDyfdK1Az1r+gh/V9MnThbabMc3WPtzr6o+14kA4FTlKB9pb9
	bmvXRONjza4wJ2BV8aBaHKRVAST4aXtza2P27PCozIMVYKYyvqQZAirVd6rrmTZptEjQl40zLgp
	97Qp48tZnRRZ+dmCpGWOAUhj2UjWhZWlba4LBsv891rCJy7fZj2IamgD07Opjo2E=
X-Gm-Gg: AZFdTZe1yNa6aTdqzqWIS3lXhl1L85ZGrVGdfxM5tCOC2SdZNeqI0QzF3oLrmW+Mo+g
	S5GkPNWQJRIk65gUzhClXa0FXR8QWA2BSki3c8EQ0h9xJr70YYBHyOjDI0cLLVyWoi5EKScnnRh
	xkxfpG5K3iw1cQu39YSOtbSNt1VzBaV3PuEPr7MbS/Jez5VIFVcwBxEQBZrt0Hp2R+Zr3sQ+2Nl
	Ij+/QdDXZf8LyyboKwVNgD+nX0GKAyOr7hD/TnKaBfVMMAEGNE3T5VbciFd/UiiUn/VWlI9jIg9
	WX6tyk93TrsNUC1H0veIPPT4T+DoLNHDl2laIf+nffoKErtRNwf3B4F+8lIfHTocDR0hE8X42TN
	18euhEq0rtnadQ29bb+S/fsAvKf6K7DNhQXRxpC6MykapSLKNE9KGvsSwASAiFVJR/wys5Zs=
X-Received: by 2002:a05:6122:801b:20b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5f06bfc3aa7mr4875792e0c.2.1797263256685;
        Mon, 14 Dec 2026 07:47:36 -0800 (PST)
X-Received: by 2002:a05:6122:801b:20b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5f06bfc3aa7mr4875747e0c.2.1797263256165;
        Mon, 14 Dec 2026 07:47:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560168162esm187126766b.4.2026.12.14.07.47.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:47:35 -0800 (PST)
Message-ID: <95c1b75d-cc0a-4c2a-8ebf-f22cfbd0b858@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:47:33 +0100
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
Subject: Re: [PATCH v2] mmc: sdhci-msm: Disable clocks when runtime resume
 fails
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Suyuan Wang <shyckless@gmail.com>
Cc: ulfh@kernel.org, adrian.hunter@intel.com, linux-arm-msm@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261127163447.238-1-shyckless@gmail.com>
 <CAPx+jO8DLDVBFiCJLWauiekioMYYOdaAtpvUbfrQ1wgR+0jZ=A@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAPx+jO8DLDVBFiCJLWauiekioMYYOdaAtpvUbfrQ1wgR+0jZ=A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 4zQ5dbLoMaJloXVDarfspu29oQ7_-F96
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b200f99 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=kR-WNK_Q60tKsscz2CwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: 4zQ5dbLoMaJloXVDarfspu29oQ7_-F96
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXwKP7ffSthv1o
 czwTgNCeg2oemx8C/AYVSIjuzP0tCFQheNTaknnUymsPQtMVXP4MQyuEDdL2lw+/ptpTiKSQb8Z
 ZCDzZGUAOEc4MPjLkzU0scWWnX1n9QpQmeHayvj+KOidfPOetyTUM2Yzj+5Dw2EueD1N6JpWqzN
 7hrhMWpK+HbTOmHtNba1o/y/w6ZfQJti7Mh3FN4pV9gCATxHQ6KA7A0MyMKyk0fKFz4jG1Yyh3B
 3omJIn1D5iMjHxWp1h3Yi+2Q7zxqVT7ninIowx2/y1hstoSn6BBCrEuYwgd5Czmd4P86g9mpsmq
 nwcq1N+TPftp6zAy3zQgJtlTuIAq85qYWLMsSSpz1aCxp303uaqJhMyFrUaDHXDnxtzmo6zeJPc
 gnGlcexrXnVaU+SWF2weFVB4TDDhFdcUXRJSKqii4+MrA2js7smCMBNPZERIAVTvrjs05iM5MCw
 KaWMoJeW7pelrhTNLqg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX4StoqukK4gTy
 r2Pus2F7z2D8Zbo9rwYiT4Mb3fz4K3cqJ3qTmyffBnxBgNj+kq9s5XDyl1uNkHxWpoEMEeh98LY
 rmmYbezDPcQMjHqODbiZO8Hb2qxMW18=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062

On 12/14/26 4:16 PM, Ulf Hansson wrote:
> On Fri, Nov 27, 2026 at 5:35 PM Suyuan Wang <shyckless@gmail.com> wrote:
>>
>> From: Suyuan Wang <stevewong@hust.edu.cn>
>>
>> sdhci_msm_runtime_resume() enables the bulk clocks first. If restoring
>> the SDR DLL config or resuming the ICE fails after the clocks have been
>> enabled, the callback returns the error without undoing the clock
>> enable. On the ICE error path the OPP performance vote also stays in
>> place.

[...]


>> +err_disable_clks:
>> +       clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
>> +                                  msm_host->bulk_clks);
>> +       /* Only drop the performance vote once the clocks are off. */
>> +       dev_pm_opp_set_opp(dev, NULL);
> 
> Please use dev_pm_opp_set_rate() to be consistent with
> sdhci_msm_runtime_suspend().

No, please don't, that API is horrible and should be avoided, as
set_rate(dev, 0) drops the OPP vote, keeping the clock ticking
unpowered. Here it wouldn't hurt per se, but I want to get rid
of it some day..

Konrad
