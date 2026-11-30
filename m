Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055307;
	b=WImb3O9l7gCYldJr12Rv/v+IkP828nXkfTeKCdIvCia5KoHNv/5EktzZqmuTrN/IKK1N
	 iWCK/e9G+qZHpFztpCgDLUDSJM97CfrQMrMk8UyhNtAhqz+fse5UyGSqq27NJVPJsNIr6
	 aqE6P8Grzg1nh6RJbIsJ8QZCxZXVCYjIMd3hEsCBGiqxccbq5SfihxCf4+qZfYTFxtvtW
	 WsFL2Ur382iN4geTzSfDi4+P0+6YohanT2dlFODrWUI2HfytzXhoxCQ4bcyPsRlrcKIuK
	 /y3YfT8k70dBUEcpll306a2cBuLVsz78m7qWYeHCDOGlU+2xhp07Ciit3bjcJTI4cRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055307;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bLcZN0XRWKz6E1/hLq4F8VcM5R4qHq12w18aNefs4m4=;
	b=pLNpzD7ktLKU2pK1resZjiNKdd1toVi8iSY1vbE1Amh4yZ4UdmX8q0MNfWHreuhJ0/Bv
	 DQLBBrDiWJWTAQa2NnrxkD8V8068ZdwilavKRYoCB1M3ShVvhx7aN57ZCNdD5bwSNAdoB
	 yuOy/zlXV+oB8iuEFXKfeWsdqz7zq/gyE5WNQT2yitUSJhO2baFSBnxvuA2ZF18JwIqrZ
	 XSQETM0ow54PiRrLZLBr7L1v4RwX8ZooHS3gTiYdKqOzyC9+ghHilf2/z9v9pdwhAAae3
	 2PkVUXMTL/aFYOcdT5oPNI3AkDcZ0HozUfYibYy1y9AgzxCaGd1dSKD5YyMVai6yasw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hb15ZMVq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="MU/E3YXV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DAF606A320
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57DAF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hb15ZMVq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MU/E3YXV
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjrdl3116114
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bLcZN0XRWKz6E1/hLq4F8VcM5R4qHq12w18aNefs4m4=; b=Hb15ZMVqYqVLmkiz
	IHDZ6czt2kcPTRnFtNNGfgVk89vZ71n3x7NCBnB2lnsHvJqUMlyqmEo18PGdC89C
	pFStyBJK8i2cqDnLOcrejujQfO9HyzJ1WB4kuB5WtRWxDemAPIytG+CWmwPGjQz5
	W6TJA9imb23nbUCCxO9+2cd3f6Me5tJ9jnKU2VCQsDjTjmrYXlAWnUwj9SxNXMQm
	VVJF9KnO6lh6lTw7W8ILrRmCkJjE6QzyT1qGB0JLABDF5PIbuLNrT6YaGAcffK3R
	05U+QH7p4Py+wnb2KLLhufARTMpLsVygHUUEs4V5yjZ6z4PJ/3A8rtaoQe0HaUPT
	FwvLDQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndsvsp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:06 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd652c0385bso7646564a12.2
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 08:15:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055306; cv=none;
        d=google.com; s=arc-20260327;
        b=U3GggVrCSwqdx3pJXyvMK21/UWifFuAt4UNhVY4TdlhhlwmydRALih9GjrH0ZxGNY+
         Ln8j7GZqk2UqLysBum+mMueZFDYGOX6jtKWSh/9H903zTQntvE+jm3hS8b9m6iJoi1Dr
         yI6jDN1bp8IxMRfqsRgdyzmYaje8GU47qeQsWG6cvt4+yDQl07Qq+Wm43yxLoj7Tprvy
         cynQ/8sxvelHleYN4b7Qzrt418wkmqiRV03amlCe1GCHbvbtIIxeXeMUUCwnNFIvZFXz
         mBt6qNdhkwKsch+S5Yf5JzG8VCM1o9q0Qy0DXnlsf/z+mA1t6il+A7pjCRn2JZQGgBTe
         UZxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bLcZN0XRWKz6E1/hLq4F8VcM5R4qHq12w18aNefs4m4=;
        fh=DEOex31a32Qj0Zm3tVobyqtQo0u536WjpGQwCsXk1c4=;
        b=kJrYVG9rNtRoHTO5CetOu9wZ8gxaEoHn8HTcY+mZPXEiTZJU27SEuQ2Gxpv0zEnh/t
         dGQMJuKJNZ0IIb04Hmq2UNBA0Ze43BkyQRBp2bg6lP6zrID5zOkfP/Ce14igjT3dB442
         UO1Xw2P8slYxf+t9mZ4evNtvryySMSdUR+aw1OWa4WxmSE5EE5500IEN4kPor4Xot0GQ
         fn0Viw+1+8PHqpGYGL9mUhhfEJaeitlGSW+j8xsUzF9sZKP/kwwWaXdSlxMu7u2zaBRs
         66Xxz75/xSh9yzD0gl1VEYHdyL/w6sA8jpBnnC/FjBvZ3FJlhYink2269QrilQZtekQ2
         G4vQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055306; x=1796660106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bLcZN0XRWKz6E1/hLq4F8VcM5R4qHq12w18aNefs4m4=;
        b=MU/E3YXVf7bU0FNhdcd3CgBo05vMY+KdFWXS4GRJBF39pSyBu/KSnnNm7cD7+uXfmJ
         1B/CgLrevw/+Vc1LwayM9pzwvCGGRFN9Cw79IUGZyfAIL1qMyIHaucOrUFwu9B/Gz2GS
         b9O+XbSTKO8A1+r9M5gyfnjOtR4af3TnsTTVXI3AR7oFqoRDGU7IUW/OALfEf9uDfe8H
         XkqAt5sqVu4im4Er1NvfUo78suJI199+kB36o7gd+dnaQ/UcruqY2xbkEmh76oqAx3JW
         YETs3KKXZjVFGIt0s/GSqMeeCb5C4EFvdSK2dJZbkqYlMtMKzRKK/boYdqqgC1WyRCS1
         P3Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055306; x=1796660106;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bLcZN0XRWKz6E1/hLq4F8VcM5R4qHq12w18aNefs4m4=;
        b=OwBSC81+zeloacpfGPJGVR5HUJSJgb0UAG1j9K7qLxXaLvO40rbk3klR1vyjjFTiVC
         wEHL5Xr/ocyP+FYavwbuqXPm1EwBNcaNre0LpPhcHGfOs3WFHn1xR583k1M9g0J7qXFC
         gVDmFTHmurqW9j9D3k183ShIuzH6/CyPu4z5flooK3NZfQRPvlCFYpcZiXKYlvt01u8C
         w5NVtkm/b5F6+ITl4iGEDxvE+4TVbBmlwfeV+wg79LAG2bBokL6qp1xGRiY4RnIkpaq2
         tAd1c7nF9YqCSUa5i4+5n0J8zxq1uSmvQ4V4sBN9AwUvgZtySkznde7NwT6QiD2c99Xv
         l0GA==
