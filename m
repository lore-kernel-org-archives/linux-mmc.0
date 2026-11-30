Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055352;
	b=R3w/KJxCNjt2ybEualPkQkc8sxrKuTIgAZ3TH4Bl7gsQEVozuExI5ZGrJ8rU/rj+B8Zm
	 QcL9xT3rBHisv+HdQyquJrQVsqX3XQH/7bd9bZzz106kv0XUk2uOf1ctxlAO1N2DhhFSf
	 ONFuJgNB+RGab7bzjc4PCicA+T+cPu+NsnYk7aRceflPsa/XxW/C0lKg1GX3ov0fpvgVK
	 toAMYkOcM0+sXQw+2UjwuwC4wL0x5oWO2Nd+iXMJDS2glkCZF5wJA38eULBn28Kg+0WaP
	 uwUhku95+tTA9m1wsnyuGkNr35yP4EHWUHlZ8PU2mvpd9nQPt4u6E2CQCQUDLSQdfkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055352;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nppQmqi6xkqJ/qcsT5LLs67d0+PjlRoFUrc7YtmTJ3s=;
	b=4or7dcl4SydE7ADs/b0KQFcMI2leQphQjxWL7oZtJJ89Xv6wf6AFTEixKbjD0flN5TeA
	 zyJpMgY4NkYI8AbHjVPTAPHvm8aGvLSI2NL9hP91+/RppNHeipLUPXdlYPkyucBM+7kga
	 SVx3yzH/vbjtPUY9RC/YoKM2epFqML11zdGoVu48T1rFo21tIr/OE/BDAXpc1H+64uZna
	 xd1rCjU7K0OiCZHak5HcOTmpXkw+LnMZ6ylvdqWT8w2kiiKPAZnFG2nptJlbyGO/hMV8T
	 gDqEpYt8e7K39mP9H66v3glXDaua7SEFEoG5sapLnWPOM1kq5RiJjCVJoBdyp+9DzoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m0lIOD+Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CtWUpLGL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C07606A32E
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C07606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m0lIOD+Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CtWUpLGL
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUG8QoK1251785
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nppQmqi6xkqJ/qcsT5LLs67d0+PjlRoFUrc7YtmTJ3s=; b=m0lIOD+QLhgVjbYC
	iluH1oqGyj96KsMnMA9giuBWhjAOL8A2VGkmCrt3ero192j6uDJFgy7CV4sDeHys
	taWLfr4VeC9yp4qEqNDdBZnPMRbtkCicrk7yGogtE+tz+L8//mg2tP0Ls8WffS8c
	SI8tMDpsq2/E9ZyeIuuW8NHECuzXRlsM0H7POUfVsV2vdMW/l6xZYzuwLUkRc18V
	SkUzMs5T8aCToTDmhkxblRUwEglxgblePBH8CeNJ4y2nxKdGVhtjrXAd5sGokC4M
	mijygAtlBcrcYLvt/HMnPxiM+XBJSbd0+r2z/pp1abO+ezkjBMW87HwssL95NUZq
	FUqYfg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3g14t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:50 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso245065a91.3
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 08:15:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055350; cv=none;
        d=google.com; s=arc-20260327;
        b=R1W8D5ftRX/9y2WosI84pXPrZRB/CPrR8WSc4dvLiqnATPiWuEsx+0Q/9HgQfi8sqb
         Efm7JF+F6kUTq0uvIaW7QmI0i+bSbR2vE+6JMLDzOCp+zSTLYrLawfZayWZvbSLlXfk6
         4VofS+3UHLel6fPacP8EXg5vvFg8OlIxGBu9x9+ENQkDsRJR97RorB4PcI2Ebo63sOg6
         GyjQasQ/Mv7QKGWCnMCXX/MuBGwVbtkA2yMSaay2rA5ane0pYdCtd++sfW2bW1t0XWF3
         cFtB+6M8CpmW8HWWZLt0dJ33qhAQ2Seh69K4qk2yeIeRwXnPjeouwp6pehLof+rfHABG
         29Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nppQmqi6xkqJ/qcsT5LLs67d0+PjlRoFUrc7YtmTJ3s=;
        fh=Zu5Ggp75INJynneXDDSadKFSynA36SZ1EUzSIWPSPPE=;
        b=D8jPG05z8d7TGLIvwyzgPpdTZeOLvasTlS0GKYRA3J6mQg2GBczbDCI5r9r84wsRBn
         vzQZk9txJFt4OGbTVnyileMrrvtT1IGkmj2+yNN7hv7AH38KcwbUf9+ptY9e/G20sz/l
         OITdruB8CZHZvS7KE2bQahixboNcQS4bCZHDriSc/778pIt3lIj4vHyqvRqPgVV4IujI
         CYwVfETAwOd0PTBDWoqDmaUnTP0llGh4tIYcyyS32cPvRIkde1cMCcfFEIicoQ6DeXCp
         fQWL2QmUmzQAbp+4aI5IOeKIrlzkBuFNo4ZdHYJPg4Xdy89JqRR+T3GR9wK5VwtDMsYi
         h4TQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055350; x=1796660150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nppQmqi6xkqJ/qcsT5LLs67d0+PjlRoFUrc7YtmTJ3s=;
        b=CtWUpLGLdxC1Lk61o2h57pdJ9gaDys1Q080Motz74jzCHfZKqrK1YUx9ReVIUNcBKJ
         VMcjfQAqYdTopmzPcyX4dYiCM/oZ4GYTfVrWViev8JlTUGJSE8Jd6RX56zZjjKi9SqFw
         IhBhdG/8UiKaIuNHmNQLJDCSxSinLfISsLQv7MeHve81/idmSklMbHreNh8EgwKn89Lk
         6ne1SbZrHh5ijnacBdA7BgNHxY6204kgpIhVDtElwDOTXTl3fCF6Q5fJA1ZVB4C2kKit
         UFwJIi4NkM6+Tr/m2rFBQJteScGUdnP7SN7nbd9v6dDjoF2El9EW1UeoXO+vi2opQOyn
         C26A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055350; x=1796660150;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nppQmqi6xkqJ/qcsT5LLs67d0+PjlRoFUrc7YtmTJ3s=;
        b=oLMMsFtH25t7IQ51rtpd1EAoZd8BKMUxZVIg3ljWOksTTd9E59FKwbezHTSU/IN57j
         dGgWGk3rmp+1Ga/gMVY0zY5dBVJewM67smPM55H26L7VVQfKVqjM9PmSeemwzY63LpGB
         O/E11/oHCQbXouR7OuEEIJs8DnuN6V7DJFW1cfCrBNjOR05jASAHjRI9YcQayRZ7ra0o
         +LO3Yp2E04R3NFIFf78YqxGAuY2tIdUzCtgV3X5r4Sy5V+DcVvLwv2tcsSrb8p3j49Hm
         68f8ZKI+AEyN4L1ZnaSuRB+gRhcOqOllqWB5op0o36w4ZdjFyC6k1/FXW7NngcRSGj8N
         oLdw==
