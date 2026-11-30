Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055359;
	b=DEEqn7V1Usvw58qY6XhT6yggJ1eddoXfdjJ5PlOEJ/ex8tyhhZ7aguiyGHD3Eg7Rvr9N
	 q7xpEXX8O8remgTM63fF4Op/ytdLLpFuQpHMT+nciJqHqPpcenXdlwh3F4R92N7VfuL8i
	 1yHRVkcr/PVPXBWKm0ge+bOISxx1xOqN9+9V+zvKRxHbmpWKTcrO7J5bcE4+HgUu3tDQJ
	 ZbKSjqchyYBXuaWgjcGnNAhLx0wdAEQUM9qFWRxgrHDLDvEKlu5f8tJmFT0jcXUfO0L9P
	 skTzrL1Ykv3kQ4onLTpV1nF5E3wNrt5k9GRLvmlzj8TyqmlkXN8XmYCYrQKwkEecMHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055359;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VUxPk59XlSjPf7lRLabCy7+irwNY9WhixNzLWrAX+0A=;
	b=j8JHC+O7/mWh/Gf8JQxWJodo/hVg4moUsWIzqEK0xfl1X40DVW9xjLHvEs5DO7aUNeyt
	 M6GMGRGTuu9DGmOgZHzKw5tuUNNMgJVc8ZFRltLQuw+sN0hqG5H6BVvQnIEFMID2uhqoj
	 tfY4yf0uOfBKLxQiowNYLmTen58uN3r0L1KjrtzE3ZN5fzIQwdkyVi+6/Fgw9X/27Khnd
	 b4JGopAkrOEfdzmKD/earlk3qISO/kRL6dOgRCy9e3IKGntGlMMPY7n0yvBLS3UADTvLF
	 YhbIYtZYakOdmHpvnIMLRxh8J6caPp4vJ7Bds5vhEFvKrqf7r5xFR5KKrd/qrs4D2yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WDV1qEJL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=glbpE3GA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6F11606A32A
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6F11606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WDV1qEJL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=glbpE3GA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjrOM4051604
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VUxPk59XlSjPf7lRLabCy7+irwNY9WhixNzLWrAX+0A=; b=WDV1qEJLvAVrfMZW
	xBMlL7INU4aocz6cAOHL9oo3QgaWewH5FFRf3wKMKaCC4kJjW9z8vPhRnQ+IxIsz
	3WJLRMG+tGcWMfJOq/j6MS5I/lzQqKZipF5X/qZkbn3otqv9tY81oMzFRaCHpNgq
	QhCLUB5QYlMKTK+Zns0bHlsbym4YimLsrdvoEXY2j160avWJ7Jmy/Fx2m6HeP+Ku
	2pvlITnOhbjo/B5r+H1nBG0E3FIT2JKqhJCaFo/ZAYcvzv6FpGlDi/fJsQteXqUA
	hLdNpmuXItYubU6jgz+dpgBRvWakSoeHzv3sWGa4Q3xL0QzwaUlZaaRIizDA/i8K
	3UqMig==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyh7qq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:58 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso6915531a91.0
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 08:15:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055357; cv=none;
        d=google.com; s=arc-20260327;
        b=Zi70Z8O2MC+1iVta7STttCUnZteiZaJbYFlRFNZUo6gFtT37jlmUz7AZs+CSRfkrPJ
         pw92K5G9yXNKtPBMYdYaaQVB8Ux7cQJap5el+RraindhLW6On0/twencdj00WXM23Uzy
         BgNy9i/lanfsTeznH/E40zQhazQZ2TFksza7WM1u6VycUYfexD2D/howmsl3U6cwUPSK
         3eO3vBjQDucI4RFnJpm4qmDtKnpZlLzB8nZsIx+7kF5MXoh8IguTekEmbzAUsOk9y41O
         837/DHcvViiCUfM3vug7edoDlcVHEMHxl609k542Q2JL463LJiLbgUrzV8VQqH7qGXgJ
         YMLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VUxPk59XlSjPf7lRLabCy7+irwNY9WhixNzLWrAX+0A=;
        fh=2Kvyr23Wf643ln0GERoRb7GhhZOKZy4SUy9y9tod1aI=;
        b=XFL0TrN99qciz5MVV4y9Uw/RL89ZyzG298w1zu4NRH6BMSKGiz8/EOfM/ww2R2nnZN
         V/xaUL7/2QD7QjCvAThWoTrhSgsQCVHNVnad1bF2FHypSSQIZ+ztLhlQ+pxZLLgQtwmz
         VojoFf6gjFSphIwqx+k2Kjem36Ln1MiX/TNZy3bhVIrbKok+fmMmoyv9SsitX2f1JmaH
         EH/Dw8WxHDW122J+SD04DbtXtso46UJy58DjP9XNKRr/i/CnND6Vvrdkq3mXZeHr5z8s
         opeAZEsXdtnPrdANWO3TPR/JXN4DdsYRaay5RQCt59nfnHZ1h4cqgvhgD6/Jmd3OMY1e
         CkrQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055357; x=1796660157; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VUxPk59XlSjPf7lRLabCy7+irwNY9WhixNzLWrAX+0A=;
        b=glbpE3GA14EfekSEGAUXY9AA105HxtOf9p4o7LUg7QYKQ2cTCjATfVdCZ9cij8EKDl
         b67a5qvlB4/KpTM4w5KMNJ5O1gXa8r6CnmxaFA5yunv61QSgocjJNolJLeNtsAzIgkJb
         hAaHpbqd31Rh0cHwgY3YwMssHyuK548vh9ZXM5okusvPNQ9v1KtbJuuIiv1EfzdjUlXL
         HLzLCFmxLWwvqmNAWyfYPUsUzpKGm7huo41TBIfJoChTJx+PF28oVR1TluyDqPQoUUOW
         cL2B5SZurgBMHFKrgXEhaPCIQkLOnxizjP4DX/9FE0FiuEzObl9ttcbkwRBgdv+zYfJ/
         o5BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055357; x=1796660157;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUxPk59XlSjPf7lRLabCy7+irwNY9WhixNzLWrAX+0A=;
        b=v8zkopI1V+DVLvVPYH37p7tmvjZVH1TT1nrL4/V3PEffxk9oqWQHN4sl2cy7+fHwYu
         P4RJMYq20PRxjoQIoJ8sW5j8wxKZr+goMvI2VEjRxYjPRXbgDphQEMsN4MIUqyo6z5AP
         XhdLdrwWSLgSzztno7SU1zIep9obw+kNyBSQe9PjUPLXSc3l7sdYqyz4RI5Rfr6szWOG
         fdGeKA/zxAGRHyyXI3foejiBTqWlb3Kp3nBkQnSILZosjMW7JHOvubWB1xacQgRujmpt
         jYxArcTSyzUTBBjOVT3Mwn7EZ+3EeKp5GXQQZ6p1490syf48rTHldyjC2Uw8iGQfG43v
         Z5Mg==
