Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347833;
	b=zKKaWLNGdmtODsL0DKzs8AqW5qxUTo0qG8dI06gMdq+oOgxMCnNADXpnDFJjSarFET2A
	 iKSxOnbSoYym4TxEMqexwWRxViDlgvWQDaWs8UGB+nZKTm1R8SSi9eX/x7y44UT24yeo4
	 hp9YL2M77faWqTLJ78M0kH1oKdUR2COjVn0XBVgi3m8wg9IG6YbUz6M7plWA/m6Uhi6v/
	 afsBHFGT0OJJPAgAnQseDahrAfbibs0F9fHGthk2uJjip33gk0pkl8SsVOEFTe9ZAoaff
	 G2RsNAKTfKzaGr1uUx2YYpb+ow6f5ulNE+c2kuksVbgeBg/iP+kzv7rW/fABCI10kJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347833;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8Og4qc1S6neMSEsdREDgq19CCPkMu1VB1pTpi+8ilXo=;
	b=oW+Ka6c9pDkIx6FfERArylHPvPGy0vGtVuIlzjQCEHKk5eCouS1aB3xMK//x051DGlPo
	 xMg/15g6ptCZdySI/AlqnRRjwRDbU1BDWvVCgnqn1YWcADDJneCTKlLjdOT4zIffAwxmP
	 5dM4zUXIdr4GXLcsAuQHsEKkOyTVyN8fVhvwf5kGDks3Jz5of13yqSU7eYSVGIYsE5j/K
	 DPx2CyCewHMHr714sJe41O/aXUOd9U/f5xBLfNeFO2fH5YPABofPyWfqAtcaVjcKn5v88
	 0zN515qDp/MHn0rAEdNpKXQgX7d/Ybr+2/LqwvFvbjwNwRE3vzuVF3tl8OxbXKR8B8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qrl9H3qT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V9N5/3Is";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7103B606A32D
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7103B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qrl9H3qT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V9N5/3Is
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1SOE065245
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8Og4qc1S6neMSEsdREDgq19CCPkMu1VB1pTpi+8ilXo=; b=Qrl9H3qT/Hss/6Ik
	/Q/aSQfePxkrvi1671Oc5nUJFimsCGqlQuBupaHCEOiGBzdE/rRV3Z4XSfpXRP4+
	QP8Ba8245S7a0/KP+WJeazT6RgO44u7ATwPZGkaHJAZcYMysq9Y60nruUetAVCiC
	UlqO7/hSwqyzV+xM6LZIHGJTHIJ7ZFZU3m0nydHJKHK1pajXfhzPSDotMF2lQ+9q
	NOMP9WU1B1fm0KqBskjQhxy97sb81gI+Kn2ZfZeYiqbpu7SyTesgSJDx5GH1Ja3P
	VeQ/SInZNJFrcOtNtb7jN/2rdoAEW/zJfi3QESbTwOk+q8v990FKhAhE2oDk3cz/
	YtjNRg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52yan-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:12 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1a8390db8so1062469a12.0
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 07:17:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347831; cv=none;
        d=google.com; s=arc-20260327;
        b=VZxX+LTk8uE9t/j5AHu+kusITHpVfOKo0ZnCAj5bB2ANIz/W0jNNrEs1n32lXkjNJy
         iWyb2BEgxQ9mKCGXUiNOJMHFK1V+xliFHCslH7pNVQJ60+CooBnwnVixPzXp01KufUFp
         K/m+TPxkQN6LS6hG64tnWRRkCXJPLGz5j46XkM1u5ki5EDWZdcljtBs/KNAduMPdBNtB
         2MB+QnZ3twhwtUUfDFUst38dnDqcgqgNTpoDQ37ftplsZkqfqj8eYFtXjVQFchw/OOjf
         rSUp0i2DgNPhW9bKB8rNpVFgFmdPF2vEeEuyMuRsW7JM0en415uollOhFLE2eDOoTiSM
         6gkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8Og4qc1S6neMSEsdREDgq19CCPkMu1VB1pTpi+8ilXo=;
        fh=+MKjNlCJBdHXdquOgKqto+iy+6hvqE8zD2ZTnaibLp4=;
        b=VMpUm3L8G2TtZfnuATTLoWIlnECe1n+WukQXcD+AylLG/jaXytRHioSEfLmgaJGu/6
         +1xwELG9nNjlmOQl0aI6WYGM/Xcc6vYxYRUtBLKWUhtOtqKzjnBIc1qXMDsTT7rkRMjL
         pPZlTonvz6CBRqzrQJk2iUsHmgvZTFkxPYe0JtfMBvYzOkTTZX+iAPEVPzIGhBRXFEHb
         r3v6WypMOhd3q5wAwnbR55gGCq/omjhCyWpEmbiukNTRuCR6ZaND4lV2wMihklbViCBG
         q2l8QKS76gRBuM2FLu/A3NcaLTY7thTZfNw0Ql25ILav8N2MAPywNpb4gxyfO3D/4Tgl
         qkpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347831; x=1797952631; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8Og4qc1S6neMSEsdREDgq19CCPkMu1VB1pTpi+8ilXo=;
        b=V9N5/3Iszc+1lRECFXh20PwQvN3irhW4vyqmMp1ivtgQ01CoVogl9v/RF6NITA5GQ2
         KCpTa0cvw0VA1VOiLwcKXI/Pnt9KajfYNNz90mqCOMOVuMcvBEOGLCFMIyXVG8bTCgt1
         3wGrQmmFscZm10TObhZr6En7xdr6wwZLZX6MJd7+2O5cULzk6L46wUpiMp1JtvtiDfuy
         nSoUlj+60vpnt0vl2CLuiEWZ54DkOtj/gTM4I7cmXeZAm+BGgQ0diA/u8u6orAZ7Nihr
         5TL9UnPM4vfAcgE7Bg4oBww7As7gmHw/tkWI0xI7ozqczLhfLtR6UkDfacFavfqD0IXx
         fvsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347831; x=1797952631;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Og4qc1S6neMSEsdREDgq19CCPkMu1VB1pTpi+8ilXo=;
        b=Ju0rjqgcNLIPDFUSh+gpzI/bYVJvHsc+1qsXxpuuU9udu7PGATdPlUn+5Ds4QJCV3i
         0aQ3U08p0TjB8CDFRjbn2vrZ7qVgdggslJVewwvncfBxhnCGnGtalQRcpepNKbM6hfsZ
         83dMpVqkmMjTaU2cvJn0QXt+3BqFE2HKBbBlLLj0vrRJlzpLKy0v/4L1pKXgTXJh80q/
         uY3k8CQsXh4IcMPYBFQeiT0ZOjubP3Ec3v+G+I5Xp8CR4XucUsK341+ZZVG47hzKJHMB
         /CiX/oqmiRrVKamiQlSJnNmHrrOalqEfQqsOoty/leTxFgdiP8RiYOwdhgFkHEzRA//V
         Kd2w==