X-Forwarded-Encrypted: i=1; AL+hErG666QuiWwdTmFjJgpdEHofZPng5+mzX/YVg9DGhQNE4dPXBTEATS8k2aTJz+6BUCPZ5u+Djp4t8Lc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JVJYfGL6oL2zZoQXD6WMn3LahGltBrJLs58QZAVVMPKT5jces
	/AJzYEkS5cqFkgxgTKif8ENLiK6lZRsKQm9Ynos3m+3NjLU8Fjf571Acy/BFKHP/tyFLEhxuK6Z
	K56nZIsCpLqcu7zKRXJ06ax8MFWuPR3CGfIWf9DFkU8sqrH2zxQyt2IACb9Bc1nyipZ21Mhs5Y9
	bj+EubBOtr3ouEnfEWFB+TsffBdxtNxdnTXeDkwAwZzaDOlw==
X-Gm-Gg: AZFdTZeODlRg3SJMCxf46/s+Om4NvZRLKL2fONxjCzzSVOqa1HVW7yvKMjcphXzkbAb
	m9UyQukJZ08SKe0TridcmxSCXSVOTbKYxQIOnUoRJwMLgv0B/75U8rXkVbwN3nJgYpf0CXTO/6W
	XsKxQI9Y2SOvMoBGJ/bN0VzYV52n6PgyYp8Avw31uVCCMvHmGqKlgm36myww==
X-Received: by 2002:a17:90b:1802:b0:3b4:1359:45e8 with SMTP id 98e67ed59e1d1-3b41c92c55emr32613554a91.44.1796055349301;
        Mon, 30 Nov 2026 08:15:49 -0800 (PST)
X-Received: by 2002:a17:90b:1802:b0:3b4:1359:45e8 with SMTP id
 98e67ed59e1d1-3b41c92c55emr32613509a91.44.1796055348726; Mon, 30 Nov 2026
 08:15:48 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118033225.1212442-1-wangxiaolei01@kaihong.com>
In-Reply-To: <20261118033225.1212442-1-wangxiaolei01@kaihong.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:36 +0100
X-Gm-Features: Aa3M54rp6DRgt88ElbsPT9WDz8x3X0OVMTo-PBJnQlQnqcRK6v4tPTX8Jwnzhok
Message-ID: <CAPx+jO_JAkJyKf5eYA1qYGP_Dd8-Wq8p_-Mu0kouasYO+0D3UQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: core: use GFP_NOIO for SD cache flush buffers
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: ulfh@kernel.org, cw9316.lee@samsung.com, avri.altman@sandisk.com,
        shawn.lin@linux.dev, linusw@kernel.org, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: sMGAfa1tb3Cx4hKOTyE9Z46c1RcaMtJG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX3Kbu9TmZi7ug
 3GxJXQvt/3z4YSTqrNI72l2Hq1JFCHTzjlqdWDgNLMkgPpbBJpPSIq0l2p4d1qDPf8jlIRJnRtK
 1CT/4SrC/J2JgdM6qxfvnLSXGfcagB3JY7kBxZo6cfJwqc7oOPwedn1Aw+Uj2s3yLjp3a3HZ0wt
 3A133V6T9w0Xm+ksmGJfIz6fPGyD22HXl8oJ50EFhFy4GPnGndA3co6Iwk3w4AoZ6fc+g8lcesS
 FCniS3i+lfmPjdU1i3DduClqO/00J0B3kyHdTiaCmeHZu3TVFB+MB0Id4mJemsYaNePkp8Dnjge
 IZo4y8q2iENRYAHTi4uj7dPVmDToBnSMOsZ3ZYrGIyEdk0b4OvSNWHjqu9VCpLvWfswZfuNJnWL
 G4lME+J5fRtShu7KvGyd/uQZspxRQtIrFWm3ob+bLNwU06c2UAJR4OcSWRtiVNO8jVnsPXUSRM0
 /Ez8tm2N8OHtdikPxAg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX21STJBzCK2w6
 /pVt8sJvG4rvBoeah5Toqzar5l1tfqOeV+YPe5uisIfTmGEYHBPuDZlismI4lADFLDsEgnvPD30
 KiC+BgCN8iIVluJ3cKU9cEAJUOaXJgk=
