Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797345718;
	b=PcXpn+WTFj6ll6AIoUZb0mF8Y5zxShgcqc3gkC0Aky0H1GljphJiR0Cz6amNsNJ9Jr8Q
	 dXlBCaym3muMQkERyLRBxRf04fQ0Vsxuu6AghVNlTP+Q1JCqRDCevdHPApWdfO1lBVUes
	 bdCUeIDGsHx1+qArn7so8Px2yGtMHZly+X2KNdxg9+Szb2vZJ8OArR6q3lN/9BcfISu5m
	 h2tLobjh+9of5KExhLxJBVUffCWUqAtnFTqv6bUuKbDcR+gS+gVzI5qrYErHvzlIZ5cEY
	 h+ileCqnoAOWOXOtoxWRkuJ/9y9oNrdGVTaT0tYWzX3EmvFpWPqAoxxp8apj1VKA+2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345718;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YepTcvkHMroS527JrJbKXK1FQbxkGSmVC5MNF2B9WpY=;
	b=Afu8dSSelhzkPKoo1T6VZGfMmaiymv+64YNzT2yPEee6Tqx8uKIRcRqSJC2MUP0FCDGu
	 QC1Q/uVJjPhZSY4ejSANnnV2hJn7hJprBNs5Q+9HHmwy+oRhCNNlqFyH1W0NIULs7UJzO
	 rtT9VNMEIH3YI4LrBW1b+KeYyqVZpvTPKriutk/z5psRqytqT4nDY3WhxmmMoZ5RZ+boG
	 aULlsDmlo+ESkpSYtGg7MEnxfwleOuMyd+zZ/HGPnOtiF9psRf6dyngp5JE+QIueZTNE1
	 Ne0aUZxA2DqrPKxoj6qo0aqC0YqZuZJ3hz4uu3nOFl3DnnfvWQL0UsKzJcVeIeeIryQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BnJAjSzs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kAIy2iNh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B79606A326
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 14:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9B79606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BnJAjSzs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kAIy2iNh
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ctF4090859
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 14:41:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YepTcvkHMroS527JrJbKXK1FQbxkGSmVC5MNF2B9WpY=; b=BnJAjSzsBSGNe2ws
	RE+M5ox+5hPNqyosUquBLpPipE4wkq6rdcahrtXR0VZijAzBleCRJnd9UP2pqi0k
	c7fZXIS0jY7QfzjRB4bJCCob2s/HewyD6TNiM7CyHoBYx981SAh6wb3KGmGYMM40
	fU7KAXvn9waYgOWRxsG1BBJNuXBcW4wKIGXSZwvWGtotiep7LkOtPDCvKNGZ8EFB
	Ze7huiPyFNmiWSzWBQvZjM1bLI09hbQ89dxlYMl1wv+BwZRi/cCvuIfc4B38w95c
	e8dxY5dU0bQUuE2NG6Rlu/y5ccbNqNE75bVKlnjeWZtFQclfxmPuKxg/7EPi/8hx
	6nAi7w==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbv90-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 14:41:56 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce13c91257dso516034a12.1
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 06:41:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797345715; cv=none;
        d=google.com; s=arc-20260327;
        b=cVTpiRWP4ceTpWDXp84BzqDD8+ep64d3oi/Rub8qgzKVsQlc/CXBk9BR3xRnVpLL7u
         eZk8NgH/7/K4PfoxqdHkydA/3+DaNXZxSjK1eomiNvvqirU9LR8C4yLWSX382EolQ/Yj
         H80Hp4Jml1UDDGD2x5t3MWX2oCrPg0XkYz/YncJCgTvFVc4zaszHqCUJRUrYZGkEc/pt
         Xu4MHJI1uFPAWaKeoZsdlK1Rxhk0pi/ZzuEmk2QFt26HYIOW/shMSC8hU4ZL71rS2V2h
         dUG7qKG4koQJj3XtkTNoxjQirvHdUBrGbIFBbsj+l5ih7Tdc9Qs6OPJJ24O2I1+aFMzF
         PYVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YepTcvkHMroS527JrJbKXK1FQbxkGSmVC5MNF2B9WpY=;
        fh=hcQGqyfqghg5Q8fg7EsNJ0QF2Nr1Q99/c5X3j7N4P7A=;
        b=juVJVbN+rn5VTVYVYyJBGjHkr5jvxPMY1Mf0A2wLMvBKwP3ys07jDvo5S24+90FTp+
         P8qH0T/CdDNCM6IGEPLcLkVWvP+obgXfaZtWWqbRFDIGVPkxQh7I8ymSgCp9Pxxc6yyz
         AhdecezkmwU4s1m+R1OtV2rq7SGnSISw1HtNnDN3GU6pEUm8N+zE5ILRSy7E7nObXN7h
         HljOdVFUkXHFsc37Pcw/M5YMUWmJrViKteqGvk4ilyuRLmD+AUXdC/48hWiaDM8zspes
         xcj7CYXMGPxpIW81CU+E/Z8sbaJ3ESNXxK2Pp8cdJlM3W1mX0p0j7FefDadlDKy1p8w9
         CFlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345715; x=1797950515; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YepTcvkHMroS527JrJbKXK1FQbxkGSmVC5MNF2B9WpY=;
        b=kAIy2iNhHtJxnseh3OUc7LoaTMUDmfz20CkzDLcoFdZXIWLmxTB0y9IuonJyqRVMpN
         j/jeg232Ru1KhcvmMq4VZKXAZOfn5TVWRGQRlxCTYylNGmVQH0jMVtmeJhIK3dpsV2ER
         thy5jeOJg+SWVjehOLs954o9jYu2dMgvqxqsZTlML6rtdNvdEE2XQ3Z458c4to4QBnuz
         ryrm6rwPfPzk7n7XLvWlzAtOsDMs1AkUi05LGHXPg8LuOcgtF8uZl0ItmnkYVRtST44E
         2HUTmhsFSIhGEOm8EIrFdBrVuadZ226M6oQhe8LH8wrRVQhV48kJSvsU9gKXFNFEDJ/W
         lBMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345715; x=1797950515;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YepTcvkHMroS527JrJbKXK1FQbxkGSmVC5MNF2B9WpY=;
        b=k4XpAAR4Am9X6yhtx6LnB8iWCAu+f2kX44z96ZZ25sV9AdqA0OMWXKL130uZCHJsqD
         yDYzKOPph5wulo2kFGpe39tXdPuzykHj0FsBb3VSQ6vQ0F74pe7L0zFNZ8BHXM/pKzZn
         Xojco+ZkFbcRcQadFZzbHnod7umEerwNmV3gKVq28m3J4ehooz5nkLX4YNFqbB7+ffku
         q4z763nbqURnrqpKp9GJMJND4JZTYGObz5OxeCT7h3kYnTs5h5qx6bYcOXKp+q1U0VWB
         OE9t+xTl1+VpTnlwkck//qXr5oSb/txFna0dmUnyH0WfHkw3XgEDetDCVWuc1dzJsLdj
         wc9Q==
