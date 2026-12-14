Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265042;
	b=0PmrL66oIT9s62mXH2b8C9B4MDkQKmwbDRyBCpmbkcA/LKZUZkwT5S1duLUDMVZkYMT4
	 MNWMOBipvP0lihDKW68E7wO3oDqankHX6JaseT0Hrd4LezEO1HI19XI1whqobb7iV62s4
	 UzgQOLYvkBkl/JQXKJ+JYJCixqV+QsvPKTTGWzjeuj76tQD5pBm6wir3vwrh4em/0OFwf
	 YP4Qvol7itjNKdqtG7E1WzCZ0tQIxe4eHNRP7rOjO9oM3ATqsngQeFqp+5J6n0Wy/Y79G
	 25xVcmr2dLoTuu4IZYecKNLlVJzd266SdcpO45FPhxextszRDWrF8p1oWkX7SZAkPvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265042;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2TPKNsfFdrV/4Q2mmWSKUNacBmQT0jejyihAhbDQ6yY=;
	b=yApDiGIyw3oDFE/DCztJ01qGRU1ooIsI5bqOXnFrfY+5XQrxtlDecLOLyuCLAtkntvmb
	 eLl0YahvqXL1K0JETlQ18SO7GNVLNe4qugHhcK9lyyTjuMbXXQ1SJ9jlKEUMTziHTYbXe
	 fqh9gyXRXu4li3Y81aHDkVxvbZUTcFZR5e0VHs4iCE1/iIIb+toV2XPclpv4XEvtvsKJM
	 ZhLyxjn6IpkD+4TiYc3xO0FX0QhmckrHwHjb6SYrxSGuPD45n3nGDkPKEpDGPsJGcTIY+
	 Q65XAv9bjbL+oaaArs77USznM1m9kSTHdVneU1vF+w/oOFi26d/OnWMEOcWTS2oiUpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JI7yPCnC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FYpoNSfF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3571606A329
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3571606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JI7yPCnC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FYpoNSfF
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGB1bW1745321
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2TPKNsfFdrV/4Q2mmWSKUNacBmQT0jejyihAhbDQ6yY=; b=JI7yPCnCsmqTX9RM
	pJ7wwAX6Aeipak59BUP9MPFiXxmJPVHByAH1lwqePdc2AmQ314T93xPLoRp62xYy
	rI08LKdlZ6sW5r/kqFCndiz3dnKh3zSUYxctiWsnEavda/BAIMGpG3JJQeFblTcw
	xGHy4wowubf/M6zRQHl4rImAhrPB1ItDwOHZE1Dh8DFlrYqcNZnqr/W2XDh0zRBg
	X1EE4WWDyvE34iTTvG0KYml+nBo2ZYjjLg2xAVuoF1ySfIW+77V113BSkAfBavsC
	PeCo10f+7zTfp4A+f7u2ZBF6qaXU7vl0LcM/btiNPZWdMomdfLG/MRG3FYB15qAK
	qND3ug==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gs7s8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:20 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f02c63901aso29241685ad.3
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 08:17:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265040; cv=none;
        d=google.com; s=arc-20260327;
        b=klR2nUuPI6jBNRvX9iEjXf0P1od6EbChcxwKMuWWKVfvM7EuKm5uhfO7R8C7RiGYqp
         bUHJxj10cv0pR9LXRDIhqkaaE/TgkOppUmZvwUmVEvpxzAJfxxK+C6drf5/aqqjyHF8c
         A+oaKQFU8RdzD7E3kW0P/9EAI6hV/NbKxcCH4Sodzg0qUxpE2KTOPtLEKRKqgrDkGSa7
         5U+SYV3MxMLI1oh+woMjqMp2Ytvp3P5oeN8uhFPoVlgeSohmbCnA0JveEEJQU8KXUyr4
         65JuDhChg1MJOkN5+Zy7f2ncJYqWtM8SKK3RK5kGBbAYHAFRl2MHeFYdu/ZMk8Kj8HTJ
         n2Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2TPKNsfFdrV/4Q2mmWSKUNacBmQT0jejyihAhbDQ6yY=;
        fh=rhkf9QkmUa+9c8Z1xcYCTbMzRjmraNWZDXp+mTaclRY=;
        b=KfVEPojGIybRFJlSA5NbUa+SRErpqXyhdEoSWZxNUxTl8gSUUdqrkm92/G3effugj5
         bHTraxRsyJhVbhRxhJ84rRMjTrctA7Wrk2jOxJfWGktN10pFM3e1NbAADpIn9TRZtU5n
         eXsXE6Q7BPThfVXxt0dZuaaTIrwsk6xqZMKjYOCp9IjV5KoITcta536RfVOp8edxmkIP
         TrYGxDZ5xP6O6J0ZE44Ehjcti1BSlveU/yKC80o9APlOnKZqQkDOgcWt+Xm3N7rW61eR
         2XMvfKlWn8Q2d4/SJGjubybrkNb6AbNRH4KIszD/s6DjHnUrngiDHJ3n+BIJG5h4/zO1
         7XkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265040; x=1797869840; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2TPKNsfFdrV/4Q2mmWSKUNacBmQT0jejyihAhbDQ6yY=;
        b=FYpoNSfF7TnOQzbPsnBn0Vc47TWozJZC63mIxTKAq6Bv1seFn0q3vMHhhkKXTwZrDz
         V9DQ+79qt1aKIe+/M+DWm4XpeQbKI+6MRy5o4WgOI8WxHl8YwFdexhpfwLa19BZFubu7
         y6T3vG7/Ng9HbdPc8mM71Fh6Uc5BFAdIDG5Mn6KeK7DaMtj89jszjBc2k2vAPVZYalFG
         SZLUK9UH6KeMjiYVd3X1ogzK7d3ir16KMxUEQKAbgYJPrQe9tVorK5hi8ft9/WYsFdFY
         BPlCxaStAGsBfUddGbdk4iRHdP8TzR9eed1pw5hKaHC9vY8YOz5Lnwz9415qmJmfsBow
         6fQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265040; x=1797869840;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2TPKNsfFdrV/4Q2mmWSKUNacBmQT0jejyihAhbDQ6yY=;
        b=qdyyxxup/5k/wn6RSA118wWmAtgJ8zMdqdGFA6tdhV8mwhgYia+lGT/E5Cu1DZPVJX
         jcT/6vDeGynlf0nnOHWYfuvHC3yQFrxa+KY5KWpolJRf6m1/kdVzv1isQEEziK1iV3nY
         czFvSy7R3o+Uc5HKmcqSsfnrlbCbNmHYhs0JpJTLhT60o3wgQiJR20/iDfclCWcR8bHa
         RE+f/jEJvwaTskc82qFuRShLQx2ZkH8GowyPYeV3/L4jAqe3P32T7JdxlQIQsQld7Lns
         BqlhJms5uxSh6RzLH6sO65eSvwQBu6rDqF1c5ly1gPC9S/2q/dBCy3N9UFZArLuNYsTl
         Jl4w==
