Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055335;
	b=gxV73/PnE4N79iBWk1ATUakW0vTaPhBt2U4KeZ0oJXVsrWFsLikO4HCT2dfe9xEXCyZR
	 Zq1pO1U2N61Cr/kGtI9FEpntXVK0oH6wU9YsWTweYo6RaWuql7xJ0fXYaKeA6H7fHrVzE
	 Bi5bQwyuymMyEmSv72GpqaAKQei98frptfByrJ24iUO/FrNbVcJ3MhsexbhVCcaVkrFjy
	 lGChOCP/UsQg5jR/seR1l6bb/xfIG0TkypgPHTTsWDhw/DF2jcUpN3c4yJ6b4DXZPReMT
	 s+ushuIPn/jHTWRFULe8JaeDhUvLlO4QFXATVgZQwq8rKQnbG4//itc07flwt+pWDNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055335;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7lr4KCo4SUPd3AzOIftIG3zf93J8AAnMPMmhXgS3sBQ=;
	b=bBVwmxt7rO3yX+icGTS5ZhIU/HDWgWaT2ibgxDEu1GnXT0+046dCxiWFIBLhmo5hzqWY
	 24vCeyMaeTBckYSyOvSyhMcyDdQAwim51hB/fzFNGIbhg4Zmw53h4Xz3WaqIi1exH4i4v
	 ijZ3/c3YounZSNN/2S+RRMr4K/BswA1P7symaf/nXxxOs4nXacoReywjLurojypZLCigk
	 e8sBfaR03GrcB30mtlx/gDuRe3QywDdQdWF/wk7n7Q9nkOkKunYs9BXMffg9CNnJLP6mO
	 yHNkOKmIk6XdE4fqwUD+ZAjYISfXbduKLdNr+JH9c5lKKvOb3WIPvtn+s8RyV4MvxxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S4EUWodo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dpoJWXC5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C3F1606A31C
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C3F1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S4EUWodo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dpoJWXC5
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjsBl4051702
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7lr4KCo4SUPd3AzOIftIG3zf93J8AAnMPMmhXgS3sBQ=; b=S4EUWodonnBv/t96
	UDpUmNl/Ix/tRTIrQhLhBoLqQZKzL+/l1fY6Pw23CqEwFJ8DRZx4RPa7JW8FLUi5
	lzB0iHTjswTPTrlf1n4Gt77Fv/DcH35To3pNsTMnKFo9/l+CIu62kBWBAX8gocbR
	wpO7wLZFusDhStlgtseNqcD6xXprQ3IIbWdARugpzMTMNw0ZzJmhuZnFZCi91IOI
	TSmdMZsGDoc5M/igiFd8oPokdDoTc3fR38kRNvT6feZK9olbUcifwdGEpagnCDM0
	y0d8i1AH7mR/hmARIpk5cheOyEsx1ZtRhrrAPCFbYJ7IoHeM0/WH137W7xj0mJJ+
	nn1WsA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyh7nd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:34 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3acc98e3b3cso8062904a91.3
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 08:15:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055334; cv=none;
        d=google.com; s=arc-20260327;
        b=bIfbkFtEcsgisHW9furKiJazCgkcadlNW1b2/jB0fiD7T3/b0VHSYqJFz2kJSJJxMf
         UckjC3QJMRGPS9drtzwZvEAhabANQm1KPXd+wVUDG5ADC6Xdgug52mO+Q+qqcoj4XmuW
         hLz6OcO4kEvZKEGdqRUtLE32/BZMTGJ0E76PU8rW7nAU/vzy3mattgIalI8RHnzmvSt3
         YNmhzZHwPlbCQ3dr4F5JRdrCLcI3EaNEcq/IhsovHyiXsixgA7g3lZe068Z593b+wQ2d
         WqTadaimNy6uQXYXZh7GwcwUbDKESYRTMsPk8zJ2epLxqmWtlFej8bpYe9eSLuEhvOPz
         a01w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7lr4KCo4SUPd3AzOIftIG3zf93J8AAnMPMmhXgS3sBQ=;
        fh=9j0jRMphcWuBsOyjIRCAVVziFTdQufn1idsA4Y0Y3Hw=;
        b=Mn1xhQpgW+PnPDus3HxJ8TIcUuv040pjBv3PpUsHk/iRp+2+4htIdcBW/KfEUllttx
         OHqtwvzJByUXQJsWH62zFgVZXbiZ6lqILaqJmFACX4MMc93HiYB5ea9iTOORhjzS3sVd
         QjdW9VNMiFYrf5ajCFULCiIVwMtr1Ruy1v9C5oxVbLh7NkdnRnHZ1oHGvyJSFu1xu8FJ
         yHNilObOdUx2bDVoFrP7WvG0jaK2LWYyz1Ni0ySB19IC4I8UPXoavpE9f0/7gE6M3DgU
         8r/uf3msNfJD64rcTw8p2K++tHrmnU1xAsIf5bAmL5vVA7fBpxNeAD1J48jXddYFdb73
         +ljg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055334; x=1796660134; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7lr4KCo4SUPd3AzOIftIG3zf93J8AAnMPMmhXgS3sBQ=;
        b=dpoJWXC5jaiX1MPa26cFFmzr0RolfhpmEpg2cyIH/WbRni9NzHtE1x8Q+esq6uGc60
         3G5bDIYhGf2n2oJg4g6MrqOkP0P/zpUf0Yq2zeu/3mLi354cPTIs7kQhY0e4MJImt5CH
         QAoSSuWgJNJ2REonC4cNucRboYy1Fp4+WRdkPIGko/yN1O/9YoMO5fthjxjmuuy4QSgd
         4BgHbG1yeEe9opewMj0btH75RTlNZyufGeVi553We4x/xEuBYBw9g4w5OIsTIB9qm5WJ
         0Ul0pUltwaCLi6sM6c8g5wDvPoOW0EHVplyMcHcvLX7cPdHeNnu2AYEPmkzN6UiFaAbG
         2xnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055334; x=1796660134;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7lr4KCo4SUPd3AzOIftIG3zf93J8AAnMPMmhXgS3sBQ=;
        b=mGWznDXdZVRpAxYL3q8wQ4wRroK/399b+rSGQiQ4J0D6ehWmbrDVWabid33TNFYQy4
         8upFTPuDaaQafeZGVcqRtFYdXg2ZqODog3RsdrHJ9zCjOXzlWNkOWlPFh5Kkd9Hbfkjm
         4zno7x4/2r/BYHJHwlmHPsz5mjlfal93nm6kmTAtVc4hZtksrvLW/phOyQRZU46e+jnR
         zsI1oGvKcOTLILvM6e5xXfgml7H0Pop2dCUqvMyBx1OzNm6Uh3iBC/6KT5O0U1BY6nK3
         xQQyMvRuW8KCSApa4CycZWEpSlgT1BHI/GNEkGe+lQpMszoYrxcjIVmevMI4GjK2L62k
         NHFw==
