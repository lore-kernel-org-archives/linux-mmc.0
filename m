Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796035751;
	b=o+RWE1SnRHjlXALCk6RtCruRRwV2qRPakRYZdZ1XJ+EIbXta/ZV/aoryi25uvjJcznU0
	 Nv5/yqGVfd1/L509R6+pZLX02htAzNM9hz2dwkuur8MkbTYXMMV8wSax2HnLwLkeYORee
	 kBR6WD3tNgawwjIKq/Sfm44RN+7PEI81zRXAsbXXDR0/+rplYyqxsScGqz0wJvYWfDVwv
	 9QCZoHBiCxOb8jylEktFm4g7m1R8cSn+m3YUN3Y3BMr8rnkRfyMR8DTv/+c2o37psESei
	 j8VpmHcbfQqFvAwcRG1VCVMLFQiSZVK3+yfvG4I8QtHZetQ01iNgwIvsB8mYbZZtUEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YOkYzbdwrK3erJxT/8VVeXO2pSguTCaTl6nHasnUixs=;
	b=UroeKJwBAh7h9NBOHDHVzAS5BikC99zEWV+wJT9elv5aT5KXsUxQxqIj9XQnao65urGO
	 TOm7Bjq1xpXtazGyvB4ILfJrpQJo9VNcLQ2Yk0MgArVcDYsSYCd1wR2AKirIukQMrlTgI
	 hYhwUxiymbVo5QkzfW8Nf67pc/6X1ce5WD/jnMIfVzbYasFooGHrqB2feOUQG87jTuSrD
	 yabOwZDBYzhWRe9bWpV9okCm13BS4NSn98TSr0eS2Y/TODiBtc/6ZLMi1HZcDnjNsZfi+
	 mCgjgiYshCONGqQyFOGLgUcL9yt8u/EL8nmfDCDFaim4LTBn3I65MO/jKH9t3GkmXLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZYEtACW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JOgFwpIC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0450D606A31C
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 10:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0450D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZYEtACW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JOgFwpIC
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V16a3220029
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 10:49:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YOkYzbdwrK3erJxT/8VVeXO2pSguTCaTl6nHasnUixs=; b=RZYEtACWN2rNLjGt
	T/1swpcCToB6fCls+Uwc29a0hozseVVIlPTPG+Nb39whDiVWZHFkXDZozo6Z5jlg
	5i4jnBGU52SE6m+kghaScdm0r0DToSofAVYbURYSNdJr7b2g7ZEnfDIH7BsdV08p
	XEr4RlUVGmEPPNLTDzS0m7YhW8+K2vEDqV/EUTxNfCHqceRT3JedJ45u2AEYmVgS
	9GwTb5j+3qhhE34OGbU6EtklCBDXDUWDJF1x/ucEsYh7ESDoZfh8IehCHm4pTvmm
	r/X82qqIDe7Z2NtARX5xC8aTjcaJxIc+rEztSkpZf6I8vloZSjZOzu6Fz/Uucihk
	wFy/Gw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnep8r2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 10:49:10 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8aa185840bdso7494788b3a.3
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 02:49:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796035749; cv=none;
        d=google.com; s=arc-20260327;
        b=LfxyHdDW+iogRDZXHR1KfAgvBM6zQzlrF3SP3Ba+OczxAN+Av+4PwRJ5qMLg6LWUNf
         er217D4ox7IRcZB0GkQFMiRpLwMmiV5BQDC9GyxKp+dk4BEGWoMJTSWLjRn9OeWjbKVW
         PFhEGKx75MBpCwDXQK1MjYNru1gMVv/r/J1MjDD29uOqtUUu5uEX9oUS3YDTn1tbo17Y
         FiwxVKsU885Fdp8MPsebyisH9CxmtViTun1I7qL0BT0G7sS1BCo1cn+IaQiQY1uzFGBP
         q+soMeuvgVXNL1+jl8Za9ia8yJvAs6WPsARAcebGYplkyRnc55ogp/ZoTGDejEepUHwV
         HdMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YOkYzbdwrK3erJxT/8VVeXO2pSguTCaTl6nHasnUixs=;
        fh=ozMqthMvtsrcbNlHEKvgdH4q88KByReK7SUFqoQVZls=;
        b=WTADyOLA+j8XxtNFyuboZ518cEaR5cSZleqmrNXpHSHQKURfQrrc7cxbOwjsAf2+Zj
         PmWckZrt82+RTvP2DJt7GKloheEGYhrh6ZgLPcYmABBfAUBR9n4FM1wSsLlGA3F/KXLU
         IcpTiXoHt0CmhlmESo1+phKVSkyzTYqtCyeoOkj9r0SiSPbKjqJn/5p8i4YPGyHlpW9p
         ky3G0py0jCbDV5JhHaoSjJW7P1EP3H+cYPPBJK8OQHXd6L+vQsCV+FaKDOY72Z+EIox1
         BYE88lt+E1HJAIMyvRzWrMmIfn5yszPX+2Pduo36zqXT+NTWHh5+dReIsP8Jn/Cz4MD0
         9Rqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035749; x=1796640549; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YOkYzbdwrK3erJxT/8VVeXO2pSguTCaTl6nHasnUixs=;
        b=JOgFwpICvXTUcz53FEAyuuoC6F1f8/CYyg2K3npFVxBeW6WE88uFz0i/TbjbQ1OQdQ
         LlXBnUwK6eoY1ejpnD8doWh7zSLjn4vfeP0i3XtsTmClM1okjJX8xlGiZPDimNcSLaG4
         UIEO6RMvhSIjgCTAA0+790ZcikeWZeMl6oBB8ID0zmj2oiNvPYuB8ai2sOYfnXW2HpIJ
         NVrlOJ7awIi+0PZBDk1P02Eneu/1BrErHzJ2CcHHD0MXCDrYoDR9R4H5vCUbjAGZXrow
         tqVGj3Du4gdpbSjfk8YKd0So3Z0UNO0M5w1uFwetIIE9+jS2C7jQYOA6rLlh0n/IywwZ
         O4JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035749; x=1796640549;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YOkYzbdwrK3erJxT/8VVeXO2pSguTCaTl6nHasnUixs=;
        b=Vnbobn0ROTFhd+NB+D+SPMzpXEnEUP2AjHwzOZZMJEI1x5XKqIcxZ05j5hZrzEKOoF
         BND7RAXXysy7xTlS3rcLdNS9URsmDWuBaWix8fTe46aWiHSZ6qD8GrfNhB2Z320GMZIM
         5rgciP0blptjsNNCRfvetzg64/5UDswWCh9CoYxZD7Qh0VsiUFTn8L7LtMF1Eaf7+GUD
         HhJBqA/HIANE83MsDUfCuNgPuw4VY5fu9zO+5oUgJmvVrnb2LjE/d+fTUMuPsmVYaxTD
         m8IQZZmPRewpOtxNp8PwtlDCWq/0hlrpn8vYF8r2muawvTe9P7rOtpe/GHv+qYv2p+98
         VsKQ==
