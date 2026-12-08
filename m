Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720638;
	b=gZk8fm9ouVJuZGoGM05R7WrGOdn9J+YdkRhWPkgsOQWLq5XTsHZz4hYojHtukL7t9sjo
	 L3hI9Hi7hIoAevZU7YmpVb35OQEoMaUEO5w9zlXXev2nddEJqF8M4ZwepBnd7CErFjgjk
	 XXKJrek5Rp++5O9ZORYqGR+J6UXuT/16JrXWwRt8N+rJb/BjAgnMj9En1WtpHO2PI/0qD
	 +uG3dbyxfSgJB5+fUObg/YzkhL61QX1IidGl19vyx3WKNGpt507eGDqvJHv6qf+dbPXd/
	 3UoDlpyXdmUnbe8BbBZTBholiKjO0Ngb/uHQKpUqIUTRXFMrEyNAZsmLcXo09Io5Sbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=36gFvC8k/1sz/ugj6hBBSkJvD2aI9kEWFD8x2h5UPck=;
	b=JbEweuJ5wEX5vIQPJWxOGOWAoivo74rAJnIrGM/b/+dvao2XDJN2UBJau99NpFBWDZCf
	 AouClKQ1MTE4QQhkgtU3S8iO1T0DRMRi5HvzDBSlcLeI33vI60l4EvhduxoOiP2/mQFg6
	 1Aq7KxGCzl6zJmjlCGWHMx5Rn7HBJhwckNfy3HNoXM9XudeiRlLfPTOJlxSYfp2gCt1+g
	 sR6mYjBUrQ78EmgYyM9axEComSX3g1KKhw1ayf890IZdBGLCrsCCs35eN0qicf0S4RsdH
	 8taz7lwRyisci2MC4xJN2H/uXK7FyiNjJMgztWw7pwvH5L0xRaxiDJ/8Dbnpcq6h0HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dpmrb5s5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VysjXxqU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D971606A333
	for <linux-mmc@vger.kernel.org>; Tue,  8 Dec 2026 09:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D971606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dpmrb5s5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VysjXxqU
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886o2J2871855
	for <linux-mmc@vger.kernel.org>; Tue, 8 Dec 2026 09:03:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	36gFvC8k/1sz/ugj6hBBSkJvD2aI9kEWFD8x2h5UPck=; b=dpmrb5s5NRtxALX3
	s+LD2Mc8fKiiYEDIaJwHrtZqr6mZlgjEiiAY4GU3uT9s+ylFyZ3KKxR9Kq2wibYi
	muKIXJoYkYpnSSIGl0yQ4XXjDgOJSPSEcy/A+VR7I04aPanEn60lGy22AX5LmuVi
	aLpMhsXYazeYaAb80pVw8wLxSRAto1tfzHGTcOn2osWSAeM5SHetm4xnTcX3iACy
	Yk2rz4KUp9Y+5wcPl1GYdThhCNqd2a9kmKkVV5FNNIi/P0uroh9Pufs6X/PAw0sB
	3g+cP1uAw+EEF65XssT5g/hAI7XzTOxL0mgJ0cUD+PcSaRqU2HSdIcPz0HEyTChX
	L1EmXA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n87c0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 08 Dec 2026 09:03:57 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so6427153a91.2
        for <linux-mmc@vger.kernel.org>; Tue, 08 Dec 2026 01:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720636; x=1797325436; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=36gFvC8k/1sz/ugj6hBBSkJvD2aI9kEWFD8x2h5UPck=;
        b=VysjXxqUgHlSFzLpdcW54TSzkODRpUeTVvaTyPYkzvcHmLcPNRRmLXfS3pRC8hQvUC
         8EFI9wbvLJJhbRVFJ+fC/I5o7AYtaqcWQSwFjKEReWawP1fFY0CMN+p5NL8UwupcoKk7
         9m5+XkCAsFLHOpA5kxIVCNB8UI76FQaK08VrQ35GPy0XJLWiVQgITOS+IeqtFqiXJl2A
         UbYuRUF8xkEyygSo8IQOnYCSV4bnsby6PDMqWresgnlQXvXWp08VN8qu15syRAPSc1ay
         GsZVEH26FcYXf8pjE9H3SUgygrdAdFnpJxVHVQ+7CnKGF9HeYVa/p46pR3EsWNaUP6Uc
         pipw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720636; x=1797325436;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=36gFvC8k/1sz/ugj6hBBSkJvD2aI9kEWFD8x2h5UPck=;
        b=BSKTEUPf8TSFxj0JEvHvr057avpQBs0igry93XPLEwRAZrQKPI6/tZUC6fnyrmHmLz
         zJN+GOlafyDCFoiiitl2Dv6ifPI26Sy0gyHfrxLUSZp1EmqZPDcZPspVjcu1Ow9wOyZ6
         pEPFy8QvLTqmM7GcFgASuk98DMMQxC6Uco0S04mIkB1J7gLk6o9eJ08yFSv5xfaY/TT8
         LE1zDUSJryNSPsBhBbeX53c7b3Vz5i4zRThemqM8ishXn4dvfLqpmVn0pzyRYhEfSySA
         8u1hQDGr7x1ofNuXgOTNywGyzDRRRlF309D/OpYfzN/S5I1VGHoTcSWVDYcNNKONSoR+
         5h9g==
