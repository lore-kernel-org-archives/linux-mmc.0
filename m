Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797342055;
	b=iUHcn1JomMvUNRegpapd4IKuY19MK2S41G5AOQZOgFs+/Poz3yjkQVmRqPtVrwmzKuOn
	 WVZKRhs+O47mvG5+iAmYo7cVol7jRo/jW50p96by6yAM1PpYS7sTmL+RPDsdFMyR+weBp
	 7V4r7ie2l6Kf7sir2J50uCsj5nxftgiRovi2FLs83a2oI4NArP/A3HaIZWaUsICPntcpg
	 c7JCLL5+NKTtEKkJpyNrVlSAZcRNgXzk0xq4Nof8nIvKry/WbN8llw4cAbOl0bXsVjhXC
	 f1Whb7NSamwC4Z/UN1cgzHD3Nkp/XtsW9Anyyu8PmvPcM6RxfJPXC9vu8B0lySijEcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342055;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KNUrOeadlN0TiHMQQCEorLqnoh04DnTG18CH8gG2844=;
	b=4ZSH6ZVYximqolnMMUKUuY6uxG4uTPklfTc6IGEN2BHfQSQzey6y9aVWaN09DWhHa1aA
	 Kw+6/LUP5rL9ihT0Tv7srqgw4EtF8MjAb2VQTQyCwEyia+bWHNHegyQXcIzZbgSxi/Y85
	 12h5RFod+VCrrc45GyWSon2ovnqr33y+Nwn+0Wp6rYX/LiEN5Mc2bk1EL5H05WTuewjhi
	 Uf5w3e+gt1/iwy+5O2FiVEzZCkTuJD1X9AB+exnghMCt2oNsVlZEfof3Wm/G2CGaL1fQH
	 PuIKGMN9dyvPBkC4qJtMVRGXBLh81YM6D4eKXRAn02kIEtQm3sBQjGy3wujUcsE8Wkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JV2OMeoa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AoYhVP22;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F892606A322
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 13:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F892606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JV2OMeoa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AoYhVP22
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD15iQ3191581
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 13:40:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KNUrOeadlN0TiHMQQCEorLqnoh04DnTG18CH8gG2844=; b=JV2OMeoaz1ic3q3z
	+G5vD06nAAhIbC25vmyAgqspnZhJxmJL1nRGggATh3GPArzXFaKIYQEuvk1oOp+L
	/p2ziluEmkswuW1I34u74FFB4IBALidA5q2M2IGt7Arn1aLnkILyZjuDxckZsZ+S
	fTJzlZTvljOn0euJslyNB2H4G5txQn0Hq1rUdC5JHjz5janMZT0F+U35yQZTO9+y
	ZbOoU1+svMwaLeQhU2wk9NUZtjZPQyrIO3LDlehhn1uW67G5qrmBrPZuDPMGV0xH
	9aPeR52a2niiOdg8+nnnDkUrmCs/wftaROr3bnuYI7Nlk+O4LUYJ9eBVyaNHBBOc
	KkDa2A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1mmk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 13:40:53 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso995688a91.3
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 05:40:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797342053; cv=none;
        d=google.com; s=arc-20260327;
        b=OJ7TcHjATpSzfR9IExxGRLiaXfCogfnnxcT4xuCR/Ysf89BGyGYoRvmSEAn4NN5NhN
         R2C8jCuxH3LEHajqcKkgcI8tjtgNo0da1F7FGp72zoGlygFocohDVS27Hw7+1oEg6sVh
         w5mXnYsuegRN76N5o8Ep3iQquxUQCqmZhwWeoa1rGWYzvIKn+kw1l2wgKvMOvZXOoG/H
         c+HQOzkJzj/xEbumePundW92xYWlRWO6IypVFev2lgfU/wWcePMQk/hgYu48ypFXfpVy
         R2PIPQIQ1lf0nadslb0/wTAMa26WDbgx1klIsJ7YKi6gFp/psip1GfutIpddOTd/k7tD
         BrLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KNUrOeadlN0TiHMQQCEorLqnoh04DnTG18CH8gG2844=;
        fh=cttnvEDHQZuG9kFEJvNd2J0UDBZevSLFsm7H6J6QpXA=;
        b=d42P1JGH6zrQfDbudfCR0Lc8YEiW3rkbQGQmmJqLRO+6mcvWZ0egoS/wJRmoSKVBa0
         uDsg1FAlIz6MUWWAsbolrG2x1pPBKwhkvI5hmDAk3yS/q9zMujVnZH3mgfXX7JEiM53U
         FjjngzvwQK8pQP1F9ZOiK8GOV+hKOEGOzC8Vt2IZ+1Hbg5T0YKhO1s97/2uz2kMZ0JKt
         9NZk9Yx8c5CpHGEzWfIlkUPwSm4nuhOpkvimTSz7z9QPAs/SfYzjwiXDADleTvw7xspB
         ugHK8UEZJbulOb2ZhzAe9TUqwibjEtFCrSuMd9RKx1XPDRe6notKGjEtmbdQsgmxNIO1
         hkeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342053; x=1797946853; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KNUrOeadlN0TiHMQQCEorLqnoh04DnTG18CH8gG2844=;
        b=AoYhVP22PzVtL3EhY8VO+3kpfIBrrOhoKMWJ2oe1pzZ4zNmXUIoxRG8c5Oior28Ob5
         SIp+JNXXJGrmHqo8iAGl4RUirWwosKPmbhUTkn6CPKm70y+0+EvZXEDrK2bv2NnMKEyM
         Swr5bnElFFJj+MpIy8hIwdGD7A/BaGO8MKM0TIrWD2tQlrm0c4yQtGluJiQ/r8TauZ4A
         gTs7mi/q001LCaBPJgZF4kYAl+tRlbXi6G20AbqsfYcUb04Z62kUwWv/KwWg1kIoey/Z
         xzTqpSGXVy86SCxGNlXs7/rFUnAJoxz6wQ28vzbgD7z1D7F7OcHzFFgPZxkgf3Zh7Ecz
         mzdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342053; x=1797946853;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KNUrOeadlN0TiHMQQCEorLqnoh04DnTG18CH8gG2844=;
        b=mzxNK5hPCaTDqadPuOfC+JzmAre9LSr8jIxOis10+6V1NdsrNgozctHEk/QQ8ESJdW
         k/isRlOaq5uzl0R22pi5i5G8412BgHYEC+Qu/OVZ4OwLo0y0U74gAWUcWAzLz4zBH2Lo
         TjVHpk/9gPDu1t/JSMD6pBCWo0TELFACmSXeQDNAF/GAz8OU5TFdBznwPZYUJN0HKh7n
         7QukoIsbsYuizfrsT0jCu285Spq90cU/01mGlOKDuop2nptJbXl+Owp6z0+fAEzhtES0
         +1EoykpYzFPf3nrGoEPFUDc/qXxyA+Ffw3q6aOJ3j8G9ZYIyCcjTMrYBOeqi/Bwq0hhB
         jsaQ==
