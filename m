Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796053839;
	b=synUss0hobcUWDwkuR6InduD3p1KepP4+LGO8YWd+fmkVmBFsCQNDulkp3b1txMuVQPO
	 fw6JlbADuqF54JeDlORqKXs24omCRs5LlhVqnXCd1f3c+Z7h1QH2pXHQCUYjv1K5nyypL
	 Bl+LvqxE73hChCpJUQe5Vs/K1GuSfeWS+ewjBsvZD++0ykZ/kDBHTkLf6DD8gCBXIEY2+
	 51QC2m0oumf2Qwemj9orfKPbfy05aFts6QhTEDk0FVm+rxXSi2xvScl5302S8m0ZfmR37
	 SqPOYuu0HgaZRRxjatdqoIZuE7Y+ODHKgQ4WOsBnJ9WRB5QhI548Lrgf3UL+Td3abPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9/0usujd1L8twvC3tSGPaDb9G5UiB+ym6Em1x6Hm75I=;
	b=cLYaRAJ1H2TLQRxV918aTQ0BF0z3YsHMCyfzk3gRdtInI6z6chLCxFflKaqQu7UVb1UT
	 tosfzr1v+gyS+hqoOpfJHKbdkNgohO4m2XQSukgs/mB6mnH1WxqE9CKr4sLh1cc1DrcZc
	 yUCKp2GiPc+rzkkwp5eGYhqxp8AssTsZxAlmO+DmAB1TQGLqif7KSgxulPcl7rt9NKrs3
	 rDAR5kmri5qN1hNL4QJhL2SArbL5/b6kMcojZ2xF1S27ywzdpNR9ePODtxxooouWK9CSY
	 /dR3jFeaDWSjJO9fRaqqA58CmCNKstygsVDSxN2SyDklLZ205uynFYTjadtbLfFvxIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGYgImXa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OT5oC0+b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488E3606A320
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 15:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 488E3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGYgImXa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OT5oC0+b
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjvg21406646
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 15:50:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9/0usujd1L8twvC3tSGPaDb9G5UiB+ym6Em1x6Hm75I=; b=YGYgImXaYE9OQ6X0
	wmaTXnsP2Jl1twBxgHZJiLD5B0J8BwRE6rkjhHpwfk7397JWl4FJlHlC0vPFB4dA
	kqZCpCNxTTqqCYSIo/ywlZNUbhML0VtBB9/F0dfGGokeZ1S8K0fiBdUxmNXlDXye
	YdFnksskrX9511KggnvJfmmju3q4ecmTyvUYxxJzb8Y+KcEHdi8cmya7PhfW8r//
	VeyJpvQItvU931AQb7pFTqynscgboMXLmAKighEYcb0Ac3PvoR4oA0KGzJtOnWTU
	pZ1HGFJpYRs9VLnaq2XSXaIP1TjImNjYirKqEuQjcFUXbqE8PXLfXg2Fv+Br+zRh
	0eNbZw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrj1px-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 15:50:38 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so8213876a91.1
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 07:50:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796053838; cv=none;
        d=google.com; s=arc-20260327;
        b=Vbg+3L8O7fJ6ZnCPQNtUzSC8pkGmz8MSu4RSOhxOVJIjJy4fGK6QK2HWWygP08Q0eK
         apT658fTv3GI822/DJYZd+hwSDcgIGQ+CYC4G8iZ3FuhRn3D0m9KKkrq9N15FuJhsHxe
         gVpqu0P6xKhThRGfepszuMoHddr6ZgU30LYg9FttwfQaZBswFhyvJSan3KdAr0850Dtd
         kmc5Wf+LxdUELjS+AlT0h28HvRd9/cnn+EikDfStiuTi4IwdZJKnABKplxPzoQM2zgkH
         3ho5WT+S8k5NccfLiRxRBAIbgRxQ/yNKlfFK0QkaQihQ6f/avYLc4LEZZP2gKgj5fVqe
         ZTJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9/0usujd1L8twvC3tSGPaDb9G5UiB+ym6Em1x6Hm75I=;
        fh=0oViQD4CUyTLNyGue7cTjsH5yr+qAjUPBaEMJOyro6k=;
        b=NnJ/9n3WzLG8lOUItmbeoJBxBmkpib/hm1dSZr2AH/4qDVLzr3xdv0HuPhpJiZCWX4
         JEmUn+eY0mlT+l5THHhJ9DgG6U/knevV9ooSsJ2gVO6oHIA+DjOG/8c44nwNehU7Bnso
         uDt9nnQ2F1f7yUedDZdA6R36BAxCBtfRVe9mgM9a+9RgkFiAc9FE5owDE+gjIRsKTgcU
         s8jerIzGPuQ1iXECUuRyIBDcKJnRPD31fWOQh4yqzwgeFJt4hNHVNQ1VnioGWdCmVtjc
         +SyMHFIVZLRbCiGv/QrF+ELKKM2sWGXIa2jRLUqO7vPbjiJTmnQAqCTZTL74LYCBggHr
         n1Rg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796053838; x=1796658638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9/0usujd1L8twvC3tSGPaDb9G5UiB+ym6Em1x6Hm75I=;
        b=OT5oC0+bAsyFjAk3KPkCXChO9dQtbn9/VJj+qL/Lq/IsLMfRuqLIj40DwvTU6jmHOZ
         wqHTfRy6aSLR8CMK6aRHfcQZyXB2mLTHUWem7QGsEZL1PQ8ljhDdrOttKwTjiFnEtr3g
         AYmvb6E0bQvQvczYcxGiJiLeih+rqE44kS4KN3694gOAuGpFDbjMVndqlpRRpkXj96Oc
         WKt7D3rLJoLBM1gAnImST4ooHgI8HO777QpWQuRvuj2eM0xZIuHFTZIpLPtUR7/8XF1l
         qy0EqLZhvw41+A0ivRSwa63JtRERmJu65QU9WL9PP4Mu48gLqkquZbFW4rjSic1LIcpc
         iQVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053838; x=1796658638;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9/0usujd1L8twvC3tSGPaDb9G5UiB+ym6Em1x6Hm75I=;
        b=rzocj5GcKlBDJOpOF9RdKl1PxMSOAofDr5SBrnK0yx5KPNAY2y15TSn5DsF8i5BACe
         d6C6gqqxgqpAvnQ2CF1rs1TFJD6nwcbBOtchRWSKJNr3r2kExHoKQzrDj/9p5xXkc0cX
         n8qwPOWOX5qcIL9ANSX34HKTJj/0zVYUC1SI6T4JGB40DZHrbss3LL3PaRWLpalMpuLi
         mQjI1JhHqJ4fsKGvz459oCgHOnIFED44/SzGAL/iER8cI9fd1a86zqw24MBW6lJ5PBwl
         1sAXHlgryBVONpTo2NhcWbMmv9F3KvgWq7tFFcboqbf/spromYH+GHRDlkjX7GEStTWY
         QC0A==