X-Forwarded-Encrypted: i=1; AL+hErHAPN6Laty//5PGb7ynii2gTBFJwBsEMUrNaYqh1tJ0kxA+GG1mB68+IoZm4PjTBcefhRTPkZ0TN5c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZwbzFE/zMHw1Bydf1ks2RJsSqTBehe6+6UpHiPlDD/tE2SOOH
	5j4kkox6sppxvd/GGt6j1s3Csudv9LDd/3ck32vcKdomyVyEV9ySFu063SW/UT2XqBGakkMtPR7
	2z+VR/vRArvfZkMNgrgW+mTHL4yodtqNKyMw5gxN4FnImw842FQT1Uk1/vXnZDNGBTUF99HZK2I
	8Hw0OQIqPHXFjUSWddy8pNSByci3PljTskRh2/1g==
X-Gm-Gg: AZFdTZehPPQRvHzYS0GotHNkCa4GO+PP6Z/HhJM4pwds0xcW579u/QVS5Ro0p2w4le1
	aKAYhD29ziPVn2cSaG8DYrfhUh5RproYJKAPCfAnGA+aLAlGI2p1JrYdgQGMOfBFq92NBlXDqGk
	9jCUIIfTwSiC/JWodi0R8c9jdU2vFNF0+ul9np4Jq3vq/5gi9IarvmO1mxoBbRzXcDHhVd
X-Received: by 2002:a17:902:d508:b0:2df:9057:8bf4 with SMTP id d9443c01a7336-2f4a92d8bcdmr78073425ad.43.1797345715289;
        Tue, 15 Dec 2026 06:41:55 -0800 (PST)
X-Received: by 2002:a17:902:d508:b0:2df:9057:8bf4 with SMTP id
 d9443c01a7336-2f4a92d8bcdmr78073135ad.43.1797345714800; Tue, 15 Dec 2026
 06:41:54 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204093013.1769384-1-zihengw03@163.com>
In-Reply-To: <20261204093013.1769384-1-zihengw03@163.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:41:43 +0100
X-Gm-Features: Aa3M54pt1KRtsKfgUtD9v6FCqLMISgrlAe4CjT-uIzRxU9Qja_HT_ijp0ykWcVg
Message-ID: <CAPx+jO-Cy4U-SRSEBfdz5S+r197+Vd45saYfadwKUtiGcPqLng@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-dove: handle optional clock errors from devm_clk_get_optional_enabled()
To: Ziheng Wei <zihengw03@163.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        stable@vger.kernel.org, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX+F+QZ/77Ps5n
 +m8eE6J7X/ABiJUVcVcwrQRJFKyLkZJQLuXCahDI7rIoMXpHUfnQCZ+l8TcnWANolC+NeTiEtVC
 r1PIBv/OC8DjpHENBZYGXPNn0fM0Wf8=
