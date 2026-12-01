Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114844;
	b=pVlKeNpaBeogPcm3Pze1KmBI+D3DBkVCMtvxJ+ywpRuJhPC5lt1Chl4EcM6G3TCNYrLt
	 wODtfMTvB2wAbPsb4c0leVh6BGR4vcPXzhzVLjGa87fKkTlI1DRMeRjZiY+a2vC8QTQQL
	 lmPCJJ42vHsYYQqBIZFaMQNhquB23HajejHb56h1YEj3iNPANeO/6eexv7UkFriSTJox3
	 NjxUi8I0LmQ6wFwkkkOiDZ2qBmrsDyZlr8s8SGupY0D+GHd8OWDX73MyaxUhXzPCwBWcL
	 6gqNUQRjrWehT62yi34o62sr9axjMfL9ENXi4nz+MXwfOP5JXW5aezzLrTl/G0E8TzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114844;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hZkqIGQGDpFj9bdZQfueU0tnhQNCXG/7nj8WorUArhI=;
	b=F4a/BaMA4uDCwIS1lHhrHW5zSvIU9r4dd0qHtNcoMWZ1fDB4WCk9i/IItdp1IBL56NR9
	 v48ymOq0culKbQqCHca/KGoag15Cn9c0WiDWW71goKaS7MwaPrFY9K3eRKwtEHzetLJO3
	 V11bqWRNQQH6jr3QS26Nsq1lxtSPoiIld1uuYKx+TRBwC+f4qV4nm3mEqK9BbVVz8Qx1s
	 jlsbL/OcWfrsSvITxStIumfIavAroVKVVJ9jYKtRDfiG+HiBt4gAiMP2+q26ijtn0JaZi
	 i+SaLps1K2yO9FupqiRsYyEjkgCgH6lqPlkQ1wzDtIrmMCevaQqu6Gg489HQBE1RphA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VLWUHpb/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KU26ek4o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB65606A325
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 08:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CB65606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VLWUHpb/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KU26ek4o
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18aRX5851806
	for <linux-mmc@vger.kernel.org>; Tue, 1 Dec 2026 08:47:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hZkqIGQGDpFj9bdZQfueU0tnhQNCXG/7nj8WorUArhI=; b=VLWUHpb/+EboJH/K
	ymTOSmEoeOtCAQYIGzz4ZoyRHpjHTX0f0ShfN9QhZeq25cOFJyfFvEa8cn9SBey8
	QlxmKt/VLLqGywHLtnSfmhtXwqxjxt0r/1isEH6xwMua0/D4Caxa1jUCLRiLrhHp
	hvgUzJPituXiQUdgo1DaanJE29UMiQbblN+U5waGJnZjDSFTX/i2pOtSaiMYsVM3
	J7RbGaMcaqEPgttGfJZGih+6071l8zN6LsH/Edf0nNU6VVX/YH51EAIa8+gMdCYU
	B53NeV3aJXBbaP+/0Aqx1864mUUGnJgr3OOjMAIjwadmel8OBwzM1TZOFE83Hmg0
	up3HRg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg81gm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 08:47:22 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so10247272a91.0
        for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 00:47:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114841; cv=none;
        d=google.com; s=arc-20260327;
        b=A1GFsoyHEAxejwdXjc2s6Rr2IbZGFnzl4RtVlZTc6SRdDE+3pZA8YWoQvk6Ewvlf9q
         1Hx6GDFupNyDtpXrhD/LtxWdCOHZERog0ePD7x//GG4VUifoiDiCxbyWxN1GPX2RZbX9
         fhfSperPplqWnDxs12GW0yEhTja0RF+2MQlrKvJ5sPfbv8/wIhvWuYVu/iib1S+rC3Bz
         JayhJCoytnwfnBj+xKEdo/aH08l49ezq1srMqktes/kbxN4WR3gs4py6V+QvAXZSpK55
         SkWQ7wtYG4LCgre4wfNjW8qH54g7CnIsFFbUXqRD3+CmumEV4gi/4qBz50vYzFjaIYuq
         FofQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hZkqIGQGDpFj9bdZQfueU0tnhQNCXG/7nj8WorUArhI=;
        fh=xHuZcwqI0N1PU9kZSfZtn0qVawMO0nmjgph7FxFFTk0=;
        b=VASSwzBvoMOzpOQEnLVyMJfkO6GteB7o//uPymGAdrgWNlHd2TOIL5J/u5dgIRNfZv
         pi2Hhb1g+1dgPxtRedVrUZqSJdOKn0Q9WP0xfSifB9HvOC4DOkK3pM8qZW14h6F5brhz
         yulZZM+BKUv388ZMfNPWLP7WaBQemR6AexdVQFo3ASexke8KtmLjE5LgUhuP6SWIRPBh
         4WnrPfskOm17YerYqtLUpc5qrZc7rsNADUPTYjSti+5TXBLjoxjyNQKyagGUzxu+dqfz
         rGISymDjPeuCsMDr7UXqAziahO0VwMFdmHkf0hWLUK1wxSvYDN9Co47E0C5DOZ4qRiId
         WdnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114841; x=1796719641; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hZkqIGQGDpFj9bdZQfueU0tnhQNCXG/7nj8WorUArhI=;
        b=KU26ek4oN7gom0Kvh0dyo8AjIpcjaL2tey4ueVs2sfpMiuwvnYRnNMbo3g3YClcYq4
         iA+EAnfzI3tfqlKfkCB6rgIVdtrTXl4n9mAKhV7CBQglZXAeRICVLBp+3Z/sa9pVd4Jn
         Spq7Y8ifhkbR2CGMxnADD8OiF0IUAiLyQYxDWbEfwRFS9dQL06Tla/KxhbdkjRAov8kp
         jX6MY7up+BItYR2sUSg+Fyob1Em5cG80UKEhcDSW7LGJSnn8ckmGQCBO9HxLLcwwsZYe
         IsARw/6C6H3bP/sZqqBHxJpT3ILabVRw9S2J7nUxy8xuOLj+Zlm74mBvNdfqF9EhreUV
         gpVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114841; x=1796719641;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hZkqIGQGDpFj9bdZQfueU0tnhQNCXG/7nj8WorUArhI=;
        b=cD/b2orpKJR224L3LRATB0RKecLU4kmyO0+fNW6vqKP8YKGpV99UUaNGfNwi1OQm8X
         hn8cIm0KP2GAIunKKuCSe9Vu79u4Qk7QXjYbeWcS9xolQkuZ5FB8A7Wib3SWFxmV7JE+
         Hp8DbusWD1N3LPv2OV/nD0Z139eglQHmXRF8pThMvFEUiRHcerlovdPa3Vys7siYdmd+
         aBnlrC+XWKVA33XRErsKuZoVL9ZX6iUZu/Tc9g+EjkFxX+63lWT7bOtMQMfANWidG0av
         nNRhjNcWmGbeGNCu3TWBJ7r2LVQjaRJQrXrNfZRISWPdpcVLxo2XpBIqJOvJp2PZPreK
         +bYw==
