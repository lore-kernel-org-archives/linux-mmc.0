Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265090;
	b=yEKjfTzdgvOciJzZKXL2I+PKicRa8NH9GcCPYlZzBSG7+vWZvzgxxz48n/khKI5lvYVg
	 kww9xf/lTZeDaxs6E/e61H5OSZedZqSzK1Zc3mmdv8p2LY725Q4XLp8h5vuEm8nB5nIS3
	 4KdIeENHRPUs5GJrNPmqu143N8YASaP7ETd0XWHJq0PrqB25di8YESiOCnehH615mUkK+
	 Gcc/y2KdTNKwr68i2giRKEOcvUG840bb7hEFbWMbdeol8LFVnr1UJlA/R9EeV1FCBdAJp
	 U2xwqS/OdJUMNN/VI5RtEoSPXrUTjm2HnstLCmzDW9QXV034c7aAFHktzbUgCJuTbfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265090;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ak6VNwRWvv9g5IcoSETOZc2B8IaAY/ueTwV7EBy3yyE=;
	b=Ef3edAjHV5L/1gd+zUXWa1BY4icCukiD8WUBkOTw5wqwvKX9nQyId5nuytAmqarwkthI
	 44OBVId6fxnS42AKb0WuwhIuiJDWyVnUUxzspmdRw48EOJTr4eeHFFeyTjPyf6F9hsjU2
	 3tZwpi+1pvxz2K+rX8gx3GT3oxkdX5/JPEJlCOodvaVRc96iGNtX8X2eFqUGb1s8aLcez
	 HobDTi6teCz1k4co9A3UgEAisRsX4Bb8qnACA0l0phVnUpBLmt5q6sCh0LHcInv0bhX+9
	 +f9cmbTl4iTWUqJqD91eqhIGoqaAIjUNfe0KyXxzt8rJweS1NqH2DspzVYlxtEUKSEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SkB7Q3B7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtNR2vcj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A882606A334
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A882606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SkB7Q3B7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtNR2vcj
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAs2Q701552
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:18:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ak6VNwRWvv9g5IcoSETOZc2B8IaAY/ueTwV7EBy3yyE=; b=SkB7Q3B7Lz+ITJx6
	p+V39MMjvE9Hm+OgCS+9BWZb6oPJPbBF0G16coGwpk2XrGNSWll1LviY9ScspbAN
	rFaUvh9DTmYe84XsMFKf44wj85sMuqf2gprVST6RoCcC2A/uBCAwDgRw6mHY5Gp9
	MpJ1Ln92BWdhlNpzShWf01sAHiqIMikqE3N7dK2bS2CvmkEfm8oOno97fPNwHIFi
	GV5S26skAmuQ99hC2LQeZvfSr2ZC6yFVS6uWra/JAjL0xkjGUnfL2Gx6X0hwHU8K
	Y3ZtkjEXSa2nxtIpd0lRJ6qbf2f9zyZ225R5333N+TQMq+me3cJM+Xf8bLtZIOCR
	Z+tbNA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2hsfv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:18:09 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb86c39250so1834562a12.2
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 08:18:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265089; cv=none;
        d=google.com; s=arc-20260327;
        b=pVjA/tcEh/+jaUUkuCMXtAmZq/1wMlalUxff1PBFP701tS4YjisEg4fuvIT4drY01H
         8T0Ba2QlGeZ7VmHq+3cdOyqVc8r05soy2C+Dam2spdDBj6k8LFPim4yfm43qyZGMOMNz
         Rhj/RDNRYZdZ/Gr8OtbvviYvqzXKXLmFnQC3ymIy/PQB7HNlbTAJGYf4gAZ740UIBT2e
         7NrgdurJw87j3KmKQQOa/M2UIxjZqHsIi8Gg7kwhJXXCDAIL1IsrGAJk1OqhSfmjRpEy
         Q22nCK0JraOidr3ywKRO3gb6Qvp3ezHqzwGgb0DNmZCTzaeK7IQMGDj80hCgDqzn0/n5
         FBsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ak6VNwRWvv9g5IcoSETOZc2B8IaAY/ueTwV7EBy3yyE=;
        fh=PdBkUKqrvMGRLxjj/F2r65R+dP5WxPyG/CYOKA4K8Qo=;
        b=BeZ83UwiAPU549JCUK0hEmfONqmnFHEega9SjHEt1+43sx1TEB9TBGZB3kVBh/kkEH
         QD7Vpx9kW8ldOHEeaUwQSKNuEPNUwlfezX2v6j+RQoyjaZLeJ720DmiJvhGwzhy9M2fT
         gf+rorVFs/fYEeSAzg+DfYPWvnSK4FuX0pns/KWnMCf/CEUXYlEpRqPeggn8aw+gG8mv
         IzIK6vDb57qfGEGg1e5i7V1FNV791XoNQtYDxmNftXTPhd1m3u6e9eoINSKMcS54RcKG
         FNZwJIlN3WddbZG3n2f6DCeghBFSwSaI6AenfS82J3NNLqEMraNN8Q5BoeN0uwf6ufqh
         zcyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265089; x=1797869889; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ak6VNwRWvv9g5IcoSETOZc2B8IaAY/ueTwV7EBy3yyE=;
        b=RtNR2vcjO9cuEVMam+x6rSPeIk2FoVnnqsL7cOTjpmG0aQgZbc15ys1/0COegBuwX5
         Bvg0RSCZsYf07nAhqUj3pSR7dSWYP0I4XqAdd+O6VACUYZURvftcT6em+G8yB5j8XmNq
         UNPmB/WC8wCCv2YbXJQAJP2ovlYEh/MdtxupYJ8LDXafJ1f2b3UK0/5cXybpZOZykjgd
         xABi/SGtfVbEGFxVY+iiYEtGs53PGTSSQUSRkd/y1q0MMHjTA3CB85K50FN/p0rmyK4k
         RbYG54ZNM37YJ4hzXdOYW+NMZK55nGEHv8rnNLL03h9otfGuSwwWJXtEyQeCpKB6YoL+
         bnwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265089; x=1797869889;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ak6VNwRWvv9g5IcoSETOZc2B8IaAY/ueTwV7EBy3yyE=;
        b=AYeLwoh0vtz/6V7vFx8SaucBgtu8mEHvcfLFPLqiyUWROVextIAk5erJXUAuqSndqu
         nIMf/NczV4nDIjivZvjxw7HNpAx/aeqkseay1rnpsZeo6Cc8qrB91Dbbj5+Us63joI9h
         bw33OH389qG3QKFZlEsgCuDfcugw9L0JgPiuOBnnnM8IIq5HaJgP6HAu5t9sUH0rENGM
         kWoYPVZpcoNG57Ax26BwMbT88rjZz6qyTca/9onWsWw7V90Og+FGvzm7LvQVCRkyJKu1
         aOuYFSIPlLa2gMIHPmQpCnepcnM14mwysf1DqtKajHybQsKSVQb/OxTVXS4XqV/1w/Oh
         GSWw==
