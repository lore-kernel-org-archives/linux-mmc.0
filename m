Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265069;
	b=GUqC+DsSaRep37IbRLCUz5CGeK5p3ge0Jih3fJiH46SUkPf6wEdQz1Kn/QdcRMwR5m/T
	 faSzSLbzlkmuORzJbGfm8luXQ160/Be+gBHcqndm2GLsr2WJOPSyVjUHEGhBe9RPY3oXp
	 VUxZ9tC+7v0nGDcyB5Atu1PmMrhjdBmWvqEb8ra5lOVIrd8HDFYUF5HRQMM1NhPO1WlX4
	 n/vYeAAKAqyGY8okVsVeQn3jlspsWaYWGh9ftNT6iCZfUntmyjAgNjA5DZzg80+VLBFPf
	 gH+0YEBIZmaWTEX5yKtw+Vp4vg/C5nc0CET581ORfL8c4gFtaskiQb51Ap+adTEQYSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=b8NyJkO6yFO7iqRVHDv6E9Hl8s2UNf9EVgBSL76D3pk=;
	b=JhK9rXTsDMOJHTQIequFq6OcujFZ0oCx8xt7u3AJBG5vDWPma+8PWpYie/ELxaWNSP7n
	 X34RGkyIhHHiWPaUw75yb74seOM3NtRLLLmtkHZWxflRR6ICfGm43nbJtAJIqDe9Z2R5n
	 j9xTcpydozpxJc/6l5ZKjMlAdmWEUZe/OtQQJC0WrXTzKoIOvri1gTbnsKJo7wbmz1fxu
	 H+X1jwT5NyoeaecfQSbxpl2RcdgBVG4XMB6ZpJI+udZVsRjfWzj26pYaWs/c+WieixHq2
	 LjNgQ6nu+RDCvszp4/NpCRe1a+0Zu1lDLUzptiWS7JalKIyI0MXbHdx1NHmL+mNH8Xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b86pqCZ2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iQ0HsGcS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C5E606A31D
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95C5E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b86pqCZ2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iQ0HsGcS
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAxL42658048
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b8NyJkO6yFO7iqRVHDv6E9Hl8s2UNf9EVgBSL76D3pk=; b=b86pqCZ2frMZOgZw
	EuzfUNzPebKwtHnA1ax3myvKV+oIpAWcaCtlSo+vfhmfuZPUTcx1AXRqPfo2XPOL
	Nlw84EDyvdQraATybe01h+Fm/K/LnoRcQCUSNp0WsJa9HwsrhIHCz63leBCUmL4y
	k+VOP4ZQIFWjol2FQd0mG8xu+CkjU89hr1gW9vw52NqSAap+drzv3XZqy8oZ8S1+
	lQy5PHsTlDs4TbropWezAry8qSaSpWFewrPi8a6xW4DV2B0Ml+xgzHBJcTJCLF/l
	nROiRPUlOCpqusN2OSk81D4bFjZlUFmEgflskVdjQqNksg5Mt0r8dfyyuyke8axG
	ahqVMg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw1y1f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:47 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f053f95aadso5271055ad.2
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 08:17:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265067; cv=none;
        d=google.com; s=arc-20260327;
        b=kztSkBWmpc6MUKnReJVY/Cg9TuwbTuj/+DwGnDAzLVTLCRpevIrxVIdaz9yPVPxJFC
         4STFAfl08Gb83+IJ8nn/0zbI9x2lJcQNZD1LnzTFtTGYtuc6JPaeazHpv1Rz4meSPzp/
         EeY+Y5egivH21Rf9/KfA6whZnqlZ0n8m9JWHgN4/xEsxnbBcgq/d6H31LSqDtdokztge
         CQXTEciobhTeO9lbqni4auMB0WC2YMbqG2lJnfmAljkSb5qjyMqud6Y9IZe0yEOc8Nn1
         7qb6p41+xmGLgRKUsqFwTWITmqAQfrS84Ucl7mOBOcJLChyirFmrkzQc7NVm14YRR6BR
         c/tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b8NyJkO6yFO7iqRVHDv6E9Hl8s2UNf9EVgBSL76D3pk=;
        fh=0WPgY8NOJOUUrn3ne5nYabq7j0+CxbWpoi5c3dCH+eM=;
        b=Qz2pbEieeorYkVl0W0ZOr5FKh+Q4VQZ2mzBanotczy8rWpaINX77LLQfx+K3s43e5I
         rh5JCX0/bC3dXMKMrb1nwXHQWuGt9NgVm8VG22xdaBm7aQDgUjusAKzMvlq1Yo0Rq9c6
         tRhMP3s7ImSYpNQYaMCYcPlPRjGbHjut2tWGC7KikBQWXmUSkn/aJctMpr1xl4iz/ehg
         /N9pjclkgL/PSsgX3Sf/RxLOvcvapKRSAbHsK/++MxkO04PBN4hvv8uW72a53q6IAMUn
         oyeCZJSA5DPwwaIkrVK24JdNR8ix3mjcpiiK9tpQhz+C7RXw1XvcZX7PpSUT5iTThnh8
         hSlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265067; x=1797869867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b8NyJkO6yFO7iqRVHDv6E9Hl8s2UNf9EVgBSL76D3pk=;
        b=iQ0HsGcS0t6CCCjpV6s72ivYMZODaAcNI40LQ+/Dj6byFqTXY9jqllQBnBneVDRG97
         3YvHJ8IzVMWMW3lU1yI5lLcYR+gaOwkIOXQvWCtvgRjvqUN95aT9rJlHH3tA3eaHREBn
         +gGWi1iQBo9HCIpSsL0SCmbYMEbONu/lK52vGoONvOFINIgP76DvStzYQQf6i3CdwNmF
         m5oXnTqClcQtleLWx9HwCyn5dcFjMuXMMbtv4mMF1KQDirS7AxbJ4pn1tTKrFnq72I9i
         4j8FAxiyT3mYMvds3xGzqBgsmbye6sFin7qAIkVjsBLG4L1roGkAuHuPQMMG/NIPLkoX
         EO/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265067; x=1797869867;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b8NyJkO6yFO7iqRVHDv6E9Hl8s2UNf9EVgBSL76D3pk=;
        b=c/+T3qytyKyn38q+o5KY93037v/XGUX4hhcG+axABRjTYj2JdNtU3oIpZQa0dU9kVS
         hn6ijvH8oj6iKWXD5rDY1OOzo8a7wnltnCwag+C6hx1+rVa8fqtUwFhg/x5fUpIPeHH0
         vvZX53QqyaTl8ytviNzF07hzw4Ewenty5exLwxrLltdrgW+ohktBX7qygTEkHgw1mipz
         f9muTUJSwqPNhmuDwhQebpdIx0l6e7rSh0RL7GwxUdXQ6a0HRf5hF/KrJ3MoaU6khFNv
         jAHThRT8oTgbYJiOwm6HkK1AQrh3ImLVi4xLNybUHwB3APdvt+5mziCA/8HKwg95SY6V
         hubw==
