Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055344;
	b=IHFe+QNbvgrd/P3kZlFyvjev83C4dRRM/DlbwNghwnmJNmA0zLs1HinPJJTszSVRttZP
	 rgwSxac5oWMjU/Mmi7Qp2IXGt+1AtFjBRfonu9RFvKO5ejzC1BkqY3EReBYa92tiTZ4o9
	 SjhFUGXWOMYH/5ti5dLGbBtHp9WOKzt3OXp0VKvQdquYVTTm69x5oRhuLjYOb6jsO8l8T
	 XBdSU45x6W3zEGcku2ZpvGgSueNus+fKdchGoZPgJhIqLBBgghMKe8wkaay6+Rdc+U47m
	 HGiKtRPnXrgXvpxF2Di3f7mfCiXXjxYW40azj2DXhwE1L+Z0O4s88etqAAuErhFguyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055344;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bcgU1K5h8FMINZzqP1iKvgXMQQEoPQCQlEBTJJ0wJB0=;
	b=5lVvN3+NJ7/094S7V6QNJS5F/+vabBgQBrtrYnsJnHWPoMa6HzxyQGiLNRh8UHk5aOBU
	 eELCBfS5fdGrXPAsK6jdEwli1kSuW6020MMtEuR6LteYc2+eE8IGRYXGnUjUDQuSgx1na
	 XGBJl451HvxR3M/E3A0vyGSuTflZF7YdswkTXtQFHWt5ERw2Xv3A2BermuaQV3BPabsi+
	 SYVkD38a/OUSnuJ0UttaVmpIGe4HwTkyNEnnP734x6bgGe1JSfWcLo/5LLhGTuOzjIjq6
	 kbAWVHu0dZ5EwVzoqEkR4b2YYdVO8281bSo6cwoYA1oKhnOnUNCBtAn+c9jdEWxwwPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L2ZRy+Cq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IygHbbPg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F5D6606A320
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F5D6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L2ZRy+Cq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IygHbbPg
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFkA0K2837096
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bcgU1K5h8FMINZzqP1iKvgXMQQEoPQCQlEBTJJ0wJB0=; b=L2ZRy+CqTVVtS6eK
	AYnvbif0hull2Z92v2jVwGJUPgrASwJjyu5jiKxB8dRABGLTxfEAz8Pk1gjkIVaT
	S/YGan/atjuA2rbQySIXILX5BM11304G7Ic1paM64vnHTHNey2HSzdPlKwMAZ9Ih
	JcDUAXDv8iNCiEzCvCqYliOWBCiJ5fe/UZS0hSLUEQcz0/ejc6JaazMxUXDXGZWI
	HnSZDOmoC/lPhE+YLidOYTcRso9aXyZ7nl13k/I2mJJ0We/o1b/DYcSHLPp79Yz3
	3HoFsuY9OdhaBZJ9aHrgWH/yQ3tlfzPzg3+RGcpMi4uBjptdte4tLWnuq2xgCm59
	jDb6Ng==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477j975-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:43 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f040c6e0ceso97987395ad.1
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 08:15:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055342; cv=none;
        d=google.com; s=arc-20260327;
        b=c9lWWldST8PI36UACqNBJZSzHUWeGUU+QyZ6TrphWkSwBRVLz6h/GnBTmyrfWH77/O
         KJFLmZ51L01S3nJOA2yU/ujeaLXTWd7L4sV2pd/uOyOiWi+C1Zl9VZ+mmYoekdLX6QQ1
         xK8qLWCRC2QKmdFAPU27sydwOFwEWEC6a5W8CCGAhQzp55e6wpRT6ZQ8NAY5uOpJPlLd
         RHpuj7d6gqb9D0LpGOMNxsCt+vM30DfpMSi8YvnURg7zCBoFpNnkSP+DnIUVk4jDa/Km
         0yS3nRqWOAa/CRcCGjPUUAoJ4U6tUGLJjEiRLsd7XHSMeWox8sUTJV/lzZoUDZKwooY3
         eZgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bcgU1K5h8FMINZzqP1iKvgXMQQEoPQCQlEBTJJ0wJB0=;
        fh=zVkhYsNCOZrtnGZmfCs+9/lEy7wTRIa6cx1CvHd2Bfc=;
        b=ExyuDZoleSVLADZdhwii3VUXUuu11VcFyoBtKEi3mKxvz+VLgwcA7dVh12HM9e3ear
         Fat+9CeQAFB5/0a+oj5kafvojcvQFUCDI2wli8zD8PhWToaA8f5mcRGd97PMahOGEKSy
         V0p51GcwzMmdY2lurSBxKl+0Tb/SDJZaBFYKLwRvBhjWDJ4Fztb31qUAT9/HIPEKqzdA
         sb+WGqB8oAWU/35mbNXIyXKzuL3hWWmEkDrLSr9nqNa2wkscnJYKLqLLatHnctahrhI6
         bGKtYYHaNkM2uUMRUwXxHbSk8CkKwgzfiGt85GdO7UkmsCwq77JVIrAx1mei9o3ydBTK
         4ISQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055342; x=1796660142; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bcgU1K5h8FMINZzqP1iKvgXMQQEoPQCQlEBTJJ0wJB0=;
        b=IygHbbPgREeNf5lkyMTbpG7ytOJseCwG2A9CKL92dCfz8+FXHspfBXAl5taJExhppO
         7F5ZaCl6olEOWtgu0cJRUb2iK3V9QAbR4dqcyxctSqGEVES6waEoDGVdlAn+kYeutbtX
         8CiM24kabe8Skj9novGWD5PIu8zb1ycDeSRdTQj2VvGYrO276ZefJIMm2/Pv6q/7Mnoq
         oeKSxmgmPQ5eKVVLcpGpZS4fEOlx+ievft++4uESsNYQhyLlqh1+ajQZRGI0ENmoh7qv
         SGLhY40YpKBbn7A8LQ3cNj/GVpr1U2SLPoJebJRtCNbItuEVi8vDko8g7QX060+W9HZo
         PbZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055342; x=1796660142;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bcgU1K5h8FMINZzqP1iKvgXMQQEoPQCQlEBTJJ0wJB0=;
        b=IWy1YRlnTl/J2CNFGu6FN5A0PvWpW5021YnOD1QhXKnY+a45+eZpBR6bql45eWW1A3
         DTtNoLThkA32RMEU7JJdAMBSby1J+1n0rKSr28d8a/3R6CpJ0CjQDozBaakEOhpjbbHf
         ur+8o+sjUu2SdBv5TZXw9swc4mepj5BIOyRzJ1W4C6lcAvDMk3tzCTMzuNta5WZXpt+V
         D5tgifiEc4p/PcrxwwV+NhcJK0eEHLLio6/vIN0XbrJwjx97plPP5yMQ5d/oR5XP23o4
         pA6ee70AVIA2NFyzAhp6HD7TOL63w/JrugsbyVqsDQuItE4d36pQcdPmse4tA/eTfe++
         x4YQ==