X-Forwarded-Encrypted: i=1; AL+hErHCtnpbeI68sZT5nG+K37zEvdnSkexymh5H8ehmpnINJIrFDrSQ2XYiwDUWdKCKcuwWuRXLSSWQavc=@vger.kernel.org
X-Gm-Message-State: APuU4Z919tBhS5qteFD8d4hxTUSoH9v3f478WCTExl4BULcAvgL2ZXKf
	1EAUksUzithMFwM9HlKcbBriTCHdCA9AVlbK/OpGoRIgZVUNvdHfUqCakv0QKSJn7PXi+4tjBKk
	YVzjMC4m7I1zRU9mieOtpdtEHxVB6Oaiw50gKr4epVd8ojjTMQR8ys78jlV8is218G6Hhd0cyUE
	DwgeOb0Df+xjfZcavfpy2y95JsWuGZEJe27TB7uQ==
X-Gm-Gg: AZFdTZeIV4xerSYKurw8Vu/YrZ/ZmMHLMTptHVV7fI7568i1OI8yHlIVdCYXXsnj4Q5
	Qur8vpU50dWl2WxkNHNwzyhNKVdmM+QsP8BXL9Tr9qCX3zNlQOz2eAL8Idydoo3BVKkyFQjidNu
	oedoeUgDCQxPFup7i2UG6K5o/iwTwqzkoIvpBZJgCIqoLyXxyhzXroUtztDg==
