Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265074;
	b=hM/ZTgZtQyPemIvmQepvSAugVroeerL5MZ7ZRIgCj6+0XVwvU5wkCuoHJSJVbH+XMSRo
	 m7Tx5T4RsGf/uW+HBH4MO8B7aDYhodnzCVve5//AXWVxeJGjkW7W+uHoPsxXKndvvxqqR
	 ulRzV1CErhnON3+fAdsPa148q4xQsjZ2fawxP1W6W9Mb/Xq9y4a0KEmRFteMnOPjqswpk
	 1KGgqIV+fO6roBp4nD9Pq3u7cTSzV4aMU/6+mCDKjliln/ac9doKxrsdeyUUa0WgVSOTd
	 FHlOaPmFhtj1jgOSw1vUgDXj5dFGiBORx/h4APeV7P/ccM9RE7O1Ik8X9YbbgrtubRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265074;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=;
	b=q0SwRm+GgT7sL9/Vfxw0TwcdrGHP1decZAhqVgVsSLyH99zLehvNSfmofDsLjbWDV7XF
	 Y7p2VlXGBwSOksT2SENJ5nYM7sxhwv+c0mp2KPO+eSmJNrDeVM8XeVREwoVt+SXpIhqu4
	 HKI5btLnYucei0M/hC5n3dZtvmLIiMzgF659yFuzYlJdUix1cG4YPxYzOtWuJk5ahvTkD
	 R+VRD8aooAL+kmzn6Xg+H5o7lJHYWFzWOf5AbJUEC4Z6fc6DrHa288JxfYoT97igkBtzM
	 8vocbQM2HQbXjoikEiEkgjobhJOJRBWBMli6UWMmSPNqMEK5OjLJvK4rJ1FKR7wOpFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJYwYUw5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NxbrmVPn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E3E606A32D
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E3E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJYwYUw5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NxbrmVPn
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAvOC1464889
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=; b=IJYwYUw540k0pVnm
	oIJBxcR5LYvFnjFob+Qcy45B66FsqxtC2mOIYv1qNeiRrGhx4eQ0Wy1AmWdTVxWw
	pEDi389dsNwe2kZBztvfUwnF95ricI/liOjsvqtLGZGDcT0ceY4KmDWmAOH0ECbc
	QU6QcoVuhWtJTep39rWN9k/qJhYeyxnxGgxUEuSyCrK88Z2/rzRlNA6prb7DBHs4
	9aBSvv68U9KeX0NyY8+wBBb/54VSzzAlMXQdqw13vut9jj1ZvClc0BAinjgnIBMb
	0dNThXQpO1b8XWkBeq2fdzC5VuJRJBqBAznkXBupoBFQpi0PkfuhL8md0IqEgL7B
	oiz6eQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxphteu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:51 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f033dc37cfso5371355ad.0
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 08:17:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265071; cv=none;
        d=google.com; s=arc-20260327;
        b=fe2kB7NWrHkO3/bdJ6oBCgbl2HRqiX2B6GQ8q7uSM0FYa0vzJ1fZLZ2tJi47ML5roc
         INEfuTXkobQprMMNdMdNrQHh8tS+EP8oTIXIWt0FzP4o+TjGLiQL7OOH526dZNzawnLf
         S9uyn7RbhjjgG5EBoTrKVWOeSSJi7bkEPsK0X4Ysx4YmEOvh+y2BRhXYSMHzN3cREzku
         1O+RkbZ8896D+zoOXyCfg8N2fs/72G5cNcGL1FpUs09cABCC29V80uOZYJ9O3ocLVoiA
         DtZmvSAvk5IQMlPfRxhHBuAHseRaStkC9LfgSTHIJpp0thiWMXYVpZuhCdOgsY7dVcfa
         IrQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=;
        fh=VYuDK/7MPKNc3wxQEZy1NLWqGgIdOwZ5Em0fvmDyFP0=;
        b=KGHimwcjcaWwhwzLp4mpWq9uanFGui4rZ1hSo98jhx5Oem94qSj/3X/jrP7/KKdRba
         1rood4qti1lGrlCfObfdVhyqCalY2wqnwxSuRjfP3rBIFpoVmbDkIfpPyNiyfr6NqphX
         GqlzRg5WZszX8AZJ3ElbNAk44Kc29/wzgV8wxKCN5d7zl+YBmJums7iho24f760XNL4A
         aCIjOjUUAqhyNKcGKdT13IeSzgNYVx5Hh16ag8+Gn2LJKr6kSjiK4KSBsUg+09MmlsnJ
         Zv9imtQH+0MDJPSnIZ7n7SQTjC0DoCL1R4A/u6EJ+kYOoIP+tj034c+AzHAy+nUWfBGu
         JpaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265071; x=1797869871; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=;
        b=NxbrmVPnrIbsv8s9Tf3IiugurLHNhRtmeqg0T45SlrZPQ0ThG6s6+InFR4/UN4xuo8
         0jNolFSI9iVn4CY8wb6vorXC7DH7NaZOPVOeWsxZlLxf0v3PPbHcLjl+IjRny2ic7prp
         zhACULLSaH0Su4b/yp18PIx0bxs2Fas4s/npNlFaVXkdvQNDJ8kEMqtPP2D0LMH8zbAd
         3Y+JM6gkwKA0pLXEkr3uimZ7svhNcQx4+swo4UC0IYNCQ1rlqAmHxkV5zYSd9mRfYDjK
         RGx4OP6Ny7ZDrTn8q01ijc5LuFyV6G5Vm5wyuMpKV91Fum2OnSccXH4sS062ep9QSI2d
         Ezdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265071; x=1797869871;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=;
        b=LL0GHu03urNFm7Jub40wtmAqOKWaMPg3JcBSv52Vb6yNEDvFY/fBTrV4aNsMMuqB9i
         4Xx2JPfpSL7z/HHnGgAPlGN0nVqG4Y7fTt3kITTwDwj3PLv4566LyR/Qy2huoRdzhg/+
         gbPQy8tq4l9PzSG61Nd0TPp7eYcDEed/xqYJmTUgUIqD5J7FwL6Y91k6ugDv/oTD4WBk
         2Royl6HgMH4mUH8iHOhkBhqVodBUq9ErNfdKkjdOBT/vOxrdKvZHTGIbaiGMhpSGhwC2
         +2tuAv/8eR9IFtCZBC7AQy7DJRQs86YxtZsCZMm1t6CchBvfDwJrzx55MQiKuDY6Zaz9
         TrtQ==
