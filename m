Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265083;
	b=BZ5AdC8d0QYssUkkUtFIJHCHtMH9muS3CdYguRi8UqVJgY/TRRvdyZgjPlLqVcLQZvpC
	 duVPeoyrs5eFy71WQi5tpZg8cTtOJrG2/UKM2rfPc/9p+putJ7qPfRBQKsS7K8V0NRiO0
	 Mh4cb7zzstY6v069b4xkmVaS9Wi6fkvcIRVlbJ/qjKGbpNhq9LqjoUbSgvZcT+vFz/mZQ
	 aMTUqSLjy/Ftpy6zAHyC6Dfpxhv4UPG9upw32lCgPZiHeAqAOfo2J0sVtl5iKbErRpToF
	 xz11JZyt7hp3BNcVw+DSc1Lei37ASPDljICxyOEJgIxOokGtApAvdJ7sFJxrONCVOYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265083;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5VyDI1TtjPNCTJBejdT3lLv0Hvzn/Zw+a+EPHhzHPWY=;
	b=Xy4GhsSU0R8AO0ygmmfdAKUgR2YUnPGnsuXgYV3SRfFxhIO3XsfzXPH5xQIVCwZAAfmZ
	 fK/vNrLQAXcnbQTAN+k6R9YraO91SAj562V6qN9p7K0QvQLT8fWIkvdc17ZkGJ0Ru/aFy
	 mZx9V5/XHbnd8BGbzmu5Wd2YDWnCAd2DJJnr8YqOAKZodxt2EjNdPDIGh0JQjiKAb1uC7
	 qnlHlo/9Ih3z+2APVOuwXOFLlXlQZJuO/nLrU3q0jLCgzG7uY6glwyY1gX6Y7y2OxX2zR
	 e6EZkEPA9kErGoQu59CVGKdW+Ze+OV/cjQc8wyotAL3KnYor24wnBwBjyvvDlZpVoaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nwGlb8SU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YPWBiURB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A070606A327
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A070606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nwGlb8SU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YPWBiURB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGB2iB2255122
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:18:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5VyDI1TtjPNCTJBejdT3lLv0Hvzn/Zw+a+EPHhzHPWY=; b=nwGlb8SUCKX1IyXW
	ok9Fp+m2l+wT4bLGeyaWligyBC1ngPBdOSBN9G6dT5FDyWxIw8Y/DgBZSXHKoUcG
	gLxcEO0mQnuxWNNSrioH6p4z5m3HpWCfkZzRWHtGo1OIE/9RNiRTlWtRY35il6JE
	Bk4Q5Y6DLytUUB6utQDV3sD3i6VW5z0jvtLlJOHdjgz1olpU71Ott05bvMsJhP5d
	iT4czhee+45E6qdnQqSr4HPeoqgRmRWncDyT+mqd5zOiZucFQAjNOh3yLdGvnq6O
	S0HoMAiA09s+AT16bSOYUrtCozBwHajLYP4SsA7uZYx9Z3yyeGknIa/6eFsRFs95
	ojOz5w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje989gcg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:18:02 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1426c0ee8so51199225ad.2
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 08:18:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265082; cv=none;
        d=google.com; s=arc-20260327;
        b=KeyZVpyZghreq52BMNzaMY2l5vJERk8ulMnSf+RHnp5yRtR5eNPH/L+ER2wxhHz61T
         dJs3mhuoySCs25xtprc9nz7m4nXdwigm9XmDd8mE3q6QsBqbqrsk8/cOx/OFgFzThiAF
         pxa28FH5VQbfENepirKXjGmxDB//t9bz7KuzMfUE5AAyXZEmNGag0g3vZp9U5pZMmqH3
         x+uCmvtmJgLRD3ykYN4Ig33X9aBdVEVVLLhlsB/m1Xq1BqffB+f6Pv1wbfuKYgCuPSid
         b2ZhSgAzcoC65Rx16Z2ocYoKKZTrd8bpFjpYA4cw+DNk5o0ooNVgErrlZv/TlvgmjztF
         Eh0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5VyDI1TtjPNCTJBejdT3lLv0Hvzn/Zw+a+EPHhzHPWY=;
        fh=duEVIu4zNazi5XTuq+pxaGIKMVFRM7O8Vz9QoKDzqg0=;
        b=VGpgslx7mJ22reG8uTp0/LvjiC+cc0Mz4mDjU2Z+dsxzy4PzKoBC49ckn0M+qd95TH
         JEu6EdfSu2KUnxzbEqSbqZzRUkLjyrLQArN/gaVtN4upWL1tv+1+qc4g9zNONyzHwl9r
         Bxt/dOiWjWTUBjrHj8rOno1YraGyK7Q7ZiPmnDuTePg9j8JJvxsRbF8LN9jitVblBK+z
         LYY0Z6O050gQDaN/QC8+8oBOsx5ckXy3rqWJAbCXH/lwYXgW3vFXr3ODimGX5OQsteZM
         TN/Yh5uSusk4eld0ONQuWi2DeQTlrjGQ21hzt47chjoZ6y29b1Ecnpr0ak8yth9XLAQc
         KSVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265082; x=1797869882; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5VyDI1TtjPNCTJBejdT3lLv0Hvzn/Zw+a+EPHhzHPWY=;
        b=YPWBiURBpuD7lVdtqoAYpFew1fFFdqDvOmYPMeSO+LsybsYqONqgX2g4Pg+8Bp6QOj
         17Q/8A6aBRfMN6cKbizCbi/KDLcLMOAe2Co8UQNATSr1dvi6m1/IFobixemimAwAgtTK
         kIfw+IakNu3OfTYhPDuiJw/p6m+MFZiFk/gEx/GtiC1UslQrExISZrDWAKAroRjxaAp9
         5EIhXnfunAG2NjZGrm8pn2ibMaPuz4/N5sGkEi6pfqJKEgfzpfZzs2/j2jOW+T7oMw1n
         bfqb0kdNeVFvy4vKQqGbKQah2FBP3F6c5KO97wuSO+7uzHmPffocPq3Bwdy4YIE23Ww8
         0UCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265082; x=1797869882;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5VyDI1TtjPNCTJBejdT3lLv0Hvzn/Zw+a+EPHhzHPWY=;
        b=qudWWxc2CucTFlWW6pcSZMe/fgCbmn0NIwjNza687kJpmC1We19/0390DSqU0EAHKl
         9elAGAAQmtFyAVR14dEqM/dfwbpW4IAOEIlEtlPS6YDGgJlAYJMXZ2RdPGwG6dx7bFPP
         ee3dVs4nPKm/xErtZq+0u0dzYnwU4oPYnbg45jE1ilsN7i7/zUEV5JEBh6g0C7a0f6CL
         9gWvWcfseogQa5gf7WJRmXgCN55TISh9Mu6ewusx+HW/V6kcrE9oDqAFPO10XXMYRZT0
         VJIudBbyaI/a70jxv55RIBMcxx4TyWZjlLyAnqhM6Ny/Bf9rm2QNB1UlAPQyRhq2A3KV
         rssw==
