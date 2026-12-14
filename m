Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797255280;
	b=30AbyvpRtBEjNrFNyrSSrWiA/NzkiYr6l3RFcI51B5KFUg2eWU2VqM63ei75+QczrvFs
	 2hr4jfQMluVCMb2OwZnOjA8+rT3tnspoVLpZy1y5AmT8d+fRJ0KgYQ+X6UCupP158HCMh
	 KTBwklOHOJeFLCWkauGWRsal1t0LOauidkmy8KMQnG1EuLJg8clrB+EMVgxJZxaAM8dYX
	 dNXy11uE/u84DDtRvYLmVK3lMId0WJiYd/FprjAn7PKGF4TltRnDW/RYSRN9IIadCD+yQ
	 vHrs6bOyjgHVzHY3jS4frGYDnR4Jvs9rn5QN4KAdY8Pz7t6Tc14FYlj0Myp3RlH96DQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255280;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oF7uU6SN45TBJEjc+coe7UFrevHPPu/QrarMtHt37Vs=;
	b=KzVh9WF5neTopFl/AA1+BomQHTcmjBZ1Fy+9OLb+rLEql2wpp0nrAn+0VEu113w09lr6
	 7WQGFQRKETU/HP+ppH7A2NIG7ZfTgJ50uqsU8MLkr9D98TOlL/9gPKWcd2Hu3Iz0UnAGg
	 jEtBbzySTZ+Gf1cTcNa6G/SdunCstVbAaMpNLHE+S3W4EPtIfYEjjypDSIil+MVk20IC9
	 jsD3VYOEwL9dYaKc2Yxenkwn6J05r+UM5COA5B/EitdITash8X8Bbb9quRrZ3MvtI2kOi
	 nSBtzpKuKntJtwZ3ykuA3hORxmAtx1EDPf7tNKrnPxQ/Xqwe+OV0WVZ6mRj/Xp/Ccng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="E86UZY/s";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cvHpwgzz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B44606A31D
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 13:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E86UZY/s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cvHpwgzz
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHYjE1588084
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 13:34:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oF7uU6SN45TBJEjc+coe7UFrevHPPu/QrarMtHt37Vs=; b=E86UZY/s5B77hcCc
	H4xv97F1673AJ+HbYxPf33SYlcdAd12sAfp2UbSQtLWVA8AtZA20lz/MjgvbV1RC
	5AgxbXKn+R7E3ptAk4b6YHiR7hsz3yfCjcah2rqVRpISlcME7s1+o12YD6Xev5d7
	fZGJ/+dx0WElN8Or/g2Z6Xio8/ilKeJ16mWsaJiKHtr8tX612PPqDaB2SIBs0mHv
	qqA/p4Q/Bo+QDK6zAJn5LIuz/JrquoZuOBm9SKpTT3fdfAHvt5QyzZ1cY4ox3lFQ
	EVAWyqG5bjVc2fQNQA10M1Et+2zmmFnIxSRRGaTRQb49Yxwt2O+j7E2HGvtA7zWc
	Of1mGQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988r89-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 13:34:39 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so1938089a91.2
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 05:34:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797255279; cv=none;
        d=google.com; s=arc-20260327;
        b=NLx5kRdkl0cxGfchIE7JV4NUw3nGEPlcAjqpvM0edaxGo+n1BjOqoKK9LwENhKcQry
         wCu2X4qXnYz1rfeSdEv5eMk2eVpOQFP2lAlLHeCzVFYqWxj4Xkk+hJHPpCYyuI/fRbKf
         wHwEFT3O9KpgcwBR9GKxnA+ov213+QWD+rRJnFHtyD7dr4CCLSMD9T2T1oK5U7lWneQ3
         fVVQ1cTNV5j+byNzkehjtTFK1XOUt1qrq8NLLFneGMS0JuGOOwd1L6k+KkthLeQ7KDxX
         q/tV3BeQWFmqvyA0q4zjAgtMHtRUT0cn8n0rNORgD0hKbvSOqyn4PMxoDUtoCnF/xJ+m
         OmEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oF7uU6SN45TBJEjc+coe7UFrevHPPu/QrarMtHt37Vs=;
        fh=x/RnE+tLzf6PCbLcH2NuApjMCQFXAEcGPHWX2fzEfi8=;
        b=HbfZoC2yPLM8IljcFuIcOysDKJgSZ+9jTcZ8u2keVm2AKGNjoZSSetXbvviJzn+L/V
         sAdGSs2awkRb/S1VtvmOA5v58HXydku8hqZV16S1r/HKe9nbS0urcaRDOBv51/+vH4bM
         GPBdN4kTIJWoy7cdE5v29ktCEjOL97YN5sSG5yP09hEONtlSC2PZfNHjqcvzOJindNFs
         S6Sq+nEbjVUUyxMEWs+a/SLHRuD+ukEQE19STMqm8zyw1M4kAoDF/HI6+Fc5W5YFhwcx
         Z2SRwz8+aYZsHVLvMRcRglcsfZ8TS9VfQd8QlA14/aN1OiID7LrPrNoi42dpGpon426u
         YkzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797255279; x=1797860079; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oF7uU6SN45TBJEjc+coe7UFrevHPPu/QrarMtHt37Vs=;
        b=cvHpwgzzNsL9H1nRjCNGnkzzog3wm5rzNJUYwOFnyQ2WxoZq2EO0FyW/vtqv8tBUNX
         SVbWTS4zShyAJjV7pY5Qd8nvF4UJC5pRgq2AEunUa7pOYCn2qQ5sWQnpQ/QiZL0eLjBg
         3VLjuQ9vw5fiaYTn2OiaRuChvYX0Jf2nA7SDBDwoR118yvsLrYez2o//vuwuHybu1GG6
         j9fkS1NQoeZedyyz/pfKpV5U2bLK4vP+3JGLc3pdtAjLUlHi4CsZYMHtKRbJxhb4cBY3
         V+EP0KIMvF5y7uB6P8IyGgEk7+FoarPTqWrPLZv3sWttnbDCGRevls9A6YRAzv0WmBuc
         xFkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255279; x=1797860079;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oF7uU6SN45TBJEjc+coe7UFrevHPPu/QrarMtHt37Vs=;
        b=qhR0bOHbmjR7c2hKPQv43iqDzetoUzc6pYCrlWmbNcsmB/RoSTE0lEd98whVVoh4Mi
         6e7gq8V+dzwLltaLlzmN/QAP8TdSJ2t9Mx4wlNeE4bx7G+8rOH/FXNSRIQP+LE5f2RyN
         ASMj4YvsOUD21lOqJ6wPZY/rAxe07IEQyfsH7RXgt6lfMTtMNk6YNEDy21RGxLjeCbgM
         nkl2SIE5C2LqhnLw24aN8ESSkCDUGRbjns8pPYS/c5eOrrzYmhwVUggixN/zuZYk/mGk
         VaBGCyJC1FLFtaWmYoNLPeqEH8ZvrBHy2U8tuPlfy3FHUY0RO1gvSS0ON2ZpWqU0BRwo
         LN7w==