X-Received: by 2002:a17:90b:4d0a:b0:3b4:1352:6ae with SMTP id 98e67ed59e1d1-3b41c905981mr32501787a91.30.1796055357232;
        Mon, 30 Nov 2026 08:15:57 -0800 (PST)
X-Received: by 2002:a17:90b:4d0a:b0:3b4:1352:6ae with SMTP id
 98e67ed59e1d1-3b41c905981mr32501733a91.30.1796055356595; Mon, 30 Nov 2026
 08:15:56 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119152559.3051943-1-arnd@kernel.org>
In-Reply-To: <20261119152559.3051943-1-arnd@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:44 +0100
X-Gm-Features: Aa3M54reYG6Hy7LaHLf9RfWVzLQt_cb7duPbahD7GUEcMugGEw-KW6kiHo3f7NM
Message-ID: <CAPx+jO_7eKKqKR6Q1_VddUUJCecyOTCY3--p156rvYBS1dnzCg@mail.gmail.com>
Subject: Re: [PATCH] [v3] mmc: sh_mmcif: rework sg_miter handling
To: Arnd Bergmann <arnd@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Ulf Hansson <ulfh@kernel.org>, Linus Walleij <linusw@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Adrian Hunter <adrian.hunter@intel.com>, Frank Li <Frank.Li@nxp.com>,
        Runyu Xiao <runyu.xiao@seu.edu.cn>,
        "Matthew Wilcox (Oracle)" <willy@infradead.org>,
        Pan Chuang <panchuang@vivo.com>,
        Samarth Narang <samarth.colleges@gmail.com>, linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX6Tqxa7lhojTA
 sx9WorWcfseGJFQUb4HP6atVHVcprKQdmCgJfDOlO/Phx101XrOs/BAEKqp6xuibZ42Ao909JX+
 vfpP1N6vEVlkxguFyWznyYKcw50thVEow66ka4quAjcqR8atcEdkASbM3YOp8GiDNVvYrxvY8yZ
 r68ql27i4tuFLHOoz0HAJhKTzdDyclf87tGQYfyBQp3HOwIdMZkyiv2AcxjAII4/3gEPYYOX21G
 riIh13URpYQ6uvo/u/Zx4TD5SBXmc0z1p+rXnmsjboNG5mO1fU8yk80kbzKASiZe98TJehKgVGk
 Q9vzm+a6md9CBxCTivYQt+Y4pNwWcLRG12lmGi1KqOVQtJ9uk7heVtfp4R97wzjfwNXz4tJ/a9A
 N3cnzCssP40JRd3Urk43IvW7B/RcaqouYCcSwjsDlnPu1JFoienK91DKEdEwvUMUckBrmeVsDQq
 y7miQDyl3Y6AcUp9i9g==
X-Proofpoint-ORIG-GUID: eMNByMvm65L8DIC43K4dePz5-RZdSZ0P
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0da13e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=LDBv8-xUAAAA:8
 a=UACplku8r7pyGX7-lB0A:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=DZeXCJrVpAJBw65Qk4Ds:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfXw76Wix4nQyto
 PFehIEaOg4zkB5jxxEfMvSeMhopgHINwZXc3eg8P6jWm5zSrE+FqlS8SkMRVs5w94jkovwPKbL9
 XP4Fw0tKn4kJ7dDZ22v+M9ljWCFMR0c=
X-Proofpoint-GUID: eMNByMvm65L8DIC43K4dePz5-RZdSZ0P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300064