X-Forwarded-Encrypted: i=1; AL+hErGe2LomHMtfTlrgAyxJ4QCtU3Ti0edl3yyuk1p8jhia5e2lKUNWarp6CKCUUBp2l53Ci5BulPDEcmw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPStblJRQhehM5LG5t4TYy3AXm9LqufUwXDlZS47XFNagjfhB1
	ksg4CSt0A8iglWoqjSPHUkDviOQit8p0q6P/6LmLunyz7/pmKC2hx36L8/DR13A3DsQC548zAz8
	kf+Qv1Kh9DH3l2EsxOBAdcoSIng7Xq394mo39aOuayZ9+CjFinCwcVI7vK4/cMTI=
X-Gm-Gg: AZFdTZeAvYB/96TuARAM/FKbgrXJvRf9yIMeFDS6yKzC2AdjAL+7KVZiYGSwBNqIlBD
	AoXwEudpGzdNR4+yCAn6dDzlA4dz3tNicjzfoVJEq2DOGA3kKgsCSD8bbQ4nNv0CYQx49qVaXbE
	QtRzYDJg9y1MNVSYwj6P0K++mibC8ChOp75/y1jFz7m8UZcSipJTk3RzASgwvmN/Eq8lyTDvV12
	2EongCaRmqVnqKsOCv8vwDCXRnbLuVNXHL+UWIJ7wrdLYDVAWMS4nDPaNGhIcP4MPcG+yAAemPw
	T/uWg66GeDOiHzvoBQ7neVEEyc245nnHtmFRv2n21WvVrP/CTMqLWh6YNAalUmHpYIBHvChGM+4
	d7zD4LPZu7H6fYWQXXzx2KsQK4zUBwHiMPxXEYzvgJyRS4eoTu5b6scHfcPSPIDVx66Eyovp6TU
	l5/GU=
X-Received: by 2002:a17:90b:3983:b0:3a6:e99b:bbdb with SMTP id 98e67ed59e1d1-3b5e0697d30mr12820053a91.50.1796720636002;
        Tue, 08 Dec 2026 01:03:56 -0800 (PST)
X-Received: by 2002:a17:90b:3983:b0:3a6:e99b:bbdb with SMTP id 98e67ed59e1d1-3b5e0697d30mr12820032a91.50.1796720635568;
        Tue, 08 Dec 2026 01:03:55 -0800 (PST)
Received: from [10.218.31.125] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bda8dfesm3144386a91.9.2026.12.08.01.03.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:03:55 -0800 (PST)
Message-ID: <d7ca4c6b-e829-42bd-abde-78c90e2d1216@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 14:33:48 +0530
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
Subject: Re: [PATCH v3 0/6] ICE: Enable runtime PM support and fixes
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen"
 <mkp@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: AJXYEy4YKsp21kEKA-ip0Vr7Yw84ZUmx
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17c7fd cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=jNo4SiIz331UeuKwWMIA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX0twgpiezfY3T
 VoBbI4zj+vMdsczmLaRDE1DV7N2OrWRlT368uZLmZZbE6Y549CgOLfgiArPOXAt+QYgqEXcLzA6
 WsWDpwowdycHrWMZA8r2hEkGgsv+vkw=
