Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055326;
	b=ReMl6BHi83fI2WJAugKlohxEC64Q4eVn3dpfCPIv3rvXWbPoJiC4M9vl7L0hID5ZkxNm
	 MrDFU0qVcAc/WySWnfEBwx0ygWZwFVJq9wlQP/L28CMU9GrZ5v5+8fjdISrT9bPVgsPAg
	 hkzofD/3lgiQcR358uU+n4gzwlZDPxUOh8RuyAPDIuQGPSRgM3c94Ieu1lgO8kVDsl6zr
	 Aq/aLjh1OkJ4tAee9/VvqSAiakDvPGg7XkCh0zN9qk31EQzLN23vVhbPtVRnedbZuVb5w
	 sBWGBBGl0DlvhbZ0YRYpr5rKLzt1E6xnIkAbqXjD8cXVJAHjR79OPp29G85Q572DKSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055326;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MtF6w0Nh0fGMz/k9wu/1ytDhqqyDQPQMW2KmGe1jMwE=;
	b=HW1PbeXz0kZSeUM93bsnk12UK9M5R8bY+WcRx5EAzDaTl/7uTa1SpeKj4lJL7hKlxNTS
	 qOHcOgvwIRBMgJaC/pes7b3zxr1DQvPY7yLgYMJBz3wSjHyezYMhbMigd5Lwq+zQI7rnD
	 OIrPLug67OM99sytyOMLzlvfusPSDJTetAHiNoR4aZWFS6pZVnVIBZx2O6ED18uahqFBP
	 LS4bz6zTTrRWPO2MLUDrmKjlej+0TMvQWcYdk7SoKy+E2+ztVWPZocBubA1KHCcjb8mDg
	 nIj9tf0Ha/Cy2lEgUQhQlFyIdcJhc1A+Em4KTzKsrHrhSYW4h3gWoXMt5Mwvhwgrg4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VNhMH9F1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LT3wCrcm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAE2606A320
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEAE2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VNhMH9F1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LT3wCrcm
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjrGu3116156
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MtF6w0Nh0fGMz/k9wu/1ytDhqqyDQPQMW2KmGe1jMwE=; b=VNhMH9F1U0FCXf+r
	hdz1beLxZbIhnmAeqbyU964WLiQgomgYmeNzv1KRMQZEjfO/KQYvAPaCdrwSX7or
	C9Dgoh+CXM0bL8OTDt+zKqr5cO67qAsNozuXdPcHRPci3Kz4wunT1UEIL5nJW7Br
	Gt5HGwAttXlB2QWP8L1/6wtgLcXuxfVMPJFVZfB0OiCiA/ReiYlaPLqgpd4sHNMe
	wTJC37GVxZBz5fxnZyQsJWqV4oS9mOiXdSf59CdFAw/EJot14t37BpwBCuvXnR90
	48pp5MtSA/wUjguobB7ZcolZ6bq67MDe7/4OGeEp9FnJ7lEa60OJsKCXjGvLQ1Qf
	v09wbw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndsvu3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:24 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2efa9aea3c0so143727255ad.1
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 08:15:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055324; cv=none;
        d=google.com; s=arc-20260327;
        b=Q/mP1m+ZKGXdCC5HjFopmNibA7uUr+LXdL+o9JiOclilKc7k0GoHvW6Z0SKB5B5S1r
         5VY9syZsFa2iUNlw+CVkz0Hffb7vh/tC/8qiPWlcXj7L0NqkE3dfw+u309fahN1SkmIk
         zQMQ1IVl5xdmI3UwADh3F4Ryb6MNdXgnUWnO2z5lfJapgwcJnHQGNUhYrqP6tU4gYZ6i
         kLGLoLNrmAkVjB5eQycmgmPxegWlvK8mePuebx7dqKMTRFTdticooQ7FV4F+aPoEnyG1
         tHY8rLa+Nf6uOhD9R47cooXsI1yRYYLZ+fqA7scjJVK1KermLqOqjX0Kvr2aFc3L0d4M
         TKWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MtF6w0Nh0fGMz/k9wu/1ytDhqqyDQPQMW2KmGe1jMwE=;
        fh=gfS+L4Nj4ipKYSR7ovjHYkUyEj9i7Me5hTZgrWTsXyU=;
        b=OuEEJR/neDYI+YY3hIi353zB0lAOIKQiH8np/z9dX7vUfoVh7gcTG7lf9MmuVBcJNx
         ksLP9f69cw5wRSuClLCwWL47RzrUhaXr0WVADxSLWBHKGaphWD3xeyr5vUSgoxfOsJ6b
         dXmfsIyrJ+c5mk16imBLC9gxodSUqu0SkpjXUTdPMPQnxj3LcZDxzPMsk9DhIxLQjK8R
         ep0evRt053bzEscHR5HcmGD0WN2d6JVIo4HVZVSQf37hT/yrYJOlE/ZwKuTn8B4aTczd
         2V5BQZw1vr8icFMCJ6txTqBqeq5dmzOX7XFmMZPjhzNp7rVUGZEe0v8rGmiInefRUQyI
         kiUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055324; x=1796660124; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MtF6w0Nh0fGMz/k9wu/1ytDhqqyDQPQMW2KmGe1jMwE=;
        b=LT3wCrcmECzxRyyJGJZbOPuXtAzGLYO+DrlntNGf2zvZ7pFLDvLY00dV/cheL4xksr
         wLuhu/c8Ocl2TT+sg2SWj9u6bIWGbFwWsO5c7Bi/oln4PtGnj5ka33X2pZ/7nzhCs/p9
         rQ8A+/X9lmlBH23FaO40IJqEvoQ/B3Y9cz/1ScqVuWt4QROWzUxnl0hEwZ1YEUHsAzDZ
         xbSJULiznizwepVMnYIrRHS5y6KuobR9HnVgFXEKh7Nb8rEwor2PXjZ4TcGWeDoChLo8
         WTT+LbBD17341dJtgqr8yoWJ0yFpqO5NTC5swfsmoCx7ZLCItOwmnWzQ4ra3MM4URP2p
         ZcJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055324; x=1796660124;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MtF6w0Nh0fGMz/k9wu/1ytDhqqyDQPQMW2KmGe1jMwE=;
        b=lEZoqW9vx7ckwYlGpx3Ca+jzTHjxLL81x50g+cK2MtKCAGLOq7gjFMWtHNZwQZsnQU
         sFRNRXJf6Jgz/M2HIX4eMm7Iaw/ltKiDDAAO/kHs/8rMNUR1P/7Pxh7afs1oqMl3w4Ui
         vHzg/l4RmKRnwBD8+5tkEScz1SmncG0q9dSP8WJzX0bCktxDSiScELbvt7dm4RLTivdp
         97IVriQi9PJmReZ00lwKvOkdsn+AgVZVyuJ9s1P1R4b9pzwguGRwTltpugV3tCTcZeHm
         gIWuUvNQ4FYbwA1GN/UA7YC+5X3wQ2lOOd2xoisXsmVYg8rol+1otvvxvckcB1av0GPk
         XJ0A==
