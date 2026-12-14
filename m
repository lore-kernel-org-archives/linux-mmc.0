Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265081;
	b=bzqP06SkIMxVbzDP9knMVPcqujozBIMh03NZAy63rIE+Y//i9LCMw2GFBjBh+vHRplLY
	 n04EDAwc7Ghra22p34ltZDlOjcZdYndpbo0TIV6FmKh5VgmmIB8zox37ixjwTLpsbZe3l
	 O3T5gUAo+0LGZiqz/EWuDWyOGRr3XfK2/fKb4rbnZp12O8CxwudrjEfCbPLsdcLxQYK5T
	 yrAqjTpg2FylLnFWhGgk+B7usWoVcHfxxg9L5MdkkDw6TIs9jOgo1Guzw/F+wXNvJXif+
	 IBQasWYRl7Wg1+lWSETYg5XZI23NbxwBqN4QWOWNJgP919vet2cX4R7E/aQScRz49aA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Nwqss7p49+vefgH/EQ1axfA/OdHyXo9LAe4L5siKthk=;
	b=T82iBs4aa6pwLjvFqe9IlKftiHtOfGkcu/3WaWfxVsheDYAtMTi1VcFxi7mTKpdN/Amx
	 +yXuuN20tCFPv3JqlAiD6f9i65HmdpFpTAVJ8FXMK144Dmg0AIabcxD9OXTCZoUrUuVcv
	 zY8lZmkcRvZxKU4FIzPF0Fi+lKU9DCRir90x3B+vPJdX6wLR5D5zriIG+14z2OCsB7FkE
	 JqPrdEuSUZCWsH9T7ekb4n4xTPMRghDZktknv3mthikdckxwvVXry0t2EbbHRP91zqtdl
	 IwhTzoGyKiKsMiWPDHxM+R0xzpkuBbOvJeFjxRaJ8bRQUbBjMxpG+dbuAigl99r3FBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kAS3V48a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L2WzyosF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9279606A32F
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9279606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kAS3V48a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L2WzyosF
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGBI7n4010170
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:18:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Nwqss7p49+vefgH/EQ1axfA/OdHyXo9LAe4L5siKthk=; b=kAS3V48aE+OU8RJm
	2Ah+PlsmBroWfhrwKE6hs3ZuuIFx0D5FqjMYip0XkTyoKcFf9Nhpu2ETDG9XdiVI
	o7c6RymZ1PvkovKFpuxgYNkJA9Hxx9tLFfPbcxIH9b0UBIUQFt2RB6DASvSCj2T/
	kG7qMSop9D1fbXN65laEn7IMOpqS18Ur3u0s1uoc06nnBVYwbOBH1JOlwWUMUrvj
	L7Pq3hqwjK1SnMM5ZAiMb4JzouG95kdyHRaHbn0V4asVbiPtddf7uKy5z7p5Ri7h
	hge0PlOInXDEkeJ3TKP2jypgb4lYOKRRAw/onH0QU4l/nhEVCOsiifF6kTxnDc8D
	spw1zg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ks9up-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:59 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso1740283a12.0
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 08:17:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265079; cv=none;
        d=google.com; s=arc-20260327;
        b=BFO1o3buxnPgyp+LPRTPrYkYh0c53774C9YLffx8nYVkFSpeL00JesKPNsvgVPL0jP
         xMlSDqRuZnm2CTPrZ4tedSpHFmYjpikgTzehELrDNvsEv+oNHE/0Rv3zzZPZT31jF5/T
         Pb3sx6ZGZfjPjkDHT3EZU6+1qrcglP84/L1k18/VXlG3v5/pDlCEVqPesVzoOipS8l+o
         4pu3US7e5M5dxQayDxclrxC4SPLH4pB2rCteZifhAgNBHSt5N2zfrI6ZY7vJ/8KFTbAf
         tUFvFN7dB6b4DGdZ64/HHP7toZgaec7XMFH6ZwjJVd3X+hGJEx9uaCCsnSDYFxXOj26D
         lgAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nwqss7p49+vefgH/EQ1axfA/OdHyXo9LAe4L5siKthk=;
        fh=wb+2hZAhdOabjzHIJivVFO74xh2s/1o8ixvp3NiauZs=;
        b=M1GCu9TsdBYOangDe/eAXfaVAlppTEOLNT6T26YUtXNDxKS77e+GPghdDGNAG78vMG
         CHUlecx9VpF+EOFTLhTRSCt4iXg/+IVgmyhLmoOmR69ArUnqSAcsBXvSCD1g5908mxcH
         zI2CQ5mk/WdgDOjTNo5PrVsEmdgzYS7K5VTvrQa9rnStrGtaxktjp3TvfuhuCb/Z6WKS
         1GrPWPHIxP3Cybdf6k4kudgAuKPyQ4tP8O4PPGnTll8y3cs4qm6O+mtLg+Z7W95ezTqh
         TEA3lz7plJYChmGLZnC4HxScrIsd5kTLCgq0y05NmGFRw0UxPc34KmLd5hMXJO4+qHmR
         n3Zw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265079; x=1797869879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nwqss7p49+vefgH/EQ1axfA/OdHyXo9LAe4L5siKthk=;
        b=L2WzyosFDAJvf3Bejw91w0NshMJJAdQVVGGbgpCFLHPs0tr9VPI3Uzp4ptPzK6X89B
         S0lSJCh0C6YXbOn1ubTSYtYRjwl9Hkf9IxWYQUJakf7XbAnYZQ8X27juk4e5H5YXgPM3
         qZQAvK+XfVtThKbs0JX6IWnQBLwuI23EsU8Iwbx2lTuLYQDOyQ1MDfNDTDhVS6flDYbh
         k7LoClM6DV7bcrK7mxCK6KnCLz8q7oEjaKRGKNPBcRAmcXsdBg5X+yiBMVJfahWqWVIq
         YYhLSbkmNscoRuUKgkbu+lFXoQTXESbmDspEXdwgTc7UsmsdnN0ARzbOTFZgEev8aJaq
         ZJMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265079; x=1797869879;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nwqss7p49+vefgH/EQ1axfA/OdHyXo9LAe4L5siKthk=;
        b=WcyhKKQy0wns2MU6OWO5YpRv58pOvytsJM+bCPXmJOcYaGcrV8GjVkHCWPCK/eZXtp
         mmZOeufq2DqUdZroEI4AFq9OKeo+rRvwCSJ6E7cJ6WrupCgWyzzVpslHaA7xbblPZ76O
         dw/cZo2PlkV5xtxxsJhkNCW603/7BH6tK7cyp/WjvnkB//Nb+G+SsgXgT1DgEzkHLZB8
         blaJ9C2jQVTRQZxRg8ziN0wMhdiPSupiVuUpKfW9IWTA9T3bF+PUGF7++hp1Z9SGygij
         96kgvVFsca3SLVLhTtemMFFEOSH+8DB5cUthG378mxk2De0uYiUtwYLlPpcnRIdRloQ1
         OmCw==