X-Forwarded-Encrypted: i=1; AL+hErGyTJxVQCbD7C97t8/1fqAHTVFe4rMPmnSRs8qiYQh8nwQcLi1C4K39OP1YE99Q9HLaPPqYB6i7TEw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/giib2rt/8GulsoS69mas3ncchZS/mPEv2oVjJZ7aDhShN/hMp
	FPFF8MRu8F1VgcwIGsiCk6gqUa5xEemhmd9sAIcLRdWUtcbZ2+/gN/k1pKzjIwZTiGpvGvHdXjj
	Qs+hxnpVBdjtTf1/VWpOlmqpOHqy4QE9HOlfYpbNh+F1QX2cgfaonknNTCPNB3qPgJjdFZBfg2F
	JNnyNdrptnUB1roGRxLVpfxS5KA61bNPAxro0i5Q==
X-Gm-Gg: AZFdTZfh9xjIMdMDAAW73OIHg3PCJoZCo72JuYbrTMC1LIyAmZv0yjVlJzwAUqs/XJg
	7BpYbtf96anohglOwCIq6ZIEDg6INms6fehhM5cTr5nwkgcZElLCUuSGvb3hxqyIDmswsc45A1w
	mgLh62WZMr0dDIc9y1ueBzgvfaYbmPDd3jQfu7cZSBErTALL2lND+SKyP90g==
X-Received: by 2002:a17:90b:1dc2:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b532db0508mr15972054a91.53.1796114841257;
        Tue, 01 Dec 2026 00:47:21 -0800 (PST)
