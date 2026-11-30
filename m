Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055355;
	b=1qk0veenI5Y3wjps6PZ3KiPd2Pz6h2/ImvT800j6FHuDSWZaEiRz7izNLtS3JMkM3+ZX
	 nJUMFqa7nqeDLaczwXQmeWLnUda+6KqM3JRLrpKfEJWd3FevpGd0RAtiddNUVjfwu/ql3
	 FMEiYPI67prMVfnEaBKegOK91i90i6aU89axljpW+IFI9Ff1uiYaQRv98XH9A3/ikH/LU
	 frpqXyT9W3YC6VhXFWezuOSBMc6P4nPtNvahUaGcYrkrWTxf4PQAVnwEhQr/2YZJLG9lR
	 xfRoQk+dnqZRGF2iA2n4Enb/UIyAfzNo/daoEcxmiS3MIbomBLKUggU8zrsaDp77iYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ptxhZeFipCdiAljfhl7J97v4m8RdtaAf5djc0oeHqUw=;
	b=puwNxqAxShj8Dr/wtDSbMX3y9iue3NH8MwYpHkbTxF7Diypke2G7orEEsIRdL8Iul7mu
	 Ph+xvuOUTrtwgwCKi74E8AHObZjXucyEJaViYoGV86kXQEr+941S8/NdSgWSn+rRomq/+
	 mQQ9Up/w/J96cou1Er12goZG56/lq1zOv8Pz5SVEGLZCdXrPa7N58ddh6o4UphbIpsUpK
	 tIP/psk1BdFZPvCBtZBU5ZFJJ3rlzmyWi+dCBklvcKQK4oTF32SAcRC61i6FnZFz4ZPce
	 228E6usP6JFphsvvuE9qGxzSMTMGsTUZJP0eE2sIgJdCi7Td06090EjJx1yZQMtn8ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyCKiuQ+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLIlIVmM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB658606A686
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB658606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyCKiuQ+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLIlIVmM
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjuIY1406636
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ptxhZeFipCdiAljfhl7J97v4m8RdtaAf5djc0oeHqUw=; b=AyCKiuQ+QQjAQG74
	U9jo5xKP+4ysD66gsSq2nniOiur4xDORUT0F2JmNKXc7pwevIIJEKBKowWGdpLeK
	cMzXeVK1iO1aGA+pb6kS9nYRY+Mt2TOmE/rSg/kKgHCijlqGq3OqRqOotOG9zrXB
	fde2E7u+hzppsDE2/FuJnQinQ/Spv5sfLCY4K4YWvfC8KdBoPWYN4iB+X1W7FUSm
	5pjEykSB0dtmhlIsHSWcW0ErzgRQCey7SqpqZDfOTidmNdOvyEGlz4V4jJnIg+P7
	1WfnqhCkQIBfQVPe2XPAGTTFP+hI0HTVCbLl//ZsgpzUGvvHv89zAAIcbHNiBKwc
	LC1idg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrj5p2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:54 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a06750c74fso7873551b3a.0
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 08:15:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055353; cv=none;
        d=google.com; s=arc-20260327;
        b=SiP7FTFdQiESIKV7FQ/Czf2WuTqbJyarfTqygvMVdtBE+ORHApdyQ9JTHUQziaZ3hz
         iCpxQauimCrOHPJHexgc6bLyzduuZeEf4lchgKsTUIyksRFyDzHiEU+fniz1l2AghfL/
         SA4URrRV9K2pFGEY8pWxKHpxZfPgtiWfvKYOsakr2PsC3fpdoBpb+WdBbXjCraTqclTk
         MiJvAbem66U3opmuiWmcHXe/WidPU5TCNo4tws7trHpdjQ5v/cAxGczekEch/xSoPqKK
         oRoPYemelqyi7QXXgyzjVEiXR5fsj9id3j93q+wV3JlkrY37vP53FihULS4GZEFUeV7O
         24yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ptxhZeFipCdiAljfhl7J97v4m8RdtaAf5djc0oeHqUw=;
        fh=aDVIJdEvqBZMECeLYWTS8XB+/dkQlgxPoXugfJ5NmYE=;
        b=e3wqc6pZmEzTqKBeecshZjATj8FBxD9/9PyB4UTA0E5AxBmpGMH6n22AHFrBpQDZmP
         4Rd/CLhP+izoqXoUTbtMMHwsmCt54tyels6gtejIse+p7Hyl8731NK0jBd8e4vBLen/9
         djpnfvkKpkGDTq9jsDkq++Lr4Ji/orcek/8sYLKQanoZyBtgG2uc6MZ4F/nGr6xwONya
         5UvmCiPGDNFNh19i9mOwjbJVdnH1gskHdgRCGClBke2yiEsiccxBSrFv0iOnOhmglfn/
         TFugHSeVsUsiyB3ARBVqF/TpypJqFLNNK2j0KLUv24zkmKtmKR5xbZ6D0/YWH+8FstH9
         uTfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055353; x=1796660153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ptxhZeFipCdiAljfhl7J97v4m8RdtaAf5djc0oeHqUw=;
        b=OLIlIVmM6lE591+c22p6wwwqD4lGW7hagr/VFmC3rgSrKwMmHPBANPxJMdsKU1KQGY
         UkynguoLPga6ZwqHjuV3HnN0AYbTRn/goojgOD0Rj15SKYu0UviDxFm+nysZhL/1kwYY
         u2XneOb0AGahXzIlps4vyEZtktOQRc/b+DQFxXVRbxj1zQCrvN69p26yaqg610V3wk4E
         9VsmII4V3q4XGBSjibh2e2RZFfPFuDXx+ddfzTna4Q5idWPtys9qj0V8LCtXUq0Ye2+/
         eto5dnZqAx7gPQ3BbB/h7Wzo2caRiwRR6ycoCuNii/LGmV7u7/dTJVqzdxL7rMgrFhV9
         qKiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055353; x=1796660153;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ptxhZeFipCdiAljfhl7J97v4m8RdtaAf5djc0oeHqUw=;
        b=mlus8l1azodN/mSKSdYJ1smGIj7ga/jwJx39YHDQxkNORXfJ1HYSUpHhFnA2/RIEO2
         Gw+OD7GGYkHuuxSOmMzib8hsDkpONSmu8LM4tj8ACkZZmrIM3LCVwSt1/6m6aJ0oXZ2l
         obY4OqoLn8whw8LjFidm+zSWg4TXxJqU0RyKLAfxGbTgg9kXfVIL9gIejV9nN3Seu5KC
         Cmqk60IznURNvEiIb+abgldxUsmQ+X8UG4XiqbbiQU6g1gbF7ufuLoiJ2Rgvhwcn+1sr
         VKmH0nAdo74mlnyBLYIOV4pOLyJX8HRoUPP3QPEXP8JX6ojn5wXePNGqUUvPBqpX44VB
         jhPw==
