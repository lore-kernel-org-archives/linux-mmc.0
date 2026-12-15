Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341861;
	b=iuuozL6deOpag2BaF8cfERBoSiS0ndatvp6en56SWsEgz08K9+lpWIwRnw2QpekKhJtK
	 fiDPee3JvWrp84bEg0VyMFvJL7eMwyrkh8UoB0chhDEluDmzIk0++Jmb2BqS6vJlB6bf3
	 J4oSfMYunrZNzt1PwPu9aJvTTMLSikC9eIMN/GetVPfbLDAMf5HnIkAAIcTkP6cFUVneq
	 JtqVR/dHci/lJOn8MzzL4wUbZ8kRxkqruO4+rYox16mcZqBUHww+fNsZIeb4nsgw11DJF
	 f7cc+OFZpkBmPK/OzELNP6ZBYCYbz32/DXCEMKk92kPUJOj5hyCoLwgAFs70etRKJaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+eOjIB4bpxmxLbSfLdN98z8BvY8V+Ubz5lt/moXQPSw=;
	b=kXux7KK5yauiuZp03BaAjv6lWvahF/8adv8dICYeeMTBWX6nSnFuLRRUpmPC6lgiTMQu
	 ZbThzOIEcGWIwfLxo3cZnXcX8p+RNOZ7C5/KDkLtg/CCBjYCvg6gpVOogPcR9U5Q2peGQ
	 yQKa/vhnLE9DiUuM5jh0YeGLFT6tNyTKpRewau0ZJrJ0WJAoDtX8BIaW9B6zuLu2LOY6V
	 D2Wm3A/y22LY3Am2TvA7faiqYTQxcS3Rt73kiVplL7wqy3ra8U+1gFFQdKhSpWYAhiBe6
	 h9lPTKFFkFri8y0RMHRueOd2cFZkEa3iJQ5KzPqWJN72RF+EXtTcWZXD+gTPGAqlnsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JupE3IY2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N6EITr73;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE38606A31F
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 13:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE38606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JupE3IY2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N6EITr73
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD25Bg2573090
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 13:37:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+eOjIB4bpxmxLbSfLdN98z8BvY8V+Ubz5lt/moXQPSw=; b=JupE3IY2Uw3TLQBA
	AYPwfhJZVjWL/lGlhCvFefanh36iWcbmunI33p5ZDstsJTgZI6tAtSpeHP1W2ADn
	DJmHU70h4OHm1Vo+1Gni2gST9H/rD+6XmZmlQhV04ezYLv8bVic/+MMwfz8sggvr
	RyoR2pMN6u5tEPFSJkPrnM6JvAtT6CAosKKOPu1IpNqzYVx4oZDgzaHVLAIos/IT
	fly0Zk4UShEZi7lxpnPP2TsK2bf4lbz3wmyDuA7dSMKx4LuwyJo+DJa46sbmJKIL
	SqG7rxppejlN3uhQtnn3yKNMhvRCE4xy5B8jKLV8aoOPPsgT2vipoi1PeAj7F9aB
	+Qwmwg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy425nd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 13:37:40 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f04d6b4736so29711e0c.2
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 05:37:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341859; x=1797946659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+eOjIB4bpxmxLbSfLdN98z8BvY8V+Ubz5lt/moXQPSw=;
        b=N6EITr73JGPmvB71UruZEQELS1zSQTgvnfscykJqdAnE7eGL4ZqkD9h860gh5LoQKP
         SKvlQVn09jNdErDNfYJC39Ld+DR/7CP4qvs+zG8U7hqHUr1YsrBWNNlijy788iaepsfk
         UACEepSJQ9o0Zr1NiFGBOB6X3kg/s0rTfToDufjkIXalXP5ICuJEqJzV759Uvo7dFIwE
         FBNhAH36laNX0UAIlfdWoU8IWWeg6i45oSpuMwgaWW605ZhQc1N3bs27f3I+z4XMnt1C
         0k3tQxiE468Ms1zyHEg8CydHJdJl+wFK3LLCLg8lungo1S3COFPi1mNAWU9qc4dr/g9g
         Uqog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341859; x=1797946659;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+eOjIB4bpxmxLbSfLdN98z8BvY8V+Ubz5lt/moXQPSw=;
        b=kYoco4bJubQSryyYC68fhi4U+CSh6Dlf+TtUfzPstybFcnPcFXfJH4I/U+riTy40ng
         2PTwa8M47J5IvHPzoxihYme5du06NlCQQM7O1kgQaBoJ5ahGWx7GCWoV/soZtjEjiLRJ
         qPrSMxdladqX5EeoJ0GQrimb5ilOHbLkpJwuI1/d/2fAQPxFm3drplRX/1pSlX3YDwVZ
         qF/PD8cqKiAV4X0ha1ycx5OJ29yfR/Bm9BrET+hd1gYr/g5QQWm+4bCA9MXZlqPOB5b3
         0INVwCJTnnurR1+HvnWHf4W6VXrY/S4uTmC0jp/+vsOol0suYr6ljNqken+MGu/0AWr8
         OVwQ==
