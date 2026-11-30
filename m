Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055312;
	b=tkBESbqUfGjh9py8Gkct6Ixryxmc3JXBG+RSvwWfTPx0YkaGoyEo1Sj621qBtRZef5Ag
	 svbnNZU1O+xcEz+rbnnvX9jnBgnJ2+bKenkIzYCV6RX42WkFscwtxaGOt28aynpWeTgoU
	 6OgHUgDCbjhPoWKNaK6PwoYyW6ZcM3JbfKMJhGroumJoELwxQ9Ey86hitnFw8ArD9ZE4S
	 7vA9dDUOhk/779I/38WZEitLh6m+mdcjkkGlSixNC6zZFPdvDX1qRUwz+POxUMJ1SjrVC
	 BQDYPbe0OnaqS3R8BRwBfLiNqrHDyFYELvBKMSRiP5y31kZIdFjXjzEXcCCFaZcx3Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TO3TVRe2CKpHLBbT4dbz7J0qi89nK6QpOVGX2u1Iym4=;
	b=yERprDPLnn2h5mrbieE0IdpMczWO+R5f7yRT075k1wiDdp2zUcU8iacMds814jt6XfbO
	 TsuDgFtF1RJKGDBTnodKiCAuGUrKxlyvnTLyf9M+YwSiONtiJDa0SXBg8/mDZaiB0mI/i
	 aUPconvJW9k6iJEwq6qh2fM1JvwyIhR0RTqV4EP7A7pbgZ7mtJrcfc8jmFco0byBWnkEQ
	 W2bWjLoC9DvoCWmaj/umxs3j8tjT3h/VmDSrAZ/skRlLRJWBRv/5xXqG4SM5trnK1Ytmc
	 +nIuLSpSX/gO56KKmy74FRW8hkg4xQxLSjVs0v+FKNxgAWjJWPlQhXQzM0UxzyaiMNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6JLY3e5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dAoyEBqO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8CB606A32A
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E8CB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6JLY3e5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dAoyEBqO
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjsZC2190739
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TO3TVRe2CKpHLBbT4dbz7J0qi89nK6QpOVGX2u1Iym4=; b=K6JLY3e5P2oZJY1d
	F5EKImKBMivLy8u4796B8/F3xi1Jvs+BgnzMgEYPUouSpNka3Tt/MIQjb6Ve5Tu5
	oAR0VHgGt8V8ZX3/aSocoE9LDJbvBckuNIcMzYEf0sJ9nlRYQmmT9yo4ZJ3300PF
	H/HnaADqBITCg6F1zevce7n6dlrdE0MVYaOqyAnstLhYx5izxtsAHLxH5OcxqXLg
	a8zMJ9fxFxEGCxGO3v7UgtqIXzgekKm/WAyRwH5zaduXmwMYseUE6/S5DuNGUha2
	hg7yWA7oCnBw8bvPakfcEs4F71qf0gUTNvNei/moPNWIZJ/w4eoc9Fr57oEDsnHc
	vazSuQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dsfjf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:11 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so7127575a91.3
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 08:15:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055311; cv=none;
        d=google.com; s=arc-20260327;
        b=pnZdfVxw1eFJEKsPvSFKY7Vd3qXm7AmRIbxUa6WRIH4ocoJ+uyVlnT6u2X/xOaUiKa
         oP5ZNS6Iu30lStHM1d4ZGMUDZrzl9GK7ZSdiG10N7oM2HKiPMKrd9PgBoKkp8Jo42Hhj
         +McKrEO8Zqr8QGCkC7gcgB3NM+ixXwcka/YEhk/ZayNPTiNXbh4HqSzAqVThhc8Q8uam
         Hv0pOX04qjt7lOodU6d/I89DZ/ZYxgAwr7L78NtH/CktXfsI64V2vl6y9l0Z3/BSBZqN
         iMNtDWA7ZEHHHKJ3hgHainpagngpVDTpkgLWrbxK0StDTU+avRLk1/i52z0gOdkATx9T
         WdLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TO3TVRe2CKpHLBbT4dbz7J0qi89nK6QpOVGX2u1Iym4=;
        fh=aDaHLWj31qnvHEGGd3t8trG5bC8dGAV/b6sa9ZNRRH8=;
        b=TktzssHq8P713piD/h90FeF5N1KQCNDKNuA/NgqrKgC8jU4+pyW17+osSeMN7eBZYe
         GFsdtsT3/Iz1eplUzbR739pnkA8ru7vo6L/X1srJbTAamGsQry+uH0BWAdMehfWBshjw
         Fsovw7Fa6HlQguo7rQZEAUARxNvM9l1BzRGc0W1clFcXDMMXowg8+no4F/Ukfrssg/xN
         lI3XVaRXC0NGj+LmhryxCAnyKCQFRZnnS2Z9Fjq3RtG0kYGLG9pawPFqNwdYRuMow4qO
         C1EOkbJoYUfif4Z/LXfv1Fe5nr5NRlBtl6A+UehWTtmLjfigkQ6qAkbd9pWVKSWPTC6p
         /bxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055311; x=1796660111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TO3TVRe2CKpHLBbT4dbz7J0qi89nK6QpOVGX2u1Iym4=;
        b=dAoyEBqOh9Tcq0yoDcC7QP89idcfZzSpw06bIm5dIsttoV2QuBxnmohWB2YiGcu1PT
         i0crZHQy/t+1hDaa0DAz9skSzRgAwAFUPp/7sDZDXo/LedE6u6M137Z3UKHqxh7FHAGR
         hM9kLRKR6GbqYkPqSD7jqBfZfpF6BIObrzfwTp82p6kOo6Q/RYmaXeEGmveNl9LBkQ1v
         FGTDj0TSuLngIW3RLZWQYIAh+WMxLgD6e/4ENuNPZKOTxo1kCAtGsIs4ILXHuqECiWL9
         ZXhN/Sr2hetLoUrF1ssrbMtMUeYg3bShpq+ttZ4UdjevVQkoV53T0bhU8wwn3+9jGu9k
         gLHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055311; x=1796660111;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TO3TVRe2CKpHLBbT4dbz7J0qi89nK6QpOVGX2u1Iym4=;
        b=ux+zvI1ik68qdFR7oyO/Y5qS0D9SddbeOVHRxxbx5fUy2egYdDzSVDhyI//ahcmI0G
         W+TvrEuRJdj3aYTEv57GgXCVQ1Jh7ssOIFxtQ9iaifUUnr4sZGhKj7WbaEkTbtXIpTPr
         p/c54k3AOSTP5UBaE+DqiO5hlxs+A2+tXHx/zaO0eXzHcMgmK3ngl/7dhj6i+9glL4we
         Pag0D8Qfrrp+gVTMnUn9ySwI94YldkHzxsHRC5A5bkglJavcmFVMKdIbuupYe8tmnYaa
         GKrCiklP4DbGc7IrEm6QKZfnrQm8HhO1/4iSHZ55Q9Y7S4v8yLnCVubLidi7ukxt4T5J
         Q0pw==
