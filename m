Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299144;
	b=qzwJco7t01QzOSRhXdfR1xSOdKDbJecBRByWUC9vAMavvnldPX5GXpOIwBm+Ok0ywtVJ
	 TpSYfB7/be6BscqBN8sleHZkSm0M0fmlxpIb9kTQt3dktRK5qGweqiXjKuvr0h6aYq+mn
	 kXnBiX4zwmCg4zf4FDgnnUhg7qNccV00BxsEO/jbUDlNZyP7lFZZ7y/NwXoSPbKAfoDaE
	 EHuvOQStyd0eAaLbrHsMGKv1QTUHL2kAfCVZISBALvlXKYAFQxPUv7NYGcXeOGjrRlCYb
	 HSFh52WuFNnGuVrXTunM35DuZ5IcIcmj8hZuBFq35TwfZkZgia7YOsnEHhAUUa6x4fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299144;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2AHtiiMzWKMBfGMFsrUaO56FxgYw2AJl3FUb/nx38jo=;
	b=00RgHgHBoAEch+RWBKIFYHKhPLmstHnp8/ELcgqrt70qSuN4y7suie8TnSp+LJR+SjuS
	 /Gd9+ru+y7tOUUKUc3n2ZxZTLuPDhWq0E5uKezO0SRDsx5ptDp/yPVYo7xAY98q5KxkBw
	 hlAZYew2eX0H/MJVoFSPR+XuW6yN8wCG40u3f8pEzFr1eK3dhG+devhHoXir70ICFxKyI
	 Taax9ji9CXn6/GBbArEXn8Bo0WeNpCJmEcKQyEjk+isglxiVGKWS9qkaC6BUXIcbtMhGQ
	 H6l1l5fhlnUWfeFFsRAIGcdHKt1WGGwnacGTI/g6clR6cIO0dlbysgKAhrJYeqiayxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHfmGqwi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dh95Mfo+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844B6606A335
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 11:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 844B6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHfmGqwi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dh95Mfo+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AHHBo1091194
	for <linux-mmc@vger.kernel.org>; Thu, 3 Dec 2026 11:59:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2AHtiiMzWKMBfGMFsrUaO56FxgYw2AJl3FUb/nx38jo=; b=YHfmGqwiN2gRV5EC
	KmqzQCFESACvgfSeYRa6tkI42VptVZw4e19diGv8yZlbVhYbq2Hz912k/ZW5bC6n
	ELhVwrYTbAgdJvliZe6XGrlLfTZW90MjvQYpPiqX79Sze+DWRyJACyd5lIrUKjPE
	nZ7a/87lUEpd8MbmB5MNZqPXo94nXi95o9yJcSUHXQx1R80CDDUuxpMzb51s9Wx+
	/gUzOng7PxuEPs+SnGq7kKZZwv1N/V/mPDeOSs5lGnamGPyZMqfv3PPA8Qpr1I5w
	wFe0SR+ZsHA1X7gHH48wkDP65IJXj68vJ/NzcN88OdClyNInefR81hOSLXjZSDdX
	uZ29xQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdtck5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Thu, 03 Dec 2026 11:59:02 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55cbd8c22b1so23559181cf.1
        for <linux-mmc@vger.kernel.org>; Thu, 03 Dec 2026 03:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299142; x=1796903942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2AHtiiMzWKMBfGMFsrUaO56FxgYw2AJl3FUb/nx38jo=;
        b=dh95Mfo+KG76Udh0vu2VKMnWm9P01u3PXu0ablyvoxi+KD6mHbphgoddd1A8KTwVfO
         UgKGSJi5oB6GG5OsMkrw29jCQImvYB6hzOL+yYA+izZCD8bcXKblpwhb4TU5e7VtFEfP
         FhVnTVetgwDzuFdJp//SIpMhP0RluTBNSShFswIdqEKzM+PiwjZhcCwdiASa+onWDY3Y
         PqqGcY41+diXwY5fGja56AXxvF9FQSJt6ON9BOPzUOvKYg0nMRTwwG7DRGB9vKB1QL2N
         Mx0JeTJtANPjVUL0admQv2ytEkk0jR9VXqHkRmWZMjW+//dyFJbKp0PpSwU8saBS5hob
         DoWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299142; x=1796903942;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2AHtiiMzWKMBfGMFsrUaO56FxgYw2AJl3FUb/nx38jo=;
        b=J3jScXJKLILqDII5unPcIUpAGww92Vu+T9ymG3lJ37BUgRT55qGMbhRCvrHJyNb+F+
         YWCrX9Al+v+p7BRfe7GFWP6jsevLFu64mD+/eruXWXMfj0VwQXb2OnwdU5BfMblDFN+P
         t2ojcHUNLkfoukvCQttIC1TrzzhpgFRXGQGthRB2ocVkiZgKcXRnqj0YWqA/ezSBCwJw
         FKHgZ2/bq0K5KJOYAEtxxvXtvFETLouJY+8K/ieyVSs7mg+7gCZ3Bj8lvFBzKOtROAqf
         goLgltrkjpy5Ocj2Swl1364b8obVmaon5GjcgvzvhyfXbPqGOjHC+dXSkpMtVGDUg7se
         lrpg==
X-Forwarded-Encrypted: i=1; AL+hErFjSbgLkoPTb4Tu4THnpCqqGsI2vc9A14oL7k03tQ/TmgqieQGjeSHoR6HM5qiXpm6hEIM9ByXneUQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z92tuflgKfLSr//HTfMupZA9QRj/Eea22a3DcZUfhjMOiehN155
	ghYm5WgPrNMO3XPBkt/tP511sqWYcnSlJo4rE+wDZsJnhfY3pg7ORHIUn2dskEOUERBDqR54inF
	rdj2JnCnrLXMWyZtXTfnPrtdsdlP7/e0P4FDZC5Aojq9F36uQZcB6wey9vQyRGME=