X-Forwarded-Encrypted: i=1; AL+hErHJO93c0+eT16QR1rQFqlaiiF9lIbNeK5ox1zvjXexxY/SiQBZQ5TRiY63opOB91gjDmPFo0aA39As=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FTncJD3XvfKjavZvY9/5U1LNtChdwburlHPuJ4gszSzQm3WXb
	Dmi3sqwS63LAQa0y60MgN7yWzpIt7fBKxXUgOjikum6zNpBzbNfmKQd+q7MBbUE72C5Gc5Q9rhd
	q2j72IH65+F4Pv+hxtBOK1mH4MSJw1KdpZv7sXz8LQOaB9RX7vhmjWzVEoZq7EkiGrSiQO0VR1m
	TGAJM7lJzFgVVp1U1ZLHxqQiCDX1X9QdzLKsJ1+w==
X-Gm-Gg: AZFdTZfK6/0Iw/Cr0p8XnzgG+6UYnSqB9AWQOzTd6Sc+1oVBet4KiP2TdBwtF8vXxJk
	y/XZwP1PYPSA2YkYqRJ7J7KEK7MLEyV6Hig+DfC49BsCz1R95sMigNTML5bQSx5u583dZEV50Pj
	Xq2PRob93nw73eOrPP/KMYOPjR5g1RBkfxnoH1u77/M4vG/UtLpcmduGtHCY3tZEfVriFp