X-Gm-Message-State: APuU4Z9gKV90Hh2FscQjjD7pTFRizrObdIGpJrHHbP9tcRlzytxiOxvt
	0de6gJudIbviJaAZPl5uWKeIa3Zn3Y/mYiECPT8wCVOMyLAjrdKkTcSExRGSQepT0GzG+MUf7hJ
	KhgVWcKOaGD6dLut81eoWEgNQXrBh4ByPwnkCAdH5EM1SDhZTlwtNuC1P3T+/JFExtB8/cNFxZm
	zZ+QqiUJc/Otfojfcn3ZwiPKxchOD2KPr9O0gTmGGTgjMccw==
X-Gm-Gg: AZFdTZczSWBsarD1eeuLjZLqF7I5D+wQMNwGcB8QxRB02cjwEEs7fsOsufpi+LbQrhJ
	YHqRemDSvMGpTqawp/v6NBNJ7V9UjE59OKVSVR03zeIQXvfL9iIYK2aYoGMemnZwPdEpk1tet67
	31h0kHbvU4yioLDBDnMw+C9aqvt/6ddLdPkqEHJzxGlD/ae5GRFdPBSUix/Q==
X-Received: by 2002:a17:903:298c:b0:2ed:3f47:9699 with SMTP id d9443c01a7336-2f03f14a43emr358132265ad.38.1796055324203;
        Mon, 30 Nov 2026 08:15:24 -0800 (PST)