X-Gm-Gg: AZFdTZecHs+QWArDsN/cGmZ0N+z6Cpbw2BIrbKWoFfACoNsiXjQzCzVe9CyUpXVtYa4
	GkGB/WNKy1kVJvb19c1MALu7j4PLVVp5EbZAdgHnPzNdiP1CpZNE/YXji2yW8/op7zdj5xae7zu
	Ixm9kE2fHYXDDvrJcw54qFU5CdQYrGZBas/TivSnTwfR9TsOddn26Bmdrl0gpoZ2xLcotxwQ4uW
	f+4OGnTgmjLYPpyPXsyT6a80swUMAClYmxhAJSN+g2E+iM1pjl4CXoDzqo+px08167vQQyV9qXB
	MIashC5HbfrOCqb5mmCFzIVjoHv/vtcEPk28keg0qUL+9kedTZLg0qy09f9J90wY3oXEar5sudi
	+njODcGicfOoJBxgWyqEO1HpxXnnhpFgYm/ziS8hRc3W0a5l7EaH3Pdh9wPx0tZPd16eRqw==
X-Received: by 2002:a05:622a:e31a:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e2ab58127mr16847451cf.5.1796299141791;
        Thu, 03 Dec 2026 03:59:01 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e2ab58127mr16847141cf.5.1796299141295;
        Thu, 03 Dec 2026 03:59:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae661b3sm1447819166b.16.2026.12.03.03.58.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 03:59:00 -0800 (PST)
Message-ID: <1e91ce1c-3774-4d47-9792-a483a95413c2@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:58:58 +0100
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] mmc: sdhci-msm: Enable ICE before enabling crypto
 support
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Eric Biggers <ebiggers@kernel.org>
Cc: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-mmc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-crypto@vger.kernel.org
References: <20261022-qcom_ice_pm_enable-v1-0-f7a84086c651@oss.qualcomm.com>
 <20261022-qcom_ice_pm_enable-v1-1-f7a84086c651@oss.qualcomm.com>
 <20261024182904.GD2553@quark>
 <172229a8-a4c5-4103-a38b-e4cce3f18718@oss.qualcomm.com>
 <20261113035858.GD1742@sol>
 <304e72a9-2def-40c0-9314-0b7413e45e17@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <304e72a9-2def-40c0-9314-0b7413e45e17@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: YvhB1-Fgm5O7aJMxJAHVEBy1h-QE1i1Z
X-Proofpoint-GUID: YvhB1-Fgm5O7aJMxJAHVEBy1h-QE1i1Z
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b115986 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=xHN5GHsA1Xz9UORGGKQA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfX/I1TNXtJKklu
 1Xs50JVA+enItVhyHs4CDqSSDICc2u2Tmak9zePihpdgAT5C597RTVWdjFjsJpeYIk8js7ikf6j
 OFkAGnZoHTLxZiZm1BL0THkcviB83eE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfX5XyZM0fdvzJr
 w36s+lNHABBP3RFBp+QUIQA3+3m2qSHysXxsBTcicfcVzSAUxDuqd/oUS8ibpV50VaROXrGjfqj
 IlmUnGZRlKKtj9usTIYTu9/JWPSPHVvVThTa4yk4N2olztXDsjqKskqMVyylrWETg9fnsbWxsKw
 Pgqu+x+vpK6Vo/2GarypNsUzGrgKJdoukifoDyM2G6VXiw1dx1eKTRvK4qIc0yYggQlhUoByel1
 t7mHFkz4TtPg3X9yaMPQVVauRMdAVXuPzqfvtM0mksh6rofYGaBO0wtAAUnBCD0QQ/tOVY/tn9n
 Kes1pKjivY/nkXS0fvngEQOrDd7DiEER+du7I0ggBgPjK+6l6+z5zotXhMEjBc80b2vkZryCYbI
 fTxKQoKJCxQp4odV6OuWMWt+C0KjZuPkyjz13rPNK89edSyGf+6hZSYT4lG+KDqHgWGgalMsVAa
 4vZJcQ/I5hSG/zY1P2Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030047

On 11/16/26 7:57 AM, Kuldeep Singh wrote:
> On 13-11-2026 09:28, Eric Biggers wrote:
>> On Thu, Nov 12, 2026 at 05:00:56PM +0530, Kuldeep Singh wrote:
>>> On 24-10-2026 23:59, Eric Biggers wrote:
>>>> On Thu, Oct 22, 2026 at 03:21:50PM +0530, Kuldeep Singh wrote:
>>>>> Remove ICE enable call from CQE path, since ICE is now enabled
>>>>> during SDHCI crypto initialization only.
>>>
>>> Sorry for delayed response as I was away on vacation for more than
>>> 2weeks and hence couldn't catchup on the thread!!
>>>
>>>>
>>>> This change makes the low-power and "optimization" settings in
>>>> QCOM_ICE_REG_ADVANCED_CONTROL be set only once, during probe.  Is that
>>>> correct?  Those settings never get lost at runtime?
>>>
>>> Yes, the low-power and optimization settings are set once and are
>>> retained over suspend/resume cycle.
>>
>> What about hibernation?  We recently went through this for keyslot
>> reprogramming, and it was established that keyslots need to be
>> reprogrammed after a hibernation image is restored.  See the commit
>> https://git.kernel.org/linus/8b190e9c0b36aac5
>> Doesn't the same apply to qcom_ice_enable()?  If so, this commit breaks
>> ICE upon restoring a hibernation image.
> 
> Ok, I didn't verify hibernation with this change.
> Let me verify and get back with results.

FYI hibernation on qcom is at best a PoC at the moment at the
current ToT

Konrad
