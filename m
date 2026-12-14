Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265078;
	b=2JKlfZ6w4DxD1AJb/dgg1Kiu0Oz0oHSEqu9KBfEckbXL64Pe2E/cJZNHz4Bd3W+eO+C7
	 EBDDD/uP3LSWellWxA+1OgKQIYeBK2g8sFDKHgz/TGyXzyEt0farZ2tKxY0ee4rXpk/Ki
	 rRCiTararauo30x6DTEB0IJ128WXRXEjqMyQud3SFvXgYKBI7o7eoMcxw3eGrdh1PZG7O
	 WlRBtL/KmKf8xasHDxqVCo2ToZZPyn9pwCdduohKyaU/XLzXPyaQx2CuDgmVjXrCDOywR
	 1aBRpmq8PVqDgNac5A6rlIFAyr7bVOGCJjLFQN/nzq2w3UT2K76HYNuNHO4slj3Qu9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265078;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8rrFWisSwV6/jOsCJKgsyaNYgOwmNdIYlszao8j5qlI=;
	b=PbLxmE0b10xj2K2lNwC65Rxxi5VQy1YlzUlQTntQeaW05jwNMk7P2jmhCbJinyo7PMwO
	 mhUUlMQRvGKMyVsG+807iopBtmPxxs43F4YVIEjKEvUPTYWGl2O1gw3RRR3FpHXyfpbaa
	 Ru6NTlyRotUqy9T7mg28FE9jRU07jyeSuUQaLGrSLM46pyISzzp8ZLhO+QVoUFBNPeRed
	 l9oueFchILMUB9zsMxLe1Kebfuv5bvuh7WofumsGXfM2bjkMNA7GsNILNYqxG61YCmkTQ
	 99gagg0KLCZfF9B6xB1hkQeQrSLrr4eaOsl41o3Z67EzC2yxgTdUoqgE1ScTrZKHDqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUw1wBfs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VdhVovIw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9122606A32F
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9122606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUw1wBfs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VdhVovIw
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAwcS1464902
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8rrFWisSwV6/jOsCJKgsyaNYgOwmNdIYlszao8j5qlI=; b=QUw1wBfsD7c05Zgy
	sHE7U9OV0YelO67Ref9PiveBwAURZw7Y7Oc4dwKE7DjLJQJMvlNnwb3Hy8yVN1y7
	4N/pKTuIUuhkQTiQoC8VAwqgSUP0Bz/OuKgcAGwdWwP0OZVM1lrs4mEwIH/lxnja
	Q+13IHXt9nHX/Vs1eLadGaws0acZkNMKzySyBESEOc88df5hEB02BgC90Ev/rDxz
	kJSe96JVxWlY0IyECxvRr1Kuom0REiaVzlLmfvts2fQCyAWiFAIHGgOdfasZI3pc
	pUQuygXB6cXUo6JBexXD7wIdyC9/5O1itzknmp3W6WeGph54pekilUIlBU5Jx1Kf
	6hIKiw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxphtf6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:56 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso2793128a91.3
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 08:17:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265076; cv=none;
        d=google.com; s=arc-20260327;
        b=F71ghFwyynblQslqUYQ+LRgQOf+cHzG0qQVOuaI5iJ6FlSQ7xi7j/CdU7xhPcFOKsO
         s10uBsyJm7Otv1eSYYLMYGRuBKS8HiXsCin59nQqeo5wuSyOI4MyyYz0iM1VaLolOVkS
         ty5FnMOpKIClX09xn69e/9wBw1O0MsWEc83I495Jk4DAym5a6Om6GPfscMB4IBTnt10B
         JOjtoOcZ4H6AJ4zmhJP/jg+QCUT6RdZ1OCSev88aqSz0hqDLyQYXDIULrqD2EYs8dt8J
         oAtJ2WqKXDyE4APiWSa3RECcSOVf1wufIDDnWYMxtXcVgM3sfZwyAsDu0xFIbLudqRgp
         e/2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8rrFWisSwV6/jOsCJKgsyaNYgOwmNdIYlszao8j5qlI=;
        fh=I/YLk7TTMWpIu9PcYMshcGn825rWleZl86RPjrP7PmA=;
        b=b5v7SuyudLbj6aU4EeKp6c82bQzWAZq3Y7l+ZGGhD7YKFRJt1/UgoFwKFBaDIaZoPw
         5HzM+zUjascEhCxoZmtSBledU68ZkDT0pGoDFMGw+2+LEKW/IvcnXbdXc938UigGwn71
         ePZESqb2lso4ESqADIkqS7KcB4SVk+PJ8kGNNV/e8nXhOenhR2XL1Fq0j90LjJKst2FZ
         R7reIkTfUeqihSjCJYvA4MkTvcEq3QeUwx8dR5PU7KK079xhWbQf6OwZ2qYZWM1IHYMT
         k/0hDeoV+gJNbMzCEA5AqlicP/zaYDkC1SC4AJYejPxUYYxpuqlOSFQxrktvPMQCuTiH
         ZEGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265076; x=1797869876; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8rrFWisSwV6/jOsCJKgsyaNYgOwmNdIYlszao8j5qlI=;
        b=VdhVovIwIvn2RjoWHHcKU+STjweGjmfv/XhYAoRPY8cp1qITwU/PX5Boo0Zi86Rp6u
         0NpNMimz9xh+INi3vqq5z+L+fbPgF509nLdQdubJW2KyS1mTQGQCYSXh1ynTUkueejeq
         ELqA+FWGGpizORDeMKEgzGT1Y/zapWVBbEB0MeqVOwPQu1higIz9SzSlrJ5Q+zuxyIKJ
         ke+F5tyC5mhJXLQjFB28xagBdkEXjGI98ZiVQcAKXI5ItviBMdMeJIyrNjhumyw1bT4N
         LemrgUoGXXZ8/UxnGaM0eGfmD8fhZqb5I76Xy2DCZhcZ0qz1jkGTM6MR0QiX8WxBS8Wn
         fGZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265076; x=1797869876;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8rrFWisSwV6/jOsCJKgsyaNYgOwmNdIYlszao8j5qlI=;
        b=DuzJVH96ckvkrvDtcEybXRgqyokfj/hW0I3dciI0scWIEIAEQd4aOMAcNCn6Mqgi5m
         EpNQn4Sc91RMsgGcAwvQ3tExmgrv6zrFwHZKA084uLn5Uwm7BKI1y5hBSb+Vde7kjmO5
         Ugc0wVmpqGblb8VC1tzWF9pKLtfccO2B7cpIYiIvXMzBwYX4cn8IPyimDA7B5E2Bc8cm
         5h7FcnwJRzscWec2utZdryVcl2iVEOV/JKJW0UWLHDIHArXA5iWVyvNEuDOHvqu7iDL2
         8enBh0tOobbJPMPZzOJfDQ82SqGRM+hziI2GilQpzmqC+pgRs6BZ09WySXKUpWhKZSRN
         wb3w==