X-Forwarded-Encrypted: i=1; AL+hErF0CCXrMMdEhVg7YPsDCajJVFHoZbpD9+oqjC1AEGRRgrNgxpeWSdI6r2sJR+HkMMinB1iaz39PI1w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAaLLZ+wTwNgBWb5C8Ym9iBdHB8uy3rDqonlvZx7TTjdBUP/ul
	+6LQBV4xtVSnQrbpuEbJ0gvRUOeWe5zJdadLqot05r+JlSLoVzgg1FBqgt1+UW68P05NFSrWsfJ
	EUZfD7yvFbuTd/vVsi7dGpx+sEEhd01MEe3efQZlJP9iZfvPisJAIYHVg8rAAJA1DwicRUSWMpp
	d+vI2LI4Zp16U+yJ1bHyz5+OJYaB8/qYtmvqPmYEkaHLHzkg==
X-Gm-Gg: AZFdTZexJ3FC3uvDJiRQuxVWkntDjTTwbXZusN4qVnVaXpZpFoGIype2jEGc0461/9D
	dx6Jsv1mwUerfAJQz1XPjnx47uf38esVSMODpR49e6nttHoOqmxApFSIiq9NmtqPezF8M7hTpKJ
	4pBLhMbZW0yjit+CpFCwm7dLWdm0YiUzuB6sHEXUuRfBWLzMVGmPuyfcXPLuAs8/dJZWFR