X-Forwarded-Encrypted: i=1; AL+hErG9Redw57+vr8VNaSaINZLxC5jwDu8VNY9xjm603AlF7IzGqeni9BL7YwS1P2Nq+Nn60YlQ44z1HPw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJuab00L5wzIDKm5hNiXbMISdNdFQlp0rWIhSlqPB0YTqjQASw
	+7gpiC+SMqz1I/Rt5iDoB/AEjgLX/uHMZB3z82EtvAztx+GzvnyOKnQWO6ZirZ3rUcn6B6iS41T
	k24uFB0koqBCqiSiG5E4pxtKVI/qCUO07eVImfu/ld1u6Aptt7nk4IcwwYA2UoaP6RBXFUnKyFT
	AQI6HoFAhEl9Xf5kABV94Dz5+fovslCRTbT0JKAg==
X-Gm-Gg: AZFdTZfU8EaTT0/czn2RTqny1dvM0k44ifT0ilJdKUYPEHUSwlWB2UMeWfJn21dROjy
	tIU2HwkeC75u8VSjGjWgub+24cofnpsk/pKREwox6X1Kw50Mqhw+GM7D84oxeXRL5uryPuLt1U9
	uGnmAUuBskT71d3gNsncT5pUpyQwuSk13W6IQAe604RPpX2ySFXKL80F3U6TCO7CiLZYz9
X-Received: by 2002:a17:902:ebc1:b0:2ef:a639:8b2e with SMTP id d9443c01a7336-2f4a92ba5b1mr54707915ad.33.1797265039902;
        Mon, 14 Dec 2026 08:17:19 -0800 (PST)
X-Received: by 2002:a17:902:ebc1:b0:2ef:a639:8b2e with SMTP id
 d9443c01a7336-2f4a92ba5b1mr54707585ad.33.1797265039343; Mon, 14 Dec 2026
 08:17:19 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109081813.3846-1-changhuang.liang@starfivetech.com>
