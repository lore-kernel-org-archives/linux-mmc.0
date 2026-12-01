Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114875;
	b=XvNT4aILZlCUNgKyZTQw3aNhmsYJ5unQ80pKiekwc27b/MAC4ZvjzL4e4xlKD+VSN+V2
	 80b84mzElqgxuDiVrQKoiQspnFrAwawSoAkPVtv5QiRj06BecfRAb/mvzANYWqKqDcg7J
	 0arOyxRUjF+ajoUHLfkig5Su9LHZMgL0IcjoWUe/3foCPI7b5/V9bHl70HvjYoPz+34A+
	 NS0m5NcRpQ8E8n6lR9wSRZuRMa6EEIiZmp/MssB7ei2jIr+IebQ7nFCyyuvSfCzMQHvgA
	 wLLUyvG+id8287QfvA8WUSbsRfIO7BDG+lhaGupBrAtVy4lXVNBplWJcITHVvXJXR3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114875;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VL7hk5rSfYb0iQoNHD+mtns7a8OVODB6pdyk7FIoLiY=;
	b=2szRt61QlDxONsybckCl/1HxYSUEBsDH1ypy5t3GcmW1xirSe3oEdAs9mXBvPygAKMgs
	 RfHroGkjiYn1lnRrMIvv+RmoM0Pb3gUniReSTcs0F8IPUgFdY1cdyy10Y/tLGDAc3mRbM
	 4CBscAyWES0Z9ED1AWxA0HMOZfCrPwJ6h3r+E1MnZ93o2xypo5Ll8ZxTSfyitOJzojmd3
	 0aGGgJrdo34bT6HDrObMVjcturLWyQeIkmjwXtsozRRnVVNBVMGf6C4PZfS0PkMwlLaMi
	 sVH7lgO+HAUOSG/IlLhcy9maP/Fym5TA5RreOM4d0U+GXHRz1CDv6RjAOavlLtDLMZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Je1zTvUm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G0+qo9S7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45531606A335
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 08:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45531606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Je1zTvUm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G0+qo9S7
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B182gba1044286
	for <linux-mmc@vger.kernel.org>; Tue, 1 Dec 2026 08:47:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VL7hk5rSfYb0iQoNHD+mtns7a8OVODB6pdyk7FIoLiY=; b=Je1zTvUmgWp0qv7Q
	f7R50132i4bR8pUr7TSYcEszRTLqyVr9W8kgLULFCSDmiQQkbVNNo1SqAzR/ZbSe
	y98sSwxmH2l8TK/ND5hDMnPSq8q4HLqcT9/68DsLSmCMe7TSt9GW81Nh+fy/aaXI
	up2zo9QZWtiJ8l5wiEYFrXbCr+gr+phqfJhVvdYGTP+4iU868MOny0MYeOQG0Vhk
	IuWd2AEnKFxYFDeHFtTCrBiT9lIuimEML/RQ6zb3LIGGorGXKAcOmHqB+0K8vkqu
	BsLBBnVKIeSVLfPPlBd+a8j3t8ljctiI69PSlwHHn9kg/hsaAJ/SXNBNoennTUlA
	0svVOA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke31sg2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 08:47:54 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so10247647a91.0
        for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 00:47:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114873; cv=none;
        d=google.com; s=arc-20260327;
        b=jYV1yBSaYYsceVyGrgkhvH7y7ulJuloNuoovxvisWjaCQMfxyp4Nw4uAWMGt7GD9m5
         kuvnPmLaPM+WTFAr/grrlj7ZYkbWmtc/Bm2OINXMt7uOvB/gK4RIS0BbmU+fNrIxglO6
         QsNUqwhZWMBQec8U5mxTQhZZzzodz89gtJ+40pEYE19x0QOHaViqonIXOuu1hkTNA7KM
         2z2NMq9fivvAnapfAAoye1SI/b5CW0v1piMaJMojDgxR0pylkInBSGPmgYIdU9WynZHh
         UBp0Drgrdzu7uWVOsz2WpI6Qi+s9tl4oIfuTjJuHURPyo97oOjLtDcYsU28FPc4L1ZEC
         yQEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VL7hk5rSfYb0iQoNHD+mtns7a8OVODB6pdyk7FIoLiY=;
        fh=5ONsORK/iwNI7VRCGOllA0OZKT0z04kTPJVGXd+gyUY=;
        b=faC3orSixutHmchyoHoNPBIeT1lAsLx/TCCusnlDS4pwqoNs4t46cly844eEO/+KUH
         oXQCtfi54mKrZzKtllCPu1/+ShmTf2Qnywyc04YF9G3Ge1Q4MQhTh9OSd8jMgHjMsgyF
         MsTzXaWRfM4IQ+6R4yC2bSqP8Mc+lpJS7M8U3/6J/mSv9YJuXXIoRLGsyyueOvZca/3b
         pXtx/RcgfdVXJzlRoLF1AXVv20VbITdeGmGuVagSDIX1Tu5K/6J/7CIHCzUIlnsV/DUp
         j1McqhMQkJsUDxxEX2CJSVGKFPZsm9CL6kHqIrHJ5YPjQuWbquXfu/TzcZ08MC3Ur61F
         dlvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114873; x=1796719673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VL7hk5rSfYb0iQoNHD+mtns7a8OVODB6pdyk7FIoLiY=;
        b=G0+qo9S7H7EAxbccgrJpUpI32O66JZl5KodUt4OLYmsptzUajcINpNhy3V5LsNSiDF
         y4/BH4wzST6QWj18Cf7CZmtIuzHEmps5ySoqO+uQumTzNK/x714FT4cDKj6JGXUO07h6
         TAUShm+ssIS++/BZTFoJIM7sL5HK62UuPd6+QnQRzfZxmDpbeTyjg2Pzn+Elh6umsXqq
         us9hmBZ5lEGIyPEO2MEgpp2N961hRxOWEREyvqcpoPtxOTTLRVE4yM6gcK2Kbo8G1+jB
         pI463fKqsUOXpS/ONZiYFCZteEBRkxZBVZTrusu9mMeLtLO6R25fv1YageOzDsYuD6vX
         EJMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114873; x=1796719673;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VL7hk5rSfYb0iQoNHD+mtns7a8OVODB6pdyk7FIoLiY=;
        b=dTbLDwqVn+bLJpFY2OWUhbCCj/KrVxVD/pqpjBx1K2Rmh+JS+Xe+pJlITpwjR0+lRk
         p9hzjxoqeU/TtVnkSKqEVGY/PuQizcFYVivMJXIr4uoGwgb/rVnkCc8GxOGNSUPZmOTz
         ygqV4lIIvdGOw5m2t4WUhJq+q36FihONGqK7sgw8nMT74R9JCY9OGtmLPBmsJiN9bvVP
         TwWd1XVZsPaRKvDSMZ98ODd/v2C8oxuUIsfy1MBVR9hBFZdFx9BxxJTnp3SpM+eO2OA0
         1V9CLk9OyBxpu9PSXMX0zkhxZsypv/kcsxJ12lZi0S/zZ+tsrH2qUZJZ3KeXsIK2MrnS
         +xsA==