X-Forwarded-Encrypted: i=1; AL+hErHbGfeDNIeIunx1xe19opXQH62ttbF4Kr/8pCfWUdngAAJM+zxITHfuDewm1kRsbfCNg415TIy//Sc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LuQq07MQE4+LLNbvnxaMZACzv/frx+lBmKUch130hiZSVgAw9
	j6hWzkXtw0Xg0PpoJbOCZ9xqTnNDSzbGq/65ZaFKo7PcEIKuQYdyFfV2h5ADxFgEAkAuLZX0Mvw
	vKjkSZV9LLYJqhr1VyR3Kr9yKU9AOaRhGsDC8/KmzxPxee6yvNC8vIGx99RbfONgzksV4nPE+K5
	o56JmHKRbgEOqJ0bYRLbVo0ENIE1Ho0RGs0Aq6KZZSlvcpr3Qi
X-Gm-Gg: AZFdTZcoCmcyx1s7zDdu931cFMZ5Bpt7EOzMOEvXkxTPcseWimTtgvRrLDEnR9uLoqn
	oHAkiBZJqABDRX3wxV3yvGUBzWH65g0uQnQNCnbSA9ewAj+iiaU4TUMjNTJJ9vj+S9GFxmNcO/P
	foWLW/yy74HNzGPY/HEiKMK4dFp9uNZ606LC+pE05vWskHDOnLtRToQqosoA==
X-Received: by 2002:a17:90b:5543:b0:3ac:6fcf:81a2 with SMTP id 98e67ed59e1d1-3b41cb33a0dmr30929220a91.57.1796053837537;
        Mon, 30 Nov 2026 07:50:37 -0800 (PST)
X-Received: by 2002:a17:90b:5543:b0:3ac:6fcf:81a2 with SMTP id
 98e67ed59e1d1-3b41cb33a0dmr30929184a91.57.1796053836940; Mon, 30 Nov 2026
 07:50:36 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119175002.458988-1-arthur@aheymans.xyz> <20261119175002.458988-10-arthur@aheymans.xyz>
