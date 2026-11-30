Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055319;
	b=0dNAkx9a1fMnDamDChAW3StB4gpXCUHGBaoCSqlmu02BJMZJgPNm25Wq0ts25Gnej45v
	 nZa3SEFhW6JbNg+lanyFbTeF2li+z2pbSzQ8BTK7ZUQ9PvYy1iwzeQn7rMX5OIY8PO2sx
	 2+6klfR6M+lwFqR3iH2/0SkgcBm4MK8XZiVT0QhtRD56mTYmuOCV3RkJemfT+XOl/PnCU
	 i0L1sWf1+4uYWZtSdhDvzyGqw0NFuMabnTt/cxUEm9PybaG2oS/THKMbnHGXYRSh7U8Ty
	 r99xsCXkQLXBzMbVZpAZs/moYrZIUhiNr6OSbtMgyDPR7VSBRQ6yg9So09t4+iq7MlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055319;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3fuzZkRMFjCINfkzABK+TvpyoPH7Fwbk7W5naC0LHlI=;
	b=wTKOz/2CeVcqT9HPidiDTem1Ww5HbsrizQSfW7U5/+n35/2qno9SQDCgpBk0NPtyA8OO
	 5hdFLH1v8MMWY2RUiBr7s3VpWjkZmPeE8HjkHPmRqgUqgD76QBGOhkp3UMkgqCQU1xV+z
	 b+l1FoGdIZ+fkrgv7IYp4gDbSYeZSyk/40Lcer3YDqkp5OuZJfe4imCsCkZq29WMNyI3h
	 aTXkf7afb0mgZMN6scNFMofeTTfCwCJOI/qtWg3gI+MOrJHNF75tI3FhFu4mS+8y/vCU8
	 la0WNzJfcWvrtsZBSqv9kAVCA+oey2Wp7/wxOtiy1FuYQu+pSPZNKbFpP15eGqNdXDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RJ42y4ZY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JhjUJPg3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBC2606A32D
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACBC2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RJ42y4ZY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JhjUJPg3
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjrdo3116114
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3fuzZkRMFjCINfkzABK+TvpyoPH7Fwbk7W5naC0LHlI=; b=RJ42y4ZYjv5rSBcz
	HBlh2BvZfRDzZ8cOxfwYCOIARHSHASBpHUynGyKYbMbQa+COoUVTbAu3GLF/y7xI
	fWXyURnttw4QUXF0R4jbhSTVNpNiVAfZ3byvPyGqOJCS+0VfrB2TmIXVaxJPLUca
	4P5A/1It/eQrGGWNqbJ3Tv5yvP5/KhI4brxGk9xJbbJvXCkR2bL05KYZW7l/73lY
	Glni7O/C1+ThhuRUt+9iYwzsN9HOTzdt1rbxEeVOmWSg234/KdJmI9ezRJ8GkPK1
	ywpnGR5ySyks6JtsdZkV37RhOhhKDXm4+jFC3WqSjwhwCTSWirFzugFdHRYdh2U+
	Dlyz4Q==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndsvtg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:17 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb45b4ed6bso4897241a12.3
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 08:15:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055317; cv=none;
        d=google.com; s=arc-20260327;
        b=cxRnDLJ1BFbQmF/kCSEovUITqY3ZkPa2Ygg9Ca11bteZ+74ZSdYdRcFsb2UTbNNMda
         0IxjpYMNa5L5JDsbMXJGZRjJGSYdNghXwnoPrMVTDKKe4yuAzEG8XBHlIXv+k/OkbREy
         CBaMtxs2sV6PtrItVaTlRC1V66pzETfeAF0lgM0vnsIqfBlY9UFv5IxDTmTXc9kjaPgI
         0ATNeKpASfVi+OUGzzSYF0cTWfw/nflwf93Ni8a/0/P+5Yy8p1oMkKGieTmiYOfprCMN
         eCuehLejbuUIIKekOYzX8Fzcsjjvpm+4KTv60ecysvoGoiMtY6TqmCNSnTtbU148+jmK
         ZQ5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3fuzZkRMFjCINfkzABK+TvpyoPH7Fwbk7W5naC0LHlI=;
        fh=FBRTXUoAuLa+QoQsk0XFHfYr/XDHe7ly39qu5ynF5kU=;
        b=LZ5X4jtn6NupGuxaqkeHKMHPA6XCJFhkwBqRUko027DI696WdpLbKjf7UiYbQTGbZ0
         LhyMopImYrDttgpriE5GkXEeGcbW2gD+zsyUxPbrm7TjUfRhdOUqj0sfuMaA/+PyKC3I
         r+3tPeB0cWac4jiZi9Zbz1+fILtaUzkJDG7n9+jPjqY7Ur9jeVbctmlAbQHzacVANEDu
         56S4T5o2oGgmTX6oA+ivynwhoDQnYG83WgOthRfh26sQ1oZd+3TLNNXsEgrjojxbiJYP
         Gk4iz8yR/yavNPorV3Cq2q1zuB72FWNMaNriLYKZxN3sjiu2gLs1y7QadSiU+qpwelHI
         bPew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055317; x=1796660117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3fuzZkRMFjCINfkzABK+TvpyoPH7Fwbk7W5naC0LHlI=;
        b=JhjUJPg3ub0iezVnKozhWT956EBGSibV8cR1wLc2ClNMt+xkXJAAEj/RfhA4KmMmx1
         nVcq/sGN0WOkSjBvThTURzYBiL+BEFihtgFuQf8kw5hfQtSaSGN5ECfxOnr/5JzSQduC
         vzuWE2c4Jvd560lZqV0C+baZJG2fP+DlPxXD+ZikUVGNg6Xly1gu2r/bUq0P0JVg1YFy
         V1Guk+nd9nWfvCkeXTinJmGHqmwCboS8tzD0l8kHB2+1d6cNhaptOWTwPAmFgFg7dU95
         0K/05L9P/nZyqP/V8jnObOewOHZDhbxK1fx3ckp36UCviqBqTd0ivZ3/HWoWx4zu82GO
         4BxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055317; x=1796660117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3fuzZkRMFjCINfkzABK+TvpyoPH7Fwbk7W5naC0LHlI=;
        b=GdHMijvSTF87v6LJ/XXgd3XnZw1qSRYg/RE8w1msafLQIPRGjim74GtmuYr6H0aOtt
         e4ugVOfGyaUD97UHRMiZeuDNGQs7NK13j1qHFvvuIS2cVU2A9G7/oKPHIBM9BTUztNiH
         D49bzH6H3OsQcSv7AYIGWgtRw03SKOEJINQGQEfcFTvpzo/Ix1Zl106UEFNEAwrVYla6
         b5WKGO5pnDshjKnMYMEj/n/P7wK2kOvmpt5FulLbGNWZjDtFVJnhCesBGjMG6ydZsszJ
         8OR2dW8vQ5ju1JD+p2/Y80eDQAzf1yyuV0a/H1UfZNeIhdovRBqxC1nLVYKxXJLUczg/
         8zwQ==