X-Received: by 2002:a17:90b:1dc2:b0:3b5:32db:117 with SMTP id
 98e67ed59e1d1-3b532db0508mr15972027a91.53.1796114840752; Tue, 01 Dec 2026
 00:47:20 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201083948.2283803-1-arthur@aheymans.xyz> <20261201083948.2283803-10-arthur@aheymans.xyz>
In-Reply-To: <20261201083948.2283803-10-arthur@aheymans.xyz>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:47:08 +0100
X-Gm-Features: Aa3M54rK2EPQRM_-WeImJGfxAs7tfiTDKZ996r4MwNv8_cexFJNF9d5-rrhsqmU
Message-ID: <CAPx+jO_-X2mnoRPt+P3K-D8R4FC4YA6gNYhPskeufyPx21uVbQ@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2 09/12] wifi: cw1200: copy platform data
 into per-device storage
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        Solomon Peachy <pizza@shaftnet.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: YF4HG_O4XdP2pjyMDjNcyHNY9rnFBsaR
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0e899a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=uilk29dTAAAA:8 a=VwQbUJbxAAAA:8
 a=SKfbRWuiv0t8nhlYpjQA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=tNe2SI_PI4W87SiTwJ7E:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX7TGK5j7bXsFe
 8xA27AzpCPkmQSSJqi95DUqGYAyOz4K9aSiOaL2gRAYyf2OT2iJ+k/33SvLsEiGF6FP2fGyPxd4
 DifBSP+4McFmZJuVyf55KLY5PvVjQZecMxbYZ/8dygU3Z2DmBFjPgmMdp2IjlHv/wYGOYIrmgvW
 VOScLM2Z/KI+uYgX4W0ePNgt/e841i9tRapoji/Db30CFjCzjIH9eqqEIBKgMfk/aFvws+5+1Hq
 MVtuxgsKGi5Cvgept8U8q2PdE/Vg5SFs/YMMa3oQx6Jf/qADcHtj3T3M0aptCch3GtrWcQFEoHn
 OlQMIPFtTrW1/OpndZT6dRntK9wKaIl1N4Ok29ofBFQCfzilkIvP4EbR58tt3h0lfUAsVjSa9he
 odB0B+rI+wARnhrH7+Vunlpf8Pi6kFZrk7fLWK7CUUiodHYIilg9+LOufEn53ZVAOy0EPVKeUS3
 ipU+n9JV7KIVRfr0d8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfXxHwH8lOGMx5q
 tqomIfq34XQXi1LYYhNOBKIcHgMkPE22395/iJFKpdAMDPFCxZnpmYkV1CI3EymhhxkB9w98XvK
 lzen3B2W4SuqEdXcWgG0iAtW7m3uZlk=
X-Proofpoint-GUID: YF4HG_O4XdP2pjyMDjNcyHNY9rnFBsaR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010034

On Tue, Dec 1, 2026 at 9:40=E2=80=AFAM Arthur Heymans <arthur@aheymans.xyz>=
 wrote:
>
> Instead of pointing self->pdata directly at global_plat_data, copy it
> into per-device storage in struct hwbus_priv so probe can override
> device-specific parameters without mutating global state.
>
> Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe

> ---
>  drivers/net/wireless/st/cw1200/cw1200_sdio.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/w=
ireless/st/cw1200/cw1200_sdio.c
> index 4f4bd668ebd2..2f25cf0028eb 100644
> --- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
> +++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
> @@ -50,6 +50,7 @@ struct hwbus_priv {
>         struct sdio_func        *func;
>         struct cw1200_common    *core;
>         const struct cw1200_platform_data_sdio *pdata;
> +       struct cw1200_platform_data_sdio pdata_storage;
>  };
>
>  static const struct sdio_device_id cw1200_sdio_ids[] =3D {
> @@ -324,7 +325,8 @@ static int cw1200_sdio_probe(struct sdio_func *func,
>
>         func->card->quirks |=3D MMC_QUIRK_LENIENT_FN0;
>
> -       self->pdata =3D global_plat_data; /* FIXME */
> +       self->pdata_storage =3D *global_plat_data;
> +       self->pdata =3D &self->pdata_storage;
>         self->func =3D func;
>         sdio_set_drvdata(func, self);
>         sdio_claim_host(func);
> --
> 2.56.0
>
