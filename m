Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797258127;
	b=igA5u5kH0rp/POWzmAgEgpECsKrGvC9ANyK7A2dKTXcewFXmFaoFZEJjua1bMq0KNX27
	 h7HMbYi9mTQj73PZVOozf36UvQ9F8o9k79PpTw1zGLyU7B88FahmbaZOo1er44hCeAB3z
	 QUqgqcnMk3CW/j8PngYgszLZm6/BqpAM5OKMu8wUQ3H1QUJo552+E4Ykvkm8yiYUsbrWn
	 FDV/9AxJfIpCdKNneRwQldfQYqAGr+24XvWeNRpcLzNzC8ZYrAE2DsnVqTVcX9Yx4YVw0
	 o9HuSBo7+OWQzyHlp0FPWluWOKhqBViHv3mGsv1kByLF093lq5clFTT5bSFidQoDD6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JbAH2xNtvoTVI1ru8gvMq/4InGzHJH70+7Dm1ykd4kQ=;
	b=Iw4Zus/RRPBXWOQ67iy/Oy2HZ0RNTR5UFo9XUWZ01yAn7r/KRcb42B1Y3MOMPCPDk+QL
	 ZG3UtIS161LtrFQJxz4eXQ/6AvzmZA0LXa/5FCXOtcaKzYTECiHTcxVBBO8t6cy977Cxm
	 jy/8TtpbQX6byxUQNN/lZfLg5Y7JTVvVUoQlTLXrKnUDt3ETDUV+tYkLlDjcRq5ZMGIKs
	 L0SoMGh9qC/eo1PuPZMgyp8INQsYuOUjDfzjbZptMNvBJ4D5IL8k3J37hIQdQGovM9dbW
	 MpfooTvqCTxlk/MjWBElhRA62eaac+Kfx+ccxUCU7Qpkr1ddz6TSDJYEw8y5Q+quI+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEc49ia7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BBEqNn96;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D010E606A31D
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 14:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D010E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEc49ia7;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BBEqNn96
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk83d1920301
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 14:22:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JbAH2xNtvoTVI1ru8gvMq/4InGzHJH70+7Dm1ykd4kQ=; b=LEc49ia7QzHS5PsI
	6cUMwKKvltQtPIP+PZFyhgLoGBM3akoLuKSCbL9b4AppFhFNEjZQEUrjOUwAZ2NV
	8FOytaWeoa2RcGgFtEkzgndWgTbcaHRH46Aw74E5KEXs5yYyJq2Ay/lQiRQi1gbA
	WsV1228HNtKxr1HMI0ilwxzm4GAKXcmi+ZGTjIHyqTHrMorlFeKgLjL/olQg+CJH
	QD18ypzhTc44G9iVzwGf8V0YNf9eY2Rk/V3mwGV90gVFfGiqn83y/BrGuQDr8MBI
	0+x1a6vShNywNl6jjDecr9Pm/peegyP2KnSGubV8DxHfRmLC7EuSj0aRQCek9Qyi
	tA5Q8g==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988wv3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 14:22:05 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so2011074a12.3
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 06:22:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797258125; cv=none;
        d=google.com; s=arc-20260327;
        b=JsfelN+tFpYtjJbF4Uwew4B/nkkmv++V1HJmPgZZJFUk132rL/XwJ5bHS8UZuoPhp3
         0rSaUwoVl/4EUATrhuZVmJ26deAo5qWB3RpBYTu+qlgjj2MR+64ARQ6RVPnjsut3bdVw
         M+DvvI8CpJcLusQrZBFPC0B7ccghr7gx4dUyCWa628fdT95f9pJHVOldXIxcYRqptkw3
         /xKOFnI4fVBophTE9SjE7RpaVQ0DG9YqYEdjXEcTlFwNZu5Qs8dQ9+I1UBHba/egWhxX
         kxUcz64NeSg7akcwzLq84U1latKu5N8XvNuKipARjF9UDzMvR0+dkG2ikUUk+0gfKOmv
         zxLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JbAH2xNtvoTVI1ru8gvMq/4InGzHJH70+7Dm1ykd4kQ=;
        fh=BhEGKZ8mA/wgvx8+EvEgdnsaB/6dgLBtA0pOC6+ye6k=;
        b=UlTp+Zh2V1/b/HXK5Yl1tb3IxJYxH37f34iEGmByBrulTXMCQEPGmGRu0rE1TK3LlN
         oxm35v4nO7J4K70Mx3sNiCIg2dpT47Pcw6t13fZoBSluH8SvV41m87ZM0sVm6Np7nN+T
         PbUhyAjDrRrPCYoWS0T8vX8Spj1/oVM4uI55oQf8XT8K7TFWyMKE9MTfyJW/RQNOToef
         0Pn/M4vYcWbqCx95uLWtCpFRvydnQKH5Q+lYosl/e+xubdFmUt8jR5BK1exFnqr2Tm/v
         x8/PUMJxEs5ud03wFjvMrVeG1JoWQ2Y0E+JrCrltFXkK/kqH1baesiMwAfb4rJo2R2p7
         e1rw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797258125; x=1797862925; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JbAH2xNtvoTVI1ru8gvMq/4InGzHJH70+7Dm1ykd4kQ=;
        b=BBEqNn96IxJwD6cRuySut2ixfJ5abaPW6BH0EybVaQVgCJzUKShT5VlcS+pBiNlm7w
         j6uAdSw3wMJZfDvMhCHZXnPnmU++laFPUZf6Y8nEyVin5Kb5A8it9/BO1MpfqTnEya7Q
         OF7O+vAOF2gfU2HwntRroRIqt1t/3kTVsm9acyqgx6DpOYUGMb4BbBIsAxY/BzXN/alB
         vKzp7qm1uY0csIjCytL1RgOvs3sGi8Y5YYFMVTiEef3m9C31R/8DMIfmIBSPEwZZPx+U
         9gywR9WCOWLje0pioto+oF+BDX3JBL8LbqmyZn9tyncMbiG8SyqBnfk6suM+MyUhJ+qU
         Ooig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258125; x=1797862925;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JbAH2xNtvoTVI1ru8gvMq/4InGzHJH70+7Dm1ykd4kQ=;
        b=Nc6VF4duL/f673aVVRV65fzRaWGTBxzu4pT5DtnM4aDgkpshzFL7l3uOtLPnYFS6Uy
         +cKfpvOq0QnBHpFXNLZpntuI7yORy3HOqogp7EjFuJk7EYTWzilUR4Bjv5gq+8idRQvv
         MMVATJw2fSeJcl7aM57M6exckgg6uvz8X+AMdSMFykh7KXWTqxiVSl0fAF8sVsdKbVPA
         +dJuOJwshjoKSNe/OKca9wjehmj+7r+RlxcRnMyvHleFxLlhdjNemuERcisz3soZWLvc
         JqvDw2vwVWs1fQUPPORwRFC0Xp9BiUsjf/2V9HBuUFmGDWIxHjGcLDLBZSj5V91gdhAz
         NsbQ==