X-Forwarded-Encrypted: i=1; AL+hErFroOv01lUsfLvqqLt216gkW3CA/dDQwjzNCmpFmCxDycPCFH+9w0J9mLoQQocobbxBMscsCz9e8wY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6JXILwLDuGVzu9eda850ZlZe9evt4YiihaEJVnw4b9kfeeLqc
	IyVWMRvQ+ScCp+btLfu5YHkKhU6PdxT8i3FXzYFpwQADSyxKeHT4rooEWRuNwYdG4wDT/6Yj4xj
	BC9xmTsb9nxIxBcW0zRqWksOF+YjVv8mvZYNrsJ33rR+0DS0DRFIc6POMcZCtdC3EhnrscR2Fud
	dAoQpawY2Tm1Sk2mxAFd/9C0CwU4Ipuyi3vY6XeA==
X-Gm-Gg: AZFdTZe0/zfIln+11P7WyaVDhsTli+hCL4mCsE26tia/apfc8qkpQNgqK9uuXWXPBNg
	kQbvuaj0YCaw/oGiH80H9WCltQ3nx6S97hFGqjJdnEBB1JlmlBYNDt/jWepZwfUu9gUII2Nfdqa
	pokvG7izvl/jcMfpjP8FbHzMRucFzdniNn5VfZCF+E4Z0WHDEFG6gO4Lm/qw==
X-Received: by 2002:a17:90b:4ad0:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b41c95e7cbmr37814451a91.48.1796114872839;
        Tue, 01 Dec 2026 00:47:52 -0800 (PST)
X-Received: by 2002:a17:90b:4ad0:b0:3b3:cae0:2b68 with SMTP id
 98e67ed59e1d1-3b41c95e7cbmr37814420a91.48.1796114872332; Tue, 01 Dec 2026
 00:47:52 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201083948.2283803-1-arthur@aheymans.xyz> <20261201083948.2283803-11-arthur@aheymans.xyz>