X-Forwarded-Encrypted: i=1; AL+hErE7QyDiV7dGH+E4IY1S+rDraUDFvpGbrRl6EQUcldnZOlbmnskdQXqqPEWJzQCJUDGMGyzZatSAZdo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ3jNkM6KYrsOn1naHAU6t3eUVOOnXJwJyRXjO0gIJlw+OZ7JS
	BVYU72WChFtjT39adNdhE8ZNrrni5hxKfY7teN/MA6Y8eYc9gnRPcd0/jivaqumQN1C16fvsaTg
	erijSmWZaJqZaEklIK/IbFNgcBVde9zjDZCG3tBWEw6hbfOljnVounig1wMt5O4W/QMDhL7uxvr
	+jdPxIrN1k2eEaTKkuAnI7YCpmVQuvFBI6NFXvew==
X-Gm-Gg: AZFdTZen5hzTKBvGYMWzZRwZMIObDApRkMQ+ZXjt7gGV3sZfxIaFG9xyru7W3iOio+m
	oktfPGnTtDOVDm8R+Qna+ilKnSh73w522xOLWBxxU6ADQRxQf+1Xcx63BptT/CVKfs6NZ3t4IUD
	KAxHWVQI5BMCxxDPeDLVfO58GR0tTfyv+ZD39gHDALvJv72bTE7g6RuOEG1ZWXNEIOpMOI
