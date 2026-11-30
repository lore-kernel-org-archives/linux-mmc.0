Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055302;
	b=EI9wOHGUPAy5a+mYI9ohjs9jf4xTiMulbFEDuSAWjJTlmcQsP6soprH48p+s2xCZwiid
	 5+ltUkWVJfsOxWuSQB62v3LaDc4xohNBB6zZKt7DTtAxdvi//zr0CvG0NfPeu4m6VbWwC
	 cWchL/jLZNV/8ymfgN3DVqC7FNcAmf3V/qN0zGuYHWVykg2aDStzRkTZ27B5YMZjNdCNH
	 N+kd8To867Z8oSsCUR1dwx9d9jSik0fAN5RCo0r07s5fKWIQtktirvC+lxlbb99mLWnZN
	 5Tau5MLknmxvTwdzuPexppyLU/TsQZwSigglkwuzYO3J+1v4Nwzw+3rf7/6MxZU5+SQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fQL6m7i/PxMlqS3qqisdKOnAp0bFGbcD/N1BzLfasj8=;
	b=LTrjtgEc96L8cRPK85FoSBiG4H5ODuXjuJeKgRuBXlPTV3uSgx51Uep3LFdAUCn0sKTm
	 K/jqt2ZHtbhlXik1UcK16CATi3FeXIzh5d/XXsBLd1vOQVC1ElZWMi+fPJjCyxaQWrtX8
	 TosapMoP2NXnG/V1txh8qVz1OTpGAf2O6IsIumkGeB/BzrJO74GBkojRW7HgKCErxIr+S
	 K46o+6g52ILjwoKD9/rNLLDLFKX/zvy+C326+pBAMblamgi4qWah2l6eelkuXgrUtbFYy
	 QuphyFu2BCMw5Uxogd1621x3fteWAbCcQdpR5wehzjrM+Kn78KTF8qfpm5s4csFY5zQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ODmdWE1v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Raaf5jAC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBBD606A32A
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EBBD606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ODmdWE1v;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Raaf5jAC
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjtRK4051707
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fQL6m7i/PxMlqS3qqisdKOnAp0bFGbcD/N1BzLfasj8=; b=ODmdWE1vdPEuQT+L
	gQRXJprCpOT4sX+YdNUKA+sR01VLDnYE93ZXFtR8i6WKY5KHafy+GCEgAJKOBo5q
	UOY5VwvqZkWtWcK7c90329k5AZIbowDEOXbNzKG/j68/VZVn6FIzn2iK3kSVP3/F
	o0fzgkmQevTPyzsc5n2X9v6sffLNtM//kuRlNx67l8K0HyS+2ADwMBSbh3b4AmPH
	ABqOCR1z75rj9d2uMAzNp5QifNT3g9ZhGP3RdFUveXHE1QW/7QBqE+juIn9cLZDE
	MRG3dtRKagFztpxaFtdR6P2ozOgbEyVOJFAGtIGMOSv9hEGfyZUDuQVlze+85jng
	zKhpIg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyh7je-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:01 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b647bbf8a9so9446614b3a.0
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 08:15:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055300; cv=none;
        d=google.com; s=arc-20260327;
        b=L/jBcOCBjYSFLuV8C3A5KKc8lxDDXv5Zdvc4Nyev5zHU+j1Qpaf9ZMvG9q+zoz2IbQ
         lxlBgiHuVaHEGDt5P2OFGxfKsEKAzHkuYYLZ1NtDq4NBhqaaZyAN1J/XmnmgQA3WOtA/
         dK6yrTGKAa/WXwUkS37vgB+bKrj1qTMyILSiLrs+1z5eh6nZ99HAqf/sAf+NV0WhUnoW
         hZTcfXbRcBsFux3xSN1VeCsv5a/tajYP2aKqm1JV7vA4Gi0ImNW/lUdBDJHPELv04ofv
         j2eKcBGiSz0GAsw7+b0gnqKogPmGzCIMq61hN3IXnjEBsTJcGYnDn56YUU2K+EgOq/ku
         DoOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fQL6m7i/PxMlqS3qqisdKOnAp0bFGbcD/N1BzLfasj8=;
        fh=6l+KeVzJvuXPiljr1iHI5hJ48W0DF5rd49wKYcHVRes=;
        b=JI5Svf+5OCgNFjNC1hbhN4ZWwhEXhY7UuQ8e8u6XAlTl6eygYGXFM24UtfPukEWu+i
         9wOMGQsbStCqBwJdmX0qLpHpQcL5wt777VXWBxcUAK6RkItsaXK3aH/IxGIjcEwnf0jF
         9+cSE8YxOOGY9rH+LZUIC4noYXwfBadJ3JCyFdMOJGPySS8nkI8fYhbAs+kUhadznyvj
         mTDPLmmPTDQTydArJao4S/o8jwEx7khbiX3YRejTL6SY9FlANQo8f4xiWa891cPPiYnf
         CWJ3WUo0r2O7sGsmZnYsoycz/Q0NQY5KtonL2OZ1CMz/jOPh+5wtC1nqOKv2sCQ/Gqhp
         gSEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055300; x=1796660100; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fQL6m7i/PxMlqS3qqisdKOnAp0bFGbcD/N1BzLfasj8=;
        b=Raaf5jACpADcSwzUZ5LoTHWT2NDcfHu93fPqvNBtv2TanSrtDIRvVst5cjsjOcp1pD
         l8WAhcXKc9ccm1ki3PuPz/2xHL9DIh4o0v08C7/vMuzaXb5LE4266Ne56NcndbYFGTZK
         xALOekxUI8WWwe5C0diVUV+O3eBZp19HW7DNEo3L+XJvlhaywb+kmTHmayoDwigpjAZb
         L9FD1BS6I1augrsiESF8b7nkgpkSY41aK/2S4W3rWaF4h22vfyiBL11LHAEEH1+newD+
         PhqUV6vyC6PzhgYqXTS5BeKwBl4pst5oxxvwYxlwErI4hbB+7naXnoG2q6rLPg4YRWYQ
         t31w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055300; x=1796660100;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fQL6m7i/PxMlqS3qqisdKOnAp0bFGbcD/N1BzLfasj8=;
        b=qRCDKscVKxMKRTKOAFnwn9gbl15PaEa9x/pyXT8m/YMouWlWehhwnYKgUtEXOorSO+
         BP0o7POp66lBXGu4+aqNWFmo6ZcYG27QzJUlKsZ7OrUvCX5o+Q3Xaj3T6JzlFOcad/Ke
         i0tqwMNdQ57+HgrY1YRAoeUG173ovr0qJXfZOIlb5m1u/C0E8tayrWAIGXqmuv2252u6
         hfbME7EIejrXnTaO6j3euakFLbbVhlTLWBt11pJr4CmZEx1hjBtRskdF8ksF/Ab8tDhi
         CLSdmMsOFpJhJF9jIPdolH9n1J5GGO7TEX6nDrDtnj/7yS2vTKigSTx7wM2PQAL0dZpF
         HRAA==