X-Forwarded-Encrypted: i=1; AL+hErG++O3cxGrK3tdDQWrwxMM7QNffd4nbgfZgq37YdIbzXtHhdytUzcHkkIfBr+ntghC7D6nm4eGIkPw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWLkJ3laqa4S4GyRUnxIfY+K+6Y+LsExGtgsULGA5h/KLYkp/0
	Q1l7BtX+NtPMk84NDikP1w2voZocw7Dx4NZ0WN7916RoV+cCV8JEGBYS7Zfj6mu5u2PxLILDOBs
	ThO8JRSNRwRpX+yhYMyqR9NbJGuz0MGhX9JXiwf4crfFKln8E1y7YIrnnFLe+9BxEJTxASEkKWm
	Pwc1AZbppWrG7WROQDyFAKA1SR7V7aW0lZN2+IRw==
X-Gm-Gg: AZFdTZdEWXpxZCIFwnNKmmBmtwF/ZTSLEkMq6ifBsqr/ybyRQq9JzrAmWshe9AI+ol3
	Gu2cX9SS2Wn6VXXNn1HYTBnP1F0WuObmGj0/o4LML+ojIbhbC7JUCBTvUB8dWFDhehX46T5SomH
	EbGZVOLs9isqvYl/GkODLsx9STZ9l1LVH/0+KdOcpMVLrDt33wb4DGXS0bzwpOQD4Q5qwE
X-Received: by 2002:a17:903:19c6:b0:2ed:630:40ad with SMTP id d9443c01a7336-2f49f519154mr60546995ad.19.1797265066943;
        Mon, 14 Dec 2026 08:17:46 -0800 (PST)
X-Received: by 2002:a17:903:19c6:b0:2ed:630:40ad with SMTP id
 d9443c01a7336-2f49f519154mr60546475ad.19.1797265066146; Mon, 14 Dec 2026
 08:17:46 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125123015.3999-1-ovidiu.panait.rb@renesas.com>
