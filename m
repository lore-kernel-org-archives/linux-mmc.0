Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347818;
	b=KRaK35C0RbqmvVodqihZaYL8+1auKdHw7V+9S5vjyCdYjSoevRK1BCWQ//MVBZcs5ivg
	 id+JcE1bOEs2PwbKhxwAtyLECG1Os7RZR/R1EFIgg8bXajHqY003mQfPR85QnViSlqTfG
	 VpJGkWbEjVn8SrJ/1G3GbRxUmrzn3NiHMYu9wzte67xQSl0uNoxfKCzphNE2xJglUjuCJ
	 ZBtMwQF0i1yPnDFCP/a4jUEI/jpVSMujGuuIsSjDjygnKzkCVqHLJveWr9aPDMB4IL0ep
	 O9vHX+PhDxwcWWXEB3Q6xcRd1RGXHSx/NhKm8U/hIDhI6xu2Jrc2rwd9qGPn1ZgiUyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347818;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+ZvZUqK0/92h9J+VJSKhkfMWJV1XV/d70UZ+ZLmM49k=;
	b=5tFQgx90SHVXCplTwOln3u5D0+3+Pvs52yyzGoxiSkElplbfACM0dZlMraoEGx5TzZe2
	 PXN/johfW3oSR5txIeDEHJLZSDxyecoIRUw0ZHL9NkoBC+ZfH4waLS01V/mESWyhYqfmo
	 xWle+cvv23Vojrq/6cEW47MtobFB492lGT1U1cSPFgSvmhEjd7Rwbfb0f4E1YNAmiKES3
	 uNNxg8dszJNtI6v6R+pbq3cIytZ3FRvKfTkVfoT58VuVQZ7dePirdElk5TqwcogXDONJB
	 ulcWytWdCglT30d1VxfOIjDTKImfLajc5iXk3nFzCRy7ka/JUXluQI84QF8gQ9Y/t8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YNDKLEdk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fmGUENrf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6738D606A31D
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6738D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YNDKLEdk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fmGUENrf
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1pfZ469212
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:16:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+ZvZUqK0/92h9J+VJSKhkfMWJV1XV/d70UZ+ZLmM49k=; b=YNDKLEdk84OYqXLu
	IeKWR6WvwLEnDd5RuuCVdd82co/NktLliCLVt8+X8jBVpZS/MXJBnVuCuty0MBbJ
	zKPr4Hbd5NRMKyXXPgb7tcZ65pT5vuAcdyGi/FHRAKCGlE4FnQNTaKdWsJJmU1bi
	Lcy7lCep2Ouy4bYXL/qewZSePJTt/fGAqt7zI5Aifyz7OJAhZKxiJzpGZQhi9PQM
	awtIBhHpXAzIY7ivAI8ywOgsyerjLNYZWnw2z2U3q73GtAPVjRH2BBdj2wbVqX2n
	AVWQgj8fAUhrQ9zHykYmljtzGJ0+X76KyOc68AOi2dqqj4csucRIVwgEBnvNRD1P
	NpbpuQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt27p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:16:57 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9136bc02fso1057039a91.1
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 07:16:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347816; cv=none;
        d=google.com; s=arc-20260327;
        b=A0KncZ+cqIJrtaHhKm9aVtyA5Uj2MGT/E4UvgsrIFtwBI1DVYF7Yjg5Wd828Awojwf
         VW2yA+q9S8BNWRulpuOKY9SU5pBmM9IupmQgLJplsIwvp4yumRNjQ7EJbzhi+mrVkNwn
         gb6rlZP0G23yfK6AjMsj3lnHCin6tx4EeV+kRAOvJvWJCb/tFO0mqeJLJQ0wGswj4tYd
         OC+9r7U85waAF2p1PMO04XPIxNlAa9bSZsCwjE25eR2waVhkKwUIfSQ+lwNVHR7Qk8J4
         QZ/zCyjCZbtm3+Qmp+S5bTx0mp4OdQddXbytROVsaOQRTh54LcPskLYuH9JVj2uoCVrz
         fAQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+ZvZUqK0/92h9J+VJSKhkfMWJV1XV/d70UZ+ZLmM49k=;
        fh=k+HTv65h+x5DNJH4ZrR8Cq9hVuI1wN7rFX2mphNIk0Y=;
        b=fszNma9zszSIUw0UgzDY+CB6lm0xE/RtsYXyfKtQ4oCGoRM6VudP/LcIW+w8u+4N0O
         jHyYGyxdeWBK5RbqD/ML6qXPIwGQOYHCB1TBdajflc2SCdoVUhNCdfoU+OTEEut0a4to
         HZX2FxXqDWusE8tn0Q6kvHeOdRFIGEJbqh7OkfjAOq/MA6C5I8oleQNUneF0XYWR5bAZ
         AmBS25zap/s+YtiEyE/IIKL7ZE4kAAlrTeWAc/C5JAIkEdcf3wBLsHMM/spu2hmMAjOf
         gDFI4eZg7RuCUfFNQtVky+AR2pXTfow5QL1Bcc25Sujo79R/M5ftWEA+bL1m/a2OcMY7
         kMcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347816; x=1797952616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ZvZUqK0/92h9J+VJSKhkfMWJV1XV/d70UZ+ZLmM49k=;
        b=fmGUENrf1yTLD/VHDFeFw0rjF4YdzbU4Pw32+bvUW/amXYIzyhjLk2OlYy9c2diLjG
         30WqWvQC5ZEE4UBgK5Qxix4yqPsnLRD83IUIdXcFqqvY4og4kejGIifYo6yEExaa91zk
         t35mE0hIQ2d4lqmov7fvMgwAwaK5fgptn26eHSCXXVpd/ioyHoCRwpJZLcX3XsNSqAJT
         AVokNyXjvhfXRq0qK62QOk2wSMR/E4nlQd+7+DQn5kWFwbfgc/I+kTcZp+MIiCtpLGHU
         usDcFkz5wUEEKa6995VsjgYdCa5uaepy76YXJO/wK/NHNmBNSpmqb1H814LRk3acsckZ
         lBjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347816; x=1797952616;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZvZUqK0/92h9J+VJSKhkfMWJV1XV/d70UZ+ZLmM49k=;
        b=XMCupl9DLntfbcFqlUO2QWL6kinT0f6em1d53nMARII8xfWCnBzLZz/ThWCCzWgQDw
         Kd4H50KrekNDXXzodwOdZoDJYUiuAwL53/Jqi5N3Alf+7tHB5uJ63sDPyYvVgvvAeqZL
         xzN89NVoFhhLvwNH3uj/r7X5lldJ9gLqQDjbuun5aUtNXFWC8W04eSOIw3AJYr6GSLrS
         1jU79rAHUk/i2tCiZdVUWPbUdMwQZ7c+zOmcUU8nqy2k0ySF6s79itKE5ryb1FbKDDlx
         HqQjM1H8+2ki5KAXFuv4zH8AGnpVjWibWgp3yFuKcNorGgnvC9s7EN6dB8Kir1VJq+Ax
         EeYQ==