In-Reply-To: <20261119175002.458988-10-arthur@aheymans.xyz>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:50:25 +0100
X-Gm-Features: Aa3M54qWNSZYmejbC4qosuWxYpfnZPHcyDoECcnczN4llW_5i7IJLVAU-5Umd24
Message-ID: <CAPx+jO9JCOSEMpzz6KXzoSB2AHSNVZytw=ZmrPdVEWw2KUkjag@mail.gmail.com>
Subject: Re: [PATCH wireless-next 09/10] wifi: cw1200: add XR819 SDIO support
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        Solomon Peachy <pizza@shaftnet.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MiBTYWx0ZWRfX49AoNgN0+0tI
 TA2VxpnLrlkpxtAWA6GGiKL0tSF7urX3unyOEPrmfOXfPGQpOCyCGH2x44qh57xYbmAJ2Yn92ta
 pTinxhQO4CHoM9Zw31YiKsX0Lysw5NO1+PfEbVoN7CsMhdHqvrFXfw2oP7PFIGhMoUKGVcQB9QU
 t4zCc/HYXjtT+KKFkuooztxfDTJtd6bi1aALGPNQI0xwjKeXbYanM+NXkxJJSMeDyQvB/gryBkW
 xTwmGodPpy/s3WEeKXvpQwtRn9KQ9nvZQyPAhsDGPcuf9Lbg6GB7GKLXOtlqw+afvxvLU4QQ0sQ
 Xpg/x4/DOv6XifHAcCJdNwdoIHhgvZPwLf+Bu4XDhcCrnuOdhHMfhV0Cx9V5+fmsyci22uddtxD
 AGVOJj5WVBXmho8ZFIkGD6qSmr0EjV5vCaRwuGt3nvkh/3vBQbhUDkhr7Rl8D8+Z5QJBZtf8LAt
 tF+t+o4OmatEve23rsg==
X-Proofpoint-ORIG-GUID: M5eoFiDceJwxfjqTUlfb6aeK0024w3J8
X-Proofpoint-GUID: M5eoFiDceJwxfjqTUlfb6aeK0024w3J8
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d9b4e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=uilk29dTAAAA:8 a=6h8Mv9ZG8mqaBXYGpqsA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=tNe2SI_PI4W87SiTwJ7E:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MiBTYWx0ZWRfX31DrGREyac5b
 fA9RYAu6SnaQG3b3S+lRG/sGpjyJOXh3vi/EL/h9QVb+tWbs8HETlWs8GCCFhNgbtUeVt8QrOzZ
 HZAblkp14L/KEo4PdJFjstzCSjhQ6D8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300062

On Thu, Nov 19, 2026 at 6:50=E2=80=AFPM Arthur Heymans <arthur@aheymans.xyz=
> wrote:
>
> Match SDIO ID 0020:2281 and use the XR819 download path. Reset the
> card on probe: disabling the function leaves the host interface in
> queue mode, and a second firmware download fails without the reset.
>
> Use the board MAC address and GPIO interrupt when provided. Otherwise
> use the SDIO interrupt.
>
> Prepared with OpenAI Codex.
>
> Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>

[...]

>  /* Probe Function to be called by SDIO stack when device is discovered *=
/
>  static int cw1200_sdio_probe(struct sdio_func *func,
>                              const struct sdio_device_id *id)
>  {
>         struct hwbus_priv *self;
> +       int irq;
>         int status;
>
>         pr_info("cw1200_wlan_sdio: Probe called\n");
> @@ -324,30 +359,75 @@ static int cw1200_sdio_probe(struct sdio_func *func=
,
>
>         func->card->quirks |=3D MMC_QUIRK_LENIENT_FN0;
>
> -       self->pdata =3D global_plat_data; /* FIXME */
> +       self->pdata_storage =3D *global_plat_data;
> +       self->pdata =3D &self->pdata_storage;
> +       self->is_xr819 =3D id->device =3D=3D SDIO_DEVICE_ID_STE_XR819;

Please fix the global_plat_data first, in a separate patch preceding
$subject patch.