X-Received: by 2002:a17:903:298c:b0:2ed:3f47:9699 with SMTP id
 d9443c01a7336-2f03f14a43emr358131715ad.38.1796055323654; Mon, 30 Nov 2026
 08:15:23 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2c5f6a551f5375a5f92728b1aee036d05eebad7f.camel@lenze.com>
In-Reply-To: <2c5f6a551f5375a5f92728b1aee036d05eebad7f.camel@lenze.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:12 +0100
X-Gm-Features: Aa3M54ogyKBJ8TaCCu5ZZWoM1IQujl3rrLPri_HfCSIA2wPG6Iy7kyzRT0xXwsM
Message-ID: <CAPx+jO-FvLtnHiK3wb3YujU90LCvQS7=frHBT7n_zv7_E+2ErQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: dw_mmc: Read clk-phase DT settings earlier
To: "Brandt, Oliver - Lenze" <Oliver.Brandt@lenze.com>
Cc: "linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>,
        "ulfh@kernel.org" <ulfh@kernel.org>,
        "jh80.chung@samsung.com" <jh80.chung@samsung.com>,
        "shawn.lin@rock-chips.com" <shawn.lin@rock-chips.com>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0da11c cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=A8VV0cNcAAAA:8
 a=OxPw_i3B9sxgG9_KDlsA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
 a=RX_eLG2xevC2nMPHdL1N:22
X-Proofpoint-GUID: yCb5lxv8tihEUi30Nw7gjdxTmV3UEUDA
X-Proofpoint-ORIG-GUID: yCb5lxv8tihEUi30Nw7gjdxTmV3UEUDA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX4f9ld2hBY1Nv
 Q6U1QoFHEHz1MT3g16K3qYZS6S628OYgdthxMppVKU86UXKgDa/P1aB50t1CsaY4HLKeWnz5np2
 2qw8nR+QCXHaZ0HvdbChm7b5XNjTw2I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX7x9+fxCIIHab
 Ue3BHrfKIbU+uaA1NocYN2FVHrM3gqzNrAxgCEOcqRu7iTzij4fj9uoo/pv298n/Bk1w+i110yN
 EuRtb1YY6M+QFCK0gh1YTra8sKF16ECcwwmyAkuokO+MaAiLaggjfywGa219JlZrY23XZx/rMkR
 6Dmk9ciMB8INpu8edabXj6KeezhGseYbh+bd1LHmshFOCrldllj5/gQZKddZec8wWrg0bjXrXop
 01fQbtpZyA3g0H22rpMrLYRJe1vYYwLP75cPFuPmY8lA7DHtqZ4d/MRVi0csh20jIbWDUbJl0qZ
 3YVGtf98QtG5/yERnat7rTXCOKnKfsk6jElGvAQpk7m5261FTX/aduF8GtcP7Odfe7JIWUQ0FE9
 tSlqHWQM4jgLaCzPvVeG2S+uAFGeFHVItIHmUv6aAnKkLy91s+qTLSj2p9h8N0GFVOwFbvVpOSu
 U38xL4ZKit+NZNR/PtA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300064

