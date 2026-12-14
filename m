Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265066;
	b=Sqg4dbSL7atTQqXEuhh6nkvB9PiXKACJI/QpTPrSYwnrWPTwO3PtKtY4DJ4ggRSHaz9H
	 dASUSZqzXMF/YrakMltuCgSUNht2mPvK/DbcTJ+81Ha9agtpbwBCgI4lQzmtscgdWp1kh
	 eF99BfcV/opCFtiQfE2ek7smfxVDpwhFNjwtVmzO2KUlCHS6lASZleKGR7K2kmYPnEMtl
	 wWBmEMggOBNk3l55uKjx8FrFqAz47tHN7b16NgypXluju6VrIELhm6t92xzu3Syg+DcDR
	 wOJdkSZbkt6tLipb7H0+ljw1bxkqS1gld80OhnHMW8C/latJXIXY3T/p7RojohliWAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HLZ/uKvJSRk5ekpNwUgPsFSB6fORRGCAA7PWyprIrgk=;
	b=gaArQKeGo/CsVjpaGhqeOE3QIrLFElycyPjxmxlp8IRXkVzub81jZKZlZmDbhgxoZZTb
	 v410RCwtVjRH+JJq6ua6wiYvx/u42AVZse4kWkD0vY2liN0iIJL0EAcSFW1zXWq7cRYXQ
	 5tHkhP4VY5gpg41Drv+gp8Trle5+E1L2og5+pnfvFpyPC9jTi2ZcRcrbBh7Eo5ziEAlxr
	 v/Srlsc7rPfr0Q5ZJwklVFZ8iPqDkvafImsXL3Ag6IgpPePvlmzs9epz5UMQk5DAfjZnT
	 5pJnYNgw3TNrn1y4v1xSuBBaiZgixs+0GeLhL745biYhIbGFDiac4+5eaRsWMN9o7Nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mALNnqRo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RxhLLm53;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54ADA606A32C
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54ADA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mALNnqRo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RxhLLm53
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGB9fW396755
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HLZ/uKvJSRk5ekpNwUgPsFSB6fORRGCAA7PWyprIrgk=; b=mALNnqRo2PsiSqsd
	0t5Hjbm49hz/8vs42dUNJlDkfTCp/XivuM3K+1JV0IlY7BTV7AxApdyH2FXb5aHs
	Nh0OkeNNU66WHTwzUKvfbyaMWZ0SP87E+6XKyI54t7pvv+MO9+sxkt4wktq6F2Xw
	URtCjgQHmESO/mYzqqmazK7rWQP7Psg7r2QyZMuZ56bOFw6Ga3Uk3PTgupM8qo2f
	Lj5+ysvcXee8qCkOX1vTMfQqxop0xRjjv/3BE2khejIvlOC18IvQRIqZ2mlMr7f0
	JDRdGb5M8DnA8vL8UocL6+ZGnp4MjJjRkc9pkkCZeM4Ze07FwE4XnwjwCGSRKWIK
	cTFOqA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegchddj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:44 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso2220989b3a.0
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 08:17:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265064; cv=none;
        d=google.com; s=arc-20260327;
        b=lWBfPzrqr4x/8MqzJ9aHMLHoJLWmEWUMTHzWHggGbnlgkccu9Pk0lt/bVHPQj7tiPI
         hrASVqn6/DTdsf7xjL0LTOMyjp3HSJ81g83yIGlzSe1044PXS3jUuCcAnBRiBqcLr1xK
         LuH62V9WBetWpJUwiFackgCRrVq97L+gYE6JlypCZirxvV8rm3TNVYfrl3VdXwmN6EJN
         fLV7G3nC5Xp0tlBSHTy42L9uTMCsHlbSkqsiz3wPteaC9Ii/j5B3RAEzeageCpTS+Qz8
         pO4ThVKQio+WXDUZU6RLa9cCxo1iQI0a8FgF30kLNGNcOhhJzJakr6iGccvgNUdG2LNN
         qwGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HLZ/uKvJSRk5ekpNwUgPsFSB6fORRGCAA7PWyprIrgk=;
        fh=98qE2RxyVOUD+SOIXEAtEmCtcxPBM7wziQi6wF3zGFc=;
        b=ok0/DAuMxxvXtG4B7dvMxzeEc4lUeInz1foKq6wvpxgbOiphEdFRfp9tYzoJz0tgVj
         /Zl/rO/92MKXxtT2Dphj1G5gqOCMaI+n/4mX+cRABg1ZQ6eS8e0Y54X8ETCWsUM5tYH3
         gaz7qo0/nB/20c1G6MemDy+Fkk7u1C9jgGKPaXbyxtIAIv5Wz32Wlmi15HvBTH8TOJf2
         DEGTW0Rumo51JWnav86xpechnjhashQ3vqu3W/A1avBQ6qfgR5Y0V6oAkXoXb3hm6S6H
         iZmzqGed9gX4Tg1g+oE4U2v76/nih+bYxLu/pE6pVMRdWkS596gQKQpVOtjlGWZw40RM
         6pUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265064; x=1797869864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HLZ/uKvJSRk5ekpNwUgPsFSB6fORRGCAA7PWyprIrgk=;
        b=RxhLLm53lRuOMpwpnQYUKTlMKgwFEDN+1/bJSDhVEwoIMGYwyRMQnPANTF/lc2mE0b
         TAGx724MlUxZgesCT5e1ovW7LSXhFAt9hKxx24rqqKVsYFgLiB+PjoEhn2CRfWIJVH9j
         t7P76wAr1xwV6lz89dy9HEf9N2y0ARK62W4m+vuC4Ozquk3Xue3HlAvOb9o8+Kkexf0d
         VvJPeC34ZKSfGWCNhulH0QURI5q1Kf5wGV0hdo/NgCZIPQ/Fz0yKizKJ4th7JOrWBja1
         XBW6T0aAj4GlOoj2SrO3dQI+3/F4ZPWJXc/n+moHj6XH53wCzlPDoqX3iLZHTn2xxVMs
         b+WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265064; x=1797869864;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HLZ/uKvJSRk5ekpNwUgPsFSB6fORRGCAA7PWyprIrgk=;
        b=VJu+mLx956FQOtnlsCeooTKEAGy1saKdf2t3MwlSzepJIDUWtdlZlYEmZULQknNEll
         G1GFH6OmVG5hdGw+U3XzCtPc9qKShc52CAGpNv0YDGVrYHm5llkat5Ama7E1P2fCd9le
         tyh4LIgl5xRxCx/kSx760g2IxzG1VBMz0T6mVWLjO0hfnxz8oO7kc+KNp+CmAgkdlyv8
         1yxS3W6XSP18W2TeWLfT+KlX2O/+edXXnf62s2K3yHsB95ZylthvvSFrrnnmaHXGLuFP
         2ChfxlZ2hVQTX994JanwIAhO5A00Rl1RnSwU6xfEP4817qh9eK1tDISWYG849HXEVvfx
         UpXA==
