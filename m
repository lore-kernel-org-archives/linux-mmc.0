Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261150;
	b=JLIllQimCVDwYyijjS6ygm+1txHKyOWkgyjdSNzhpNHZ8nujTRZSBxlDUElfJXncf00Q
	 HJrNB1aZKpNMgeBsers6rDzXVQg2U1RXffhPJ1yaC5JsjOkEaX0vhhSW8QaYDMAo5v/NV
	 CZWHvvnvTQxPzAof3C0tjzbu2zFRYF35jupREcttJ9NCcu7Av660i+OwbstZ8lES3XYlb
	 BukVJk16Lzvp06FcJrvvt+L1K996cDnzwEcrxZNB5s9ikogorCynfI+skq/8s/i9Yez8y
	 Yf4J/WFRfc1QnxJC3by8xs/XgteEiz7dVuSQCqMc7bFHrrbLQJILEQ4Ws0a2aPYfhZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261150;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6/38p5Ax8aszB7ZMH8rrTHeO8AV3QKgT8BEdUJTQ/Fc=;
	b=bY2ivSGfnDwPCSRBFQW6BDbPNUTt+CFSEg/DGtWpLhGVuKdLhevfAS/j13eE5qjMYG8L
	 USkNxPaRH8tOJCZkqCJJzm8O246FMFjFIPVEnh8rTFtpq9T59dQD3LZ+8o5sXTz98rnU8
	 5Uv8BybVzt0pGQ6q8ViCrROzk2zAYc7VbE4EYbgbg0+A7RuroKPyGhm0kwplY/ZXJyCzF
	 7ZszWDU/m45B+tIgQgDEwckB/JKoQd46QsyvdrQ0evOJTmoCIVTU17RKJrXJ5fECmA29Y
	 nBnIBc6WqlY5fCYVD0QnkLCjKb/2+08Gy/1bdvndncThTqwtS+QL7WWX3kcE6c7XxQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h2aWqwKU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H90vWSJ5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F4C606A32C
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 15:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F4C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h2aWqwKU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H90vWSJ5
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjvUT3637151
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 15:12:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6/38p5Ax8aszB7ZMH8rrTHeO8AV3QKgT8BEdUJTQ/Fc=; b=h2aWqwKUM2G2rvgT
	+SdgR4fmEyFwsJUQEFpxgVayJw2x4HeRVjmlg3A1E0zyi6u5hmxJobmmE/kLjMHe
	QSCgtSJw/eN2Z2YPxVt8EifqLaCmDFnT9inVyn9enMUM2tGogkNgvxpuEvbFw8Xr
	Y0Mxt3PRIt3EUp41YewVdYewdNU48pk4SLG7Kh17A/EPiHkYsAt1ZXycimcNvFOD
	/F3GXutQw6+D9E21I9u9t9VBVWGAkhFDvxTys5UhZ88ufTPMPWZNYgDntc2pewTQ
	QdUyY+dX5zNEN8Uy733OWWrtDikMXbrtZqWFYAVhPSpmSmRGxgvGjnxT667iBWk2
	0F68bA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd99d39-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 15:12:28 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94ca150e6f0so10709085a.1
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 07:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261148; x=1797865948; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6/38p5Ax8aszB7ZMH8rrTHeO8AV3QKgT8BEdUJTQ/Fc=;
        b=H90vWSJ5N3bM57ZGz3VsKWYs3G9gq6F2Jrg3hIOpu3WSnADTpHkFUrZt0srBWwIN7v
         zzwocLX2uBEN0dXXE5naB8R1Nk7uD8k32wd9N4YD07g5kvdOvSwJYPLMqr8iWuByYG+A
         XXVfpbxJ09He/ZJZrnGhwWMLQsN8/TdMHgqiXL1snAT2b1L/EVt7a6k1HuvG6ic5ccMK
         wuEymhHwFZFWYJiQM7ZDx+kYVKxqY3+pCNdAngd2yqrqpP38WaiWDka7NqicohXkxok+
         AxzQFqrkVJHOuzpUqSVkDhc88Fi3psojBRpWXHr+eW6xrq+LJkYr0T+qHOvrBxesDqZ2
         U8DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261148; x=1797865948;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6/38p5Ax8aszB7ZMH8rrTHeO8AV3QKgT8BEdUJTQ/Fc=;
        b=1IFkuYOcDcI3Pi2YNWAblMkrhuVMTpVw+2pL08HdvxYWS3pUJP+yT70FdGChaNXCkJ
         G6igN9J9UGSvKVQnJnc5AfQKApZfL+iIwLQ3lvOLujc/qBXbA9q9WgAVaVT48udTjPA1
         YpevjChIxZIXA7nW+ywfLa8MuV0eAti6OgwAzkTuNhBVgINnCn/kAyLOTx/H6Y6Nakvd
         uzzs4FPlII83WIzEump+Ug83J4a5BM5989jw4ILyshSKjzNmS6f9QpoP1dGddHbG5DZw
         UQyVWSAmdFLWslr11IMZlEvJ14R3dFfCT65OMGKcCYxIQTETFCN6rA8uKsr8s/afmhUk
         OZOw==