On Thu, Nov 12, 2026 at 5:16=E2=80=AFPM Brandt, Oliver - Lenze
<Oliver.Brandt@lenze.com> wrote:
>
> With a kernel 7.3.3 we saw the following on a SoCFPGA (Cyclone 5) based
> board during initialization when using a high-speed SD-card:
>
>   dw_mmc ff704000.mmc: DW MMC controller at irq 53,32 bit host data width=
,1024 deep fifo
>   dw_mmc ff704000.mmc: Got CD GPIO
>   dw_mmc ff704000.mmc: Got WP GPIO
>   mmc_host mmc0: Bus speed =3D 50000000Hz (req 400000Hz, actual 396825HZ =
div =3D 63)
>   mmc_host mmc0: Bus speed =3D 50000000Hz (req 50000000Hz, actual 5000000=
0HZ div =3D 0)
>   mmc0: error -110 whilst initialising SD card
>   mmc_host mmc0: Bus speed =3D 50000000Hz (req 300000Hz, actual 297619HZ =
div =3D 84)
>   mmc_host mmc0: Bus speed =3D 50000000Hz (req 50000000Hz, actual 5000000=
0HZ div =3D 0)
>   mmc0: error -110 whilst initialising SD card
>   mmc_host mmc0: Bus speed =3D 50000000Hz (req 200000Hz, actual 200000HZ =
div =3D 125)
>   mmc_host mmc0: Bus speed =3D 50000000Hz (req 50000000Hz, actual 5000000=
0HZ div =3D 0)
>   mmc0: error -110 whilst initialising SD card
>   mmc_host mmc0: Bus speed =3D 50000000Hz (req 100000Hz, actual 100000HZ =
div =3D 250)
>   mmc_host mmc0: Bus speed =3D 50000000Hz (req 50000000Hz, actual 5000000=
0HZ div =3D 0)
>   mmc0: error -110 whilst initialising SD card
>
> The SD-card was not usable in the following.
>
> Reason: Since commit 3f1628baa51e ("mmc: dw_mmc-pltfm: Use phase_map for
> SoCFPGA clock phase configuration") host->phase_map is used in order to
> get the phase settings for MMC_TIMING_SD_HS. This is done in drv_data->in=
it
> (dw_mci_socfpga_priv_init()) which is called before dw_mci_init_host(). A=
s
> host->phase_map will be initialized only during dw_mci_init_host(), we'll
> call dw_mci_socfpga_priv_init() without the needed data.
>
> Calling mmc_of_parse_clk_phase() from dw_mci_parse_dt() instead of
> dw_mci_init_host() ensures that we have valid data when calling
> dw_mci_socfpga_priv_init()
>
> Fixes: 3f1628baa51e ("mmc: dw_mmc-pltfm: Use phase_map for SoCFPGA clock =
phase configuration")
> Fixes: 0d944576c99e ("mmc: dw_mmc: Add parsing mmc_clk_phase_map support"=
)
> Cc: stable@vger.kernel.org
> Signed-off-by: Oliver Brandt <oliver.brandt@lenze.com>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
> - Replacement for obsolete patch; Sashiko has found a much simpler and
>   cleaner solution.
> - Link to obsolete patch: https://lore.kernel.org/linux-mmc/140317dff0feb=
9d62b580b1e3170ccb10b8af181.camel@lenze.com/
>
>  drivers/mmc/host/dw_mmc.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/mmc/host/dw_mmc.c b/drivers/mmc/host/dw_mmc.c
> index cf5cecc5491d5..cd44898d44f3c 100644
> --- a/drivers/mmc/host/dw_mmc.c
> +++ b/drivers/mmc/host/dw_mmc.c
> @@ -2850,8 +2850,6 @@ static int dw_mci_init_host(struct dw_mci *host)
>         if (ret)
>                 return ret;
>
> -       mmc_of_parse_clk_phase(host->dev, &host->phase_map);
> -
>         ret =3D dw_mci_init_host_caps(host);
>         if (ret)
>                 return ret;
> @@ -3143,6 +3141,8 @@ static int dw_mci_parse_dt(struct dw_mci *host)
>         if (!host->bus_hz && !device_property_read_u32(dev, "clock-freque=
ncy", &clock_frequency))
>                 host->bus_hz =3D clock_frequency;
>
> +       mmc_of_parse_clk_phase(host->dev, &host->phase_map);
> +
>         if (drv_data && drv_data->parse_dt) {
>                 ret =3D drv_data->parse_dt(host);
>                 if (ret)
> --
> 2.47.3
>
