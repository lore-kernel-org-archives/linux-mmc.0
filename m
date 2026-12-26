Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313962;
	b=LoF439wnjhTGwngjeWsKClij8XMcNqIb7t9pZZqoo78NABVcsFz8zHYlRJxHP0IHNJss
	 PZyC09IaVTtqBJYhP35gh5gcrQm9TTziXb3fhs4JdrpKGfM7T9xd18OBeePH9ff7wsh0l
	 TPMx4CbqlEs+xbEI0H04OO5VH1AmK8NKbHX/UefgavCAsZfYm4DrY8mNgk+ssX2/oyuqL
	 69OpcITfbefqWgEcodfNcwDs577FFz6GjPszxN2izjW1nreKg4B5xgYKoLomSrmmMXVav
	 NRTezfCgPf6f2eJ18or29m7BQ0C1xf/9kG8q1k8ofQjewlI7B04Dnb130NR0wr3MdRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313962;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MnWzttLsMJQDRCQuqBGhiSw6AFqSYV9yfR/0d/Z+uU0=;
	b=1YYaZzXkUUccaUO9NYg+NxL1D45jM3ApuqZTtkpCTjyWjqNZniLM6ewOXjf+KhidlKg3
	 a80oHv9z0E8IA+zAQutK1MhqXpsQd/oFXuGnamSh0KKON5/CNXdf3vAtHfudfAVFhjKPv
	 j12SkLTExI542ws2lnL4e622cYQKyjvGTB745tseyc9t/vDl5SJg58NSkWAw9oytTV54m
	 FyViJLhkflj8WJ9ZYUn662MIi/I8sqZtgGipkf4CsZuFWhdTlQQWpyD440cvr4goYfS2L
	 EX4KPyCRpWmEklSw3RRbKHNhG5pZnRDTEcJCvN3t0YLmdQKi4qLVfjYpSf4xZ5pJpHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bo8ifxbP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EduaRsp+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE80E606A31A
	for <linux-mmc@vger.kernel.org>; Sat, 26 Dec 2026 19:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE80E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bo8ifxbP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EduaRsp+
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQGu5LW2541839
	for <linux-mmc@vger.kernel.org>; Sat, 26 Dec 2026 19:39:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MnWzttLsMJQDRCQuqBGhiSw6AFqSYV9yfR/0d/Z+uU0=; b=Bo8ifxbPltTqVm7P
	wKYomXFmd0p1AiuMRMZK7FXIT6WjEq/HRjdpM6faxvJRuqpaXDsVvVZ22HV0R54F
	KRDBxdrYNcywqmzn2MC8348NZuQh9wYg/bcEsdSyC05n7/iJeKoYkjK0efMNpvYi
	Vn6gxWb9C1RcELjS4tFOFHHZFYdmcqdNPiCOt6skkLXQnJGXluEYPiF+pc1lh4HG
	y3dOUEvsUcBM13290BJbwXjf1EIn5bka05RxjDhIPW6tJ6HkR/KonVpCPRuwJ0Sd
	j7zP16ZaWbBk35leByE8HM1DYeZYej5UHoVd8BayHuldbgDqBm6Xm1kwFEdP5VRG
	3vwRZA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrhc4g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Sat, 26 Dec 2026 19:39:21 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f51aeea895so58140965ad.3
        for <linux-mmc@vger.kernel.org>; Sat, 26 Dec 2026 11:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798313961; x=1798918761; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MnWzttLsMJQDRCQuqBGhiSw6AFqSYV9yfR/0d/Z+uU0=;
        b=EduaRsp+Ye+lQd92637BICQsV44AyaLmzEayYMjbvzeNpKXdQ/ECGCZDOhRYM781dM
         0TSCi6O97aVEc8QBPWwSyW3LH0jlCbk6O1UhHmLELmpfpeYht0ACduL2sbdv4wc32Ge8
         gGvrhNT0fFfFnFpj48qRvNs5lm4BF13UK2t9Kcct6S4JcjT/3QOzEXRNuvAMtk2gj+4u
         Q6d4higjcmC90bX4/d87UTwhX9O6Wt4KmdvTjLHJWWLf0WmzqEqVzbSkm9qyal6d40VB
         TRm2vyDPEfpmTjja2yp91W1iHXpXBWOMYnwnwkHLa47kAvzBBrhG3b6+hoCSFOg+LfJz
         /EoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313961; x=1798918761;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MnWzttLsMJQDRCQuqBGhiSw6AFqSYV9yfR/0d/Z+uU0=;
        b=o2F6Gihrvou5+ruYiN5OLAThnlK+O8CCuWKDljWbV5o/7jPiu7/jOJsY1cjNlxH3Y+
         uc1Jn6xjGqTMWCmmeiE61FY2JOfaL+9Y/olQ1aFRBR4NnSuXzvIEl6S9ohI/T4+byjpB
         vv3F+jU7dxvX63L3RQzTxQMEyt8KoUWzFQSDPxLiu7gdWIq0lW6w+6pCnR+UROraeqrK
         /diQgfmWgbCGXpanKNQqpudCkJhtNkYUjSEQwg7Mp8w2plQZDg/QnCBWtzKngHqTtzi4
         LjtHicBlefAH2PhwE5LgXFqmGZpU/4Z4V9sS2s+67aORtICHgHBMVvrokZd1BgMO7pHS
         VebA==