X-Forwarded-Encrypted: i=1; AL+hErFc9uGGz/miO/5dg+m5lz09xMRACIFI6eQ60T0EZJ4tpj83JWJF1biwnrAkK1uQV1JAL5AACu6COWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWo96lGQtgCjDPYvSNk6FvYFGFN84K53zxcGbpzXotBxtRtLoL
	9ywM+QcJRdYyHVBGal6bYIeA1WYK/Q2R340YBv9N/0AluO7WXZ9xGQvD+AMxL11SsFEvP8S9Zdd
	8WoYNJiPwWOMH8KHaYOiFmeMe9nTYZquX59hDUIZU6Bdwi5gtpbdjSrYzPv/t2mFTfXfM9MM7wh
	X9DTBDjkp6kxAj9nk6wwExKnQGoQbkOBAjg/zBdA==
X-Gm-Gg: AZFdTZfxFo7Lk86o2S6cfBmL9fPOzDgEZ74/rrf3wnPe4jBTP+YS28bYKrFyZ62BsGr
	bh1Pj0hmdx7MU5iVXsuHxzzQDJOJk/AR+6Y+rO8LLDAffDgQyzD4ek7EXw9JApqS1P/4DLoruIQ
	EePhoNsF6P+QLzy8zrHveWlXwtT+7MsrhXPa/6OaqMTqbhWh/Olz1iqc4YJzkLbmnnn7xU
X-Received: by 2002:a05:6a00:4205:b0:8e0:c5fa:cd1 with SMTP id d2e1a72fcca58-8e9848e7187mr5327222b3a.57.1797265063558;
        Mon, 14 Dec 2026 08:17:43 -0800 (PST)
X-Received: by 2002:a05:6a00:4205:b0:8e0:c5fa:cd1 with SMTP id
 d2e1a72fcca58-8e9848e7187mr5327198b3a.57.1797265063052; Mon, 14 Dec 2026
 08:17:43 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125014043.258-1-laixiangwu@cmss.chinamobile.com>