X-Forwarded-Encrypted: i=1; AL+hErFhKzoQI6XW2+tIEiyVifWEIkcW5U4hY/VrB690yg8WC9Ob3XLkm8f9BC4EYO8fQyCqFwDCzXNX3gE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fCgQN5rcIhXOUR2letY7tHPQR/SDAMkrfswQB9Rxe5L+TL/hS
	4ofeIDzjsnhaz6Cqm+CFnpkru9IA4RvfZFLYRgaWesrsxqHtPb7Av1saR6//8nV1ukOC+LOf0dd
	p063bzSf/8eGMDbnLzRNZLHzQrPLTgBeF9KgmWEntutTeRBYdNxhqNhv4V68/cazrDXL6r2WW7m
	QGsPNc2CWNRLbYeMu0KuUjf6XxyhgdwkcsOCcJzg==
X-Gm-Gg: AZFdTZe7xxKmnS0Zgxv22m5q88Cx7x/Hp/zit6UTMlLHoHZ1IdvNyBLdnewjl6hIjA4
	tDyDh6nHeu7yoEpwXKD1hf3CAKAflaUT7QFNO3HSbt6jebi435uccovNgIpmRjRFvhiJUa0OScs
	VQInxscsfpH4HwSVl5VPv5EoWivQiTx+fKOlXFGJXYQWIDvBMfc3t5K6Fj0Q==