On Thu, Nov 19, 2026 at 4:26=E2=80=AFPM Arnd Bergmann <arnd@kernel.org> wro=
te:
>
> From: Arnd Bergmann <arnd@arndb.de>
>
> This driver is the only one that uses sg_miter_next() to get a persistent
> mapping across interrupts, which prevents us from converting the internal
> kmap() to a local mapping using SG_MITER_LOCAL flag.
>
> Linus previously attempted to use atomic mappings here, which failed
> for the same reason. I gave it another try, with a mapping that is only
> active during a single sh_mmcif_mread_block()/sh_mmcif_mwrite_block() cal=
l.
>
> This is mainly a revert of the patch that fixed the command 18 timeout,
> but tries to solve the problem by updating and checking data->bytes_xfere=
d
> to keep track of when the transfer is finished.
>
> Instead of calling sg_miter_stop() on error or completion, this now
> always stops the iterator after the data transfer and restarts it during
> the following interrupt.
>
> As sashiko-bot comments, there is an inconsistency with the size of
> each transfer: The mmc core expects a transfer of size data->blksz, but
> the actual transfer is host->blocksize, which is read from a hardware
> register. To keep the behavior as close as possible to what it was before=
,
> I still advance the data->bytes_xfered and sgm->consumed values by
> the requested transfer size for single-block read/write, but advance
> them by the actually copied number of bytes for the partial transfers
> in the multi-block requests.
>
> Cc: Linus Walleij <linusw@kernel.org>
> Cc: Geert Uytterhoeven <geert+renesas@glider.be>
> Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>
> Fixes: 4d4a2c71b862 ("mmc: sh_mmcif: Advance sg_miter before reading bloc=
ks")
> Signed-off-by: Arnd Bergmann <arnd@arndb.de>

Applied for fixes and by adding a stable tag, thanks!

Kind regards
Uffe


> ---
> v3: address error handling and (again) accounting,
>     by resetting byes_xfered=3D0 on any error or timeout [sashiko-bot]
> v2: address incorrect accounting problem [sashiko-bot]
> ---
>  drivers/mmc/host/sh_mmcif.c | 68 +++++++++++++++----------------------
>  1 file changed, 27 insertions(+), 41 deletions(-)
>
> diff --git a/drivers/mmc/host/sh_mmcif.c b/drivers/mmc/host/sh_mmcif.c
> index aa5a19d16c7f..c6033c6596e0 100644
> --- a/drivers/mmc/host/sh_mmcif.c
> +++ b/drivers/mmc/host/sh_mmcif.c
> @@ -604,7 +604,7 @@ static void sh_mmcif_single_read(struct sh_mmcif_host=
 *host,
>                            BLOCK_SIZE_MASK) + 3;
>
>         sg_miter_start(&host->sg_miter, data->sg, data->sg_len,
> -                      SG_MITER_TO_SG);
> +                      SG_MITER_LOCAL | SG_MITER_TO_SG);
>
>         host->wait_for =3D MMCIF_WAIT_FOR_READ;
>
> @@ -621,7 +621,6 @@ static bool sh_mmcif_read_block(struct sh_mmcif_host =
*host)
>         int i;
>
>         if (host->sd_error) {
> -               sg_miter_stop(sgm);
>                 data->error =3D sh_mmcif_error_manage(host);
>                 dev_dbg(dev, "%s(): %d\n", __func__, data->error);
>                 return false;
> @@ -629,7 +628,6 @@ static bool sh_mmcif_read_block(struct sh_mmcif_host =
*host)
>
>         if (!sg_miter_next(sgm)) {
>                 /* This should not happen on single blocks */
> -               sg_miter_stop(sgm);
>                 return false;
>         }
>
> @@ -638,6 +636,8 @@ static bool sh_mmcif_read_block(struct sh_mmcif_host =
*host)
>         for (i =3D 0; i < host->blocksize / 4; i++)
>                 *p++ =3D sh_mmcif_readl(host->addr, MMCIF_CE_DATA);
>
> +       data->bytes_xfered +=3D data->blksz;
> +       sgm->consumed =3D data->blksz;
>         sg_miter_stop(&host->sg_miter);
>
>         /* buffer read end */
> @@ -650,7 +650,6 @@ static bool sh_mmcif_read_block(struct sh_mmcif_host =
*host)
>  static void sh_mmcif_multi_read(struct sh_mmcif_host *host,
>                                 struct mmc_request *mrq)
>  {
> -       struct sg_mapping_iter *sgm =3D &host->sg_miter;
>         struct mmc_data *data =3D mrq->data;
>
>         if (!data->sg_len || !data->sg->length)
> @@ -659,14 +658,8 @@ static void sh_mmcif_multi_read(struct sh_mmcif_host=
 *host,
>         host->blocksize =3D sh_mmcif_readl(host->addr, MMCIF_CE_BLOCK_SET=
) &
>                 BLOCK_SIZE_MASK;
>
> -       sg_miter_start(sgm, data->sg, data->sg_len,
> -                      SG_MITER_TO_SG);
> -
> -       /* Advance to the first sglist entry */
> -       if (!sg_miter_next(sgm)) {
> -               sg_miter_stop(sgm);
> -               return;
> -       }
> +       sg_miter_start(&host->sg_miter, data->sg, data->sg_len,
> +                      SG_MITER_LOCAL | SG_MITER_TO_SG);
>
>         host->wait_for =3D MMCIF_WAIT_FOR_MREAD;
>
> @@ -682,27 +675,26 @@ static bool sh_mmcif_mread_block(struct sh_mmcif_ho=
st *host)
>         int i;
>
>         if (host->sd_error) {
> -               sg_miter_stop(sgm);
>                 data->error =3D sh_mmcif_error_manage(host);
>                 dev_dbg(dev, "%s(): %d\n", __func__, data->error);
>                 return false;
>         }
>
> +       if (!sg_miter_next(sgm))
> +               return false;
> +
>         p =3D sgm->addr;
>
>         for (i =3D 0; i < host->blocksize / 4; i++)
>                 *p++ =3D sh_mmcif_readl(host->addr, MMCIF_CE_DATA);
>
> +       data->bytes_xfered +=3D host->blocksize;
>         sgm->consumed =3D host->blocksize;
> +       sg_miter_stop(sgm);
>
>         sh_mmcif_bitset(host, MMCIF_CE_INT_MASK, MASK_MBUFREN);
>
> -       if (!sg_miter_next(sgm)) {
> -               sg_miter_stop(sgm);
> -               return false;
> -       }
> -
> -       return true;
> +       return data->bytes_xfered < data->blksz * data->blocks;
>  }
>
>  static void sh_mmcif_single_write(struct sh_mmcif_host *host,
> @@ -714,7 +706,7 @@ static void sh_mmcif_single_write(struct sh_mmcif_hos=
t *host,
>                            BLOCK_SIZE_MASK) + 3;
>
>         sg_miter_start(&host->sg_miter, data->sg, data->sg_len,
> -                      SG_MITER_FROM_SG);
> +                      SG_MITER_LOCAL | SG_MITER_FROM_SG);
>
>         host->wait_for =3D MMCIF_WAIT_FOR_WRITE;
>
> @@ -731,7 +723,6 @@ static bool sh_mmcif_write_block(struct sh_mmcif_host=
 *host)
>         int i;
>
>         if (host->sd_error) {
> -               sg_miter_stop(sgm);
>                 data->error =3D sh_mmcif_error_manage(host);
>                 dev_dbg(dev, "%s(): %d\n", __func__, data->error);
>                 return false;
> @@ -739,7 +730,6 @@ static bool sh_mmcif_write_block(struct sh_mmcif_host=
 *host)
>
>         if (!sg_miter_next(sgm)) {
>                 /* This should not happen on single blocks */
> -               sg_miter_stop(sgm);
>                 return false;
>         }
>
> @@ -748,6 +738,8 @@ static bool sh_mmcif_write_block(struct sh_mmcif_host=
 *host)
>         for (i =3D 0; i < host->blocksize / 4; i++)
>                 sh_mmcif_writel(host->addr, MMCIF_CE_DATA, *p++);
>
> +       data->bytes_xfered +=3D data->blksz;
> +       sgm->consumed =3D data->blksz;
>         sg_miter_stop(&host->sg_miter);
>
>         /* buffer write end */
> @@ -760,7 +752,6 @@ static bool sh_mmcif_write_block(struct sh_mmcif_host=
 *host)
>  static void sh_mmcif_multi_write(struct sh_mmcif_host *host,
>                                 struct mmc_request *mrq)
>  {
> -       struct sg_mapping_iter *sgm =3D &host->sg_miter;
>         struct mmc_data *data =3D mrq->data;
>
>         if (!data->sg_len || !data->sg->length)
> @@ -769,14 +760,8 @@ static void sh_mmcif_multi_write(struct sh_mmcif_hos=
t *host,
>         host->blocksize =3D sh_mmcif_readl(host->addr, MMCIF_CE_BLOCK_SET=
) &
>                 BLOCK_SIZE_MASK;
>
> -       sg_miter_start(sgm, data->sg, data->sg_len,
> -                      SG_MITER_FROM_SG);
> -
> -       /* Advance to the first sglist entry */
> -       if (!sg_miter_next(sgm)) {
> -               sg_miter_stop(sgm);
> -               return;
> -       }
> +       sg_miter_start(&host->sg_miter, data->sg, data->sg_len,
> +                      SG_MITER_LOCAL | SG_MITER_FROM_SG);
>
>         host->wait_for =3D MMCIF_WAIT_FOR_MWRITE;
>
> @@ -792,27 +777,26 @@ static bool sh_mmcif_mwrite_block(struct sh_mmcif_h=
ost *host)
>         int i;
>
>         if (host->sd_error) {
> -               sg_miter_stop(sgm);
>                 data->error =3D sh_mmcif_error_manage(host);
>                 dev_dbg(dev, "%s(): %d\n", __func__, data->error);
>                 return false;
>         }
>
> +       if (!sg_miter_next(sgm))
> +               return false;
> +
>         p =3D sgm->addr;
>
>         for (i =3D 0; i < host->blocksize / 4; i++)
>                 sh_mmcif_writel(host->addr, MMCIF_CE_DATA, *p++);
>
> +       data->bytes_xfered +=3D host->blocksize;
>         sgm->consumed =3D host->blocksize;
> -
> -       if (!sg_miter_next(sgm)) {
> -               sg_miter_stop(sgm);
> -               return false;
> -       }
> +       sg_miter_stop(sgm);
>
>         sh_mmcif_bitset(host, MMCIF_CE_INT_MASK, MASK_MBUFWEN);
>
> -       return true;
> +       return data->bytes_xfered < data->blksz * data->blocks;
>  }
>
>  static void sh_mmcif_get_response(struct sh_mmcif_host *host,
> @@ -1194,6 +1178,8 @@ static bool sh_mmcif_end_cmd(struct sh_mmcif_host *=
host)
>                         dmaengine_terminate_sync(host->chan_rx);
>                 else
>                         dmaengine_terminate_sync(host->chan_tx);
> +       } else {
> +               data->bytes_xfered =3D data->blksz * data->blocks;
>         }
>
>         /*
> @@ -1269,6 +1255,7 @@ static irqreturn_t sh_mmcif_irqt(int irq, void *dev=
_id)
>                 break;
>         case MMCIF_WAIT_FOR_STOP:
>                 if (host->sd_error) {
> +                       mrq->data->bytes_xfered =3D 0;
>                         mrq->stop->error =3D sh_mmcif_error_manage(host);
>                         dev_dbg(dev, "%s(): %d\n", __func__, mrq->stop->e=
rror);
>                         break;
> @@ -1279,6 +1266,7 @@ static irqreturn_t sh_mmcif_irqt(int irq, void *dev=
_id)
>         case MMCIF_WAIT_FOR_READ_END:
>         case MMCIF_WAIT_FOR_WRITE_END:
>                 if (host->sd_error) {
> +                       mrq->data->bytes_xfered =3D 0;
>                         mrq->data->error =3D sh_mmcif_error_manage(host);
>                         dev_dbg(dev, "%s(): %d\n", __func__, mrq->data->e=
rror);
>                 }
> @@ -1296,9 +1284,6 @@ static irqreturn_t sh_mmcif_irqt(int irq, void *dev=
_id)
>
>         if (host->wait_for !=3D MMCIF_WAIT_FOR_STOP) {
>                 struct mmc_data *data =3D mrq->data;
> -               if (!mrq->cmd->error && data && !data->error)
> -                       data->bytes_xfered =3D
> -                               data->blocks * data->blksz;
>
>                 if (mrq->stop && !mrq->cmd->error && (!data || !data->err=
or)) {
>                         sh_mmcif_stop_cmd(host, mrq);
> @@ -1403,6 +1388,7 @@ static void sh_mmcif_timeout_work(struct work_struc=
t *work)
>                 BUG();
>         }
>
> +       mrq->data->bytes_xfered =3D 0;
>         host->state =3D STATE_IDLE;
>         host->wait_for =3D MMCIF_WAIT_FOR_REQUEST;
>         host->mrq =3D NULL;
> --
> 2.53.0
>