X-Proofpoint-GUID: 97Bwx5CaCJzas5AbWG4WPptJO9C4sZsf
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2151b4 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=Byx-y9mGAAAA:8
 a=AT_PEDYTuQ3QSWNNinYA:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: 97Bwx5CaCJzas5AbWG4WPptJO9C4sZsf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfXwayPZCMEfBQX
 v+yD5nAbNi4IYnR/aAbKm5+XkxaeqCxlr+zpW9/dGel+eyDvGFHZydW3np0i4IduWHbmUW0M6DQ
 Qf8D6AZJNsGa9rAupSN0v5ETzCZIYatedmxUlLMyqYE4o/1VnU4m0qrvkkzFuO1aV+nBQjjHmuX
 xP+MLHWm7lMviQgEkBAzOjVZibDTRtiCJyonSrFSlwd8f5ytM8K93IRN4C9GC/2zkCJWZp/cBpE
 56Yoz3ZxbKnmdudQIxnjH+CLFa5fx/h9Fa0xB802AmVU8ncoIoFNieyDFdD0OblyXVgf2y9nbOq
 4VkMA0X4eYenmoAVv6Z94DmLX4U1NoYgnuo0OtbyYN9V/veT8WuSH0gMTTgxLrsNBPlu7RxIfKl
 OHBooOQi2TBVMj3TqwCHWigXhs+J4x2XapcuZKMr4BCs7HU2nW9qAgdwAuYhP/Gz9Cj7Fdq9KrI
 4jxkUYts2Kk6F7/zMPg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150058

On Fri, Dec 4, 2026 at 10:30=E2=80=AFAM Ziheng Wei <zihengw03@163.com> wrot=
e:
>
> sdhci_dove_probe() assigns the return value of devm_clk_get_enabled()
> to pltfm_host->clk without checking IS_ERR(). If the clock is missing or
> fails to acquire, an ERR_PTR is stored in pltfm_host->clk while probe
> still returns 0.
>
> Because sdhci_dove_driver uses sdhci_pltfm_pmops, sdhci_pltfm_resume()
> later passes pltfm_host->clk directly to clk_prepare_enable(). Unlike
> clk_disable_unprepare(), clk_prepare() and clk_enable() only guard
> against NULL and dereference clk->core on an ERR_PTR.
>
> Use devm_clk_get_optional_enabled() so an absent clock resolves to NULL
> (safely ignored by clk helpers) and return PTR_ERR() on genuine errors.
>
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
>
> Fixes: 1ab0d2d79b9a ("mmc: sdhci: enable/disable the clock in sdhci_pltfm=
_suspend/resume")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
> Changes in v2:
> - Point Fixes: to 1ab0d2d79b9a ("mmc: sdhci: enable/disable the clock in
>   sdhci_pltfm_suspend/resume") and clarify that clk_prepare_enable() in
>   sdhci_pltfm_resume() (not clk_disable_unprepare() in suspend)
>   dereferences an ERR_PTR (reported by Sashiko AI review).
> - No code changes.
>
> v1: https://lore.kernel.org/r/20261204091221.1768503-1-zihengw03@163.com
>
>  drivers/mmc/host/sdhci-dove.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/sdhci-dove.c b/drivers/mmc/host/sdhci-dove.=
c
> index dbfaee4a5..76fb2b5a3 100644
> --- a/drivers/mmc/host/sdhci-dove.c
> +++ b/drivers/mmc/host/sdhci-dove.c
> @@ -75,7 +75,9 @@ static int sdhci_dove_probe(struct platform_device *pde=
v)
>                 return PTR_ERR(host);
>
>         pltfm_host =3D sdhci_priv(host);
> -       pltfm_host->clk =3D devm_clk_get_enabled(&pdev->dev, NULL);
> +       pltfm_host->clk =3D devm_clk_get_optional_enabled(&pdev->dev, NUL=
L);

I would argue that this clock isn't really optional, at least it's
been there since 2012. See commit 5b03df9ace68.

> +       if (IS_ERR(pltfm_host->clk))
> +               return PTR_ERR(pltfm_host->clk);
>
>         ret =3D mmc_of_parse(host->mmc);
>         if (ret)
>
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
> --
> 2.43.0
>

That said, unless someone objects I suggest you update the DT doc to
make the clock required and fix the driver accordingly.

Kind regards
Uffe