X-Forwarded-Encrypted: i=1; AL+hErGKlmn+PvN09EOKFBU33sNqQr1YDvp2idijkkWcCXgeOeUk7ToVNis2L41ovry+WSCsGcTeb/zD4dg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ULi0mWuCXgMqJsD5SbBHLKw7zTvJFefPQEjFv9Y9F9lWK21IU
	UaA8lDs5qxa5IhHcwP9p+bwxOWfN6z0htjl5SpdqorDoOrvbLY3QGI7xWC0UXNu6MS4JJqPwZRp
	TFA+RdMUk+gebkQ2by9DMuQgSfm0KPDTNeMzHRtwxhDuA+9lnFSX5b/PdMFfb/d39TCsyxlg13U
	NaLQ9g3IAqVfHsRMB0M1pXGPQcBvJTYZj5TLXQJFDfFPZwhg==
X-Gm-Gg: AZFdTZfVNwI2d0EC0iCbI2mNo2dS1jrI5M+LaDrUO503ldwuBULcgq5KUu3RZK+yjBR
	endDGj4jQ17mqGANfHtSmDHUUOz4/jIqF6l2ZZEvU5cZyc1WI+XW8R2Wk71qmeiz145NM2k4evE
	kb+/xQCSsoQtUWrL85gWS44g9iwXX8cjzKWaLWmORogzZA+xwIB5U5jBzOQA==
X-Received: by 2002:a05:6a20:c887:b0:3e2:7030:9080 with SMTP id adf61e73a8af0-4014d360840mr34657318637.47.1796055353242;
        Mon, 30 Nov 2026 08:15:53 -0800 (PST)
X-Received: by 2002:a05:6a20:c887:b0:3e2:7030:9080 with SMTP id
 adf61e73a8af0-4014d360840mr34657277637.47.1796055352733; Mon, 30 Nov 2026
 08:15:52 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118091319.8268-1-stefano.r@variscite.com>