X-Forwarded-Encrypted: i=1; AL+hErEcXayHedt5mUs3hv10H6k9t1HTa2KDxK3KqmCMCtirYaMlbkA+7qMdMbRT7jPX/qLUlJNI+oZH0zs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kSkZ3hMUikji57yip6qBmiqyPJR8u+QxFYzrbHWHDgrNh6Jto
	btSZbR4Ngz0xxwcvbZJyd9cekbb566g/FGuA/4yVz3skHznPu75KUd8HZxHEhHTB6XVpbVAXiPD
	H9sU1GiDtVHEXyx9nuAP9rEUKa9OPDKL4hj061uEnQYqFDh9++AaaWvjZhXO30SuhAyAkPhcr7u
	Ww2Cu5Az2NnI9G/qJR7/WTyWOUr8kQOH1BsqrIKCfjCksJpA==
X-Gm-Gg: AZFdTZdzFrZQ3MeLY213TP+m+tCCFkWp7Je6zS5qocPNBk/Fo26suwBhWy7m5y5kwhe
	M6DhEfzvl2zI0xVdFn7gg7c7didzO8AbJkDf1mDr0Dz/zW4sd+gnU7ZFeA9m++L/mqs10/fKflB
	QPS1ZwrtEYU4IdHmHTeo+tM0i2lt101E9jjiVcHFeOsfjfJpRPO+UBborFUA==
X-Received: by 2002:a17:902:cf0b:b0:2df:3b0c:a6a5 with SMTP id d9443c01a7336-2f03ef594cdmr319382025ad.9.1796055341916;
        Mon, 30 Nov 2026 08:15:41 -0800 (PST)