X-Forwarded-Encrypted: i=1; AL+hErEy690wmQeRFXmz0l4US9cDOGDjGxKr3IEvYdBk53IFWii3yvpiX/+eurl0LPuPn9KYfCb9rMXmuDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwwpBsCsSLS5Y74FCbLaNFs4zsHjYYR48MjtVcXkSnOWLKz+fW
	Tj/5NyP7TiMWD+TweiPSN+2Br4kxzvqz+o7hvyUKSufEkr31toadLsTHIKeUFa55gghF3/QGA+6
	Uau05unAyymYk4YVsJOcHkOfTbwjhis2Snf8gRfkbh3Ksd9n7yxdZ2fZq0OeH3wqZY+KIrC0YHI
	i9SJeYXDcXlDF0i/AgFmqbwjEZ9h7enga6v9Upjw==
X-Gm-Gg: AZFdTZe3NA1VP02FhnmwjpL1rolRRfRyP9BUWIuczYMRxmw0anwgEMhHxIfOpbgVVmw
	hb4ft2vtou86Ygjd2M6eoGT12Lx2haZBvPvpDr3XoW0jSwp1qa5UiDiZom9w/YmgYywtPNjRiWj
	ii6V50k2981KDnoPw3NMudCbBhIC00iYIUfmfavpnbhVTva4Hl2zMsIxHqSUg+JPMOdtSV
X-Received: by 2002:a17:90b:3f4c:b0:3a7:b260:9ced with SMTP id 98e67ed59e1d1-3b8ea012902mr5097168a91.58.1797265075699;
        Mon, 14 Dec 2026 08:17:55 -0800 (PST)
