Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055370;
	b=uLiWRvLZJ0s1zfE6FnPcooR844ZMx6xGbjDcOaUpNg96f7p9Eet1z9bUCTYjItmuDwFF
	 GMFBb54zZWVWHJKV4iydUwAHhT6+cmgs/gqmRKAHanvsoSgYg++bwpYQOIECdAEBHwZP2
	 0FgemDjlD2AOp+nxoTLgUTBQVLYrh0a/qy50XIQh+gkjfYw6ZjvzrI4xxcjt1byT39gDf
	 nXGjwP4Sx1nHTsLtMupgk3mtEDR4LRzoKPjT1E2EVymQed+ErQbrJsAZY74/p3dQzh6he
	 ywBZpk3nnIuxp9lTXAOyf1BzqALfqpLgmsSJEGAYTaU7CuhPfGEmL1IrreDThxMA2+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055370;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7O9QJ0WUM1fSAA2slEge5fhMvLgiGHu6ft36wuuluiU=;
	b=ikWW2+0mySqd4IFffw/X5rdcb7uLR7I11w2GrgRkjkWA9N2lpVr/JHOUSCHe8oY1WCSd
	 /Ioe663QD2v/+u4q+/Wrm5BznDYwMDodAJ1yU+ryIU7U+NnSkMkKvG09OjJDltEqPsUQk
	 Phyl4XGT5jjbTpJkVw1f94NXCu5biokQENib1O+3ITNHf+vOqGAc1oY0FLhNOuTotqnCc
	 muyaz4KB7iI/McgTEVny1zPq32x1y0pds5qDe9UMY+E5tJsITp2CFh5qOQRuwOariCjxV
	 m7OxBOSB14ip2utZW52yblxXJfif7bkj8PjeicE4x2R02R/WQYkOCnXNLsRwh9gbNWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JQD4xwID;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ITE4oY/S";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E38C606A325
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E38C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JQD4xwID;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITE4oY/S
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjnbt2190702
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:16:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7O9QJ0WUM1fSAA2slEge5fhMvLgiGHu6ft36wuuluiU=; b=JQD4xwIDnwu+/YLX
	bi+P+rX7RmNkdbzee6r+5jcIIFrZvwgicpzzBT8LpaNx/wyioxZCu0oNiFZ0YEU6
	BsiYZEE0FoiOoJ9P4/IYrEUlftjTmWkw6/dH44yaCX1cBhwhnEiA3CeIfYNbd5tr
	F0VNkoACXAMsLK8dolsBmvlNcjCtw/9ZlocDcSJn2PwMjiN9Hp0K/D8fnpS/bTis
	Nhb9wIEpLT8TbE4VNDovYYEzeQ1rN6ev1DJmBLF3bxnT66V10vdYkicL7tlmFP55
	hcYWIMXQ5zWUf4I3SHW/8uqaU/M8Wikwea8fC5mmf/lNO+CMREqPYkCI0ZiQEY2q
	b8+MkA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dsfqb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:16:08 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4cd0f7abfso8248757a91.3
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 08:16:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055368; cv=none;
        d=google.com; s=arc-20260327;
        b=L44rHkrfRlxxRhRlS3SysBbvJ0/8fUgqo0+/SZ2QK+UGWgzZk3t5Il5p137REmN8gB
         +4RUklhZLPXSbXBQwzqqb0eEmIS0QzJV3savcWPu1KUJuXOffC5C7YN4nl51VMbh5DFz
         6tGOx9kt0eX7+KpEmaJh8xjQ0tI3umD8SaN2v71cjbJ+TSu/4kq3EOAj2nYzTdfgJ8uy
         QXL2dwDSovG+eNSljZ0kfrkJlXaCdL76grwyApJ8N5yUfrlmS5rq6JLOrC+Q4JmBFWig
         TcJPHnsvBccfnJiRN3IsMie9gGTzrCR88fC/GE1tOwAwVdntZP5VmvBwrSe1BAU5SuH6
         LA3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7O9QJ0WUM1fSAA2slEge5fhMvLgiGHu6ft36wuuluiU=;
        fh=LwKNUGj7RXo++K86Uq7oLXgUDROqlfPofmRI6/l8jSM=;
        b=k4PWs4l5dIHIOxZ9S1LCQ0eyp3iecLq9s/RrLxrEMtlmxNbbIGEUqr20j7+dlJK5AB
         x7uwK/f2C1RSyq5qYdV74dSFtiCgG5O4kz1H3R2vkRHJYYCBf38GFt5fYPb+3cXMUvPu
         Bw9TW9etY80pgqZiP77tip8Y+UmW5rllib/NQqZAy0T38MhKE0kNowmt6uADALve1g1h
         wCerJCWg/i48qaqZEJ4f1ArSCzKNZdY4SdMMCgSYF7utVCA0mPUz1muNh6kUo7dGb1NR
         8lHM8Lz7eUqh1igUA4mpfVB8JwYsvYpnZUvPB78URuDDfIDbFrSd+o+3u2sDc9EIjiFd
         geXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055368; x=1796660168; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7O9QJ0WUM1fSAA2slEge5fhMvLgiGHu6ft36wuuluiU=;
        b=ITE4oY/SciKkzt8A/RrBy8bY/xY9TJVjrzJWonCoXNXC1bMiHvxnfcPf+MUebELp4w
         LdEdUyGWW7ZLVD5i4jEMmfWWrBVn4v/ndAzSZ3fo5eraj2OYwenrWDIMPCpQ9vq+8aoQ
         YnYlJuFYsv9he4JYEnGard3DV8VMncKwMDjclitJRrLXmGHFP24VRgc8YDMM8I5WsO3q
         nZcU6OCYp7VH21/w+ncH3awreuksccPXbzcFIYXK5RnW0R6LzOTgRJctINAD0WBUNZRD
         1Eem9suoTncmRHImw4sdc7w+EcOUjiVFEySRuZvIjPeyX1T0yaAkEFSEpoaqrQFu50JJ
         M7GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055368; x=1796660168;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7O9QJ0WUM1fSAA2slEge5fhMvLgiGHu6ft36wuuluiU=;
        b=RNz09TnYa6/GYH3VH2AW0YS2s1nGQQqDiMBx0dl7JfjIy30CaEs/1mNVqlMCkq7r64
         yRe+gTFiSaQF7P3WjPC9eoHzJFytTfLyBDN72rfMbxJSX4iMOT36NI5BzGoZ6bGVnUCV
         VjMF8i7he4HgoHSlHI8yQP6iVD6o64foV0WT82ziw3bzk2owlrZxrd+Z4bsHYiMMjyaN
         XJRM29r03jrMj+Img2PmtEuLR7qBolJuNDQ8gcYkB7zyT/3kZnROpsQbPF0mROimSd1U
         RXHk6hSC1whiI/LbwdEU3mtM5U4WjEHwnZNkDvoy2sIGc4jTiPdONtN1475ZUwcrH1ZP
         Tf2w==