X-Forwarded-Encrypted: i=1; AL+hErFxH+ivB8r3+G7lFNaOThj1UiLAXD5Gq/YPQWUBcYQ+VCgX0YR+SLupBVvZo7xiMDD21CZyUPyxaBU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OORKaOnjFy0NduAT0a5UflITPEgSkWFLB75ClA/P35RkFpnf7
	e7DuPI2lomfwLGS7xhXffaZUnX/gV44Mgs68OiwbM+FB6yedMg20bETTElMcmiaylNwMnt+quHd
	P9GWNLv19mSwW+zl5bLel0CDMBJMCxrxsusgD50+JnXc+plGAhFg4Sb+5lNYE2CYqOXcXSjYGsi
	V9BDY5OSpi8WTeLKwWj2x1ZIXwU7WpWXYS1lyztQ/QIabQGQ==
X-Gm-Gg: AZFdTZczVeA/d4DuquckXOO8PlZS/whtKVe+8TVyCDWNBxyXYGv1uOxUOwPMbLiKS3w
	GLWGoNYKecrgHSVM/FprmNumM/zUi+Lsses/jlzO3L2prCByg0FhC0Dpa4qcF3Ea2dy6B8zl63k
	EJATT1mp5+xnSTBggtRMWHEGwVJAHpdHycBvM400KtRH2auyZuhmhn0OrV/g==
X-Received: by 2002:a17:90a:e7c6:b0:3b5:a3:4423 with SMTP id 98e67ed59e1d1-3b500a34682mr17428679a91.28.1796055305511;
        Mon, 30 Nov 2026 08:15:05 -0800 (PST)
X-Received: by 2002:a17:90a:e7c6:b0:3b5:a3:4423 with SMTP id
 98e67ed59e1d1-3b500a34682mr17428646a91.28.1796055304856; Mon, 30 Nov 2026
 08:15:04 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109175441.1180468-1-lcy8047@gmail.com>