X-Forwarded-Encrypted: i=1; AL+hErFJC77jiBT6Hl0STo/MpJK2thumzYqiQ7158riuX/WCF97xvtibNVy2UE9oYwRXiZheHy7FnXUUGps=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGvVyC0Qt2ERi22ISVDk5pnCcZ1JyrcOWWAX3G+fS9dQtJTzE6
	COYCgfhlfJgPIRlLniWgPl5USdo/1+QBzgje2Q/1kXMMm91QoczkhC5yXkg6MSLLuLA6ySNRIhL
	fOmRXOPoJGvTbdv4p4XPPai5czfYPvggraNQEd8F4Ak9ODJXefsMjHjJBRy1sxJVLPwVU8u7z+Z
	24GtHytLZAjDa1riS45d6XbQpYY1vV7N7u+qQQMEo7Sc/93A==
X-Gm-Gg: AZFdTZc3uX7LEwUumBSAQe+qVuJsiseldy/EgxPkU5HlZgZsoSu4kfDVn815VKcF9Wq
	bRf3wCC1gvJZdwOiihzSXhdEbDxiThAePFWcAjSln8enybLOPO89IRPPUuk68Iw3aIzU0CGBixk
	P8jXDCYQRYuRv2DltY1TwrR+qzlFBHalOvJdo52td/UwggP6Ck7lznTenYwJPyuhoF0Ess
X-Received: by 2002:a17:90b:1c8a:b0:3ab:55de:e089 with SMTP id 98e67ed59e1d1-3b9319c7b52mr2003958a91.40.1797347816237;
        Tue, 15 Dec 2026 07:16:56 -0800 (PST)
X-Received: by 2002:a17:90b:1c8a:b0:3ab:55de:e089 with SMTP id
 98e67ed59e1d1-3b9319c7b52mr2003926a91.40.1797347815716; Tue, 15 Dec 2026
 07:16:55 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org> <20261214232106-GKB253862@kernel.org>