X-Forwarded-Encrypted: i=1; AL+hErHXi5EqWHs5juBFegRedYdOlU2/o+kMEA3sIugDO0+/bFVUQe0VftK+doEqEPoDjAIpEV/f1Uz77Fg=@vger.kernel.org
X-Gm-Message-State: APuU4Z//MZBcJQ3oWMVFaygXfVNa6M3KtLWfB1tfFUbRzORM4Rn86RTj
	x+KDpZp8WIx+lkxa59zs8ozfHOFZBDUnUV9el6XHVYT/ZxigMFwgiEJuaL1DxiMhiHjbCJ2B8dl
	CIIFDuwk1utt7EM/Xlnp6bFvIWGUwDfJ1JM9i1BDEkAr06arGIyHpEk5xmJQwZ7ohq6BkrNFiGH
	sk7twRmCboFwusQ70qSvJp0V35x0BbaG7q/w9DCw==
X-Gm-Gg: AZFdTZdCfpwVHXdGhmsBS3Hyfa7e1chRHXYvk6VBMyiMENTgq2LKL5QGNTvQ6FqDMKL
	hISPJXQ1SwwhehTLl56dHj1K+iQzKSZm+Pq0Oqo3U0SXdpmImBBemlrK7wSerPkTs9QuIU0giGb
	H83yl9ABgesmB2I/a/wMrjdArBRZPBKPUH6xgAAPqeiBZO0LefZu4YzIdkQg==
X-Received: by 2002:a17:90b:224e:b0:3b4:a63:d57a with SMTP id 98e67ed59e1d1-3b41c85306cmr35604701a91.1.1796055368157;
        Mon, 30 Nov 2026 08:16:08 -0800 (PST)
X-Received: by 2002:a17:90b:224e:b0:3b4:a63:d57a with SMTP id
 98e67ed59e1d1-3b41c85306cmr35604638a91.1.1796055367418; Mon, 30 Nov 2026
 08:16:07 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <fcfc5d38-2755-445c-8444-bd4c5b9c524f@gmx.net> <20261122075814.162099-1-artem122novak@gmail.com>
In-Reply-To: <20261122075814.162099-1-artem122novak@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:55 +0100
X-Gm-Features: Aa3M54ojBz5p33xIsbnAGyOYiytp0Uo5zCVqbUtiyNBSHGhHcuCaB54fwL4nrMY
Message-ID: <CAPx+jO9+Cf2HD0kBhf1_iFfpug0s_S0XfMJfP-A8z81oshUg-A@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: bcm2835: restore scatterlist after DMA setup failure
To: Artem Novak <artem122novak@gmail.com>
Cc: wahrenst@gmx.net, bcm-kernel-feedback-list@broadcom.com,
        florian.fainelli@broadcom.com, hemanth.selam@gmail.com,
        john.garry@linux.dev, kraxel@redhat.com,
        linux-arm-kernel@lists.infradead.org, linux-mmc@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org, rjui@broadcom.com,
        sbranden@broadcom.com, ulfh@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: m2oWDrlf3UMHfLrrnyQRZv0WFd4S6C5d