X-Proofpoint-GUID: AJXYEy4YKsp21kEKA-ip0Vr7Yw84ZUmx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX1mZ17IbI44gR
 +3uTa6DULjeoTk2BLVBN5Cb9w2WpNq/WkIeGUJrHeS2Bvcz1yjA7phUEYCJ+xIVLHJzTQURssTS
 zd75bkS22N3HGkOEv7En/dnNUxfoUnW9m4e7KlHclt/eMGu29LKgVZ5Ylxaw5WC+a88hrujMbqw
 hGxeSHHfBKs1+K/og6JNMDMGEfD0LCrzwIzi1hoFY09CUIf/qLGk5jVZVfY4HfJvQL63SjkHyLA
 KfPDQisTusRDAhyQEwLk0wpUGTiD3opS33H1VKu3DWp16tFYq8g9X2xchOadmMs0SpG3TdR5WWN
 O2+UA9pSVI4+4nB33ogHBKwMJtp1s3FI/SoFu/O4W2vuu7/Tgetrk9Q4K5rRaQY/6JnyenW196+
 zql5RXloMQWXp0i8bMg8YGtu/UKnPQLg5hAJtTHnuyeLKsb02HhN3i0tRyOvOxHb/bvjWx4lOR8
 LCnUPkyHHdegG98yhlw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On 03-12-2026 17:52, Kuldeep Singh wrote:
> This series fixes ICE initialization sequence where ICE is modeled as a
> standalone device and referenced by storage controllers through
> qcom,ice.
> 
> Currently, ICE driver enables clocks during probe and keeps them
> prepared after probe completes. This keeps the ICE clock voted and
> hence, any key programming call from blk-crypto succeed even when
> storage driver don't have valid ice instance.
> 
> Add runtime PM for ice and link with storage consumer so that PM core
> will take care of calling ice suspend/resume sequence. Post that there
> will be no consumers of exported ice resume/suspend APIs and hence, drop
> them too.
> 
> While implementing runtime PM on ice, I noticed couple of other issues
> like core clk left enabled on failures of iface clock enablement, and
> require polling to complete hwkm bist tests. Make these fixes along-with
> this series.
> 
> The sequencing bug i noticed in initial versions is fixed with
> device_link_add as ice clocks are necessarily on when storage is runtime
> active.
> 
> =====================
> Merge strategy
> =====================
> There are fixes in storage drivers(sdhci-msm.c and ufs-qcom.c) alongwith
> ice driver so better to merge from soc tree with ACK from relevant
> maintainers.
> 
> Validation:
> - Standard and wrapped keys
> - Hibernation sequence
> 
> Tested on shikra-evk, kodiak rb3-gen2 and sm8750-mtp.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

Hi,

I am noticing ice is becoming difficult to maintain/support 2
implementations i.e legacy and "qcom,ice" standalone.

As per current behavior:
(1): For legacy ice,
1. ice clocks are controlled by storage consumer.
2. With CONFIG_PM=y, storage suspend/resume inherently calls ice
suspend/resume.
3. With CONFIG_PM=n, ice clocks are always enabled.
4. ufs/sdhc ice is part of storage DT node itself and hence, enabled as
per ufs/sdhc enablement status.

(2): For standalone implementation(i.e qcom,ice):
1. ice platform owns the instance and provide to storage consumer on
request(devm_of_qcom_ice_get)
2. With CONFIG_PM=y, storage consumer controls ice suspend/resume.
3. With CONFIG_PM=n, ice clocks are always on after probe
4. For UFS only board and sdhc_ice being enabled default, keeps sdhc_ice
clocks always on after probe too running into power compliance failures.

Introducing runtime PM in ice for standalone(2.4 mainly) in this series
is breaking legacy implementation(check sashiko comments) and keeping
two implementations for ice and *managing* them is becoming a burden.

I see 2 options to fix 2.4(which is imposing the major challenge):
1. Selectively enable qcom_ice instance for ufs/sdhc in board dts rather
than making ice default available for both storages.
2. Drop legacy implementation and adapt qcom,ice implementation in DT
and keep driver changes to support legacy ice for backward compatibility.

1 in above is quick to implement and was already proposed here too[1]
but suggestion was to keep ice enable default and disable clocks after
probe.

To achieve 2 in above, it's one time effort to migrate existing legacy
ice DT users to standalone implementation but will make life easier and
have same implementation for all the ice consumers.
If not missing any caveat considering backward compatibility(old dtb +
new kernel, new kernel+new dtb), then I'd prefer option 2 otherwise
option 1 is straightforward.

Any thoughts?

[1]
https://lore.kernel.org/linux-arm-msm/20260629-ice_emmc_support-v8-0-1a26e1717b85@oss.qualcomm.com/

-- 
Regards
Kuldeep