In-Reply-To: <20261109081813.3846-1-changhuang.liang@starfivetech.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:08 +0100
X-Gm-Features: Aa3M54rV2p6r3TKrcj8itE-K6LaW7ducELCMIp8j9XF4E4wz-5L8ou3uMgs0wJY
Message-ID: <CAPx+jO-pFD1xVxeCDjJxpVht4K66hY=RYjfepPP-7qi+UqcCgw@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] Improve eMMC performance for the StarFive JHB100 SoC
To: Changhuang Liang <changhuang.liang@starfivetech.com>
Cc: Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Shawn Lin <shawn.lin@rock-chips.com>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX7FCuErITw3tz
 smao1T/YaWxnE/JjLutMGE2kelgKtV+ruKq7CT+2BDq29GEy6pEBtO+gn694WlBvieVa4ixEiRl
 Z5+H7gSxupweSt7T2z7sfCkHsDih4Kk+B18CmNCm4Pm7OBtbn41PxBKHZtPKxUpfPXWq6MgRubw
 ojSsa4IHoK8lkvvtjja1XzIsCxACoxRqP5GVxqRcEOa0e5WR02Pd2yZ9+cqI7kwqbtQdwkgvKRU
 SajVNTetx4Kv5c5b6P3YgbzCaj784bYpSMfqDT0EH1OWxyELzoSvIANPs7Hj3cugztNTa9dqpFO
 C1tdQ9ERmR9eBm5N6WWnNHwFHHFsLC4b0JOqoquWr++LjX1iZpB1b7S6xjyGAY/R8gI702V7D/t
 Kj1gq8yLxE+TcMaWlpPXxdniMKC2zOfHgWdCGP8pWN8pHeAyWoDaGvjhiNHLhRGbqGLMxbZXB24
 40TWMDelMEnkOPdgzXw==
X-Proofpoint-GUID: C5V5FVBoH-UDw66uYFDKnaO3L5js613N
X-Proofpoint-ORIG-GUID: C5V5FVBoH-UDw66uYFDKnaO3L5js613N
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b201690 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=Bq6zwJu1AAAA:8
 a=g4n6s_l22fGBxNAyCcgA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
 a=KQ6X2bKhxX7Fj2iT9C4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX8bVkKJCpZMvd
 B89aFfMXbkYVeFcJdu+e87Mu63ZG5l6GdUKHCYM6vxLCkJXNEWvfLct7AqrLnSavvmAuVSn7XND
 mFYCwjUH9cPl2jZ4Hi9ITSvz2ma+Ahk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140064

On Mon, Nov 9, 2026 at 9:18=E2=80=AFAM Changhuang Liang
<changhuang.liang@starfivetech.com> wrote:
>
> This series implements programmable support for CIT, allowing host driver=
s to
> set the Send Status Command Idle Timer (CIT) in CQHCI_SSC1, either in
> nanoseconds or directly in internal timer clock cycles.
> Different platforms can improve MMC performance by configuring their resp=
ective
> CIT. This series has been tested on the JHB100 SoC.
>
> before:
> dd if=3D/dev/mmcblk0 of=3D/dev/null bs=3D1M count=3D800
> 838860800 bytes (839 MB, 800 MiB) copied, 9.38511 s, 89.4 MB/s
> dd if=3D/dev/zero of=3D/dev/mmcblk0 bs=3D1M count=3D800
> 838860800 bytes (839 MB, 800 MiB) copied, 12.2127 s, 68.7 MB/s
>
> after:
> dd if=3D/dev/mmcblk0 of=3D/dev/null bs=3D1M count=3D800
> 838860800 bytes (839 MB, 800 MiB) copied, 3.19472 s, 263 MB/s
> dd if=3D/dev/zero of=3D/dev/mmcblk0 bs=3D1M count=3D800
> 838860800 bytes (839 MB, 800 MiB) copied, 10.7587 s, 78.0 MB/s
>
> Changes since v2:
>
> Patch 1:
> - cqhci_set_cmd_idle_time() is removed, along with its EXPORT_SYMBOL.
> - A new internal helper, cqhci_init_cit(), computes the CIT during
>   cqhci_init(), replacing cqhci_itcf_init().
> - Replace itcf_hz with a driver-provided cit_ns field.
>
> Patch 2:
> - simply assigns cq_host->cit_ns =3D pltfm_data->cqhci_cit_ns before cqhc=
i_init().
> - dropping the post-init cqhci_set_cmd_idle_time() call and its warning p=
ath.
>
> v2: https://lore.kernel.org/all/20261104112657.110536-1-changhuang.liang@=
starfivetech.com/
> v1: https://lore.kernel.org/all/20261014121222.31385-1-changhuang.liang@s=
tarfivetech.com/
>
> Changhuang Liang (2):
>   mmc: cqhci: Add support for setting the Send Status Command Idle Timer
>   mmc: sdhci-of-dwcmshc: Set CQHCI command idle time for StarFive JHB100
>
>  drivers/mmc/host/cqhci-core.c       | 45 +++++++++++++++++++++++++++++
>  drivers/mmc/host/cqhci.h            | 13 +++++++++
>  drivers/mmc/host/sdhci-of-dwcmshc.c |  7 +++++
>  3 files changed, 65 insertions(+)
>
> --
> 2.25.1

The series applied for next, thanks!

Kind regards
Uffe