In-Reply-To: <20261125123015.3999-1-ovidiu.panait.rb@renesas.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:34 +0100
X-Gm-Features: Aa3M54p9nY7hZ1BfIwRaow_bT-rFA9DwEtIS5zcipHgIASny4qXUdJ6sTGb0acs
Message-ID: <CAPx+jO9j8DXJo6iof7itKyLRXtLr63K_4yLXSUfd7miT7OJcyg@mail.gmail.com>
Subject: Re: [PATCH 0/2] mmc: Fix CMD23 block count overflow on eMMC
To: Ovidiu Panait <ovidiu.panait.rb@renesas.com>
Cc: ulfh@kernel.org, shawn.lin@rock-chips.com, ao.sun@transsion.com,
        avri.altman@sandisk.com, hemanth.selam@gmail.com, b-liu@ti.com,
        raoxu@uniontech.com, axboe@kernel.dk, ziniu.wang_1@nxp.com,
        mateusz.nowicki@posteo.net, andreiw@motorola.com, cjb@laptop.org,
        linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: quCI03zxvAxuSUKx8boGwy0wj94RBXiM
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b2016ab cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=yC-0_ovQAAAA:8 a=rRjxCug0azei0jah87cA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: quCI03zxvAxuSUKx8boGwy0wj94RBXiM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX12MUzNpnR0CL
 RnfhyYeR2DZjq335UGHl45tB20cN4vI3ZWi5swkZrmK9VL/6EaYXZXgfKBrlpn5YHrX9QeoXOQz
 C9e7KbDvXiAHqtfhXuhFZDLzIoXCvloHlBEOErbmRCB4vd7uRwuGddrFuF94uzQydw22m/IaGDm
 ClcDcpMHOPF76LOLAMU7MrfF+rZm5iMvWV8wlCDenzTlicribk8UTrSITrVEia8ToR9ergH6nvQ
 QxI6Q+VT5TpcOLT/7ELWSPvJ0VPKY8NhONNUysrlJVTOUVxnI1ApkHUHTrsBITZkoT7p1JkaJIi
 QqZEFxb+5vyqNUfmpY2rSYdJcsjt1mPqvY+ukO4jXrwE/cE8OCw8/C2rny4a3N3sJk/3lrOGCwc
 +MpcNnMkVkCkHeuNYm3sSSgYVNwHQO1lFoVyFHbEZG60I2IWMk5jyrZfFmL8uJ3EcUUlzfX1WyC
 rOiEUhiVP19L/CTS/JA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX6nyZ41A6tpPf
 zKul2BISfY9k/FBuKP0rRwzvB3+YQWWWbMOthnjkl0RL6bb1D8S2XE7sR725aG11N0PZ9GCK6QX
 XfT3y3uJCUYHcB4TNKYdWmZEsgqvmqo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140064

On Wed, Nov 25, 2026 at 1:30=E2=80=AFPM Ovidiu Panait
<ovidiu.panait.rb@renesas.com> wrote:
>
> While testing eMMC throughput on the Renesas RZ/V2N platform with
> max_sectors_kb raised to the hardware limit, every write of 32 MiB
> or more failed with:
>
>   mmc0: Card stuck being busy! __mmc_poll_for_busy
>
> On eMMC, the CMD23 argument holds the block count in 16 bits, so a
> request of 65536 blocks (32 MiB) or more overflows it.
>
> This series fixes it by limiting the number of blocks per request on
> eMMC to what CMD23 can hold. It also fixes the MQRQ_XFER_SINGLE_BLOCK
> flag not being cleared after a retry, which was found while
> investigating the CMD23 issue. Because of it, later requests were also
> sent one block at a time.
>
> Ovidiu Panait (2):
>   mmc: block: Limit the CMD23 block count on eMMC
>   mmc: core: Clear the single block retry flag for new requests
>
>  drivers/mmc/core/block.c | 13 +++++++++++++
>  drivers/mmc/core/queue.c |  1 +
>  2 files changed, 14 insertions(+)
>
> --
> 2.34.1
>

Applied patch1 for next and by adding a stable tag, thanks!

According to the comment from Avri on patch1, I leave you to fix that on to=
p.

For patch1, we already have another patch for that. See
dac0fab3a9dd36dfbae2d956176dd6a77e640ec8.

Kind regards
Uffe