X-Forwarded-Encrypted: i=1; AL+hErGV9QBfVq80o5MyOp/lB3ZfsDp9c+5pZEONmEO/dAhqJipRgTW9qpu81+Fg0F1tNJ2P//iO4AhgJAQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TDG8badFubcCKmRDqdu8w1ipJ3PYxMyuTdmBI2rbQJK+Lv8d4
	lsow+tJoLJosA4c+ymuY1ssC2OR2EMMuEbl3/DYV5AZr4zgI6nPSh4wrWGcQbbQGm0qGzoirpLT
	4GzSIsVtKGt3eCSFTvKf7dpze9ypH1d+YgdgPqhnMAJqLdYycIzByzD0LQ9sqk+UZsxr2fXzsL5
	dXAKDBUhf0kwo9qeSuCaCMDCyff7RUA7Ddj/n7gw==
X-Gm-Gg: AZFdTZfqeHWmLFgEDgzHtxFK6b+PSuPkH9ERF/51UzJqRED5hMSGCId2n5ZdxQGdzdo
	z4Dpmwajt1hR27BV9Upk+tTwdbkJ51LFx1QZ60hePBY7050jZ9sHRnIlf7EpxTKder17ovlUKhT
	qJxCl7mh8qID3aBhQXn1FspQd5L2jey38Kdz+xrMNGS6b4nd4YHSO8721rJw==