X-Forwarded-Encrypted: i=1; AL+hErGm9oZzTLSlzGDiG2LnC4XlupjV7y4tlb0tvjp7tnLpBDLiuPt6K2G5jxLVHs3dFZuRDPqcs1bJgt4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGk5yYtqcoScg9+EjHnxheNwh0AaLsKELajFrpKUG2eSdzKfri/
	772VgUnxR+eJIvLwBV1u6JuTEfZt7r0MungvAVX6jz/Ao+0CHgbJeJDzNB+5CNH6pz63RFNEoVI
	CGJIoYQMvdgcHAQz0YokXHqkhLbx43VPwClaYH5u3bEtpO/X2B+KLASObIOn6xZr8j9Rs4JjHsX
	PEL0y8VAi1TFfkpgoLTm+SPTAlE+kLVgFId/4Qfw==
X-Gm-Gg: AZFdTZdyFK+zG4kjd5uTtNdBR5nnAJOW/tp6nEkZzR1dcUYLR/zkoK+RfP6McjiDuWf
	VpRU4+TQ7C6QYkNwjS6tycbgQv/GnWfOAqDLIYr4QAhgCt1R8FJap27/Krqv5GoPqouu6XCDBXq
	YthuFqpcEFzKDnxaE2W9H6GZSatawfjecsVT3b06XRDZ4q82L/o7SIHWqLcbfxayhklLZd
X-Received: by 2002:a17:902:e94e:b0:2f1:95c8:a70c with SMTP id d9443c01a7336-2f49f519268mr54055375ad.17.1797265070728;
        Mon, 14 Dec 2026 08:17:50 -0800 (PST)
