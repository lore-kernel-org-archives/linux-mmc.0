Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797261003;
	b=22sN3UjeAaCLpYjV0sGOglGLjMNaic4rcB/rLMuJjMihryZP3TIhqQjLNOECJVg9nbcl
	 qtrIQdeO0DCo3DikOLHFetKGfNFFCT5bpsepMtbX4vL3cR6putc/GcAnj+cWvBTLITUxp
	 n84+sdsPXbA4gg43Boe8qm1sbYpJWulepi3s2+Cdir3modIBlmr/ab62vTH9kQss02PHp
	 yg4IHx1p1lF/yipCLXwOcDt/ERVpSOMMDg27LbRX080MtwnJ0gCd2CkNGB+ZXZ0qho9Wd
	 b59jTQoQfW4dpKUqI+nYxryPdIJNXeSO76Xsjv+IIIWsVkXGNqc/dNByDOTTAm1eBLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=;
	b=hy8eFGfTa6uGUGpt6a6hDpHCuyHUUqGaDTPTpl8ycT0xXQ16+CQtPPsPPO42Fn4yUxKQ
	 wv+y2QtB3Fm5uJINhzBvWDjJWr92+F284oS8QVMn4fB6XkdRIDrGArZccQ/NKQzqVlmRY
	 2fb/sjU5D3zmBiBBhTikDP8kVg4JPBa3HsQlP7Hrs+6H0DEGr91IHm/vO+fwhSy6UvFQq
	 sGr3G8qLExugDX8JhACH9qTJVP1W/9V5PorgIUBFEDN7Py1G+LKZ50S1s1/vp7Mb7DzbH
	 lpQJ+KnMMUJqYL4A5cDWXfn0RheHg/4SlGQhEk0IFD6hSfN/hoa9r0kEJDMVpyrffYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EGALJn/R";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvffTsEN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E984606A327
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 15:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E984606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EGALJn/R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvffTsEN
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjxLk2297637
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 15:10:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=; b=EGALJn/RxC2cT+hA
	K3Twd22NYdYGvI5nBexkC+k9ZHQJpVXybscm2h8kE+TlqytD34jD2jh+p5nw5+sz
	rGSmaYvdxFaadd1/YXGxDSBY3HcpCExGCaXFCYb0PEW4dTOCOlXwAcutx5Z5Vl1+
	OJNv2mdCCVbv4IWRxwpKmfgP9DfYsBNNACnaaV2V330uEbU4XGjTkNnqs2FPJvT0
	xoYkk3x7AhXZt8lsEmzeD8gXq2YS9xJl2tH+iJjLf0+eYm/ngbLxC56V3/NL6NED
	SjoBl8+HAt3C9CPrjRQcyq+tOBLQtiT5S9L95Ymyk8MZN4VNl+yGvSMuoDLuc1ma
	SvEwrw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu9am9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 15:10:01 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so2305427b3a.1
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 07:10:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797261000; cv=none;
        d=google.com; s=arc-20260327;
        b=fqo8BlJLSPeUV8o4rNFYN7dPihHUE1iElFnrAjC9CDMMukWydo/r38lxcHadyTFZbc
         Ftt4w/TfeZIngb/zuSif6vMNqMnwtcBojyGHTxB+eYSAD0NkqRuLBkitVNOBUXtnWaMm
         CB997dBdeQKrVX8G9EhVFHaGGKAEMWVaFddV3WkAdZmLppq8x6x3Q03vJe8AVOeXQgP6
         q7aUvXMptqzPt0IkwLTcAC44WK4w2e+HzlxAwTGHodEfqrYS8xOdy1NNsBCFBt+nFUqx
         EcfDF3YMhucQwpZa+PsOaJ/cQSoMvrf0NPG23YeR4vk5gXpbzlCAvEOjJdTUyQ01eNAt
         AspA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=;
        fh=pm7yWZClUjA7GEiCdOFjb1U91O7DL7KkkIk8K9KdBKI=;
        b=hMBQFLZ+LIgW4OigpfKNfIgWbUUhh0rr0g3c5DFMh/Fje5SCUeGEXVxBgJcrxWHgox
         9sNm0LROY3KIxncK2PbR7z3FwhIUlF99YVmMgMGm/u7Ie3dG8YPdbL7Gj9Rm5EoTcazv
         JEWivdvcGpUKyQ1HQQSX4rfo+XQuAOQ1r5S4OD8VHuYPvWWHNV4Q+BNBweSuogia3KjR
         +l7W6jjfG3teycxLRTJc0CQ/mmvagOG5NUxlK5y4pJFcNb9YYRNszhdroUqx0r27kkyH
         z5IRbN359/MT5FLhBMCQHWcEbBg86MIyuHKlUbuUlf4mIZBL5buan1h007v5rK8U5U05
         aWpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261000; x=1797865800; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=;
        b=dvffTsENvWbvu2/ii/G+CXnZdsTqUXoWZvFnF09bAJyUny/AHYQe2OfR3K3BWHtCij
         oUXfIZXXOWIgo1Bya4BRMhwEe0nv6okrJbmEruzZUe+piKxQgDZrP7szZpI+O1d6AU8f
         Ovpw4gUqu67Gmk7PzCos+J3fqtJU1TVbBZrjmrLZ77DhAuFtgv9Rh+7vjB/Ntlp96HL4
         syJZB5VpGNENpEc/ht1ptLDsRmmfWj4wDPRv1mSk0sy0LeVSYQfZVd5Nb7tnT6rTSOjM
         nr6QuJBB/qUEdIeGKwEXDoNfKdy8buV967QKK8SSQt7zvNP6/4lt17q4/FQI8gff6vSG
         kE8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261000; x=1797865800;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=;
        b=uGjL/nIIeCxPX0qwNa6+iBqNz0Saocmi0stCdzMZSFiPoAOAjr6JOfhaI9XdjcmBhN
         1ol8B5qVkJUm8qk97MGnu9JCiQbjvrp6yZhK0S3yUfghXr+jkUgg9h2/wErH+n8RZuft
         lrnbYqel8VWJxakqq80BtwtU14gCOWBO5ISug7KSgbgGyBag/AJN+NDzX86996TnBOVr
         /Qbw+IpjMO2w0ERBFEOVSq4GqHSZyumQo8/GGUctyeLUJr5XJyk677cKMumAqc5wp9tk
         Ev05T6BYPVVbncWVm56O3iAJNCROHTG4+lRqRA4xz+sliUwXe5raJ2N5QI+gmiV+6EZ2
         uJtw==
