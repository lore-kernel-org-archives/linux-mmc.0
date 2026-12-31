Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720531;
	b=mLG4qITrLsmh7PN9Y4Jm+rTqe5TRHv+Mm+Mer6OyC5E3l1tiaOv6JYQaP7PF3OJ5f6FK
	 ifNOjyQCurxDUPKfcCx8Iida22weRMxTgCVQwx5V8JjVdrhfxukJg4YoC4PlqPP+TkMDH
	 lhGghiaDlFRy9/W6ksGt2udxkZnzIhPrJainpjCTayeTUoU8wUeTRcfIFt2Nhlj6nDNAJ
	 CM7OQNx/0oxkVg5rBDa98FSNp6MAO5UF7uHhVlpvqjbvXB+ebSb3kvyVXCixNRnJgjc6B
	 /nV7bOqjx2DV7+5ACVe1y/3B+KmRK3ItZtnM3uuBswWOYm1GrY0/+bduGTkWq9tsaSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720531;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=quA7dBZaI0sd6loHBKUQF37lrrstjrowNiGTC4OPv3A=;
	b=nSMBkCZ3ahyguv2Pfg7AwUw7iKX+WS+X8ptX5AApvUPWF7lAHrusOb9M1wrwaqHC9/gR
	 MJO/581Wx5yc4xk3hazwqc4SW+Urg8qVC6SWwA/z2/orkI2FPKjHQmCT3Rj6YXBpbPgIk
	 Cmh9TkthV5LbocI2dZAq2kTlOnswWbR2GO61LCscowcJnUxmOGqdh06+96eB4Imdz+apL
	 xI2dfAeSYyN0zPeOldqRC95gLIikLl+LjaUAR1VbrNfQ1q93XQcL2hItjai2ajPnGQuuS
	 G9ekI+ulS+AzKc5mvD9AowGyxAogrN3rrEkTz5+tJt6NgoomZIjlddG6F/opQo8nqwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="MAap0I/h";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TFYL8/bW";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 257DD606A683
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 12:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 257DD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MAap0I/h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFYL8/bW
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVBsiCQ1083084
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 12:35:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	quA7dBZaI0sd6loHBKUQF37lrrstjrowNiGTC4OPv3A=; b=MAap0I/hgnHsrILW
	skmWzLIlR4GuFwJZoE8SmboA8JpEtQ0YZ6VKnf+btV7WuG6/qNnCfpoX5oREeFCo
	7EtfyqefHnND5r1WGQmnsSo/pp8+F+BpXv1g91CuB3NpsJTIEb5T2NOD6wmKEVP9
	zTCirxEvcLXB4UctL6QfuyOb5Fbd769xx2ka1DGJ/y0pcMcDGv6EMeQye0xPp2ky
	iD1qi3+eyCTaQvY2YDxteMZj+WXTaR+xvwozxpO2EaJrIqsokXCvhEVsw45TKHyX
	CL32/GxEVx+ZiPgrCmvmVr+eR6WtgZB0MqUMT3uQSgoBNKUy0Z94gDt6OOKx7M7B
	+MDT5Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwpkf0270-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 12:35:29 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bcb14c6035so2325439a91.0
        for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 04:35:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798720528; x=1799325328; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quA7dBZaI0sd6loHBKUQF37lrrstjrowNiGTC4OPv3A=;
        b=TFYL8/bWm4jl+3k/8Tn9pcqMm09kQA0Fly3bV/kp8umxGvjo0WJsMTQjEzwAZQs1fW
         EEYYjmarlyyy0D2j22ItS644gTtVKp7GHR7H3nsed9ohcW7aAVTUz52Gd+IRczaBLKj1
         TBtQLXFJuDdi6XNaMFHEBzkhh6KHt7ouXNKFNUVpMEpO0rjh+clumsWm/Canv1VYfM/3
         /iu3E5oPeBJ8D3hVF8pW2PdlXFfvAzESNgW5XW1PWJuas4ukO8BFnmgxErbhebuYeLjc
         pG8FPyAwVrAHP78Kb++1DJlJiZWo5wa9GEyFlvAH/5QJeQEAZyAGiqo6FO6Yk1Jr9L6K
         BUKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720528; x=1799325328;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quA7dBZaI0sd6loHBKUQF37lrrstjrowNiGTC4OPv3A=;
        b=AhbGj6c3AouEUtoPXjztt2FmIU53dDdrqjckiYpZO09kYwFasUDfFPaNsnyAY1g4cy
         tWxu/X46VUvtgDZqF5NxOJ3dLVlVu3VyKnMZjVxuMAd9UeG/ZJRMODylSxfBv3+wouWH
         tf9XG2GcN4yT+pfXcC23p3R7TwmuSJOp0cs+25Q7uOHfyQyZbaxzDLm3+Y8/trmAbrlw
         8a1DRbXpa2C/esyWa7dcapx99DnN83lWp2hgh2uMAWJSVffWI79W9KYyXmGFuF5kmP+d
         OjxqAMr/q6EJKB3cBtXMrXBuwWbwEEfOa8tX/TV8i7J+xHUFSfg7mwx4DPs4thP1WmrB
         CZSQ==