X-Forwarded-Encrypted: i=1; AL+hErHBpwe3MhlHu/MXgKJl/b/y82SOzw4Wd/zbT3ZvNJfV6YqL7ItiScayfsumCU6vuXGasnpv0K65XDY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUDmr+faQIvhlF7KXvjEE8Qa2RNV9V46XUytRObvbX3iTnOj5P
	Ov9F/MP8Kgx+7z6E8G5VvP1FpfMY+AsT7usu9NblSr9RlMOgtKSWO9us5i5l4o0aDwj154TwuOm
	ic5S8EpTLrnu7NMcQiYhJDFVrPKmSI/GQ4taKrRetF53ptqDbzNeSh6ibllm3sJvhObKO3G0TUE
	FXtJa98iuUo+J41L1/5sfN7VhRQCUzbEkP5rzWGA==
X-Gm-Gg: AZFdTZco3c2oe+KnEUr38Jf1sbnVnpD2TmqIClHzsJtnDA5GQE/uqDQ1UiVai1+JxNZ
	uXJrfyZWBpj1b4m2FfOfef3PigQk3Y3i/U9OzZuH4D3Bplg7M9a9yA5nup8wghdNFXsyy//qRe/
	EVYgRN1TW9iV7lca8Lpvnm/oE+ZgGR2vYw3PgVXHo+YIfig3xOlDnI1Uys3JOXsh6LMqMJ