X-Forwarded-Encrypted: i=1; AL+hErG8/mW/gJJ80Pmn3aQa+Ky2wsH8vhbq8KUC+HCoxwATFy06TTPZKeUZsqW4AH6SR9unJUvtHzf0dGs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7OnXURPNLLJfoekyWeIVPx/I7xKIF1nuPr4shZMs63NveDhq1
	H41dBBqepJxmZNaHSUQ/9WCvMj0C0Pd1FiOszZXkU5h226FcL1CYafgf3ncoZ6dJoF/u0VTOXyC
	rREZz0a1gRjfNF6AlfaBjtYBWwH34DDhK4yiVsud2YjtGt6k8YtMpXWqI73jrp64=
X-Gm-Gg: AZFdTZdqUrC4mIIh/wT0Tec9kGElaM0V33azDqxyP5IaRZhoQkczSlVIctnJj3cNlSu
	D0UDqgazR2ruX/DdP/Z14dWY3Fhzf1YTF8l30QQGSIMppj+QnosuZFldkFgBajnOW3uTZLBhn0k
	YBu30wy1csXGQdZvA/SdaFUrTnahpvnI8ULb/DARmoVJbRVNw8wsTk3hxzEIBf7J9ylccdEjLNz
	tzZcGHFU+p5Q4F+a7yVpYPKX0k7X3E8J1JfhEXE6+b1z6AXlzfAG0jOWWwanHQJocfJ9gNSDF7u
	HamTq7Hj1jHqAVtnE2ZaQHhgRhAGuUyiMKh2Y5Qyr2ei6ew/KikBLv3TN/uQ1sCrSjoGX7wriI/
	tEMhPvadbygF+8C4APCXI1sxzOlX7ajizoZgG+CJeQhvunHJt+uufH5FyyPqGrLAv4nIKdK16Wv
	0IaXe8mN9g7r5JCA77zTQ=
X-Received: by 2002:a17:902:cec9:b0:2f7:649d:2aa7 with SMTP id d9443c01a7336-2f77238f317mr148221395ad.53.1798313960793;
        Sat, 26 Dec 2026 11:39:20 -0800 (PST)
X-Received: by 2002:a17:902:cec9:b0:2f7:649d:2aa7 with SMTP id d9443c01a7336-2f77238f317mr148221315ad.53.1798313960378;
        Sat, 26 Dec 2026 11:39:20 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm73418445ad.47.2026.12.26.11.39.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:39:20 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 01:08:53 +0530
Subject: [PATCH v7 5/5] arm64: dts: qcom: qdu1000: Add sdhc dll-presets
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-sdhci_dll_presets-v7-5-d1dce62f3ddd@oss.qualcomm.com>
References: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
In-Reply-To: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798313931; l=881;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=5T9U11HIeU4JUelNgN0OpUd5LxSuRWkQffOdNvxHIOc=;
 b=mxTN+DZeXbiAFM1lvwMdjwA3MyayvTvwWO2BOjgEAtbq8LWNjgHEKiDQXnVcVR2/UiamBISaX
 hVBP96JH8sbBgw+40jmhsVgHprap11RblJq+L4bdAjCfRA1dgeIwE/w
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b3017e9 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=LY8UskAvO7GVwCLl8fAA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: zZBteJAKqNwoTUtxUBPNDH8q4O6TaD6k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfX0Kfxnm2Loz+f
 Qe8LFv3d1fw0u8NqhXx+Y9TrjeXkiAtOUhjT6nlpPZLPCNFMHfxsM3dn/3jquL/ok1lysV0Bx+z
 FL4Fegn4iQiwbvLC6hycuNxMblVTKkg=
X-Proofpoint-ORIG-GUID: zZBteJAKqNwoTUtxUBPNDH8q4O6TaD6k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfXyVEKSd9fxF5p
 yn8KtlO4LzhkbX8lFO97fwlDxZYWjXb7cRe73h8KNtgFosLd2DoloV6RTO4i5WIcPk3QYBRDddv
 fycIwPgWeAvHryvBNHUNMeamDtspXGBJdLJZAtl6CuLaUz42uPpiBs0EEUnD+KiUK3q360XQ1wv
 d5sEDrSRh9R66Gkd4l7elPsKj9tT1Px0niTKHgqxWR3Vgrl3FocdzlnznJXY07bn3GuWOYOrV4Z
 LusqUG6IEcZi7LOTWEetX8GQ7Ic+G/I9jOzIw8WXDqdCdDCMPhGKDorWWcB3jT2KHFGvvrFaVqj
 zoR75lLJlqCRGQrOJM/SSMUJZDipYxIR0FDVD+6NOHkhZpdZj6J0y//rqNERffbecqCGpSrongX
 S3DsUWurexqc4UFaOQ4jqkSrgX8URFJGgm5Us4fHBrcF68ZkWfHJ6zmIXOHObLbDy51D7FgeCkJ
 bGAL3n8phkVHsN9qAjA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260078

From: Ram Prakash Gupta <quic_rampraka@quicinc.com>

Add sdhc dll-presets for qdu1000 target.

Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Co-developed-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qdu1000.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qdu1000.dtsi b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
index 30a18360ef2a..38c557bd2754 100644
--- a/arch/arm64/boot/dts/qcom/qdu1000.dtsi
+++ b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
@@ -913,8 +913,8 @@ sdhc: mmc@8804000 {
 
 			bus-width = <8>;
 
-			qcom,dll-config = <0x0007642c>;
-			qcom,ddr-config = <0x80040868>;
+			qcom,dll-presets = <0x000f64ec 0x0 0x01 0x2c010800 0x80040868>,
+					   <0x0007642c 0x0 0x10 0x2c010800 0x80040868>;
 
 			status = "disabled";
 

-- 
2.34.1