X-Forwarded-Encrypted: i=1; AL+hErHBdyiKKM4m+PWfNf45tjva6wsyF7eUJtSPRcqrfq3p/p2wTM6/GpJh8Lcf4Ptb8jINhXeasxckCfE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiV1NLmTbeHTSyFQJRqiSAuTGBafETqaydX4mlsIoJjTBtrlMP
	Yxw2P57OX+ZcliIzomqLJHdMvp1/xu0Rtq0yrQ+1CYfdWv3EmubGUoU2FITzxhch5EVH9aZ+CqZ
	FMlwaY4NEO7ITeXZHBmpvMfjiJy0vm1f38ujvG/j3jmL90VoKNWEgYkQv1ieV/cjp3g1Aqt/Q7T
	6Br3wYqjY+MVENBv13NYLf1C3P/JNY08smbcqGTQ==
X-Gm-Gg: AZFdTZeVXrEZ2nYm1DBIWhiDICAUEtyBOS19pJmB+4lG95KlsORo9biZ7w0bu5vYz+0
	0fn8YGrZ9FZVEZDwsFVPGEvF+mw1WDpE9v4YmBi1+gpx6DqlRh85yHirL55owQblLM9IJIXqfXL
	L8chS8OXX5g6lWmaFvSRtKCzr8i01oR6MbXJpS6MlvJc9mbt1a77rGBYO99MLbN2UQ1lol
X-Received: by 2002:a05:6a00:909e:b0:8e4:bdfa:20ef with SMTP id d2e1a72fcca58-8e9ea8c54a8mr4548024b3a.38.1797261000199;
        Mon, 14 Dec 2026 07:10:00 -0800 (PST)
X-Received: by 2002:a05:6a00:909e:b0:8e4:bdfa:20ef with SMTP id
 d2e1a72fcca58-8e9ea8c54a8mr4547976b3a.38.1797260999688; Mon, 14 Dec 2026
 07:09:59 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127122236.4976-1-andrea.porta@suse.com> <20261127122236.4976-17-andrea.porta@suse.com>