X-Forwarded-Encrypted: i=1; AL+hErECheNd7UEgrNiy7OLAJI/Ff6UQ4xhxwM6wCsSmJkMQeZlz/88fO6E+wnwDxNTzvmdOTc9oTaXpQcs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rVURy2IvjAOyTZoZrIJCtlxsumI0vIkAQRKb++XjNkCH0pDT2
	vQWaOMP8ahkMm6TbvMfsGRyRAs0uYTNH2J9wqDUS7in4f+Ev5gU20cHQj3XPXJud4v7C0F954p5
	+L0697GDJWWgSb4ht0exG7duBc49hhy4EM8HbC9nOHLT+9TyfuJAhoqxV+GQyle07bX5hWRSVGA
	y0VdTsTYGaWGes6geSCtHceeDhqspYawocfVazRQ==
X-Gm-Gg: AZFdTZeZojGtCq2eWj3Ak9UJFRY82bNvPNQoFKg+n7lBHvNLEZbnKVagEPlbdECqoYI
	wJ47p2xoJqyfVXLCv2I/Kz0nAnTWBo6DA4ffhlZ0h+Jllc0R1tm5qBR7RE87btrXCqLrnnDXVEt
	p2M5HkQVlzw3DTGVGAftr9WsYisJj8mw7yGzMorGLgAQGMRcMNF7/fqdTU3A==
X-Received: by 2002:a17:90b:2651:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b41cd1cd70mr21556544a91.29.1796055310751;
        Mon, 30 Nov 2026 08:15:10 -0800 (PST)