In-Reply-To: <20261125014043.258-1-laixiangwu@cmss.chinamobile.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:31 +0100
X-Gm-Features: Aa3M54pxkD_Q0hMMILOfaAk8_dGcGSkqyudauh1MtqKw5Mp-Umk99TCBZSrgCOg
Message-ID: <CAPx+jO9rRJ80gH+8CjE=K7HwnBWKJv+kQUsLQ=_vDODqOLYnXg@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-acpi: Fix free_irq() of a never requested IRQ
To: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
Cc: adrian.hunter@intel.com, ulfh@kernel.org, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 1RREGhvuLwusxhNTQzBdLJPUsqd1O6Oc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXwei8EoOaJ3SI
 DMJfbpcyXADbbDAQ8VdT2o5EBmtEEirZhxGedcwa6GYV2Y52jNOF+KF4Gga3J+vMN9vAasuXeIX
 kRmRDxjlBftiKpfWQQQnSybDbv4tyvcA4DXd4xdXUkkvYzF4sZt11ITKcCQz7yEQeRHrBPtNTIR
 sSTFxlm69bYsAzGgTCP553qBeNz1i407lYA7zH+TprtLw923CJBAON6Ig1C+da+PHNR0q82reUp
 GOdkuPYf/L0cvhyntkrcwDYV9zbVD4+NGKQkkl3q8RLHmz+RkqKLpkx1+HvupLJVnPN6PBAu9MM
 GOqMsA4VJ3L/sw8HkXORV7fKONSCENnfAnEBQS2c85+qzj2xMDJJh5fAWR0v5nRrmh2F4c3VP4K
 D0Ga4v1dPl2ILpjgwrD3XaZlgNbCdZcomrHVhUQy8ZrSXsUbvv22aN5gql5dNYNteji0ZXxAjFc
 zE3C27V0arLTzpDzuXA==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b2016a8 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=R5C9hjxsAAAA:8 a=QyXUC8HyAAAA:8
 a=w8S5LctCkZGcI-0AyP4A:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: 1RREGhvuLwusxhNTQzBdLJPUsqd1O6Oc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXwGGX1TSNQHug
 BenNJAa11eQYkf7egqkw15rN+O3I63wDq+g6wKQ273miA/z7609jLGikvhG+DRJtyGtYoRFfgqv
 5pFeljrF9uWtxgduEzw5iWdeDLZ6Pms=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140064

On Wed, Nov 25, 2026 at 2:41=E2=80=AFAM Xiangwu Lai
<laixiangwu@cmss.chinamobile.com> wrote:
>
> qcom_probe_slot() stores the IRQ number from platform_get_irq() in
> *irq and requests it afterwards.  When request_threaded_irq() fails,
> sdhci_acpi_probe() already jumps to the error path that calls
> qcom_free_slot(), but *irq still holds the positive IRQ number, so
> the (*irq < 0) guard in qcom_free_slot() does not catch it and
> free_irq() is called for an IRQ that was never requested, resulting
> in a "Trying to free already-free IRQ" warning.
>
> Reset *irq to the -EINVAL sentinel when the request fails, so
> qcom_free_slot() skips the free_irq() as intended.
>
> Fixes: 96ccb858093d ("sdhci: acpi: add qcom sdhci host reset quirk fix")
> Acked-by: Adrian Hunter <adrian.hunter@intel.com>
> Signed-off-by: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
> Changes in v2:
>
> - Fix the Signed-off-by line to match the sender name. The SoB text
>   was left over from an older commit and was not regenerated when the
>   author name was updated. No functional change.
>
> Link: https://lore.kernel.org/r/20261110070032.1387-1-laixiangwu@cmss.chi=
namobile.com/
>
>  drivers/mmc/host/sdhci-acpi.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/sdhci-acpi.c b/drivers/mmc/host/sdhci-acpi.=
c
> index 84c705460..85705d2eb 100644
> --- a/drivers/mmc/host/sdhci-acpi.c
> +++ b/drivers/mmc/host/sdhci-acpi.c
> @@ -412,6 +412,7 @@ static int qcom_probe_slot(struct platform_device *pd=
ev, struct acpi_device *ade
>         struct sdhci_acpi_host *c =3D platform_get_drvdata(pdev);
>         struct sdhci_host *host =3D c->host;
>         int *irq =3D sdhci_acpi_priv(c);
> +       int ret;
>
>         *irq =3D -EINVAL;
>
> @@ -422,9 +423,13 @@ static int qcom_probe_slot(struct platform_device *p=
dev, struct acpi_device *ade
>         if (*irq < 0)
>                 return 0;
>
> -       return request_threaded_irq(*irq, NULL, sdhci_acpi_qcom_handler,
> +       ret =3D request_threaded_irq(*irq, NULL, sdhci_acpi_qcom_handler,
>                                     IRQF_ONESHOT | IRQF_TRIGGER_HIGH,
>                                     "sdhci_qcom", host);
> +       if (ret)
> +               *irq =3D -EINVAL;
> +
> +       return ret;
>  }
>
>  static int qcom_free_slot(struct platform_device *pdev)
> --
> 2.50.1.windows.1
>
>
>