In-Reply-To: <20261127122236.4976-17-andrea.porta@suse.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:09:48 +0100
X-Gm-Features: Aa3M54ppNqfii3BqY7tflIh9YkUkYPtV62Ys2TpTSQ9zJ8EOFb95XSqhn2FK1hY
Message-ID: <CAPx+jO-DTB3bjdwOHx2VcmhcS_2TP_EDhqsm9ojAiYoH-zgnDA@mail.gmail.com>
Subject: Re: [PATCH v4 16/28] mmc: bcm2835: Pass the CPU physical address of
 SDDATA to the DMA engine
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        Saenz Julienne <nsaenz@kernel.org>, Stefan Wahren <wahrenst@gmx.net>,
        Dave Stevenson <dave.stevenson@raspberrypi.com>,
        Phil Elwell <phil@raspberrypi.com>, Dom Cobley <popcornmix@gmail.com>,
        Maxime Ripard <mripard@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX5l3R0kEKBR0u
 teoiCv9krhcEX4wRVIGa46w1BpLuzz4xnVPnpiQwUwGTue/o7siAN7cS71i1v4k6CxhUtwfznKf
 Pg1xRbgkqo/oB45KE/8MgoEsrCY67Qe8t+vkqjyp4+x9VXvxlp5qdwaX5L3fAktkXt1Ch/JQvmg
 0troo3a+SAnul9EfOZg34OPSn4ju1fAvpzF3eZ3NgsqCM6mjVlScCM+kEjrss8TYS50gewEiPPA
 jj9WqisSvfkSOans4+IgAk1obTV9omCt0FpwI2JzABqGLdqfIDL7dh1qzuwJg7I7DWKWJ24ev2h
 qmq1lwdBw9xmz3FTg9/Sxdgbvla7CLg1Zt4zG9jQezAsxqg5Z4Y/IK/2TxVEQUURi3vsAc+FOHL
 ujMs7TN4+dqevl4ohyayMpyTve12GkgxoFCRnI7DVd7T7KWDJV2dfTG3YEYye+uR4XHmk4WpMz/
 MDs4pIb8/EwnpuZvMCA==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b2006c9 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=iox4zFpeAAAA:8 a=VwQbUJbxAAAA:8
 a=ZXzQLZOou8d7StLpO7QA:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-ORIG-GUID: S56QESOrrD0e30lIef-dT5OcKMo_2VJP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX2g9mLM2r2nu4
 rGk3jWy/UeCxf1z1eSOsQUr3i3HJc6Ejy4ySAHVOsCFxweE3kh/NWq3WKPk+pYAZMHsdlMUsh9Y
 3SEzVLriHsUcBCeN0ynewfUKA9C+90s=
X-Proofpoint-GUID: S56QESOrrD0e30lIef-dT5OcKMo_2VJP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140060

On Fri, Nov 27, 2026 at 1:20=E2=80=AFPM Andrea della Porta
<andrea.porta@suse.com> wrote:
>
> The addresses in struct dma_slave_config are CPU physical addresses, and
> the DMA controller driver is responsible for translating them into its
> own view of the bus. The driver instead reads the untranslated address
> out of its reg property, which only happens to be what the BCM2835 DMA
> controller expects because the DMA engine driver used the address
> verbatim.
>
> Now that the DMA engine driver translates slave addresses itself, use the
> CPU physical address of the register resource, which also gets rid of
> the open coded parsing of the DT node.
>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>

Assuming this needs to go along with the other patches in the series,
then please add:

Acked-by: Ulf Hansson <ulfh@kernel.org>

> ---
>  drivers/mmc/host/bcm2835.c | 20 +++++---------------
>  1 file changed, 5 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/mmc/host/bcm2835.c b/drivers/mmc/host/bcm2835.c
> index efd1903c3ccd..cea7b2b6d2f0 100644
> --- a/drivers/mmc/host/bcm2835.c
> +++ b/drivers/mmc/host/bcm2835.c
> @@ -38,7 +38,6 @@
>  #include <linux/io.h>
>  #include <linux/iopoll.h>
>  #include <linux/module.h>
> -#include <linux/of_address.h>
>  #include <linux/of_irq.h>
>  #include <linux/platform_device.h>
>  #include <linux/scatterlist.h>
> @@ -147,7 +146,7 @@ struct bcm2835_host {
>         struct mutex            mutex;
>
>         void __iomem            *ioaddr;
> -       u32                     phys_addr;
> +       phys_addr_t             phys_addr;
>
>         struct clk              *clk;
>         struct platform_device  *pdev;
> @@ -1369,7 +1368,7 @@ static int bcm2835_probe(struct platform_device *pd=
ev)
>         struct device *dev =3D &pdev->dev;
>         struct bcm2835_host *host;
>         struct mmc_host *mmc;
> -       const __be32 *regaddr_p;
> +       struct resource *res;
>         int ret;
>
>         dev_dbg(dev, "%s\n", __func__);
> @@ -1382,23 +1381,14 @@ static int bcm2835_probe(struct platform_device *=
pdev)
>         host->pdev =3D pdev;
>         spin_lock_init(&host->lock);
>
> -       host->ioaddr =3D devm_platform_ioremap_resource(pdev, 0);
> +       host->ioaddr =3D devm_platform_get_and_ioremap_resource(pdev, 0, =
&res);
>         if (IS_ERR(host->ioaddr)) {
>                 ret =3D PTR_ERR(host->ioaddr);
>                 goto err;
>         }
>
> -       /* Parse OF address directly to get the physical address for
> -        * DMA to our registers.
> -        */
> -       regaddr_p =3D of_get_address(pdev->dev.of_node, 0, NULL, NULL);
> -       if (!regaddr_p) {
> -               dev_err(dev, "Can't get phys address\n");
> -               ret =3D -EINVAL;
> -               goto err;
> -       }
> -
> -       host->phys_addr =3D be32_to_cpup(regaddr_p);
> +       /* the DMA engine translates the address into its own view of the=
 bus */
> +       host->phys_addr =3D res->start;
>
>         host->dma_chan =3D NULL;
>         host->dma_desc =3D NULL;
> --
> 2.51.0
>