X-Received: by 2002:a05:6a00:600a:b0:8b6:594d:7031 with SMTP id d2e1a72fcca58-8c87d51edf1mr32835671b3a.59.1796035749395;
        Mon, 30 Nov 2026 02:49:09 -0800 (PST)
X-Received: by 2002:a05:6a00:600a:b0:8b6:594d:7031 with SMTP id
 d2e1a72fcca58-8c87d51edf1mr32835649b3a.59.1796035748902; Mon, 30 Nov 2026
 02:49:08 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109153510.7161-1-hjf3108@gmail.com> <20261109153832.7377-4-hjf3108@gmail.com>
In-Reply-To: <20261109153832.7377-4-hjf3108@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:48:57 +0100
X-Gm-Features: Aa3M54oHqZe_5rY-27BxvQKtal6eqqKrAxkLIM1jI6SllkCd4mvCZf6619UufDE
Message-ID: <CAPx+jO__nDQsK8wQecJ1A0q9aBUifptVQb4r0pRdT-vL9KG-Jg@mail.gmail.com>
Subject: Re: [PATCH 4/5] memstick: ms_block: keep the power off during a full msb_reset()
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Maxim Levitsky <maximlevitsky@gmail.com>,
        Alex Dubov <oakad@yahoo.com>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Hemanth Selam <hemanth.selam@gmail.com>,
        Yifei Gao <gyf161023@gmail.com>, Maoyi Xie <maoyixie.tju@gmail.com>,
        Andrew Morton <akpm@linux-foundation.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: jNC4389R-RIf2owt10f0P60Y3YMipyPr
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d54a6 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=dfHkaX_EcPEH1Bns:21 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8
 a=5orRrqHCM5FEE6yDRBQA:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX1enLbnmYfSeg
 DSrWNiPu6vOeuFWQYQPQDZIi5B6tvSfcO3T30oRTW1SPvXikIASVpwq64iRfIRpHN0b0WUuuPUS
 5k/2i1rNrAK71CeDPkeICujbsYXP33uhfUfsMa+DUPq+tN7uIO8ws++xzNS3BQt44tFxtRVnXcu
 nuoEkva7vZhyx0P0i/PqvDSPXOVwM262aPBSfk/731jMBa9JM7apb43a3hWYLw9JEqbaQMuOqOo
 X8hW+s9jjYDubhs25TKFZoY39GTZukhPO3/92bzsLEDXZ7zo/2tvMDCc5HvXa5IjiLKyvkhrK+k
 QxE6eIJlXXT28ITykCfopFW9POogdelC3r4cAt80AJFNK73DoPbvdyvXzA/1LNsUxb1clfUHZp2
 X2JmZmA3Q3wtFLjBe88l/PaEfR/G8JoAwFDpNaqaGcsdYr0ZshD8rpQD/O/L3Hbsy3a0O1sY8uy
 j/oRdfdRyqt7vwBNy7w==
X-Proofpoint-GUID: jNC4389R-RIf2owt10f0P60Y3YMipyPr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX3l8Me3IpWwXt
 TvLuYz7rH9bijUhnA1OV4hisoifHlm8SrYU6dJJKVqN33s3iXEJ/DiffUAU2b6L5/maqT1KyC5a
 Yr0v2/2RyifcgZY0bUbYcAPB10UbbB0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

On Mon, Nov 9, 2026 at 4:39=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.com> wrot=
e:
>
> Keep the power off for long enough so that the card properly
> power cycles.
>
> Fixes: 0ab30494bc4f ("memstick: add support for legacy memorysticks")
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  drivers/memstick/core/ms_block.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/drivers/memstick/core/ms_block.c b/drivers/memstick/core/ms_=
block.c
> index e373eaf92530f..66672235a4584 100644
> --- a/drivers/memstick/core/ms_block.c
> +++ b/drivers/memstick/core/ms_block.c
> @@ -740,6 +740,9 @@ static int msb_reset(struct msb_data *msb, bool full)
>
>                 msb_invalidate_reg_window(msb);
>
> +               /* Allow enough time for the card to fully power off */
> +               msleep(20);
> +

Why 20ms?

>                 error =3D host->set_param(host,
>                                         MEMSTICK_POWER, MEMSTICK_POWER_ON=
);
>                 if (error)
> --
> 2.56.0
>

Kind regards
Uffe