X-Forwarded-Encrypted: i=1; AL+hErESIsaw5xi5q9DL++nw+C8PHzwhFSDN9KtZKGe0C4SiDmP5xANmlzr8FohArZn5OMsrUXeT8MV2jCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIY/6dMAI/hqmxW+fU5NuQZ5P/hdwZIEPQDZIkIsyBbWEa78Ax
	mmagKgabPW+SqqaqnZ7x+gglsQV8BE6JoLlFy5xwqNBAt7Vhnuom67YIqW257cvZVxQs6rPXYZP
	EHnhi7rl4AUS4ZzgsKtCi/hjyrNVAFRxc+UHOqKONMjTvPWoTr/RrZpQJ7D48bpOJQOFbRT8=
X-Gm-Gg: AZFdTZcrOHLwoglxLBAna2k5tpVjRPm3meYWvYPpsvwowgLDLgWY1vTkDheL/bujOFq
	yPMV+HF7XoiH/kCVYqZcNpa7+Hko2N0tMyXLrYMQf9cQnXu7oof3EFLqAro6oobpGYK3SUYLVbn
	fylHISl2WaEpPooW4dQaajFiSdsqxMjuPtfOSosoUQydCBJ5OH1FjWKj09LKSES5QX0C3gxy8Hy
	612rX8igmnN851nY9zTiT9Oy7G7sRW1og8RxVRaJjfq4wDZ2cz/QNKeengOTecnETqqSeVLVpQX
	mztTWxPQyzemQwQdFlW/wjALR/cGk3w9GseHhX6Sti6Pdbhn3t/dKn8lOGE7JbFA510YRRWWe6V
	9APJXeNTSTxlRuqhEtk+TiFflHO8YXMqoWCWIAOKeWNqiHBBadniDn4QK1ksm9pOvJi8ac8U=
X-Received: by 2002:a05:6102:a1db:20b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dbbf2e1b4bmr535497137.2.1797341859334;
        Tue, 15 Dec 2026 05:37:39 -0800 (PST)
X-Received: by 2002:a05:6102:a1db:20b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dbbf2e1b4bmr535491137.2.1797341858853;
        Tue, 15 Dec 2026 05:37:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b2b8sm485130e87.73.2026.12.15.05.37.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:37:38 -0800 (PST)
Message-ID: <10b1d1d1-60e1-4c84-bed0-b3162418e394@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:37:36 +0100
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
Subject: Re: [PATCH v3 1/2] mmc: sdhci-msm: Disable clocks before dropping the
 performance vote
To: shyckless@gmail.com, ulfh@kernel.org, adrian.hunter@intel.com
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-mmc@vger.kernel.org, andersson@kernel.org
References: <20261215-sdhci-msm-v3-0-f29a635ae302@gmail.com>
 <20261215-sdhci-msm-v3-1-f29a635ae302@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-sdhci-msm-v3-1-f29a635ae302@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b2142a4 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=CLz0VULpiewQhH2b5VAA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: h3-1UuocvxBwXTekoqshHsbEeTM42MPm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX84celA4nMYlX
 1IL0dy9lXAyVwFGyOaAjolagx5yhCVySW8mgQCNvuF+KYFwhFQAPqQ9ULGZrsmcBVTeIk3KL2ah
 c/idXZTn9EeAFsCTDA/LzUMwxeDZ+yx96LbpWXTAioKutNTwXWdr4MZjBxBRGM6h6RDEzi4BLbl
 u0wy3UZ/o2pQySW1t/yfIBlmNZ5UXQO5LxoIwsJjxB9hz70qwlqp29o2iqU5MGgmbETVe4jDllm
 k0URB3YWD71GMIVQR6coY98vlwzFJVTkV2p7z8cfiTBOPpQcTI7TBrj8GUkgajvIfSbQhDgeSXM
 dY9Ih/kW4fGQchByxxq8JV0IcspfATgzAsC6XwZh9+nRdCFouwzuthQfjl/feiUWyvn9ysAWr7W
 Ba/po4537lDXD4PhTrfKqNP0HdM96vqTRILoRO7PVY1Yef/InKLSg5N5POSK4EQcezwMwUAQOfa
 51i0pOfSU7RtjmqgkmQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX02zRbQ6bs0zx
 KF/E1ARCvN4ZfmB9PJfUzKkgw6qZ0LmQPJZd731InWx3EMCuv8ad/6GKLgE/SeM5RgD1x2FTa2A
 v8vXBkLK3313fHi0WkrLKfeg7weyhsI=
X-Proofpoint-GUID: h3-1UuocvxBwXTekoqshHsbEeTM42MPm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150054

On 12/15/26 12:10 PM, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> sdhci_msm_runtime_suspend() calls dev_pm_opp_set_rate(dev, 0) and then
> disables the bulk clocks. Despite its name, dev_pm_opp_set_rate() with a
> rate of 0 does not touch the clock. It only drops the performance vote,
> so the core clock keeps running without the vote until it is disabled.
> 
> Disable the clocks first and then drop the vote. Use
> dev_pm_opp_set_opp(dev, NULL) for that, because it does the same and
> makes clear that only the vote is dropped.
> 
> Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