X-Forwarded-Encrypted: i=1; AL+hErFqdH84Qkh30MRnMkvPxvZMg1HFFLuTUBb5JcPynCvG149LN2DUenxVh8S5dBt0okEuZgiVuKe6wvc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5zyzsykcJ+KkqseDWb3BsWQNI3F10zX9O9ifBv5mfuQ6XmYQG
	TC4T9Z9zPSPoJVoDVvfqOO+TrIIBswT1rUwlAKJZCk694imN4z1wOPFyrpJtafx0aWTFR4X6Xb6
	1habZ7rXHWqwF0G74jyV7r/k8pHvtTk/mT3AKPKl+mxuPI4Bvq+/VVywKk9ccTCM=
X-Gm-Gg: AZFdTZdVib0A05p+Vg2n/fkTckosbHfhItApxLwBOK7fhOukNAV80/bUDkhwu9Obh3X
	+7QJ/NV544KF6xguMGRhaoU2wFPMT5Sa5OObI7XBOoDDfAS0wc+HhBZhUOO+g+pvY+TDAQN2F22
	sO2GVxsGWjQAqQg1LJaqFrREXAspMhmHepVEtJd7S1j5KTJoKMCEd+b5gmpko2selctxmAi82W0
	04s4djJTaHab5s8VB/Uw5vH+7Lz0eM2Zbz6TxUkg44wqAVSOdrKdEu51s2SjrRyu+Pb8rYo4XSK
	YyM7BAnWIJvsI/C8QzQobDEIBAAy8MhSzJKtsccWjBEHq5FqMm7AHL8h6j42aE32d7/jFjHwblT
	UwCAw670cAdArNwem0sWqqMdJJUNFwPiE2AnzJes6ycpfvzNqjYm8oM63v2dXNLzJjdkPgXj6kZ
	2XQMnPiBiDO6/DgkvHwh8=
X-Received: by 2002:a17:90a:149:b0:3bb:f479:e26a with SMTP id 98e67ed59e1d1-3bbf479e3b1mr13879511a91.11.1798720527978;
        Thu, 31 Dec 2026 04:35:27 -0800 (PST)
X-Received: by 2002:a17:90a:149:b0:3bb:f479:e26a with SMTP id 98e67ed59e1d1-3bbf479e3b1mr13879494a91.11.1798720527442;
        Thu, 31 Dec 2026 04:35:27 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm27129217b3a.22.2026.12.31.04.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:35:27 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 18:05:09 +0530