X-Forwarded-Encrypted: i=1; AL+hErGOELftmf9iix/tkut5MkFE68EzsnwjbuVVtcbEUVGEhOXTo1mZU6omOR7IOkBfiUDbVej32RzuXhE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ab1wUZcAsMQ2E26KZzj65FajVJqBRH9/YQb8kxzv1H0fmpYpP
	Ma9YBV8mfrWYPn+5fqUxhUayp7P773FEHDvso3oa1AtSd+E69Ohrw1ZaqCBxeeXey4xXcwySAzb
	eWhawaQWswl2QA/Nc5lDTJWpAkMwUogUwCCuYBI7SrY6q4hE6npfS1cGnepoAloPwCMHwdG4=
X-Gm-Gg: AZFdTZdKt/3Q9MM22XpDbNYHxN/pnnBwmyTYPAhJqDvcf9/wUChFVnLiHd/i3z2rkKz
	fSYoibaXn2GvXzRO+VlnG45mbNUS4ZKI7hPMJiiu4G1thMO5EEffeLuuChSENeVDKk4Mvwne9pj
	g12McD9lheCNyiGuvawePZwaFqi7ZHVdf6PlDQSxK1w4vaQWdZF+bPd3neRpHPEM51sPCZZ3BJF
	yXPcQFt2myROBPm0D+xJsJhJOuS0vXGyT+CwkYCxpZjT4gA2e8HBt+F546/PrDin5nOlwedapab
	4MnAUTAF4Tg+qsa+bKvLzm3i9W9UaGrda/MxPUxAKlL/eHqtueKNEwPgWfE8WtzzDOko3hSo0Pg
	q1O/pdSyYiJHfowFB0iLPhdBHPR15Gs/18DTN+yUKL8ztsvXK7QY9ZcJgZiJyJDn1RdOtcJ4=
X-Received: by 2002:a05:620a:538a:20b0:949:436e:45f1 with SMTP id af79cd13be357-94af840e730mr1334685085a.0.1797261147699;
        Mon, 14 Dec 2026 07:12:27 -0800 (PST)
X-Received: by 2002:a05:620a:538a:20b0:949:436e:45f1 with SMTP id af79cd13be357-94af840e730mr1334681285a.0.1797261147154;
        Mon, 14 Dec 2026 07:12:27 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0fa309sm2304249a12.31.2026.12.14.07.12.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:12:25 -0800 (PST)
Message-ID: <baad6ebb-6bc1-4d15-809d-680ddde9ce93@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:12:22 +0100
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
Subject: Re: [PATCH v2] mmc: sdhci-msm: Disable clocks when runtime resume
 fails
To: Suyuan Wang <shyckless@gmail.com>, ulfh@kernel.org,
        adrian.hunter@intel.com
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261127163447.238-1-shyckless@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127163447.238-1-shyckless@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b20075c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=SK9qz8axB9l6T8HXXM4A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: nNVoZ8OghynW-zbVcfl0tSBNCiaAkME3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX+yRa4AksTAft
 cT2VAky5/SWijggtiEYsgIh+ORociACJn5kOSXZlaso4di9h4u17S/tLNC4Yak1NF7m8Y96+RF4
 PGRX979eDEGyAD2MJeW/BBRvaBLvZZulyszd42suks1qR/lIPmyo5tbpDUbHeuE9KsUitCuh+2k
 bOPUJvWwFD2Wxvce02FOrTrx5ycnxMp7G48find8DgvHZ4cHPqPhpXG1XaVgtk5AM0NEAXCf16i
 6CbpXCshjexL3CFasD1TTsjrTRJ/B2R1BkyoIGKVGmzGQrt6Q+C68XxsOlwE+aOE0UsxdvrddVD
 bvutNL/pnVaht+r60eK1lBzDvHqYaIvhiHWJyte6vgCOZdDKmVp6wOSqDUaBqo3GqwRjrtv41FZ
 1T2S0PPX/V3jZ1P+mHFUmgM+yOFV2K2hmwKOYBo7bcOWOKxpstkcv2qLgZZG2j0EePeMoq4HBF7
 jXB3KYF5H2f0KixZ5gQ==
X-Proofpoint-ORIG-GUID: nNVoZ8OghynW-zbVcfl0tSBNCiaAkME3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX9o0dcRbhdsu0
 Y3LdjG4+ruyT2GwsRH3H+P6hIydPlVdA42bNDkGh6hTiFaVnsaZk2qtkQoGNQi5i5szj6fsEQA+
 qqXIhyNxIn7IPlk/rdFNbGa+20J6YMo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140060

On 11/27/26 5:34 PM, Suyuan Wang wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> sdhci_msm_runtime_resume() enables the bulk clocks first. If restoring
> the SDR DLL config or resuming the ICE fails after the clocks have been
> enabled, the callback returns the error without undoing the clock
> enable. On the ICE error path the OPP performance vote also stays in
> place.
> 
> The PM core then keeps the device in the suspended state, so
> sdhci_msm_runtime_suspend() does not run and nothing drops the vote or
> disables the clocks.
> 
> On both error paths, disable the clocks first and only then drop the
> performance vote with dev_pm_opp_set_opp(dev, NULL), so the clocks are
> never left running after the vote is gone. On the DLL error path the
> vote has not been taken again yet; the OPP core returns early in that
> case, so dropping it there is harmless.
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: 21f1e2d457ce ("mmc: sdhci-msm: Re-initialize DLL if MCLK is gated dynamically")
> Fixes: c93767cf64eb ("mmc: sdhci-msm: add Inline Crypto Engine support")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---

Sashiko has a number of concerns

Konrad