In-Reply-To: <20261118091319.8268-1-stefano.r@variscite.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:40 +0100
X-Gm-Features: Aa3M54quemO9f6ZMB9DeB0LULuKYCNWMO4ivlQpvI4snJ667LopSMa9-Jt4S0Js
Message-ID: <CAPx+jO_2yMhjmFST7-WXj5G-WJCXwg0=sy0mGW9-4EKA7p=CKg@mail.gmail.com>
Subject: Re: [PATCH v1 1/1] mmc: core: Add secure erase/trim timing quirk for
 Kingston MW2816
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-mmc@vger.kernel.org,
        pierluigi.p@variscite.com, pitchaiah.p@variscite.com,
        Stefano Radaelli <stefano.r@variscite.com>,
        Ulf Hansson <ulfh@kernel.org>, Jeff Chen <jeff.chen_1@nxp.com>,
        Avri Altman <avri.altman@sandisk.com>,
        Hans Zhang <18255117159@163.com>, Luke Wang <ziniu.wang_1@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX+G5if/VWJbfb
 ln8LlhYUe1FRWdFjdUpK0U9c1R/fmkkMLhG+mkqTRbOaRui4/+BaHObbsfGzlCdoepvAxS741m1
 Iz/qd1mQ+AmlGXk8hqtvlHxpJhhFe+tMN3OJcdOrDA1vm28HmmDil73RCOlWb0hVsRJFa9ojQKC
 hK2ID9QHhdHBFOA0C8NcGe7iESaFmYpvETjQolwILJ3rGZlRRmrq3bE1sDKKX3EJRFUVtxsT72i
 UgDuIhbtcb5jIGdTgswh16JBTXFENAunQqjPdd88WzjYohXxWvw7FxPVrub2b3CysV4eaizLTso
 uWQd8uDDjwZlev77/JuISIoYw7tq13nZM2KUwKUlfOOlvr1Qyqt6QyI/NSvi4ij7F0vY9ZYdQGd
 ts1uff+2G3SmRDrbT471SkQNpLftty9g35N33rmqPj5b7AL7iVP0B4wNJ6Z3gLsfPVZcVtGSs8j
 OWYHNRyesXfvFlJl0DQ==
X-Proofpoint-ORIG-GUID: 3D7_SQKHNXjBTHJuooHAi9E8Ho2z-iUB
X-Proofpoint-GUID: 3D7_SQKHNXjBTHJuooHAi9E8Ho2z-iUB
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0da13a cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=pGLkceISAAAA:8 a=cMDUSdu-AAAA:8
 a=ALSzQ3XYvoQpG0QsZPQA:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
 a=QRaI_VI5Kbc4sAalow4w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX2SeIlG7gQ6m1
 38frqplNzcFAbBC9l3TLquBf6l3ayL5NDNxwpwWIN+b4X6FqKnDQgbGhb0Cc8vJ0JNx87jZclfg
 DxR+cpXpoy3vnV1B4q43fDN0kYc17u8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300064

On Wed, Nov 18, 2026 at 10:13=E2=80=AFAM Stefano Radaelli
<stefano.radaelli21@gmail.com> wrote:
>
> From: Stefano Radaelli <stefano.r@variscite.com>
>
> Apply MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME to Kingston MW2816
> eMMC devices with OEM ID 0x0100 to allow larger secure erase requests.
>
> Co-developed-by: Pitchaiah Prakash <pitchaiah.p@variscite.com>
> Signed-off-by: Pitchaiah Prakash <pitchaiah.p@variscite.com>
> Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/core/quirks.h | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/mmc/core/quirks.h b/drivers/mmc/core/quirks.h
> index 98cb680e3ace..b25592d70da3 100644
> --- a/drivers/mmc/core/quirks.h
> +++ b/drivers/mmc/core/quirks.h
> @@ -161,6 +161,8 @@ static const struct mmc_fixup __maybe_unused mmc_blk_=
fixups[] =3D {
>                   MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME),
>         MMC_FIXUP("IB2932", CID_MANFID_KINGSTON, 0x0100, add_quirk_mmc,
>                   MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME),
> +       MMC_FIXUP("MW2816", CID_MANFID_KINGSTON, 0x0100, add_quirk_mmc,
> +                 MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME),
>
>         END_FIXUP
>  };
> --
> 2.47.3
>