X-Forwarded-Encrypted: i=1; AL+hErGyQ2JlxW9BPDFJQeDEf5D4i4QmocSrFqwpmwkwBxoZBcmfkFHtVNiI/cwjpVivNobFQzD/P6G51kM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbd6CB95g6a5hZMPjvibn8gebQ1FJjDoAVbObKdNfiKApyMYTX
	7o3LmGgfrUwmFWArTWMbJjo/9D2dcDEWDHZ88D7Y72Xe1iXNHlpqouoo8uc+XZfK6IcR17PlGuT
	LBlL6EstmbtAqRntYK2op7pdHB+BvbcRqxTzaietMD9Bo0ieiLZBamCYOcHhcP5x18DFsc+2r5j
	phKPEZlazkJPZeQuYQh3bJkxF/a+Z+lBjcR7Xm1A==
X-Gm-Gg: AZFdTZfsQmSLWUuuodmE135mSW7yCKuOOhmdIqbH58f9uFMcL26J4/+Z2yEGNQA/qnP
	1S9zK1n4LFrp+gby3yYccpZ+0HijOi1hmcYqcN8DMOADUPHOB8EgvWTFV+fwjIa5rFx6YIZtHO4
	TSzFP2PqptL7xUJntvMlw6zNImJN/Qat15r7Us0d9ue7UxswrjF3QLDqWyyLKuyoGVrCRj