X-Received: by 2002:a17:902:cf0b:b0:2df:3b0c:a6a5 with SMTP id
 d9443c01a7336-2f03ef594cdmr319381675ad.9.1796055341411; Mon, 30 Nov 2026
 08:15:41 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117020730.20204-1-luoyifan@cmss.chinamobile.com>
In-Reply-To: <20261117020730.20204-1-luoyifan@cmss.chinamobile.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:29 +0100
X-Gm-Features: Aa3M54om8LjE4Ff_mc-mFZ0mh8Czpv7B1Q5UFHMOqwPU4LcEI0PzZK75KB7-XCs
Message-ID: <CAPx+jO8ugQcJYEpnhj7_zFEXrDFsLfgAPHr-hgxZy1tiEm_-sg@mail.gmail.com>
Subject: Re: [PATCH] mmc: mvsdio: handle clk_prepare_enable() failure in probe
To: Luo Yifan <luoyifan@cmss.chinamobile.com>
Cc: Nicolas Pitre <nico@fluxnic.net>, linux-mmc@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: RUIIHx8JJpSKGOY9DJnAUlMt2A6mDW7E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX6q3AbM4HWGZS
 4kZAPDjl/PfVPLsu2JBPo72ZiWCIwpNEPS52Uhh1c4eObCoOoB5RX3GdiDvzk6bSNWC0A7RzJen
 8haOeKFl9xhpyra/4c13NF3CSrh1D9o=
X-Proofpoint-GUID: RUIIHx8JJpSKGOY9DJnAUlMt2A6mDW7E
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0da12f cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=R5C9hjxsAAAA:8 a=jh1R9ahnlbGFM0dZ9tMA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfXzwgBqfRPU+Pf
 oEPZFmGCfqe/caPBTGjs6g8eNHsl/cjqeKrCJ4MGhukirQxF3svyVTG4c2GG/VnA+TrC1gmIKIo
 QkyL5RHYHJ1MYQD25g9JwXgWmMLSnaxDn54ynRajFNQPL7oTfr1wKyRHo6IPbUog5NVJA0VnCby
 m+ERsnf8yjgowu4n15Fh72ZW8Jp3mGuTWPx28/GhB1nT2Ayw3H7FG3U1sSjdCRvzxw80qYaVdLe
 sSBegULLGFKBHx3IAZnLRoGwByNyqINKhe/THxuOvINkRbNEyqXQXC3macIWVntsCB/jEsIsB2t
 f9PFo9s9H7Js66PqpdyVT9q4ONFov3lMwNBxH2qWKAMbIgwRjDWIZhF3oOdJzmYnnhb0PtVajkB
 A+XVZEEUrE8Pd+mmI8jaPEVJKscTlqYOryc/emnFX3DheQhCFWpz6QoBjkD2wLsjJgGnVsPXO/N
 8Ukhwh5+7WvAve/KUCg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064

On Tue, Nov 17, 2026 at 3:07=E2=80=AFAM Luo Yifan <luoyifan@cmss.chinamobil=
e.com> wrote:
>
> mvsdio_probe() ignores the return value of clk_prepare_enable() and keeps
> programming the controller, including reading the clock rate and touching
> the registers, with the clock possibly off.
>
> Return the error.  The cleanup label and the remove callback already
> disable the clock, so no extra unwinding is needed before this point.
>
> Signed-off-by: Luo Yifan <luoyifan@cmss.chinamobile.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/host/mvsdio.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/mvsdio.c b/drivers/mmc/host/mvsdio.c
> index 7d86426c60..6870b7708d 100644
> --- a/drivers/mmc/host/mvsdio.c
> +++ b/drivers/mmc/host/mvsdio.c
> @@ -725,7 +725,9 @@ static int mvsd_probe(struct platform_device *pdev)
>         if (IS_ERR(host->clk))
>                 return dev_err_probe(&pdev->dev, -EINVAL, "no clock assoc=
iated\n");
>
> -       clk_prepare_enable(host->clk);
> +       ret =3D clk_prepare_enable(host->clk);
> +       if (ret)
> +               return ret;
>
>         mmc->ops =3D &mvsd_ops;
>
> --
> 2.24.4
>
>
>