X-Received: by 2002:a17:90b:5630:b0:3b0:cc6f:1046 with SMTP id 98e67ed59e1d1-3b8ea03101dmr7576443a91.67.1797342052989;
        Tue, 15 Dec 2026 05:40:52 -0800 (PST)
X-Received: by 2002:a17:90b:5630:b0:3b0:cc6f:1046 with SMTP id
 98e67ed59e1d1-3b8ea03101dmr7576415a91.67.1797342052503; Tue, 15 Dec 2026
 05:40:52 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202103431.3727508-1-arthur@aheymans.xyz> <20261202103431.3727508-13-arthur@aheymans.xyz>
In-Reply-To: <20261202103431.3727508-13-arthur@aheymans.xyz>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:40:41 +0100
X-Gm-Features: Aa3M54qC0AatMh7Ya-OSRVbtw_lFed-rlst0Qmu11sdF_6cuZ7Kvw_fbum8dFR0
Message-ID: <CAPx+jO89M3-2B4pAgMk=_bw-AxMng_wCY0nh+Psh9qd=6T++3w@mail.gmail.com>
Subject: Re: [PATCH wireless-next v3 12/12] MAINTAINERS: add myself for the
 cw1200 driver
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        Solomon Peachy <pizza@shaftnet.org>,
        Pablo Mazzini <pmazzini@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX1LCujV8xYZwP
 VnYpOAtOlCrluMJZW14p0mnuFZ24L8xORBNneymozLoFY/B4+cucRdgnhcOiDQLmUJSV2/FAa2W
 u5luqOIdpiVFicckeysN8CDOmKEMNSE=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b214365 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=uilk29dTAAAA:8 a=VwQbUJbxAAAA:8
 a=GV6kHvvFCn8kwrshgGQA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=tNe2SI_PI4W87SiTwJ7E:22
X-Proofpoint-ORIG-GUID: FX5-ZPYQGoLKUnSZRaNMdy3PGpUebPrM
X-Proofpoint-GUID: FX5-ZPYQGoLKUnSZRaNMdy3PGpUebPrM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX/O4vQHxBbKyX
 pd7HAt9/cnNXS3e8Y8wR8dYGm6ItnkIKBTk7UvzptcKp+UoVPv4Q49WFoRhBLDgOUGPaSI3XJ7O
 HAYh9AgDuDt9B5v8C2rlJACfduN+aPTjANSvp7ZcJTI3dud0iZcFDEaF2Rt5Y7RBUjezzfM1Wyd
 gO2NEI2NyOixNK+B5XDxmvX1m/3YBD03dT71UoUv3BqVETMihJdW2GP/Q8cXf7uY1xip+rn3Bsy
 zaifJB6obWl7v5pQx3rVyj8aJMOcJqslEuHiBDv8LhSi3bHIjzsc8i4sZfZ3rdCe1SsPFjgtphw
 QNmLJ+SAj5QFvDBj9qTVUrjyEJZaus8Ugqb+zlgUa/MdkWS3UR48W6d10ZW6JCkIZO3M6bkHI/I
 KWrDGp1t3l7LSYARGbQOQM9PqguEM0rCkG3b/rxdVAWmRylgK+xJmiwiHIiGzXF6nbq1xRjg4/f
 vgtVqneGIv0QEqu9pOQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150054

On Wed, Dec 2, 2026 at 11:35=E2=80=AFAM Arthur Heymans <arthur@aheymans.xyz=
> wrote:
>
> The driver has been orphaned. I am adding XR819 support to it and can
> look after fixes, so take it over as Odd Fixes.

That's nice to see!

>
> Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>

FWIW:
Acked-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe

> ---
>  MAINTAINERS | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 6e7b5f6beba4..3ee6e717bfc2 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -7209,8 +7209,9 @@ S:        Maintained
>  F:     Documentation/process/cve.rst
>
>  CW1200 WLAN driver
> -S:     Orphan
> +M:     Arthur Heymans <arthur@aheymans.xyz>
>  L:     linux-wireless@vger.kernel.org
> +S:     Odd Fixes
>  F:     Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
>  F:     drivers/net/wireless/st/
>  F:     include/linux/platform_data/net-cw1200.h
> --
> 2.56.1
>