X-Forwarded-Encrypted: i=1; AL+hErFKREm5PbfjI0+5a59X4EEthWi/byeiTEsZh5T9aUMeXhyG9U1yV9JLNrECKckgP6u5Cz7ZQiiouiM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uKlGbm4Tw0QOje80AJ/btSePUJCEqNSDi5HXR4BOujk75EXQ4
	gdAsLgLSzgand8iZcIquXbHi24R7X9vHAxeb7YCO9WA0oOTL0pCbr2IXkhH7kpigmRHZ2bPetLM
	P1KNJ4ePTFHevUI9J1ZTf/fc+R1t6UaJg+5BEGMDNFZLseln8KeAm2jvQ3lJufQld1u5UnzAP5F
	5TWn35BPA2HA+F4CJMyAtRpPBlYxv/6VowjC4z7w==
X-Gm-Gg: AZFdTZewRTxrzLvxemML6/wJ2KjYRe4xvQ7PmV7uev9jddjjy54h60L3JciQoJU78OH
	OPS8/rGxQzwm3A+yxDE7do9iUeNWRvATfT5JCSo9AagzrDX3o4lsahFrY25GH/uqm7QPQrVDe1i
	/VZCq47lICBi3iDluMwcEO4qp+tJ8U81kERXGJ0QYX6NzqTbPPg90Xeoq5Cw==
X-Received: by 2002:a17:903:19cb:b0:2e9:6333:fbb8 with SMTP id d9443c01a7336-2f03f1cf443mr369795945ad.12.1796055316920;
        Mon, 30 Nov 2026 08:15:16 -0800 (PST)
X-Received: by 2002:a17:903:19cb:b0:2e9:6333:fbb8 with SMTP id
 d9443c01a7336-2f03f1cf443mr369795455ad.12.1796055316345; Mon, 30 Nov 2026
 08:15:16 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110043020.57040-1-mhun512@gmail.com>