X-Forwarded-Encrypted: i=1; AL+hErHzpqzdCtgRTlyack97Cknqgx+RKk0EJ6KcEAuD/YuBsHjYpiici3irCh1HbDWhuSWmuS4plgqUjbM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9l5PYWMoLarHAPty0AUFw5xLRAQLwIjsscRvoBr0pY83VO1KbO
	4mMEBwK7MBrm66XRVNikSvbX12y3Lxk0YLZ9nClY0k/E+qnW6VZnOTojnxuKWuRwUQWi/c4plxf
	qdBWW/sfjCHimW7Hdkp+DAaYBt3CYpC4M6AczvD+cMIeKUmE2sC6erH1yMkyPYlKygCl64QnVnf
	YlWsodIvJ6Vmye7wMPM5C4U14RjEhRrI8hD3hpeA==
X-Gm-Gg: AZFdTZcc8x1IiqdO59PWNaZ+inTu6jKdaE8EWu58DMbsGeammq2Y/aU2Q75RwR9JlDL
	DdjrWiU8acWcTNd8Og6hHlPw7r+gZRSSRaxUNUAwnl3BN38XywZAKu+xryoEVw9JVMJGSuyEkIA
	Jx2txTiO9dOh52P87fHBOIkUWD/wwl+UAR7xmfoBmjcN32AElNdFLbDIxsxA==