X-Received: by 2002:a05:6a21:2c03:b0:424:f94b:5067 with SMTP id adf61e73a8af0-426e3981cb4mr1947892637.26.1797347831477;
        Tue, 15 Dec 2026 07:17:11 -0800 (PST)
X-Received: by 2002:a05:6a21:2c03:b0:424:f94b:5067 with SMTP id
 adf61e73a8af0-426e3981cb4mr1947864637.26.1797347830902; Tue, 15 Dec 2026
 07:17:10 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203164240.31581-1-hjf3108@gmail.com>
In-Reply-To: <20261203164240.31581-1-hjf3108@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:16:59 +0100
X-Gm-Features: Aa3M54rVB17_A2EdhMQ4SnbvLo_Uo6f9FRasoZrW_lH7pG1Jo7FuytF9Bmltng4
Message-ID: <CAPx+jO8v0XYXt0S3qqkcGhTWkjcmyLP+rx+0btJPodQtGAmT4w@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] memstick: fixes for mspro_block and ms_block
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Maxim Levitsky <maximlevitsky@gmail.com>,
        Alex Dubov <oakad@yahoo.com>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2159f8 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=09gzkfxKSoLnUtGNvuUA:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXwvLekIORCSIy
 8JC23JKbdszd3Jyzhx/nxM+/E56r6PbbScMT/PtYiP2h4DsgzUjCJNNqhhWxAJ01WGsx26Vo4oT
 fuw18t0fj4d/c1EftzQHu3zVNel9eOelauPVEl39Hwal5IjkBHU6PfEH/PK2YwBXWWK2xZDd3Bz
 DHsmFHWFP0ajSjdlhVGFhjzl7+wpguZkzzMNQNyrx8NHCYIg9b2p92+Vgnu9KaNuVq5ipI9DL2N
 ZEOz6cfbyvehk+0X5NUenzJ9WQDMP1kfY/nVP71Q9QT5L8V+UCjvM9dMItM913202khMk7c2Lxf
 6AsZzDa9Sfa4DCfCYrqzmilst7VHPtKbyV+RS42eIjbUkLLSpwAWpCNN67iV0kTbxm8szCYf0AB
 SRZpX8fNr41hVcAkGB7b7uJzJ/LZcrLgKmdg4xGAz2K6sTslxmMaIy2qdntWJoKwiWlgUhzFcUV
 PzfdmVYvwC4X5TXDPrw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX4YafiM8nY2wf
 VaCXY8ttlH0+7XSPxe6nOSIYcxebyog9KZYo0LAjO6xQADiMJxksh21xqVBeZSzj4LaNvYMIzLv
 c4MUxg7FmfnslOSC0enRimj2k4TNB3I=
X-Proofpoint-ORIG-GUID: GYAgBICz-wOmwYu8hT-Y9-DhRc8ScA42
X-Proofpoint-GUID: GYAgBICz-wOmwYu8hT-Y9-DhRc8ScA42
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On Thu, Dec 3, 2026 at 5:45=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.com> wrot=
e:
>
> This series fixes bugs that I found in the memstick core while writing
> the bcm577x5_ms host driver for the Broadcom BCM57765/57785 card reader.
>
> Some of these bugs were really rare, so I used Claude to automatically
> fuzz access patterns/events to reproduce some of these issues.
>
> Changelog v2:
> - Remove patches 1-3 since they are merged
> - Add cc: stable
> - Make the power off delay a #define and unify with mspro_block
> Link to v1: https://lore.kernel.org/linux-mmc/20261109153510.7161-1-hjf31=
08@gmail.com/
>
> Ho Jie Feng (2):
>   memstick: ms_block: keep the power off during a full msb_reset()
>   memstick: ms_block: add the missing newline to the parallel switch
>     error
>
>  drivers/memstick/core/ms_block.c    | 5 ++++-
>  drivers/memstick/core/mspro_block.c | 2 +-
>  include/linux/memstick.h            | 2 ++
>  3 files changed, 7 insertions(+), 2 deletions(-)
>
>
> base-commit: 428260df6b8740cfbcbd83c6279109c996366d08
> --
> 2.56.1
>

The series applied for next, thanks!

Note that I dropped the fixes and stable tags for patch2 as I don't
think that is required.

Kind regards
Uffe