X-Received: by 2002:a17:903:2a85:b0:2f0:3d60:9165 with SMTP id d9443c01a7336-2f4a9295dc2mr54966755ad.11.1797265081742;
        Mon, 14 Dec 2026 08:18:01 -0800 (PST)
X-Received: by 2002:a17:903:2a85:b0:2f0:3d60:9165 with SMTP id
 d9443c01a7336-2f4a9295dc2mr54966345ad.11.1797265081177; Mon, 14 Dec 2026
 08:18:01 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127064922.13791-1-adrian.hunter@intel.com>
In-Reply-To: <20261127064922.13791-1-adrian.hunter@intel.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:48 +0100
X-Gm-Features: Aa3M54qc8iQgNDJ4wI9hLgbgqpKFpf1ub-O9fTneRp6auorm6EKj46j0TiSpoq0
Message-ID: <CAPx+jO_3HcGBE3yo-b+v0VEuxhbsjLby+63kec0PP4_u8OG3uQ@mail.gmail.com>
Subject: Re: [PATCH] misc: rtsx: Avoid wakeup events from runtime resume
 during system sleep
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Arnd Bergmann <arnd@arndb.de>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Ulf Hansson <ulfh@kernel.org>, Ricky Wu <ricky_wu@realtek.com>,
        Tabby Kitten <nyanpasu256@gmail.com>,
        WisdomWebMan <wisdomwebman@proton.me>, linux-pm@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b2016ba cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=QyXUC8HyAAAA:8
 a=TQq2v7nJ3NfRvdH9kG0A:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: kmqIub0gQ5zeBTMsLRHa5hFwrEZN8WCR
X-Proofpoint-ORIG-GUID: kmqIub0gQ5zeBTMsLRHa5hFwrEZN8WCR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXzJVJvvEZlFL7
 E1vIPWGP3y858UqG7CY977+cFPb9WAVfh5wlZ8IpvzcZC64zo+tIKNckJkjFvV4sygoVk/Asap1
 1a3xHfzAAQ1uW0/c/6i8t9Nj5htnc1Wc8vHwBAsrJiyDM8/KKnUpvRRR0nImClT0vFpN2hBfHMa
 06EZWw7WQWcpY+nXnhY+FMmJ9Sv/HcYVxessU0FSzWAezRximl98LstadupX743cFgsQOGUSHvu
 v80bGlOPKltt4jqkRMIXRBFgYX50yF8rWWS8LGlXJAkrwTwvNLPNxfkR7V2J5VeZdWEWo5h96H3
 Sl8PfCkqePmEXl9fVz/z4sY8TTDR3SzDJE+tBH3mZAzDWUepa6PzDeMWYW0rNySGXMFSHKCSDI7
 yUNTVgjvhSBqu6Ct5J7VeMqMQWh6LlOpsG78BDBWXZ7xKHpFVd6srJZO+YGqbIdLC9GhYJmTJVj
 Z1wn5P3/+74g32gysgw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX7TAQkTdiuXrM
 fZdM9VLeAmCOx19xPytz6U8cz2SOvrF/D58sQNqG/bkQ+7ebPTIscljdvKdGYtrAB84aZTVbpl8
 /TmcofnIS34WlRUzWsWbj5phm3qwRvM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140064