X-Received: by 2002:a17:90a:e705:b0:3a7:f4d:b23d with SMTP id 98e67ed59e1d1-3b41c97ca8fmr31434363a91.52.1796055333688;
        Mon, 30 Nov 2026 08:15:33 -0800 (PST)
X-Received: by 2002:a17:90a:e705:b0:3a7:f4d:b23d with SMTP id
 98e67ed59e1d1-3b41c97ca8fmr31434314a91.52.1796055333003; Mon, 30 Nov 2026
 08:15:33 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117020119.19847-1-luoyifan@cmss.chinamobile.com>
In-Reply-To: <20261117020119.19847-1-luoyifan@cmss.chinamobile.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:19 +0100
X-Gm-Features: Aa3M54rN80PhJZOzY3dSvUUowyH3lVUOlB2adgpfVqMvUma5E14LBwMmVxvxNyY
Message-ID: <CAPx+jO_ADNVmPZQOrg0YCVye9K0xsZO3h7yAaofHZm=k-FXpNg@mail.gmail.com>
Subject: Re: [PATCH] mmc: mtk-sd: roll back clocks when msdc_ungate_clock() fails
To: Luo Yifan <luoyifan@cmss.chinamobile.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, linux-mmc@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX6NAX19i4eY5K
 A0jFOx2tRsSutfDV7KmCySDm5pVS9LJx8EQhW68FDUnN8QrmM9w5FeNp8n9gpydJ6cnFYadRPOI
 z5J1fQ1OcTfX37TBvq0524VBTbc9vpwGovQ24oPNAOY3zlrZ+e/5RmC7DHjlsgXljGucWrIMNJf
 DJNC52lakEdM57QJdI3ml85QSuHy+6IJ7Kkk4zJID7mixdt20e39RkbQMVTUGiXX2pASNJKIlcB
 0lQXJqULSvTrbePUv7Tv4gRYtPmz9bIiW2KFEgWbMdj4+fJOLdGtfvH7+pySgBRTrMSXK3hS7Pz
 JRdRZ2uSWsGHDWO0PeoTrLE/3JIbEzeqQC8RYremjMPn1SgXmo97uMSY8SSHm+RyL+RWsLxPdzv
 jkI6mNsBWgpr4WMZMdxIeGBtTCtgHeFeBy5vBDqq02ZiNWv7GdJmAxUiWyFGnPYisQmhqMEZ+vg
 /ddggLiBZi3W6uTAQZw==
X-Proofpoint-ORIG-GUID: cLjL9mB2TpxlWPQWCdKnCdXXHzcOgAr5
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0da126 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=R5C9hjxsAAAA:8 a=gos4Coq_fPwm13PNYXsA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfXxEr48IssHK5y
 6rebT/9/q19PgB48s9u+USsyrWAYBg1YRZNZK9nxubRuElI8rj05ezE7MpjnruFSDl9WYicBOY7
 nDfUKIW4Xx2SMO2PCuwc2GJfUM5YWvo=
X-Proofpoint-GUID: cLjL9mB2TpxlWPQWCdKnCdXXHzcOgAr5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300064