In-Reply-To: <20261214232106-GKB253862@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:16:43 +0100
X-Gm-Features: Aa3M54rCvfgq4LL1HA2TFyVcJ4jUAJvIppJoxv8q_Du77-mXiSUJH0UiaCbDMoA
Message-ID: <CAPx+jO-snUguH6bU9d539UrTeZcD8W_BY3QwM-YXFzni2UN_Qw@mail.gmail.com>
Subject: Re: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning logic
To: Yixun Lan <dlan@kernel.org>
Cc: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Long Wan <long.wan@linux.spacemit.com>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
        Iker Pedrosa <ikerpedrosam@gmail.com>,
        Anand Moon <linux.amoon@gmail.com>,
        Trevor Gamblin <tgamblin@baylibre.com>,
        Vincent Legoll <legoll@online.fr>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
        spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: WI7M24390BEk59UuQJ6vpRzYcXEVCZ_h
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXxad8AUScxAkg
 li6Rk/AEzXjUn1U4D5jmkdehfx5CaJUMuVOhHNL8LPCM4KZmxG27Gg+QqovhZ9mGw6589A/rUAz
 KcOtSUfvWyzAy3DUjEoILgkPWvdBhnw=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2159e9 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=bC-a23v3AAAA:8 a=VwQbUJbxAAAA:8
 a=VLD3hoUBdOMVDrc5KCoA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX28gB6VVvt3PX
 TbRj9HVwjZg/pPVkNljYSlzKCN4QBRZlkgqP9A5/jj7rBFMW/GJb8eFIEU3ubjNC5E+3mKgsXp0
 FOAypaOks+h04Ty0hDbNhWmVAgQ/HsF2iekkyzFtE7MZI4pmxpJSwqRmmxhVlI5F6l0LJyX4xZH
 1z0Xx0tYjXzwfkrSlG9RhrvQevsxF3x6//ki0QUTzB5kk7VElFWBdHRVlp0+5RhyBDgmS8RxKPA
 YPIf380gZXNnjXkZbuHKA9SRjYXZhmpBOEBpGhL8C9pQAxh57gocgQJawBoOwnXUlwKQuHe5ip+
 M7rHye2hQ+jJDkBwRng6Qs3pbzDIPPhMix01WDjrdw35e1kGRxcaA3e+bYWhP9DlPHMdA2XbMvS
 BL+UvbkAIA3+RVio0zWY0TExa5ZUkJurnLLPv4Ic09CYrXp20c/bTnDgGlhuJ+OS2lcbSwXbz7s
 mdlI7xBYGPzK53iliJQ==
X-Proofpoint-ORIG-GUID: WI7M24390BEk59UuQJ6vpRzYcXEVCZ_h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On Tue, Dec 15, 2026 at 12:21=E2=80=AFAM Yixun Lan <dlan@kernel.org> wrote:
>
> Hi Ulf Hansson,
>
> On 10:54 Tue 01 Dec     , Yixun Lan wrote:
> > This series includes some bug fixes and improvement to
> > SpacemiT SDHCI driver, which relate to pinctrl, PHY,
> > clock, tuning logic. Most of them are quite independent,
> > but put them together here for people to easy review.
> >
>
> Could you also take patch 1, 2 for v7.5 cycle? They are quite
> independent and should be really safe to merge.

Patch 1->2 applied for next, thanks!

Kind regards
Uffe


>
> Due to I was unable to find enough time to iterate and test,
> so probably will respin other patches later..
>
> > Reason for the RESEND:
> >  Rebasing on top of "Introduce tx delay DT property" [1],
> > it would make sashiko bot fail to apply [8/8], so decouple
> > the dependency and resend base on tag v7.4-rc1.
> >
> >
> > Link: https://patch.msgid.link/20261125-07-k3-sdhci-dts-v2-0-a069659ba0=
25@kernel.org [1]
> > Signed-off-by: Yixun Lan <dlan@kernel.org>
> > ---
> > Changes in v2:
> > - Fix clock defer probe error
> > - Fix pinctrl state check
> > - Add macro for tx_tuning window limit
> > - Link to v1: https://patch.msgid.link/20260902-07-k3-sdhci-fix-v1-0-b1=
5c5d0f64fd@kernel.org
> >
> > ---
> > Long Wan (6):
> >       mmc: sdhci-of-k1: No pinctrl state switching
> >       mmc: sdhci-of-k1: Improve power control
> >       mmc: sdhci-of-k1: Configure PHY mode
> >       mmc: sdhci-of-k1: Use finest delay granularity for RX tuning
> >       mmc: sdhci-of-k1: Improve RX tuning window
> >       mmc: sdhci-of-k1: Implement SD clock gating for voltage switch
> >
> > Yixun Lan (2):
> >       mmc: sdhci-of-k1: Handle clock probe deferral
> >       mmc: sdhci-of-k1: Drop duplicated voltage settings
> >
> >  drivers/mmc/host/sdhci-of-k1.c | 84 +++++++++++++++++++++++++++++++++-=
--------
> >  1 file changed, 66 insertions(+), 18 deletions(-)
>
> --
> Yixun Lan (dlan)