Subject: [PATCH v8 2/4] mmc: sdhci-msm: Add core_major, minor to msm_host
 structure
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
Message-Id: <20261231-sdhci_dll_presets-v8-2-e74ed06bbc97@oss.qualcomm.com>
References: <20261231-sdhci_dll_presets-v8-0-e74ed06bbc97@oss.qualcomm.com>
In-Reply-To: <20261231-sdhci_dll_presets-v8-0-e74ed06bbc97@oss.qualcomm.com>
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
        Sachin Gupta <quic_sachgupt@quicinc.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798720512; l=1350;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=kafvyW0Yuh7TNPPu2tXORrR0yxm515nGGKzp/WQlmIE=;
 b=ZT0rPqkd517nbMaTOk5OPqfVeRLpIof+02+oBWJcfUjHtbGvbfErnE+KWr5kSV7Kd6xBPnbzX
 wIewe793wbkA+dB2qEN8lmH7CeI6eJpg40/ihF5oI+OfPQoDeRJkFZQ
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Proofpoint-ORIG-GUID: ytPMxuaY6CA6tQD_KqlEXmv1918KmiFf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0OSBTYWx0ZWRfX2nDbR+AvPD02
 xwNiAgrLBsFddKkAzQ086M1ShakWkxPt6nhdjSq3DwwBsaQgYUhMmgKCaKbQgp/X9caEFzLwuKp
 32cnYUyC/WOcevz39gMtHCs///D0jTmABWVwhwkpCib0icYXGvGrXvMj0V/XRBzKW6CngTrD+nW
 ohsKjGi63XQxBk8VSGD0wqu+afqkSPqxBbBVJMe6YMAted4s1ZP8+5xxZ6hfEz8M9QqGOHQbmyy
 6fAjnWwj/4J6Zdv9jgK8rjBzNmlj08kPsBUXpk9wgzgHsgDDwN1XQ2vGZMWt8ye4dkVFDuo5Gfu
 gK0emlmkKVZ1yG3bu169n40Lko9HguqRVmnFoArY6QuTht/NgVQ/4Eu5p9JPhEe9fFbIGa7G8/l
 s91nlpIHyRFhJPV7Ug4pPpwby4TDaMjze5LbwYQnOUy9lyvb8G6VudAIfjYOW3dGN/xBlopHTqD
 a4QtqN/ON7p/3UIDbEQ==
X-Authority-Analysis: v=2.4 cv=Nc5zRGD4 c=1 sm=1 tr=0 ts=6b364c11 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=PK7NwhktG5IhTMEw4kUA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: ytPMxuaY6CA6tQD_KqlEXmv1918KmiFf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0OSBTYWx0ZWRfX8oKntB8ZS0rJ
 pVMNmxLmRWFqdGw4ULiaVQ/51QNmOk+hSQRHCHJ1JJvoKy16fuWq/Lg12KiJQHP8Uwj46DefGx8
 e2zCACD/7f7+6n5Vfva49Q1WmixlI7E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 spamscore=0 phishscore=0 clxscore=1011 suspectscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310049

From: Sachin Gupta <quic_sachgupt@quicinc.com>

Add the core_major and core_minor variables to
the msm_host structure, allowing these variables to be
accessed more easily throughout the msm_host context.
This update is necessary for an upcoming follow-up patch.

Signed-off-by: Sachin Gupta <quic_sachgupt@quicinc.com>
Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 drivers/mmc/host/sdhci-msm.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index d4957d41760b..364786d95661 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -294,6 +294,8 @@ struct sdhci_msm_host {
 	bool tuning_done;
 	bool calibration_done;
 	u8 saved_tuning_phase;
+	u8 core_major;
+	u16 core_minor;
 	bool use_cdclp533;
 	u32 curr_pwr_state;
 	u32 curr_io_level;
@@ -2811,6 +2813,10 @@ static int sdhci_msm_probe(struct platform_device *pdev)
 	core_major = (core_version & CORE_VERSION_MAJOR_MASK) >>
 		      CORE_VERSION_MAJOR_SHIFT;
 	core_minor = core_version & CORE_VERSION_MINOR_MASK;
+
+	msm_host->core_major = core_major;
+	msm_host->core_minor = core_minor;
+
 	dev_dbg(&pdev->dev, "MCI Version: 0x%08x, major: 0x%04x, minor: 0x%02x\n",
 		core_version, core_major, core_minor);
 

-- 
2.34.1