In-Reply-To: <20261109175441.1180468-1-lcy8047@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:14:53 +0100
X-Gm-Features: Aa3M54pY7_rri9IbwmngSG3i6oplthYYARKOWU22F7wMhIvAOT6c-KLb6pm9fZc
Message-ID: <CAPx+jO9AgSNJaA+wimJuxy3QdZ2gyPwt=4=-9bmdF8p3GOdPoQ@mail.gmail.com>
Subject: Re: [PATCH] memstick: core: Remove the host ID after device_del()
To: Changyul Lee <lcy8047@gmail.com>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>, Alex Dubov <oakad@yahoo.com>,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0da10a cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8 a=HEmezsGEnWkwOriNpQUA:9
 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: BIwb0vhW8eFlAHiGQ_bDHRc-Tb1H6ep5
X-Proofpoint-ORIG-GUID: BIwb0vhW8eFlAHiGQ_bDHRc-Tb1H6ep5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX/fzB/tc9xvEi
 gLrd2mC2h6aqBTTjfYgp8HadcsuPHED9vKzIUAlV5FVQ6yGZaQ6eTvmDxWtB7YsEBHz3dAi9a7C
 KeRfzV5DtVDGQf5h9puYE6mjipzFxgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX33NzDLVjWbgb
 I++yvxh3FDZ5fb1/inkHXmNYGTAHIOvTsbs82akPnN9q+mbrj0uTHAp2kmrTXRFWRP4N0lXkpSz
 uVVmjkZRMUzkZ/Hjf2vmnvsgWMyPWQwHfdNS+ZM8YKfb/oGN+gkFSs67RqpaUsF0fe0R53UXf8T
 6xCAoxkiGqjRbWBb5ZLDk3M02pb8eo2uFn5c0M8Pgp8Z5wtH4ggRKCS1fzFbZOGm5+PXgc/a5aZ
 1YSt8NlxYU77N4tL1o8GAiII9/1Pb4UMemg9EcnHrxVVod58upEc4Red/5fQHpc2+0hKDRgzfHC
 51EoF5M+2qpd29ulIvjT+XLdcZdOJPLweDjwhoJB1e1WwjWm6ifn8wc1OfL8S5nXlU+uVnuwSOl
 ZoQiR4Svi9FsgqQfYI1A/B5+mTQoZEBDwLvIjSX91XYoiIJLcL8+JQSuotxCsjzrwjOkXA/Ltwk
 7Lq8hLupNcaPXBOu8GQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300064

On Mon, Nov 9, 2026 at 6:54=E2=80=AFPM Changyul Lee <lcy8047@gmail.com> wro=
te:
>
> memstick_remove_host() removes the host ID from memstick_host_idr
> before device_del() removes the "memstick<N>" device. A host added in
> between, for example by another card reader being probed, can get the
> same ID, and its device_add() fails:
>
>   sysfs: cannot create duplicate filename '/class/memstick_host/memstick0=
'
>
> Remove the ID after device_del(), as the error path of
> memstick_add_host() already does.
>
> Fixes: baf8532a147d ("memstick: initial commit for Sony MemoryStick suppo=
rt")
> Signed-off-by: Changyul Lee <lcy8047@gmail.com>

Applied for fixes and by adding a stable tag, thanks!

Kind regards
Uffe


> ---
> Found with a static analysis tool we are developing.
>
> Reproduced in QEMU (x86_64) with a test module that runs two kthreads
> for 20 seconds. Each kthread allocates, adds, removes and frees a host
> in a loop, under its own platform device as the parent. Without this
> patch, device_add() failed with the error above 3713 to 4442 times per
> run in three runs. With it, it never failed in three runs.
> Not tested on MemoryStick hardware.
>
>  drivers/memstick/core/memstick.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/memstick/core/memstick.c b/drivers/memstick/core/mem=
stick.c
> index 0d15f48ef51d..98057ffa1bf7 100644
> --- a/drivers/memstick/core/memstick.c
> +++ b/drivers/memstick/core/memstick.c
> @@ -562,10 +562,10 @@ void memstick_remove_host(struct memstick_host *hos=
t)
>         host->set_param(host, MEMSTICK_POWER, MEMSTICK_POWER_OFF);
>         mutex_unlock(&host->lock);
>
> +       device_del(&host->dev);
>         spin_lock(&memstick_host_lock);
>         idr_remove(&memstick_host_idr, host->id);
>         spin_unlock(&memstick_host_lock);
> -       device_del(&host->dev);
>  }
>  EXPORT_SYMBOL(memstick_remove_host);
>
>
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> --
> 2.43.0
>