X-Received: by 2002:a05:6a00:a512:20b0:8c9:1024:457b with SMTP id d2e1a72fcca58-8c9102446b2mr25796754b3a.57.1796055300509;
        Mon, 30 Nov 2026 08:15:00 -0800 (PST)
X-Received: by 2002:a05:6a00:a512:20b0:8c9:1024:457b with SMTP id
 d2e1a72fcca58-8c9102446b2mr25796730b3a.57.1796055300041; Mon, 30 Nov 2026
 08:15:00 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109153510.7161-1-hjf3108@gmail.com>
In-Reply-To: <20261109153510.7161-1-hjf3108@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:14:48 +0100
X-Gm-Features: Aa3M54otLssAxpxHgiZ3Rz2x58-sK8iihEykRlvYj5W53AC5FDpi4JiT7RbSWTs
Message-ID: <CAPx+jO-KfnLaJUN1m025CZpLh5CfHbQPTeY4uLqDMj95SYN49g@mail.gmail.com>
Subject: Re: [PATCH 0/5] memstick: fixes for mspro_block and ms_block
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Maxim Levitsky <maximlevitsky@gmail.com>,
        Alex Dubov <oakad@yahoo.com>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX5/1tV/Y8EW53
 5SXsbQgSatD7+sq2+EwhJZLQXQx8610FFBoAWf0YpD/o+oU8skep4hNVps9hIpDIA0PE7dcpQLp
 wtoHVQRZsxZs7sRaFCVGwV15ToRLk01S/K/4Zxfkx6yTft0u7gaQFJInGQbaIFymW0OYb4GiQzy
 le4Cl2WNho5t03gF4A+5IoO+0ppAT0vnpqXcefnH9XC14vj5oXVjK52viTfYZ0iZJCCGJol0alt
 YbQ3IfU1QzIMQ/5zIbSdx8mi6LrMCQzCzYHs6VwsU05zyFQCKcqc9n4WniiGxtWJpAYC6CfHaqs
 aInngLLpqFTbtC8MlnktbO0abLK5CxIEvU7Enwpfj3PRHox0si3/kl5qNbMfdXVRNDolr9kaeJg
 32H21zT9yaCkAd6pmMf4qrfkF1Oc1VOTE+6FarVbo1PFrZ8C/0ynuwu4hO7MPG7vGYuK89tKv26
 csbA14kVi3vhLMXxcHg==
X-Proofpoint-ORIG-GUID: w_oxvy3MnH6IbVYWuFo3yxbrPnmfMAX1
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0da105 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8 a=ajcDkeojLPdPlX5bLD8A:9
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfXyQdhmXfHtxWZ
 uSZIx5n/u/KGkQuImvrL/cSPKWpg7e/VaGCaOoVJcDaCQiWPpelno33EL/iBmX15KFfkeXz/04Y
 AKFUJJoLq8Ijss1QSmRb0jWPuGwHfHU=
X-Proofpoint-GUID: w_oxvy3MnH6IbVYWuFo3yxbrPnmfMAX1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300064

On Mon, Nov 9, 2026 at 4:35=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.com> wrot=
e:
>
> This series fixes bugs that I found in the memstick core while writing
> the bcm577x5_ms host driver for the Broadcom BCM57765/57785 card reader.
>
> Some of these bugs were really rare, so I used Claude to automatically
> fuzz access patterns/events to reproduce some of these issues.
>
> Should I put this with Cc: stable?
>
> Ho Jie Feng (5):
>   memstick: mspro_block: don't hand a finished request back to the host
>   memstick: mspro_block: wait for running dispatches in
>     mspro_block_stop()
>   memstick: ms_block: don't erase the old block of an unmapped LBA
>   memstick: ms_block: keep the power off during a full msb_reset()
>   memstick: ms_block: add the missing newline to the parallel switch
>     error
>
>  drivers/memstick/core/ms_block.c    | 11 ++++++++---
>  drivers/memstick/core/mspro_block.c |  9 ++++++---
>  2 files changed, 14 insertions(+), 6 deletions(-)
>
>
> base-commit: 461294b587f6fa5bb17d5856e4404b67d666086d
> --
> 2.56.0
>

Patch 1->3 applied for fixes and by adding stable tags, thanks!

Deferring patch 4-5 for a new version.

Kind regards
Uffe