On Fri, Nov 27, 2026 at 7:49=E2=80=AFAM Adrian Hunter <adrian.hunter@intel.=
com> wrote:
>
> Userspace such as KDE Plasma writes /sys/power/wakeup_count before
> entering system sleep, so that the kernel aborts the transition if a
> wakeup event is reported.  On machines with a Realtek PCIe card reader,
> suspend then fails:
>
>   PM: Wakeup pending, aborting suspend
>   PM: active wakeup source: mmc0
>
> During a system sleep transition, the card reader gets runtime resumed,
> for example by mmc_claim_host() in mmc_queue_suspend(), or by
> pci_pm_suspend() and pci_pm_freeze().  rtsx_pci_runtime_resume() then
> calls the SD slot card_event() callback, which calls mmc_detect_change(),
> which reports a wakeup event that aborts the transition.  Plasma writes
> wakeup_count before hibernation too, so hibernation is affected as well.
>
> The rescan is not needed then, because the mmc host class .complete()
> callback always triggers a rescan at the end of the transition,
> including when it is aborted.
>
> Skip card_event() while dev->power.is_prepared is set.  The PM core sets
> it after the PCI device is prepared and clears it before the device is
> completed.  The PCI device is prepared before, and completed after, its
> mmc host descendant, so every skipped card_event() is followed by that
> rescan.
>
> Fixes: 5b4258f6721f ("misc: rtsx: rts5249 support runtime PM")
> Reported-by: Tabby Kitten <nyanpasu256@gmail.com>
> Closes: https://lore.kernel.org/linux-mmc/a242799a-d427-48e1-85ef-923f34d=
f843a@gmail.com/
> Reported-by: WisdomWebMan <wisdomwebman@proton.me>
> Closes: https://lore.kernel.org/linux-mmc/MiymQuzpi87stsM7XA5bfyMV6n_W41w=
Nq15OMA_RnicheHtlyXzpdRw6_hg8wwrkFdSclRgrh6ZqKLg1xpBSUA7cBxO6sX0eIPHg3Mx2tw=
0=3D@proton.me/
> Cc: stable@vger.kernel.org
> Signed-off-by: Adrian Hunter <adrian.hunter@intel.com>

Greg, I decided to pick this up my mmc tree, please let me know if you
have any concerns with this.

So, applied for next, thanks!

Adrian, perhaps we should add a common helper function that returns
the value of dev->power.is_prepared, as ideally drivers shouldn't
access these members directly. Anyway, others are already doing it
like this, so we can consider making that change on top.

Kind regards
Uffe



> ---
>
>
>         Note, this patch has not been tested at all, however WisdomWebMan
>         offered to do testing.
>
>
>  drivers/misc/cardreader/rtsx_pcr.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/misc/cardreader/rtsx_pcr.c b/drivers/misc/cardreader=
/rtsx_pcr.c
> index c6e602523538..4b9585c961df 100644
> --- a/drivers/misc/cardreader/rtsx_pcr.c
> +++ b/drivers/misc/cardreader/rtsx_pcr.c
> @@ -1800,7 +1800,13 @@ static int rtsx_pci_runtime_resume(struct device *=
device)
>
>         rtsx_pci_init_hw(pcr);
>
> -       if (pcr->slots[RTSX_SD_CARD].p_dev !=3D NULL) {
> +       /*
> +        * card_event() triggers a rescan to catch card changes made whil=
e
> +        * runtime suspended, but mmc_detect_change() reports a wakeup ev=
ent
> +        * that can abort a system sleep transition. Skip it then: the mm=
c host
> +        * class .complete() callback rescans anyway.
> +        */
> +       if (pcr->slots[RTSX_SD_CARD].p_dev !=3D NULL && !device->power.is=
_prepared) {
>                 pcr->slots[RTSX_SD_CARD].card_event(
>                                 pcr->slots[RTSX_SD_CARD].p_dev);
>         }
> --
> 2.53.0
>