X-Received: by 2002:a17:902:e94e:b0:2f1:95c8:a70c with SMTP id
 d9443c01a7336-2f49f519268mr54055045ad.17.1797265070255; Mon, 14 Dec 2026
 08:17:50 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-07-k3-sdhci-dts-v2-0-a069659ba025@kernel.org>
In-Reply-To: <20261125-07-k3-sdhci-dts-v2-0-a069659ba025@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:38 +0100
X-Gm-Features: Aa3M54pjT2shMlVV2I9A9q3GcFPibFfU1Rh9F_1RGyZaZCBKoACxKJEUozYoZMM
Message-ID: <CAPx+jO81et-Mz7pOQor0MDKDEDQqLzkFHQooHDhZU_PHtqFpyQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] mmc: spacemit: Introduce tx delay DT property
To: Yixun Lan <dlan@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Long Wan <long.wan@linux.spacemit.com>, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
        spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
        Conor Dooley <conor.dooley@microchip.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXxA2jXiFebP/X
 8WbdN2SYodAK8TACSiI7cG6WvhujFNCeahSqK8tlZkrp/zl1lrZ0WZL3pjnR1mO3ankYPcPyXn9
 ogSO6rs3r7y5a+foF3RpXDBK5PqAAbdVrnQhXQ50oUgnU7YeqvHOcL2shjvrcOtp4pjpGd3nxxg
 7gvbqVpUS1TVmjKOZ+SZammsYjpYdIIPs7QwuYD0rsb2tTaDzDyRS78CfmtMIpR/lMCY5ABmewT
 pFCpiiiEiA9lUoh5wc8BEpXyVXynbZ8e9ckoBauQV7x3goeuxF1sRLIUIrwL4nvF0RPzUMTphch
 /7peWilv3w9DugPwtbEuVXvFApfQV1UAAE/oofiey0uxqhU7Qvfg38lgO5KdGVQC14/vlMLcYoc
 /jSFC0Fqxamqg7Ph1Is0HPBIR7oPDDlaKlTs2VwAKCvlO0gKy/qXXQw4tjebnFGaJitT2yRrEV2
 qrPRq1ctniXv/Nth2lA==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b2016af cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=bC-a23v3AAAA:8 a=VwQbUJbxAAAA:8
 a=3A7IWNpJ4ZjO_9sgaSIA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: N3Bz5M2TZzoQZbfRj8FEvVU0fjFrsCFZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX946GgBdYb2A4
 EdXT+1SYdP7tdXPiaGefk0IjUjKvUEjsuvT2yHRwful8uEyftIs7EbrBA6AqGtefDQP8SP5e+ZM
 gNykJ8PFO3E8DEWj2NnqXsDn9nYjkoY=
X-Proofpoint-GUID: N3Bz5M2TZzoQZbfRj8FEvVU0fjFrsCFZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140064

On Thu, Nov 26, 2026 at 12:04=E2=80=AFAM Yixun Lan <dlan@kernel.org> wrote:
>
> In this series, we try to introduce a tx delay property for SpacemiT
> SDHCI driver, which used to configure the step count of TX delay line,
> it is needed due to varous hardware layout has different tuning settings.
>
> Signed-off-by: Yixun Lan <dlan@kernel.org>
> ---
> Changes in v2:
> - drop the idea of introducing a vendor clock-frequency property
> - use type of uint8 for tx delay property, and adjust code accordingly
> - collect ACK tag
> - Link to v1: https://patch.msgid.link/20260902-07-k3-sdhci-dts-v1-0-4e79=
09cf4233@kernel.org
>
> ---
> Long Wan (2):
>       dt-bindings: mmc: spacemit,sdhci: Add tx delay property
>       mmc: sdhci-of-k1: Add TX tuning parameter
>
>  .../devicetree/bindings/mmc/spacemit,sdhci.yaml     |  9 +++++++++
>  drivers/mmc/host/sdhci-of-k1.c                      | 21 +++++++++++++++=
++++--
>  2 files changed, 28 insertions(+), 2 deletions(-)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20260901-07-k3-sdhci-dts-579b17b1e205
>
> Best regards,
> --
> Yixun Lan <dlan@kernel.org>
>

The series applied for next, thanks!

Kind regards
Uffe