X-Forwarded-Encrypted: i=1; AL+hErH2uRHlpZkQXg9ujXCpVssYwUHRxcjgzAKJ8l2Huq5bQt5nwp33EegJt2rX6Al0dfw1IozJjC3VTNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNgxNRN9qIWJvbom4YE9SG2a+84cAoE/0Hq/5rbISdGCdtb1gM
	egYWHbq73KHxnmoVjtclfDFWMfyDK5aqZRIKXBvId7jzbn8XLwJ9ewGRNCEL4Ki5aHIr/WkG37r
	ZVhvUUeKb3EIeA8qny9a9CO71iWPYlc97ylZ+7hUkAduZarxTH4xOX0iSgFAVICu4k0MdklotJM
	ok9OuwVyuGBkGDP4Il/WFGFeW45DHU6Z1vWXs2bQ==
X-Gm-Gg: AZFdTZefIWKmbvACdOk6kbbdtQRUcTK1JYL7NfYka99nIYU0H46ad1JBpAXv5rQe1Zx
	v7vYBVxJW4t9SoG2H6gNbMto21X8aZLgxC4PDzXzqvrPEBWwjxlK/3I2BRfv3fQM9cKdaASsJQh
	3QZSPXK5VU/S+v7slLjoXQZa8nvRGboJTrZldD2Pg0NT8xWKCxSc/FJ9e+SqLjlcRFHvMq
X-Received: by 2002:a17:903:1b70:b0:2f0:2ff0:12c6 with SMTP id d9443c01a7336-2f49f5a1675mr60018495ad.33.1797265078660;
        Mon, 14 Dec 2026 08:17:58 -0800 (PST)