X-Received: by 2002:a17:90b:2d10:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b8e05c022emr5823133a91.13.1797255279103;
        Mon, 14 Dec 2026 05:34:39 -0800 (PST)
X-Received: by 2002:a17:90b:2d10:b0:3b4:127a:2bb9 with SMTP id
 98e67ed59e1d1-3b8e05c022emr5823101a91.13.1797255278615; Mon, 14 Dec 2026
 05:34:38 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124182911.3886897-5-wusamuel@google.com> <20261124182911.3886897-8-wusamuel@google.com>
In-Reply-To: <20261124182911.3886897-8-wusamuel@google.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:34:27 +0100
X-Gm-Features: Aa3M54oKOVwbgFlVhUAvT3l5cLsQiwi_xb4_p7BQoNXwxS1nK_sZM6MtQ4IVCWM
Message-ID: <CAPx+jO-9GEm+dvhpVLm9Jb7QpLh8R-L+KUcj6mP6xLdne=yBXg@mail.gmail.com>
Subject: Re: [PATCH 3/3] mmc: sdio: avoid waking idle host on keep-power suspend/resume
To: Samuel Wu <wusamuel@google.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Jaehoon Chung <jh80.chung@samsung.com>,
        Shawn Lin <shawn.lin@rock-chips.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Ben Dooks <ben-linux@fluff.org>, kernel-team@android.com,
        linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1ff06f cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=1XWaLZrsAAAA:8 a=M4syVPeQ4IgFLZ9ngB0A:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: Ad3vXL-O3_RAnggp6PlDRKN3sDHcpjt0
X-Proofpoint-ORIG-GUID: Ad3vXL-O3_RAnggp6PlDRKN3sDHcpjt0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX8R4aTCfUH40f
 K8t69QOzujs2aM2XavY1UwVhhYUSUe3u3JPHcAlnr32NITjCnu4AKWjZaCCXJ/HgLlvSOm1yUX8
 B+UsafDmMk7K8i6ThpNzfkR6EX+VMIGhyrNGHz1fokTuSJigAMRb07x1iI2ui4vqJnfMRcUsVoD
 tOm9zKz7qZqQ40cwCaF6t7X2egRdvLd82RvcL8gYkptfuRCDuEeo3GWWqrh5cLYiZ/MatzY7R+l
 4N82GMc2yBZbWSA/9JjPi2VFPY3fwIhbxpL4mAY0fnYikz03u6bYuGCquPZn2m8AW0RnWbw11EG
 c4Clnhtw6BJWH0Thl97HTc4lkNDCBOceXu6QuaJGQct4aiWN3BrDxSD2pOKXPU/YCnYRjxwOLnT
 RRyMJrKyJ4XfP+DeewBx31ZXvKzPM0iXOVznznDntJ9Q/BjcIFdCy+F9bWauaMNvllgS0gFoXJR
 tY2aaae2uIXF1IZfTVQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX+gJf8SJK1vT2
 3KLqsJS/N/hPI+sOh2sCI+1Q6hB6wMrxL3W2OtVgyVPKzTDgoR2lllL/hUL9PBEXrulH1j7syqr
 jtBrGxYYqfIn6JTTq5BY7to+LjqOrRI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140053

On Tue, Nov 24, 2026 at 7:30=E2=80=AFPM Samuel Wu <wusamuel@google.com> wro=
te:
>
> mmc_sdio_suspend() and mmc_sdio_resume() always claim the host, which
> runtime-resumes it. If the card keeps power, uses no SDIO IRQs, and
> nobody holds the host, neither function does bus I/O, so an idle host is
> woken for nothing.
>
> Skip the host claim in that case, saving cycles and reducing suspend and
> resume latency.
>
> Comparing with and without this patch on a Pixel Watch 4:
>   - mmc1 suspend + resume: 11.59 ms -> 0.01 ms
>   - sdhci suspend: 3.75 ms -> 0.002 ms
>   - dpm_suspend median: 38.79 ms -> 32.51 ms
>
> Signed-off-by: Samuel Wu <wusamuel@google.com>