X-Received: by 2002:a17:90b:2651:b0:3b4:1cd1:c1c5 with SMTP id
 98e67ed59e1d1-3b41cd1cd70mr21556519a91.29.1796055310210; Mon, 30 Nov 2026
 08:15:10 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110043008.56716-1-mhun512@gmail.com>
In-Reply-To: <20261110043008.56716-1-mhun512@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:14:58 +0100
X-Gm-Features: Aa3M54qi26K-NbDBXksWyAOQlftR6kTOehvQm9UBGsS0QOlCObTU_gNWU2H6VSo
Message-ID: <CAPx+jO__VyYvrOLFGFnPn_uCVRb_M8AGUq9+m43f+18B1mwZ=Q@mail.gmail.com>
Subject: Re: [PATCH] memstick: r592: shut down the detect timer on removal
To: Myeonghun Pak <mhun512@gmail.com>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>, Alex Dubov <oakad@yahoo.com>,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Ijae Kim <ae878000@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: wQHG2DV7uq6oljXRjJg05ZdCa_hg0BnS
X-Proofpoint-GUID: wQHG2DV7uq6oljXRjJg05ZdCa_hg0BnS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX7bx9OsGVfntU
 dkr3cjL0IjYGh2whlAphm3AqEHvf6DTcDxeY4EE8Upg/IdcUPNd4sXUZ0mb1NqAPFR1/W9470X5
 f/foU51bQJr08Axx++A/RGzOwbP726bZUu2x0+l+Zp42QYJt0fMc5w8QfvSeztg7infs5X6P2Iq
 WeSx6v7EgCtoh2JC5RjVEg1zuq6RiIDto7CdXGZA922YRmTOSyfIsISjKeB41mUU7d9vPVliDq8
 96b8qk9Tn25FJjzGa9Mwn9NOzafN9ngsv74lJF1whsvAcGEwrkN7uJOQHFeVkHmaEMbJYs4Aj2M
 CtXi3Oe+YPcbyRlohv63ge8tUUb0ffOb0WmAOweITYJH/kCfeywd1en4TL4hVAlHmoZwaKKmkXQ
 HGKHGQb9zJqYVeuv65Bxp63eJMUtzzGGOojY5jQsEpCaGb6Igl1Ts4TV76/dzN+CaUit1qSrXXo
 MR0HBl8dsfTT4v1H3dw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX2jKm4ejz0nFU
 uqkbkTOYwYUV2vrvepBybXlnnexoSzBO251o5fYalvTVObE9LeRtB5JqPeIrsd0jizXLjQSEn3T
 uPa4B8mrN7LdwfDkaFXpefLIz5mc7n4=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0da10f cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=GOt1FbNejU0Ibqb1Mi8A:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064

On Tue, Nov 10, 2026 at 5:30=E2=80=AFAM Myeonghun Pak <mhun512@gmail.com> w=
rote:
>
> r592_remove() deletes detect_timer before freeing the interrupt.
> A card insertion or removal interrupt can re-arm it in between,
> allowing r592_detect_timer() to access unmapped registers and queue
> media_checker work on the freed host.
>
> Use timer_shutdown_sync() to wait for the callback and prevent
> re-arming. Keep timer_delete_sync() in r592_suspend(), since the
> timer is needed again after resume.
>
> Found by a static analysis tool under development.
>
> Fixes: 632644227850 ("memstick: r592: Fix UAF bug in r592_remove due to r=
ace condition")
> Cc: stable@vger.kernel.org
> Co-developed-by: Ijae Kim <ae878000@gmail.com>
> Signed-off-by: Ijae Kim <ae878000@gmail.com>
> Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>
>  drivers/memstick/host/r592.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/memstick/host/r592.c b/drivers/memstick/host/r592.c
> index dc3de63901be..399873a61d1b 100644
> --- a/drivers/memstick/host/r592.c
> +++ b/drivers/memstick/host/r592.c
> @@ -827,7 +827,7 @@ static void r592_remove(struct pci_dev *pdev)
>         /* Stop the processing thread.
>         That ensures that we won't take any more requests */
>         kthread_stop(dev->io_thread);
> -       timer_delete_sync(&dev->detect_timer);
> +       timer_shutdown_sync(&dev->detect_timer);
>         r592_enable_device(dev, false);
>
>         while (!error && dev->req) {
>
> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
> --
> 2.43.0
>