X-Received: by 2002:a17:90b:3f4c:b0:3a7:b260:9ced with SMTP id
 98e67ed59e1d1-3b8ea012902mr5097141a91.58.1797265075143; Mon, 14 Dec 2026
 08:17:55 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126182944.3136900-1-jernej.skrabec@gmail.com>
In-Reply-To: <20261126182944.3136900-1-jernej.skrabec@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:41 +0100
X-Gm-Features: Aa3M54qVp9gz1ahecVg6fWqqlKYUC77iZwxPItqyMAnXRz9QdGQlSi4-O8-v2lU
Message-ID: <CAPx+jO8F3Xb2uK_R-DGaZWtPXTxdsNwjepXoeEzn8r5fmZB3=A@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] mmc: sunxi: preparation for A523 UHS support
To: Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
        Samuel Holland <samuel@sholland.org>,
        Andre Przywara <andre.przywara@arm.com>,
        Anfernee Cao <anferneemelokc5@gmail.com>, linux-mmc@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXx88AX/jIzXGw
 fumH8Fq+iHrszZEn3mr3d62/o4qnUPx9N9OMAe71iy/nmMNMPLtObsRDXxLNNeiIGxWJsqqtDMp
 eo+UXhjTnRMbABiFCIbiNFn4f6b20kVWOXySqVq9eawxW6ePzSQYIFxtozUEMFE8akkHlOpcJA4
 DKlYDcTJtuSvw4+5taeAjpQK4yNG3WIwrQ1bENTwqcX1jWuzQ4Ui44bpwCwYN16x6w19LEHno/P
 LcC7NZJONgf+lnaHtj7yTSU9vJh89EKwex2WzVLztZH0N35eGmGFTsx3JV+5yRLxzysL2GnZr9C
 7kQZLW3vb660VxXYMLoiVOsUkusKE6Ww3lm+2LsNa0JITkiLL03Otk93OtY13AlRMbxxhubmqBq
 YaCf4lgDa6DdW2KEqWaFbNVjdEHTlwxjMdY+sHnlU6AWw95ADOeK15qCxbS+srCarLusCiTQ+8E
 hvYhvSd4bhtAY4yv7hw==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b2016b4 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=V8I_DPxh-XBV8yLgCisA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: D-bIQHcz7QGFDJK7lMtpH03nYCmr6GxG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXyhRqsLnfIrfT
 5ulsl8Cx4l37TUZx75xkeEk2stm0A6DYQph2ja4OKVl/WyM9od5DCZ3nhFRXE+ycpMVz1aDsNI3
 ygnSxdzSp52pHTo1accIcKcRXJdYj64=
X-Proofpoint-GUID: D-bIQHcz7QGFDJK7lMtpH03nYCmr6GxG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140064

On Thu, Nov 26, 2026 at 7:30=E2=80=AFPM Jernej Skrabec <jernej.skrabec@gmai=
l.com> wrote:
>
> This series paves the way for SD card UHS-I support on the A523, which
> will follow in a later series together with the A523 clock phases,
> delay-chain tuning and the PF bank supply switch.
>
> It improves the DMA setup and error reporting, which the UHS-I work
> builds upon: a DMA mask matching the shifted IDMA addresses, IDMA
> descriptors built from the mapped DMA segments as the DMA API requires,
> and CRC errors reported as -EILSEQ instead of -ETIMEDOUT, so the MMC
> core can request retuning.
>
> Tested on H3, H6 and H616 SoCs, on multiple boards, including Tanix TX6
> and OrangePi Plus2E.
>
> Changes in v2:
> - dropped patch 1, applied to mmc fixes
> - rebased on mmc next, which now contains the probe error path fix
>   the DMA mask patch depended on
> - Link to v1: https://lore.kernel.org/r/20261103183030.81078-1-jernej.skr=
abec@gmail.com
>
> Best regards,
> Jernej
>
> Jernej Skrabec (3):
>   mmc: sunxi: Set the IDMA DMA mask
>   mmc: sunxi: Build IDMA descriptors from mapped SG list
>   mmc: sunxi: Distinguish CRC and timeout errors
>
>  drivers/mmc/host/sunxi-mmc.c | 116 +++++++++++++++++++++++------------
>  1 file changed, 77 insertions(+), 39 deletions(-)
>
>
> base-commit: 299ac25f5af7cbba27d80e4eaa8f9c703c96b2dc
> --
> 2.43.0
>

The series applied for next, thanks!

Kind regards
Uffe