X-Received: by 2002:a17:903:1b70:b0:2f0:2ff0:12c6 with SMTP id
 d9443c01a7336-2f49f5a1675mr60018145ad.33.1797265078136; Mon, 14 Dec 2026
 08:17:58 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127063553.36734-1-maoyixie.tju@gmail.com>
In-Reply-To: <20261127063553.36734-1-maoyixie.tju@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:45 +0100
X-Gm-Features: Aa3M54rA_AHdELXQ07HjYyk8cbm31iGyof4DNS55AER1U4lZrkB8HMpGSXn6iEk
Message-ID: <CAPx+jO8WqK6MSir4G5NGz5Cz-bOdkiVLRPOtwxDSm=tqzygSaQ@mail.gmail.com>
Subject: Re: [PATCH] memstick: ms_block: reject an invalid bad block table size
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>, Alex Dubov <oakad@yahoo.com>,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXwGwowcQP+wzu
 h/jDwI0sIrhrodhp+lFj5FG62aR9Cnr23vzCkJG9fSm59zrh3pa20bc/hnryWZ3Bs/bKk8qkYVv
 XS6E2u2FjgtNzxVUWhKo7NFP8gJP3vysgFvPL3gjWEumMP/opkw38/d8Og44msfhzj8qBAY2X4V
 k4slXtcYypi9gjuRU+FPol/OE51bbhIljH8lBvx6l8Jq9PaBh1Ta0pCpTCgGOZkBr3Ca6Wezns1
 Q5Ge61iKNBMJkgcUPVNO3Hy9mqTLWwRS2ZLW1FuBJpt9p1MihzDV3RexclNWBoF2A35WNtjIRLp
 MD/pSbnXooaae07XAtpP2v9W20BbkeVdGZNdy3xDPuoIG6A2+KpOUvh9T/CGa4D5earhYoELu/y
 r2M4hIjrwLj5iVGsmu+T5S3TwCR7fN/fmPlgR89WgmrdeRYmPhhx/7DxzqH2A9016I3zZQZnXCB
 Z35RwU3MQWCU223bxSA==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b2016b7 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=nxUzwW6qXgACMTAxmQUA:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: Ao5kVJsMez5QCHSymRndOBnsflEoxJYC
X-Proofpoint-ORIG-GUID: Ao5kVJsMez5QCHSymRndOBnsflEoxJYC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX1LDqCR9br3h+
 V8dR2b0Qmdqo6ecyGZcvxlOm3mZDsH3eOpYD7/52m53o+sriizMLx3zFAmw/cF0jRUPKs5YtImp
 44c5JzjLvAZfUpTe1P9W1+cRlhuP2ng=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140064

On Fri, Nov 27, 2026 at 7:36=E2=80=AFAM Maoyi Xie <maoyixie.tju@gmail.com> =
wrote:
>
> msb_read_bad_block_table() stores the u32 table size from the card boot
> page in an int and checks it only for zero. A size of 0xffffffff
> becomes -1. size_to_read is then 0 or one page, but the loop bound
> data_size / sizeof(u16) becomes huge. The loop faults on ZERO_SIZE_PTR
> or reads past the buffer.
>
> The table is stored in the boot block. Reject a size that is negative
> or larger than the block.
>
> Found with a CodeQL-based static analysis tool that we are developing.
> Reproduced in a userspace harness under AddressSanitizer. Not tested on
> hardware.
>
> Fixes: 0ab30494bc4f ("memstick: add support for legacy memorysticks")
> Cc: stable@vger.kernel.org
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
> I used an LLM to help write the harness and this patch.
>
>  drivers/memstick/core/ms_block.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/drivers/memstick/core/ms_block.c b/drivers/memstick/core/ms_=
block.c
> index d4143a871d69..37b810760642 100644
> --- a/drivers/memstick/core/ms_block.c
> +++ b/drivers/memstick/core/ms_block.c
> @@ -1274,6 +1274,11 @@ static int msb_read_bad_block_table(struct msb_dat=
a *msb, int block_nr)
>         if (!data_size)
>                 return 0;
>
> +       if (data_size < 0 || data_size > msb->block_size) {
> +               pr_err("Invalid bad block table size: %d\n", data_size);
> +               return -EINVAL;
> +       }
> +
>         page =3D data_offset / msb->page_size;
>         page_offset =3D data_offset % msb->page_size;
>         size_to_read =3D
> --
> 2.34.1
>