Nice!

This makes perfect sense to me, but withholding to apply it as it's
getting late for 7.4 - and I think it needs some more time in
linux-next.

Please re-submit a new version when 7.5-rc1 is out then I will happily appl=
y it.

Kind regards
Uffe

> ---
>  drivers/mmc/core/sdio.c | 36 ++++++++++++++++++++++++++++++++----
>  1 file changed, 32 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/mmc/core/sdio.c b/drivers/mmc/core/sdio.c
> index 83c785ae677a..99368eb230a3 100644
> --- a/drivers/mmc/core/sdio.c
> +++ b/drivers/mmc/core/sdio.c
> @@ -7,6 +7,7 @@
>
>  #include <linux/err.h>
>  #include <linux/pm_runtime.h>
> +#include <linux/spinlock.h>
>  #include <linux/sysfs.h>
>
>  #include <linux/mmc/host.h>
> @@ -1048,18 +1049,41 @@ static int mmc_sdio_pre_suspend(struct mmc_host *=
host)
>         return 0;
>  }
>
> +/*
> + * The host must be claimed for SDIO suspend/resume unless the card keep=
s
> + * power, uses no SDIO IRQs and nobody holds the host. In that case no b=
us
> + * I/O is needed, so skip the claim to avoid waking a runtime-suspended =
host.
> + *
> + * If somebody holds the host, claim it to wait for them, as before. A c=
laim
> + * taken after this check is not waited for, same as a claim taken after
> + * mmc_release_host() before.
> + */
> +static bool mmc_sdio_need_claim_host(struct mmc_host *host)
> +{
> +       if (!mmc_card_keep_power(host) || mmc_card_wake_sdio_irq(host) ||
> +           host->sdio_irqs)
> +               return true;
> +
> +       guard(spinlock_irqsave)(&host->lock);
> +       return host->claimed;
> +}
> +
>  /*
>   * SDIO suspend.  Suspend all functions separately.
>   */
>  static int mmc_sdio_suspend(struct mmc_host *host)
>  {
> +       bool need_claim;
> +
>         WARN_ON(host->sdio_irqs && !mmc_card_keep_power(host));
>
>         /* Prevent processing of SDIO IRQs in suspended state. */
>         mmc_card_set_suspended(host->card);
>         cancel_work_sync(&host->sdio_irq_work);
>
> -       mmc_claim_host(host);
> +       need_claim =3D mmc_sdio_need_claim_host(host);
> +       if (need_claim)
> +               mmc_claim_host(host);
>
>         if (mmc_card_keep_power(host) && mmc_card_wake_sdio_irq(host))
>                 sdio_disable_4bit_bus(host->card);
> @@ -1071,17 +1095,20 @@ static int mmc_sdio_suspend(struct mmc_host *host=
)
>                 mmc_retune_needed(host);
>         }
>
> -       mmc_release_host(host);
> +       if (need_claim)
> +               mmc_release_host(host);
>
>         return 0;
>  }
>
>  static int mmc_sdio_resume(struct mmc_host *host)
>  {
> +       bool need_claim =3D mmc_sdio_need_claim_host(host);
>         int err =3D 0;
>
>         /* Basic card reinitialization. */
> -       mmc_claim_host(host);
> +       if (need_claim)
> +               mmc_claim_host(host);
>
>         /*
>          * Restore power and reinitialize the card when needed. Note that=
 a
> @@ -1127,7 +1154,8 @@ static int mmc_sdio_resume(struct mmc_host *host)
>         }
>
>  out:
> -       mmc_release_host(host);
> +       if (need_claim)
> +               mmc_release_host(host);
>
>         host->pm_flags &=3D ~MMC_PM_KEEP_POWER;
>         return err;
> --
> 2.56.1.831.g720f3f5937-goog
>