X-Forwarded-Encrypted: i=1; AL+hErGalAkrlXXfpvgYgBrkepP7UXyih9M0Pst/hDIF30+rgpwhVKlAV5izq7edr2FQecpJSLCAcc+T/0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbX0oXSA+mAjit8+4M0RVK2JjU16hfpdwIwrR2R+/tlbuGdSc2
	+SZarABFoJGxZBSS0PNcMKiv+CFGSQSO7NyNUdZ/aQwj9ApTIIMjSjIXx1idMj3Fty1Av3J+HGt
	xxiQ4Mvqz50ksP8FXdmIPPn41U0pw4gYKXG54+SttfIZ60gSpb8Bg/Y6ERHteb1BnMoIhPufjp1
	f7au2qI6LZs7+jVW2Ac050rsVZdkxxzAQmSVTPCg==
X-Gm-Gg: AZFdTZe5yA+PvPKcmeef3RCH+yvZNZ0nVr0/KRUXctvuYyjmsaB5oaANmmLBNcyHWVI
	UxcaNkIUm6Wu38pzADAFOlZb01XV/7hbr0qY2y+qE0s/s1ZwivsEJi5D4uH9As7qzzkfpAia5w6
	foyK93AucLvBhYtpr1ZHCPtszM0JPmtuFeeIpxuCMfTuD5M2V5fDzpHY8DMqF39tKep9+s