> +       if (self->is_xr819) {
> +               func->card->quirks |=3D MMC_QUIRK_BROKEN_BYTE_MODE_512;
> +               self->pdata_storage.ref_clk =3D 24000;
> +               self->pdata_storage.have_5ghz =3D false;
> +               self->pdata_storage.sdd_file =3D "xr819/sdd_xr819.bin";
> +
> +               if (of_property_present(func->dev.of_node, "interrupts") =
||
> +                   of_property_present(func->dev.of_node, "interrupts-ex=
tended")) {
> +                       irq =3D of_irq_get(func->dev.of_node, 0);
> +                       if (irq <=3D 0) {
> +                               status =3D dev_err_probe(&func->dev, irq =
?: -EINVAL,
> +                                                      "cannot map GPIO i=
nterrupt\n");
> +                               goto free_self;
> +                       }
> +                       self->pdata_storage.irq =3D irq;
> +               }
> +
> +               status =3D of_get_mac_address(func->dev.of_node, self->ma=
caddr);
> +               if (status =3D=3D -EPROBE_DEFER)
> +                       goto free_self;
> +               if (!status)
> +                       self->pdata_storage.macaddr =3D self->macaddr;
> +       }
>         self->func =3D func;
> +       if (self->is_xr819) {
> +               /* Disabling the function leaves the HIF in queue mode. R=
eset
> +                * the single-function XR819 before starting another down=
load.
> +                */
> +               sdio_claim_host(func);
> +               status =3D mmc_hw_reset(func->card);
> +               sdio_release_host(func);
> +               if (status)
> +                       goto free_self;
> +       }
>         sdio_set_drvdata(func, self);
>         sdio_claim_host(func);
> -       sdio_enable_func(func);
> +       status =3D sdio_enable_func(func);

This deserves a separate patch preceding $subject patch.

>         sdio_release_host(func);
> +       if (status)
> +               goto clear_drvdata;
>
> -       status =3D cw1200_sdio_irq_subscribe(self);
> -
> -       status =3D cw1200_core_probe(&cw1200_sdio_hwbus_ops,
> -                                  self, &func->dev, &self->core,
> -                                  self->pdata->ref_clk,
> -                                  self->pdata->macaddr,
> -                                  self->pdata->sdd_file,
> -                                  self->pdata->have_5ghz);
> -       if (status) {
> -               cw1200_sdio_irq_unsubscribe(self);
> +       if (self->is_xr819) {
>                 sdio_claim_host(func);
> -               sdio_disable_func(func);
> +               status =3D sdio_set_block_size(func, SDIO_BLOCK_SIZE);
>                 sdio_release_host(func);
> -               sdio_set_drvdata(func, NULL);
> -               kfree(self);
> +               if (status)
> +                       goto disable_func;
>         }
>
> +       status =3D cw1200_sdio_irq_subscribe(self);
> +       if (status)
> +               goto disable_func;
> +
> +       status =3D cw1200_sdio_core_probe(self, func);
> +       if (!status)
> +               return 0;
> +
> +       cw1200_sdio_irq_unsubscribe(self);
> +disable_func:
> +       sdio_claim_host(func);
> +       sdio_disable_func(func);
> +       sdio_release_host(func);
> +clear_drvdata:
> +       sdio_set_drvdata(func, NULL);
> +free_self:
> +       kfree(self);
>         return status;
>  }
>
> @@ -408,11 +488,12 @@ static struct sdio_driver sdio_driver =3D {
>         .id_table       =3D cw1200_sdio_ids,
>         .probe          =3D cw1200_sdio_probe,
>         .remove         =3D cw1200_sdio_disconnect,
> -#ifdef CONFIG_PM
>         .drv =3D {
> +#ifdef CONFIG_PM
>                 .pm =3D &cw1200_pm_ops,
> -       }
>  #endif
> +               .of_match_table =3D cw1200_sdio_of_match,
> +       },
>  };
>
>  /* Init Module function -> Called by insmod */
> diff --git a/include/linux/mmc/sdio_ids.h b/include/linux/mmc/sdio_ids.h
> index dfffda3d8002..35789be747a5 100644
> --- a/include/linux/mmc/sdio_ids.h
> +++ b/include/linux/mmc/sdio_ids.h
> @@ -27,6 +27,7 @@
>
>  #define SDIO_VENDOR_ID_STE                     0x0020
>  #define SDIO_DEVICE_ID_STE_CW1200              0x2280
> +#define SDIO_DEVICE_ID_STE_XR819               0x2281
>
>  #define SDIO_VENDOR_ID_INTEL                   0x0089
>  #define SDIO_DEVICE_ID_INTEL_IWMC3200WIMAX     0x1402
> --
> 2.56.0
>

Other than the minor things above this looks good to me!

Kind regards
Uffe