On Tue, Nov 17, 2026 at 3:01=E2=80=AFAM Luo Yifan <luoyifan@cmss.chinamobil=
e.com> wrote:
>
> msdc_ungate_clock() enables h_clk, bus_clk, src_clk, src_clk_cg and
> crypto_clk before enabling the bulk clocks, but ignores the return values
> of those clk_prepare_enable() calls.  If one of them fails, the function
> keeps going and returns the result of clk_bulk_prepare_enable() or
> readl_poll_timeout() instead, leaving the clocks enabled so far on.
>
> The probe error path then calls msdc_gate_clock(), which also disables th=
e
> clocks that were never enabled.  The runtime resume path only propagates
> the error, so the clocks stay on and the next suspend or resume works on
> an inconsistent clock state.
>
> Check every clk_prepare_enable() and unwind the clocks in reverse order
> when one fails, including the controller clock stabilization timeout.
> Since msdc_ungate_clock() now cleans up after itself, a failure from it i=
n
> the probe path can go directly to release_mem, without disabling the
> clocks a second time.  The other probe error paths still gate the clocks
> through release.
>
> Signed-off-by: Luo Yifan <luoyifan@cmss.chinamobile.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/host/mtk-sd.c | 54 +++++++++++++++++++++++++++++++--------
>  1 file changed, 44 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/mmc/host/mtk-sd.c b/drivers/mmc/host/mtk-sd.c
> index c9c6367553..49238acedb 100644
> --- a/drivers/mmc/host/mtk-sd.c
> +++ b/drivers/mmc/host/mtk-sd.c
> @@ -957,19 +957,53 @@ static int msdc_ungate_clock(struct msdc_host *host=
)
>         u32 val;
>         int ret;
>
> -       clk_prepare_enable(host->h_clk);
> -       clk_prepare_enable(host->bus_clk);
> -       clk_prepare_enable(host->src_clk);
> -       clk_prepare_enable(host->src_clk_cg);
> -       clk_prepare_enable(host->crypto_clk);
> +       ret =3D clk_prepare_enable(host->h_clk);
> +       if (ret)
> +               return ret;
> +
> +       ret =3D clk_prepare_enable(host->bus_clk);
> +       if (ret)
> +               goto err_h_clk;
> +
> +       ret =3D clk_prepare_enable(host->src_clk);
> +       if (ret)
> +               goto err_bus_clk;
> +
> +       ret =3D clk_prepare_enable(host->src_clk_cg);
> +       if (ret)
> +               goto err_src_clk;
> +
> +       ret =3D clk_prepare_enable(host->crypto_clk);
> +       if (ret)
> +               goto err_src_clk_cg;
> +
>         ret =3D clk_bulk_prepare_enable(MSDC_NR_CLOCKS, host->bulk_clks);
>         if (ret) {
>                 dev_err(host->dev, "Cannot enable pclk/axi/ahb clock gate=
s\n");
> -               return ret;
> +               goto err_crypto_clk;
>         }
>
> -       return readl_poll_timeout(host->base + MSDC_CFG, val,
> -                                 (val & MSDC_CFG_CKSTB), 1, 20000);
> +       ret =3D readl_poll_timeout(host->base + MSDC_CFG, val,
> +                                (val & MSDC_CFG_CKSTB), 1, 20000);
> +       if (ret)
> +               goto err_bulk_clks;
> +
> +       return 0;
> +
> +err_bulk_clks:
> +       clk_bulk_disable_unprepare(MSDC_NR_CLOCKS, host->bulk_clks);
> +err_crypto_clk:
> +       clk_disable_unprepare(host->crypto_clk);
> +err_src_clk_cg:
> +       clk_disable_unprepare(host->src_clk_cg);
> +err_src_clk:
> +       clk_disable_unprepare(host->src_clk);
> +err_bus_clk:
> +       clk_disable_unprepare(host->bus_clk);
> +err_h_clk:
> +       clk_disable_unprepare(host->h_clk);
> +
> +       return ret;
>  }
>
>  static void msdc_new_tx_setting(struct msdc_host *host)
> @@ -3130,7 +3164,8 @@ static int msdc_drv_probe(struct platform_device *p=
dev)
>         ret =3D msdc_ungate_clock(host);
>         if (ret) {
>                 dev_err(&pdev->dev, "Cannot ungate clocks!\n");
> -               goto release_clk;
> +               platform_set_drvdata(pdev, NULL);
> +               goto release_mem;
>         }
>         msdc_init_hw(host);
>
> @@ -3186,7 +3221,6 @@ static int msdc_drv_probe(struct platform_device *p=
dev)
>         pm_runtime_disable(host->dev);
>  release:
>         msdc_deinit_hw(host);
> -release_clk:
>         msdc_gate_clock(host);
>         platform_set_drvdata(pdev, NULL);
>  release_mem:
> --
> 2.24.4
>
>
>