X-Received: by 2002:a17:903:1a67:b0:2f4:308c:65d3 with SMTP id d9443c01a7336-2f4a92d8bfdmr53154695ad.44.1797258124945;
        Mon, 14 Dec 2026 06:22:04 -0800 (PST)
X-Received: by 2002:a17:903:1a67:b0:2f4:308c:65d3 with SMTP id
 d9443c01a7336-2f4a92d8bfdmr53154325ad.44.1797258124457; Mon, 14 Dec 2026
 06:22:04 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125110049.3640-1-ovidiu.panait.rb@renesas.com>
In-Reply-To: <20261125110049.3640-1-ovidiu.panait.rb@renesas.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:21:53 +0100
X-Gm-Features: Aa3M54p3QaTQW03c0b1ovPoLk_yHvejaZsLTK5FXxo8d9G1YlWeaxBCSw1YwDUs
Message-ID: <CAPx+jO8PRHZpkhg=4WNcoQXi8MYX6AnCQTBep-7b4tWPJ_a4zQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: tmio: Scale the request timeout with size
To: Ovidiu Panait <ovidiu.panait.rb@renesas.com>
Cc: wsa+renesas@sang-engineering.com, ulfh@kernel.org, ai.kyuse.uw@renesas.com,
        horms+renesas@verge.net.au, yoshihiro.shimoda.uh@renesas.com,
        linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1ffb8d cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=yC-0_ovQAAAA:8 a=GNnOgb9pS4SYy7RIRl8A:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: A2MIWpjApXAT3m_iNro47wysn-IooaM3
X-Proofpoint-ORIG-GUID: A2MIWpjApXAT3m_iNro47wysn-IooaM3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfXzaYtnAJatq67
 dr9nZMAAS1K2FFmw2jT1g+Vvtdze2YFe6/bZbSmiqxkW+2UXuqUj5rxAr9BOEknR7CVmioK8E+S
 9QqDkdLoww/ru36vj4YTeccLSSAqYcN304ufmRZ9c4kYvZE7PKT7daQ9wBbm16bhgs/MnttslfP
 8f4yNaSNInoywnrRsRNMLlMQvS0dKENkqL+1ga5cuRCd+t87dtl9ru8UJ23HILMcrQIzKHmTMtj
 JCeTGbRO6PiRWaaOyIH7C9p/rQSQRNfEn1imF2lVyPRSk1ZW0KcH/b9fM0H2fYPh0NyKdsCthe1
 rfZLwCsOYTHiEdTVdRR0J8ye2ALWVzFHCD0LwCejDI+hgWfdJBLK0em1DfBCbNnfFasy+q/S5Sv
 NjwYPLO7TSVJh42SjBI5aNTp3q8exerF8iB7CBTnqcugKqCHLLOoq2i69uhP1y6EXhxS8uZhgh3
 P/8dZqjY3RQYY7KnIEA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX8PMOWELKFw2M
 GvdCkD9BMgSJjKi6BH979/RnMUhVNTP8FQAYihVFVIgQOjb6VWNMyvgzWIeegqStPsdarMIXTn8
 KYKA8E3HeurjzKGejLuwNoVE7HQT9Bo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140057