X-Received: by 2002:a05:6a21:4ea3:b0:3e0:dc12:8908 with SMTP id adf61e73a8af0-422f4d78a74mr6333087637.81.1797265088630;
        Mon, 14 Dec 2026 08:18:08 -0800 (PST)
X-Received: by 2002:a05:6a21:4ea3:b0:3e0:dc12:8908 with SMTP id
 adf61e73a8af0-422f4d78a74mr6333038637.81.1797265088010; Mon, 14 Dec 2026
 08:18:08 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130130746.79597-1-hppiscas@163.com>
In-Reply-To: <20261130130746.79597-1-hppiscas@163.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:55 +0100
X-Gm-Features: Aa3M54pJr9606ZeUNjO2R9xQQrf0NyXOYQMxygUT7coB2BoFwHpaGq0oQ46UbMM
Message-ID: <CAPx+jO9aD5R6v=w1G1w0R5rXTiRUgkmB0b+SfQZap=BA3=GOQQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: meson-mx-sdhc: select REGMAP_MMIO
To: Pengpeng Hou <hppiscas@163.com>
Cc: ulfh@kernel.org, neil.armstrong@linaro.org, khilman@baylibre.com,
        jbrunet@baylibre.com, martin.blumenstingl@googlemail.com,
        linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b2016c1 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=Byx-y9mGAAAA:8 a=TQXEUrhiGABe7icBU40A:9
 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: qg7JbvhHmvZqz-hu17bTTe7vS7vEF2-y
X-Proofpoint-GUID: qg7JbvhHmvZqz-hu17bTTe7vS7vEF2-y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX/2Ldhz+uuHTN
 nXNaXAfrKeLISGzr5bTShwoYSq3jS77mhghsO7gRFcMY5g1COrvFz5hkKX2E4dY+N6QbYNWIgc1
 3p0VA141NYolLju3U3DEvyP07wBkbxnJZi8gXxu8mg9KMHmEzKwWkaX4qwelA0JVcltOczriX8P
 XtAvkeweqI3sRGOCW+oa39mbFqg4ATPHTvWKgzcQDKGaCJrmCeA5tERN/lgysD+I6fCuAf5B8NR
 4FGJM05pS0WsYfeHVd0JGvZiKS1punub8UzCZxLyoEnJFPEGCzAKZd1A7V5HCwKPZDRMpuacjsr
 UIWueXNcwxGHREVDHQgWlQLfFf1gi7ovwl6Jh+6LsWAvV22KdK1qEGlQVWASTR+PEa57lpJDw9D
 cVEWNztBjdW5i4vJj9E/mA2XJFDckKV86zSSov9vdhJUi+5qgPfH4DJAo8id9y1ApfHrf1IIiHa
 KxblkU4/g5B+sB3Os9Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX9UtvB6BIqceI
 92B3AsxJbYrDSF+7S71jpeL8xKRQiJPxxKgtTUEH4S9TC8FYjV/K+18t5iCiROu2YoGmyJPx+sb
 WZMuTBxpcB6suLaEG+AmqtsQnA06NIc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140064

On Mon, Nov 30, 2026 at 2:08=E2=80=AFPM Pengpeng Hou <hppiscas@163.com> wro=
te:
>
> meson-mx-sdhc-mmc.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but MMC_MESON_MX_SDHC does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
>
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>
> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogi=
c Meson SDHC host")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
> AI assistance: gpt 5 (patch preparation and review).
>
>  drivers/mmc/host/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/mmc/host/Kconfig b/drivers/mmc/host/Kconfig
> index 79bfc42..63e38bc 100644
> --- a/drivers/mmc/host/Kconfig
> +++ b/drivers/mmc/host/Kconfig
> @@ -504,6 +504,7 @@ config MMC_MESON_MX_SDHC
>         depends on (ARM && ARCH_MESON) || COMPILE_TEST
>         depends on COMMON_CLK
>         depends on OF
> +       select REGMAP_MMIO
>         help
>           This selects support for the SDHC Host Controller on
>           Amlogic Meson6, Meson8, Meson8b and Meson8m2 SoCs.
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
>