X-Proofpoint-GUID: sMGAfa1tb3Cx4hKOTyE9Z46c1RcaMtJG
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0da136 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=YiRbpWbZAAAA:8 a=VwQbUJbxAAAA:8
 a=y_knijpK1y5OyXUYYo8A:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=2F1wlHnNLZKe5ludB5M8:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064

On Wed, Nov 18, 2026 at 4:32=E2=80=AFAM Xiaolei Wang <wangxiaolei01@kaihong=
.com> wrote:
>
> sd_flush_cache() is called from mmc_blk_mq_issue_rq()'s REQ_OP_FLUSH
> branch, which runs in the block layer dispatch path with the queue usage
> counter held.  Both it and sd_write_ext_reg(), which it calls, allocate
> a 512-byte buffer with GFP_KERNEL.  Under memory pressure that
> allocation enters filesystem reclaim, and reclaim may submit I/O back to
> the same request queue, closing a cycle against queue freeze:
>
>       CPU0                              CPU1
>       ----                              ----
>   lock(&q->q_usage_counter(io));
>                               lock(fs_reclaim);
>                               lock(&q->q_usage_counter(io));
>   lock(&q->elevator_lock);
>
> lockdep reports it on an arm64 Raspberry Pi 5 that boots from an SD
> card, with the flush dispatched by blk_mq_requeue_work and the elevator
> switch in another thread:
>
>   -> #2 (fs_reclaim):
>        fs_reclaim_acquire <- __kmalloc_cache_noprof <- sd_flush_cache
>        <- mmc_blk_mq_issue_rq <- mmc_mq_queue_rq
>        <- blk_mq_dispatch_rq_list
>
> blk_alloc_queue() declares this ordering explicitly and teaches lockdep
> about it:
>
>   /* Teach lockdep about lock ordering (reclaim WRT queue freeze lock). *=
/
>   fs_reclaim_acquire(GFP_KERNEL);
>   rwsem_acquire_read(&q->io_lockdep_map, 0, 0, _RET_IP_);
>   rwsem_release(&q->io_lockdep_map, _RET_IP_);
>   fs_reclaim_release(GFP_KERNEL);
>
> Taking q_usage_counter(io) and then entering reclaim is the reverse of
> that contract.  GFP_NOIO drops __GFP_FS and __GFP_IO, so neither the
> lockdep dependency nor the writeback that could resubmit to this queue
> can happen any more.
>
> sd_write_ext_reg() is also called from sd_enable_cache() (probe) and
> sd_poweroff_notify() (suspend).  NOIO costs nothing on those paths: the
> allocation is order-0 and 512 bytes, and reclaim without writeback is
> still available.  Keeping a single gfp flavour in the helper makes its
> semantics independent of the caller.
>
> Fixes: 130206a615a9 ("mmc: core: Add support for cache ctrl for SD cards"=
)
> Cc: stable@vger.kernel.org
> Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/core/sd.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/mmc/core/sd.c b/drivers/mmc/core/sd.c
> index c763efb10f64..88d0ddfe007a 100644
> --- a/drivers/mmc/core/sd.c
> +++ b/drivers/mmc/core/sd.c
> @@ -1041,7 +1041,7 @@ static int sd_write_ext_reg(struct mmc_card *card, =
u8 fno, u8 page, u16 offset,
>         struct scatterlist sg;
>         u8 *reg_buf;
>
> -       reg_buf =3D kzalloc(512, GFP_KERNEL);
> +       reg_buf =3D kzalloc(512, GFP_NOIO);
>         if (!reg_buf)
>                 return -ENOMEM;
>
> @@ -1335,7 +1335,7 @@ static int sd_flush_cache(struct mmc_host *host)
>         if (!sd_cache_enabled(host))
>                 return 0;
>
> -       reg_buf =3D kzalloc(512, GFP_KERNEL);
> +       reg_buf =3D kzalloc(512, GFP_NOIO);
>         if (!reg_buf)
>                 return -ENOMEM;
>
> --
> 2.34.1
>