On Wed, Nov 25, 2026 at 12:01=E2=80=AFPM Ovidiu Panait
<ovidiu.panait.rb@renesas.com> wrote:
>
> Currently, the driver aborts every request that has not completed within
> 5 seconds. However, the host accepts requests of almost 4 GiB, so big
> requests can take longer than that.
>
> For example, on RZ/V2N, a 512 MiB write to an SD card, issued with io_uri=
ng
> (and no swiotlb bouncing) takes more than 5 seconds and is aborted:
>
>   renesas_sdhi_internal_dmac 15c10000.mmc: timeout waiting for hardware i=
nterrupt (CMD25)
>
> Also, on RZ/G2L family and RZ/G3S boards, 16 MiB writes to the on-board
> eMMC (Micron G1M15M) may sometimes take up to 6 seconds and are aborted
> too. According to the eMMC CSD values in the datasheet, writing one block
> might take up to 6.4 seconds, so the transfer is within the spec.
>
> This timeout was added in commit 6ff56e0d8e02 ("mmc: tmio_mmc: handle
> missing HW interrupts") to catch lost interrupts and it was raised once
> already, from 2 s to 5 s, in commit 0df9d2eae5e1 ("mmc: tmio: Fix timeout
> value for command request"), but no fixed value can fit all request sizes=
.
>
> To fix this, grow the timeout with the amount of data instead, by 1 ms
> per KiB. That corresponds to a minimum rate of about 1 MiB/s.

The mmc core tries to set data->timeout_ns and data->timeout_clk, can
that be used instead?

What about other commands, like an erase, that doesn't carry data but
still can take a very long time to complete? For those we have
cmd->busy_timeout.

Kind regards
Uffe

>
> Fixes: 2a68ea7896e3 ("mmc: renesas-sdhi: add support for R-Car Gen3 SDHI =
DMAC")
> Signed-off-by: Ovidiu Panait <ovidiu.panait.rb@renesas.com>
> ---
>  drivers/mmc/host/tmio_mmc_core.c | 14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/mmc/host/tmio_mmc_core.c b/drivers/mmc/host/tmio_mmc=
_core.c
> index d016306956f9..7b373a9d63d9 100644
> --- a/drivers/mmc/host/tmio_mmc_core.c
> +++ b/drivers/mmc/host/tmio_mmc_core.c
> @@ -134,6 +134,16 @@ static int tmio_mmc_next_sg(struct tmio_mmc_host *ho=
st)
>
>  #define CMDREQ_TIMEOUT 5000
>
> +static unsigned long tmio_mmc_req_timeout(struct mmc_request *mrq)
> +{
> +       unsigned int ms =3D CMDREQ_TIMEOUT;
> +
> +       if (mrq->data)
> +               ms +=3D mrq->data->blocks * mrq->data->blksz / SZ_1K;
> +
> +       return msecs_to_jiffies(ms);
> +}
> +
>  static void tmio_mmc_enable_sdio_irq(struct mmc_host *mmc, int enable)
>  {
>         struct tmio_mmc_host *host =3D mmc_priv(mmc);
> @@ -252,7 +262,7 @@ static void tmio_mmc_reset_work(struct work_struct *w=
ork)
>          */
>         if (IS_ERR_OR_NULL(mrq) ||
>             time_is_after_jiffies(host->last_req_ts +
> -                                 msecs_to_jiffies(CMDREQ_TIMEOUT))) {
> +                                 tmio_mmc_req_timeout(mrq))) {
>                 spin_unlock_irqrestore(&host->lock, flags);
>                 return;
>         }
> @@ -827,7 +837,7 @@ static void tmio_process_mrq(struct tmio_mmc_host *ho=
st,
>                 goto fail;
>
>         schedule_delayed_work(&host->delayed_reset_work,
> -                             msecs_to_jiffies(CMDREQ_TIMEOUT));
> +                             tmio_mmc_req_timeout(mrq));
>         return;
>
>  fail:
> --
> 2.34.1
>