In-Reply-To: <20261201083948.2283803-11-arthur@aheymans.xyz>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:47:41 +0100
X-Gm-Features: Aa3M54otC15hf7tNVGpPwS2afXes-UDDoqx5xlWBQhP0rqPRYhQWoesYmH-Jf7E
Message-ID: <CAPx+jO9jNVnbUbfmn8FQRG87ML-PrnJvLAOXry-qf0SW6AW94w@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2 10/12] wifi: cw1200: check
 sdio_enable_func() and IRQ subscribe errors
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        Solomon Peachy <pizza@shaftnet.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: ccJoxojwsGbxNZNH4SfnDePEGhPQ2BEJ
X-Proofpoint-GUID: ccJoxojwsGbxNZNH4SfnDePEGhPQ2BEJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfXy2xzLQCv8D19
 2JUqTEpKXLysveLLzPeRdFD9Gku6cQHhVnEBFNfk1FfYUSy+q5CrrH0qq7bXdjkjQeCtoAfBvdL
 7ajsLaJNgj/+u1lNiW1xjx58xJp5m9D90nN3TPB8/aldE+vf+LtQfj0EdfJpV0eRjN7q/Mjod8B
 Vea0Do+lPissx1HMPV/XdWb4sO24dFbx+QxZwFwed5rwa33bqGDNXBL5VgdkxYcRy2vbtGSAuPX
 fZfWeiayXL0+LFWmmQJ1cTVCeTnH32H9ni9iLNG3BqeVZQgsygrQT405CGuieIoONMAmrJy7kQc
 VFSNRbKamOUBzgvOdiBm3ijQkF0T0jv3xwFu7JwhkfayyA2BoeR7crQPTH3ChcrpnE63KmNxpUX
 eYs9LlxnniJO7bdTUSSr1TNuj6b5TFPoJP/S5FVKUBy7zFfidBzx27EZ215Z0LfYAXRmQG2meCe
 V7rwifZTOY4XgVO9E3A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX/WEeClsbnRIm
 0OjMX03VVz0MVw5swfYfSueRyG83GbSgoPHta6e8of514NfIQHsfr4lgFWnDqyiiS1jdAhAnM5r
 ujLcYigrW50Vdbc6h4MnB8Ji1UQhrpk=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e89ba cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=uilk29dTAAAA:8 a=VwQbUJbxAAAA:8
 a=xu3WEwhe1dJh1zfISB8A:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=tNe2SI_PI4W87SiTwJ7E:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010034

On Tue, Dec 1, 2026 at 9:40=E2=80=AFAM Arthur Heymans <arthur@aheymans.xyz>=
 wrote:
>
> cw1200_sdio_probe() ignores the return value of sdio_enable_func() and
> overwrites the status from cw1200_sdio_irq_subscribe() before checking
> it. Handle both errors and unwind setup on failure.
>
> Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLA=
N chipsets")
> Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe

> ---
>  drivers/net/wireless/st/cw1200/cw1200_sdio.c | 24 ++++++++++++--------
>  1 file changed, 15 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/w=
ireless/st/cw1200/cw1200_sdio.c
> index 2f25cf0028eb..b992f6cd6e79 100644
> --- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
> +++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
> @@ -330,10 +330,14 @@ static int cw1200_sdio_probe(struct sdio_func *func=
,
>         self->func =3D func;
>         sdio_set_drvdata(func, self);
>         sdio_claim_host(func);
> -       sdio_enable_func(func);
> +       status =3D sdio_enable_func(func);
>         sdio_release_host(func);
> +       if (status)
> +               goto clear_drvdata;
>
>         status =3D cw1200_sdio_irq_subscribe(self);
> +       if (status)
> +               goto disable_func;
>
>         status =3D cw1200_core_probe(&cw1200_sdio_hwbus_ops,
>                                    self, &func->dev, &self->core,
> @@ -341,15 +345,17 @@ static int cw1200_sdio_probe(struct sdio_func *func=
,
>                                    self->pdata->macaddr,
>                                    self->pdata->sdd_file,
>                                    self->pdata->have_5ghz);
> -       if (status) {
> -               cw1200_sdio_irq_unsubscribe(self);
> -               sdio_claim_host(func);
> -               sdio_disable_func(func);
> -               sdio_release_host(func);
> -               sdio_set_drvdata(func, NULL);
> -               kfree(self);
> -       }
> +       if (!status)
> +               return 0;
>
> +       cw1200_sdio_irq_unsubscribe(self);
> +disable_func:
> +       sdio_claim_host(func);
> +       sdio_disable_func(func);
> +       sdio_release_host(func);
> +clear_drvdata:
> +       sdio_set_drvdata(func, NULL);
> +       kfree(self);
>         return status;
>  }
>
> --
> 2.56.0
>