In-Reply-To: <20261110043020.57040-1-mhun512@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:03 +0100
X-Gm-Features: Aa3M54p-4u_0taqZTVOXYwSNboKdk8HsBwZsU7Y6hMB6Kmcdr-MThzSxdb_da5U
Message-ID: <CAPx+jO-bmN0tjLRxCYG9_PQ8MLD4c22akiGSr-caKuaZighHjg@mail.gmail.com>
Subject: Re: [PATCH] memstick: rtsx_usb_ms: disable poll_card work on removal
To: Myeonghun Pak <mhun512@gmail.com>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>, Alex Dubov <oakad@yahoo.com>,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Ijae Kim <ae878000@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0da115 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=pkE9SAm8U1tXZ7R7vYIA:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: 8Dcf85xxMUu9StJ0DbZKayhyQqeOqxAE
X-Proofpoint-ORIG-GUID: 8Dcf85xxMUu9StJ0DbZKayhyQqeOqxAE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX7P5bKZUJEDDn
 8dMFWG7aCoEulez8qhjUi68YyOKGx4HYJsSs43ewNPYtAPjc08Njf4CRunLfiP2Df5l7DbACzy2
 6g2JPFJdplIpVSSBWBHXKq09q2S0BsE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX7OH9saqdWR5Q
 v/5xxXoyk3SoGqdjP3eEPui83OGnzQuLowwBsYABJCcs78e+SI9JCwueDKu2rh5vnfxXnKaU88S
 gpiHN2q8Tke/ELYAaU8bb+ATu5xZH+BU7UbIhaM5gVLJTPK2EQbomiMGbGeAvQqvPYyaWM2lmpT
 Zsq1KVjrBno0ntA17qLUXOPnxsAskIFzIYBYH8kzV9e6Jt5+Ld28P3ywETDBxDoeCdwsmWSrZSk
 L4Pb4pCk7LAYHJmHG6aI1Epc21KUwnmgpc86psDhl290dFL1YCfNPeiHXCy+qlBJhWMM+3XiRPk
 uw74+EUe9XwEtj4M3ntJpZJT30JLOSd5a1omKEbVnKB2vRp9EwE7P1sUkVxcGmjAIRzEwLpH7aV
 OdF+5NTmRNNNkOH2EdUM1ffaPsZYy9bJOioxwIk2D5TUU7bZJtWN07iwaqauGv71rPqqdSSZtNK
 DhTN4OtxxOzWFAQMV/Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300064

On Tue, Nov 10, 2026 at 5:30=E2=80=AFAM Myeonghun Pak <mhun512@gmail.com> w=
rote:
>
> rtsx_usb_ms_drv_remove() sets host->eject and cancels poll_card, but a
> concurrent rtsx_usb_ms_set_param() that already read eject as false
> can queue the work after the cancel. Its callers, memstick_check() and
> ms_block error recovery, are stopped only by the later
> memstick_remove_host(). The delayed work can therefore run after
> memstick_free_host() frees the host.
>
> Use disable_delayed_work_sync() to drain the work and reject later
> queueing. Probe initializes fresh work on rebind.
>
> Found by a static analysis tool under development.
>
> Fixes: 4676741a3464 ("memstick: rtsx_usb_ms: Fix slab-use-after-free in r=
tsx_usb_ms_drv_remove")
> Cc: stable@vger.kernel.org # v6.10+
> Co-developed-by: Ijae Kim <ae878000@gmail.com>
> Signed-off-by: Ijae Kim <ae878000@gmail.com>
> Signed-off-by: Myeonghun Pak <mhun512@gmail.com>

Applied for fixes, thanks!

Kind regards
Uffe


>
> ---
>
> diff --git a/drivers/memstick/host/rtsx_usb_ms.c b/drivers/memstick/host/=
rtsx_usb_ms.c
> index d5b3a96fc609..85a681e4664b 100644
> --- a/drivers/memstick/host/rtsx_usb_ms.c
> +++ b/drivers/memstick/host/rtsx_usb_ms.c
> @@ -820,7 +820,7 @@ static void rtsx_usb_ms_drv_remove(struct platform_de=
vice *pdev)
>         host->eject =3D true;
>         msh->removing =3D true;
>         flush_work(&host->handle_req);
> -       cancel_delayed_work_sync(&host->poll_card);
> +       disable_delayed_work_sync(&host->poll_card);
>
>         /* Balance possible unbalanced usage count
>          * e.g. unconditional module removal
>
> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
> --
> 2.43.0
>