X-Proofpoint-GUID: m2oWDrlf3UMHfLrrnyQRZv0WFd4S6C5d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX1vlVEe/UdL5Y
 ePKbl+dbzEGOdpGk1MsVCrYtEt3yMnXF8pJKxgd50rSQTySe6seFZOHD+p0/b8eaeUQFQnwKK/v
 cnd5n9TbVNqvH66OUGq8bg1XkgCTGoIzlZN+HoXmTNzOkkwf24qeOvRWcDivZUQvMd8KPHiuGdq
 QhGT9oKKhUsy/MlurYmb4TqHNnavxii7/2yVjlRmnvxHrk285ZcznN/F4B52RQLiNBwuF8hXh5C
 qKfh13nkASsEye9fGuPuxTmHS2xz6sn4Jbnl8rAeHUzrwoQulwYXQjNEy/3Ht+tpDQcpYpqZuky
 p04Hf701nVWwNMT9Z9hKS8q8QaHdPjBxjXZj0rxp/kpOxfnD87g2ERIAX8dSeV1KA+wJiu8csVn
 P5iF0hZZ0LNvNt1cbU41p/3mxctRKHwIGLBMwg/CUwDm8cRwwUcq4ZcUXSowiT7SoWp1j/P18w/
 1jWxVv1wkw1sWnReJhQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX5ZP9OZaZEw/u
 3D8QxmN1PqB3XhjmXCvYSAomHOR5GDnLyu1URh25d3NZ9NqCwYWWSmZ3lb3OTwdsFj0qQHZ8W/g
 mVtwr+o4qfO4x5K3CEl5ZxDbrCfauU4=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0da149 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=pGLkceISAAAA:8 a=CLIJw6kmxryOqRnP9BMA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064

On Sun, Nov 22, 2026 at 8:58=E2=80=AFAM Artem Novak <artem122novak@gmail.co=
m> wrote:
>
> The DMA preparation path shortens the final scatterlist entry
> to reserve space for FIFO drain words.
>
> If DMA mapping or descriptor preparation fails, the request
> falls back to PIO, but the shortened scatterlist entry is left
> unchanged. As a result, the PIO transfer may omit part of the
> data, potentially causing corrupted or incomplete I/O.
>
> Restore the entry's original length and clear drain_words
> before returning to the fallback path.
>
> This issue was found while investigating a kernel panic on
> my Raspberry Pi server.
>
> Fixes: 660fc733bd74 ("mmc: bcm2835: Add new driver for the sdhost control=
ler.")
> Signed-off-by: Artem Novak <artem122novak@gmail.com>

Applied for fixes and by adding a stable tag, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/host/bcm2835.c | 13 ++++++++++++-
>  1 file changed, 12 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/bcm2835.c b/drivers/mmc/host/bcm2835.c
> index efd1903c3ccd..49a975e984df 100644
> --- a/drivers/mmc/host/bcm2835.c
> +++ b/drivers/mmc/host/bcm2835.c
> @@ -449,6 +449,8 @@ static
>  void bcm2835_prepare_dma(struct bcm2835_host *host, struct mmc_data *dat=
a)
>  {
>         int sg_len, dir_data, dir_slave;
> +       struct scatterlist *trimmed_sg =3D NULL;
> +       unsigned int original_len =3D 0;
>         struct dma_async_tx_descriptor *desc =3D NULL;
>         struct dma_chan *dma_chan;
>
> @@ -480,6 +482,8 @@ void bcm2835_prepare_dma(struct bcm2835_host *host, s=
truct mmc_data *data)
>                 for_each_sg(data->sg, sg, data->sg_len, i) {
>                         if (sg_is_last(sg)) {
>                                 WARN_ON(sg->length < len);
> +                               trimmed_sg =3D sg;
> +                               original_len =3D sg->length;
>                                 sg->length -=3D len;
>                                 host->drain_page =3D sg_page(sg);
>                                 host->drain_offset =3D sg->offset + sg->l=
ength;
> @@ -495,14 +499,21 @@ void bcm2835_prepare_dma(struct bcm2835_host *host,=
 struct mmc_data *data)
>                                      &host->dma_cfg_tx);
>
>         sg_len =3D dma_map_sg(host->dma_dev, data->sg, data->sg_len, dir_=
data);
> -       if (!sg_len)
> +       if (!sg_len) {
> +               if (trimmed_sg)
> +                       trimmed_sg->length =3D original_len;
> +               host->drain_words =3D 0;
>                 return;
> +       }
>
>         desc =3D dmaengine_prep_slave_sg(dma_chan, data->sg, sg_len, dir_=
slave,
>                                        DMA_PREP_INTERRUPT | DMA_CTRL_ACK)=
;
>
>         if (!desc) {
>                 dma_unmap_sg(host->dma_dev, data->sg, data->sg_len, dir_d=
ata);
> +               if (trimmed_sg)
> +                       trimmed_sg->length =3D original_len;
> +               host->drain_words =3D 0;
>                 return;
>         }
>
> --
> 2.56.1
>
