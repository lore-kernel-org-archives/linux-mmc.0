Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720541;
	b=15vlxkn/J0uVbJ7vZDG95fXNiCK0rmo8yWLRd9TzyfmQ78BFZdt5xws5u93HFuQGffeK
	 RTtfJOOfjhVOr6EPoNSW6P74dMcWX5uXDlOAeu1Hor8TUaplSCbg/qM4V5Oj2omaNdpbn
	 I+T/A+G2izDkBbBW/6rhQhpROlI+OIM5PBJSHnznwCKE3CPdNVoGePLAgsEJFTfiIdwSb
	 LIMF3r7P11TZWPLH8RnjVjaNKu2/P9K+9kQcdc8u2iqh67eZu2OYE81sAmAmokh8WiQcZ
	 GqByMGmFZ6x2dHWJjIHP7QdAeUaQDBCyaxjxU9xTEHyD4g1wDz63054n8dpD3dIjr/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720541;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pQlOFqllhqIYbrNrL40wDDfovv9iniov00xvKllqLSY=;
	b=QdfmKxk2SE7xVsiCb13csflMrNcqBDnmp41gemRnYbMdOLAzq6roEHfh9DsncV2DmQSG
	 NugV13clIX1ZDtZ9gw1M+gV9hAE3BEDlHy1n2sqtOCMj3/81dT5h2xfKWrk3LJnCYHcui
	 tvF5aM1b+klfrwpd8pJxEF8KXypMaJzqpXkyo87XPhBDHsTV0ZzRyVjznvVSrGqm3eYrG
	 1yv3ZrEhYMp7qvwc3oOAuQ+Mvsw1QcpixjHF9hT/vEoBs/Npj+bsrC0risvP0ecaMuJc6
	 OsetNCLw7xMc3xJMl3vHqFcbgKNRRBB3VnW30dWKtgdYI0c+fZfJPFyE4mk65ILe/0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GGg01nOJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hgNP8n3g;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9336F606A68A
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 12:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9336F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GGg01nOJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hgNP8n3g
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVBsi9R1083076
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 12:35:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pQlOFqllhqIYbrNrL40wDDfovv9iniov00xvKllqLSY=; b=GGg01nOJyG4Ckf1m
	RSPqoQrwQIu10RTemr47nelbI4qsZWGjhhtDP3O0h8vZcbdoLpaCSKBF47OrDLdO
	Lt2QEuJkq2Sjx7wK1a06ITjXKpeDiOlBrJKti4O21SNoBt9dMVp/+2ZBoteq/bqt
	03wbcPUZldb+6W7etvHIhRoQCaGzDIc5n/dV1vPOL3efKa89uj/rFm3FOl9rru4f
	W4b1KETkZGJSeUqwM6+Db8ksPIJruxgK1xNeHyjP6fOtEHYzXGdsfvctLAvuCvuR
	6mSY8U94sPaOWT9DdkDsO/4wSzu7OQdUbbIEp1E1Td0ZDiVxQIlWbxEtqQ3s3iQg
	+SJSAQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwpkf027q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 12:35:39 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f13f7adbaeso6942592b3a.0
        for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 04:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798720538; x=1799325338; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQlOFqllhqIYbrNrL40wDDfovv9iniov00xvKllqLSY=;
        b=hgNP8n3gKmcqkRnP9Z+sRepe5TXQJDSGrh5dxRVWr0EifPgudBYjpQLN1K6e18Y++T
         eSZtez910qzq7TuSsxzmNPiLzqMeFuM7u1kx1gmynpeRe8HSf/v8vbKufLEPJ3AxJW2O
         742pKirG+tJoe+5BxJlRZtHIbWXrSua3CLIjEezswOUKCvMh/Iaqln0GAZtMe2YUzEfD
         8sSo9Q+1A+zMcV8aeVF30EhJedcpdUsrGzG5wjgmRnbAAr9pD84WJxmv6O80p+zVC4GO
         Pv8whAvZ3nMK7YRAJMvJwo5nF63jD9xqZ+1mPsFqg6w+ZXPq0P30H68sEPIVGNWrDNks
         os4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720538; x=1799325338;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pQlOFqllhqIYbrNrL40wDDfovv9iniov00xvKllqLSY=;
        b=yl75pxk1UmDVLymDyezd10xiKJn1QxnOTv1rtPp2dWS5MvhqMF6qwUq+VkTtXQmbhY
         hhHl6FHqH4RexdrSILzvkJHH8nw+j56MXfjgFhEebwyn6MV4ANOEaW2jnyp0yFJNxEHm
         sScVs56385XgcJGwN8BphgRePSZcsBAX5RVI8v8dNtLWzYcDZarpuQ72REG//6NxBdxA
         fOBzqySqqKDPFo2WYjZ7Es13DLnIOZrKciG4b56CH90hL26UFv5Qc3JXz5qO5vN8Z8MU
         IOJmUL1hMpm6DziI1OuQLIVjyjBTOlrZnD+QohTASypxNc8KgwK62JbphFms/Jyl02Vs
         u+fw==
X-Forwarded-Encrypted: i=1; AL+hErH23trecWc9Teh5c1gut+fsN+Vbnv++zjqGq5WuReApx1BzHq2rqXFUcN4DNs39ELGke+iOVXZDiIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIMdfyg28BPGbRI5N/OHQHIe+FlCRkeubTdVIChx4BThNh+yfg
	2XdQ/9x0ZRNvE5xJLOKvtAkA40lgZy0AQBIrAgE7veczlZxEyrJjgnWCO1yH+f2dj+RTCbCsi7Q
	io5jRtjttFddldTqQ6NzDzyIAzcgH7o5Pfbb9rX1//OGbNx3J7Js7582B7EqH3Ls=
X-Gm-Gg: AZFdTZfHF/biGeTpzD5yLKvHicyyT7wwz/wazB6Oe4OZeaCH28haLrBaTmyz2ABklo7
	hviMoN6P3TBJB7NS/vHkBLGT6IiGFOAL7BB9YDjRHt7XbEzrSiyaRqqESXOeXc5XaPXx6MjbG03
	DBUTi2h7OzXNRHNVjnOZ5Mw+YBmvXGs1z/mNfrtuCn7Y3TK8DK6jRh5+tf1SX0AY7j+V0g8e76Z
	bq9KOwhSqkHy58ZZCobprnIpzdsE4l13WRfMNV761MHLO/R7NGKs2kt9N+X7CCbzun/YTleUSNk
	RuU1GEKwbMpgscq4+ERF6H4BZkrTgzsOfCv0rn0bqhj99jEpgZUrjZ9j6QCYhfu6M1ozOtf2CcZ
	M5+NKrIr7vsNzinlsBe4eJ3wiccYyqw0v7Y1kNsrm/mj1XgioKtPxIb5PYV+aOt/4maCkoB0QvQ
	6m6xmuwy3i3C3Ii1Kmp6w=
X-Received: by 2002:a05:6a00:2c89:b0:8f2:331a:b228 with SMTP id d2e1a72fcca58-8f274ba6f4amr22946659b3a.4.1798720538190;
        Thu, 31 Dec 2026 04:35:38 -0800 (PST)
X-Received: by 2002:a05:6a00:2c89:b0:8f2:331a:b228 with SMTP id d2e1a72fcca58-8f274ba6f4amr22946631b3a.4.1798720537591;
        Thu, 31 Dec 2026 04:35:37 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm27129217b3a.22.2026.12.31.04.35.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:35:37 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 18:05:11 +0530
Subject: [PATCH v8 4/4] mmc: sdhci-msm: Rectify DLL programming sequence
 for SDCC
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
Message-Id: <20261231-sdhci_dll_presets-v8-4-e74ed06bbc97@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798720512; l=14181;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=UiwLjyxBsvbeD/XFklIMyqQ+5X/ARCuH9psK9VgCQJE=;
 b=wfJHn+17F+KfkKU7c7dDdz12YZl9kQu+3zA1Ta+JKv6Y7ZJuL7EkJzrv65Xkfyzyn3YlHAo/M
 urK3mVxy1SfCby4SekhPdEYPqOShvGtCOuONiiWi/CNAzRYRA4b0xrd
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Proofpoint-ORIG-GUID: IAnweZFDHH67YCluq58bjOWlHjKxn3wi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0OSBTYWx0ZWRfX0ahlB8r2AyCD
 tRlK31VTL1BD0yBLhNvtgYv16kjGxssgyzF0gPH3eZ+/bpwkVOBGiYKaoGfB8LgIDWs+MqlfYDy
 /L4iUk5yADckMBcKA0yAmcGL9/h1xOv6MxgbTomVrOZg5mfk+/qaX54AS2DyPgb/eWJEJvoMhcY
 rggshv+GAxweOcanwquM2hG8ZkXushbHK+QWU5CZbhbDeoUfvQOh+HBiPS4gQKs2qGoMLbnhi4r
 lP4WiYbttluVhcem9RXDIwQxM/SQKhIx315eU2KsV0POMJy8L5Q0vbAIyUEAVKs8967y1P6erLq
 qd/A0rJZWskIb8Cc4d2pZbOt4b+sHsPvowy9Q3q5GlSZUhBWN/2o0gtUvpdn7x14xT2QLsm5ys7
 k67t2K/7yzz0q/nKFy1zzOzUSdBIiJs9hLpWrk6n4P/fuatRymu1/RSgGKHKO+WUtJYkjv1+dvn
 U0X31uXZ/HH1F+UD1Hw==
X-Authority-Analysis: v=2.4 cv=Nc5zRGD4 c=1 sm=1 tr=0 ts=6b364c1b cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=HS7sszAxIRTcexaQfmEA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: IAnweZFDHH67YCluq58bjOWlHjKxn3wi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0OSBTYWx0ZWRfX6nrWz+JNJb6o
 DVOBXUQCq45NRHTVkWiVSG02HjqQqZh1h7S+6kW5HG6SxpqiMm2yewdfp6DvL8jbjtWl8nSOFPO
 +MFwbAy/YxgXQxlLWx4LUoKY8HLbTtY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 spamscore=0 phishscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310049

SDHC instances with the newer (artanis) DLL need a different DLL
programming sequence than the one implemented in msm_init_cm_dll(). In
addition to DLL_CONFIG and DDR_CONFIG, the DLL_CONFIG_3 and
DLL_USER_CTRL registers have to be programmed, and all of them need
board and instance specific values that differ between HS400 and HS200
modes. With the existing sequence, data sampling on such instances is
not optimal and CRC errors are seen during data transfers in HS400 and
HS200 modes:

  mmc0: cqhci: error IRQ status: 0x00000000 cmd error -84 data error 0

This is not specific to a single SoC. The artanis DLL is used by the
SDC2 (SD card) instance on SM8650 and SM8750, and by the SDC1 instance
on other SoCs where it is supported, and all future targets with the
artanis DLL have to use this sequence. QDU1000 is the first target that
is enabled with it.

Add the DLL programming sequence from the latest hardware programming
guide and use it, with the per-mode presets parsed from the
qcom,dll-presets property, on hosts that have the artanis DLL. The
reference clock for the DLL_CONFIG_2 MCLK frequency is taken from the XO
clock, as done in msm_init_cm_dll(). Hosts without the property keep
using msm_init_cm_dll(), so existing targets are not affected.

The DLL is kept in reset and powered down while the DLL_CONFIG preset is
loaded, and its output is enabled only after the DLL has been running
for 8000 input clock cycles. While tuning for HS400, which is done in
HS200 timing, the HS400 preset is used so that the tuned phase matches
the DLL configuration used in HS400 mode.

Co-developed-by: Sachin Gupta <quic_sachgupt@quicinc.com>
Signed-off-by: Sachin Gupta <quic_sachgupt@quicinc.com>
Co-developed-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 drivers/mmc/host/sdhci-msm.c | 237 ++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 223 insertions(+), 14 deletions(-)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index 3e7bca263516..4755cd111001 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -28,6 +28,7 @@
 #define CORE_VERSION_MAJOR_SHIFT	28
 #define CORE_VERSION_MAJOR_MASK		(0xf << CORE_VERSION_MAJOR_SHIFT)
 #define CORE_VERSION_MINOR_MASK		0xff
+#define SDHCI_MSM_MIN_V_7FF		0x6e
 
 #define CORE_MCI_GENERICS		0x70
 #define SWITCHABLE_SIGNALING_VOLTAGE	BIT(29)
@@ -119,7 +120,7 @@
 #define CORE_PWRSAVE_DLL	BIT(3)
 
 #define DDR_CONFIG_POR_VAL	0x80040873
-
+#define DLL_CONFIG_3_POR_VAL	0x10
 
 #define INVALID_TUNING_PHASE	-1
 #define SDHCI_MSM_MIN_CLOCK	400000
@@ -325,6 +326,12 @@ struct sdhci_msm_host {
 	bool vqmmc_enabled;
 	bool non_cqe_ice_init_done;
 	bool artanis_dll;
+	bool hs400_tuning;	/* HS400 tuning (in HS200 timing) in progress */
+};
+
+enum mode {
+	HS400_DLL_PRESET, // equivalent to SDR104 mode for DLL.
+	HS200_DLL_PRESET, // equivalent to SDR50 mode for DLL.
 };
 
 static const struct sdhci_msm_offset *sdhci_priv_msm_offset(struct sdhci_host *host)
@@ -813,6 +820,184 @@ static int msm_init_cm_dll(struct sdhci_host *host)
 	return 0;
 }
 
+/* Initialize the DLL (Programmable Delay Line) */
+static int sdhci_msm_dll_init(struct sdhci_host *host, enum mode index)
+{
+	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
+	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
+	const struct sdhci_msm_offset *msm_offset = msm_host->offset;
+	struct mmc_host *mmc = host->mmc;
+	u32 ddr_cfg_offset, core_vendor_spec, config;
+	void __iomem *ioaddr = host->ioaddr;
+	unsigned long flags, dll_clock, xo_clk = 0;
+	int rc = 0;
+	u32 dll_lock;
+
+	if (msm_host->use_14lpp_dll_reset && !IS_ERR_OR_NULL(msm_host->xo_clk))
+		xo_clk = clk_get_rate(msm_host->xo_clk);
+
+	dll_clock = host->mmc->actual_clock;
+	spin_lock_irqsave(&host->lock, flags);
+
+	core_vendor_spec = readl_relaxed(ioaddr + msm_offset->core_vendor_spec);
+
+	/*
+	 * Always disable PWRSAVE during the DLL power
+	 * up regardless of its current setting.
+	 */
+	core_vendor_spec &= ~CORE_CLK_PWRSAVE;
+	writel_relaxed(core_vendor_spec, ioaddr + msm_offset->core_vendor_spec);
+
+	if (msm_host->use_14lpp_dll_reset) {
+		/* Disable CK_OUT */
+		config = readl_relaxed(ioaddr + msm_offset->core_dll_config);
+		config &= ~CORE_CK_OUT_EN;
+		writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
+
+		/* Disable the DLL clock */
+		config = readl_relaxed(ioaddr + msm_offset->core_dll_config_2);
+		config |= CORE_DLL_CLOCK_DISABLE;
+		writel_relaxed(config, ioaddr + msm_offset->core_dll_config_2);
+	}
+
+	/*
+	 * Write 1 to DLL_RST bit of DLL_CONFIG register
+	 * and Write 1 to DLL_PDN bit of DLL_CONFIG register.
+	 */
+	config = readl_relaxed(ioaddr + msm_offset->core_dll_config);
+	config |= (CORE_DLL_RST | CORE_DLL_PDN);
+	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
+
+	/*
+	 * Configure DLL_CONFIG_3 and USER_CTRL
+	 * (Only applicable for 7FF projects).
+	 */
+	if (msm_host->core_minor >= SDHCI_MSM_MIN_V_7FF) {
+		writel_relaxed(msm_host->dll[index].dll_config_3,
+			       ioaddr + msm_offset->core_dll_config_3);
+		writel_relaxed(msm_host->dll[index].dll_usr_ctl,
+			       ioaddr + msm_offset->core_dll_usr_ctl);
+	}
+
+	/*
+	 * Set DDR_CONFIG since step 7 is setting TEST_CTRL that can be skipped.
+	 */
+	ddr_cfg_offset = msm_host->updated_ddr_cfg ? msm_offset->core_ddr_config
+					: msm_offset->core_ddr_config_old;
+
+	config = msm_host->dll[index].ddr_config;
+	writel_relaxed(config, ioaddr + ddr_cfg_offset);
+
+	/* Set DLL_CONFIG_2 */
+	if (msm_host->use_14lpp_dll_reset && !IS_ERR_OR_NULL(msm_host->xo_clk)) {
+		u32 mclk_freq;
+		int cycle_cnt;
+
+		cycle_cnt = readl_relaxed(ioaddr +
+				msm_offset->core_dll_config_2)
+				& CORE_FLL_CYCLE_CNT ? 8 : 4;
+
+		mclk_freq = DIV_ROUND_CLOSEST_ULL(dll_clock * cycle_cnt, xo_clk);
+
+		if (dll_clock < 100000000) {
+			dev_err(mmc_dev(mmc), "Non standard clk freq =%lu\n",
+				dll_clock);
+			rc = -EINVAL;
+			goto out;
+		}
+
+		config = readl_relaxed(ioaddr + msm_offset->core_dll_config_2);
+		config = (config & ~GENMASK(17, 10)) |
+				FIELD_PREP(GENMASK(17, 10), mclk_freq);
+		writel_relaxed(config, ioaddr + msm_offset->core_dll_config_2);
+
+		/* wait for 5us before enabling DLL clock */
+		udelay(5);
+	}
+
+	/*
+	 * Program the DLL_CONFIG preset while keeping the DLL in reset and
+	 * power down. Keep CK_OUT_EN cleared; it is set only after the DLL
+	 * has been running for 8000 input clock cycles.
+	 */
+	config = msm_host->dll[index].dll_config & ~CORE_CK_OUT_EN;
+	config |= CORE_DLL_RST | CORE_DLL_PDN;
+	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
+
+	/* Wait for 52us */
+	spin_unlock_irqrestore(&host->lock, flags);
+	usleep_range(60, 70);
+	spin_lock_irqsave(&host->lock, flags);
+
+	/*
+	 * Write 0 to DLL_RST bit of DLL_CONFIG register
+	 * and Write 0 to DLL_PDN bit of DLL_CONFIG register.
+	 */
+	config &= ~CORE_DLL_RST;
+	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
+
+	config &= ~CORE_DLL_PDN;
+	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
+	/* Write 1 to DLL_RST bit of DLL_CONFIG register */
+	config |= CORE_DLL_RST;
+	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
+
+	/* Write 0 to DLL_RST bit of DLL_CONFIG register */
+	config &= ~CORE_DLL_RST;
+	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
+
+	/* Set CORE_DLL_CLOCK_DISABLE to 0 */
+	if (msm_host->use_14lpp_dll_reset) {
+		config = readl_relaxed(ioaddr + msm_offset->core_dll_config_2);
+		config &= ~CORE_DLL_CLOCK_DISABLE;
+		writel_relaxed(config, ioaddr + msm_offset->core_dll_config_2);
+	}
+
+	/* Set DLL_EN bit to 1. */
+	config = readl_relaxed(ioaddr + msm_offset->core_dll_config);
+	config |= CORE_DLL_EN;
+	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
+
+	/*
+	 * Wait for 8000 input clock. Here we calculate the
+	 * delay from fixed clock freq 192MHz, which turns out 42us.
+	 */
+	spin_unlock_irqrestore(&host->lock, flags);
+	usleep_range(50, 60);
+	spin_lock_irqsave(&host->lock, flags);
+
+	/* Set CK_OUT_EN bit to 1. */
+	config |= CORE_CK_OUT_EN;
+	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
+
+	/*
+	 * Wait until DLL_LOCK bit of DLL_STATUS register becomes '1'.
+	 * The poll sleeps, so drop the lock while waiting.
+	 */
+	spin_unlock_irqrestore(&host->lock, flags);
+	rc = readl_relaxed_poll_timeout(ioaddr +
+					msm_offset->core_dll_status,
+					dll_lock,
+					dll_lock & CORE_DLL_LOCK,
+					10,
+					100);
+	if (rc)
+		dev_err(mmc_dev(mmc), "Unable to get DLL_LOCK, dll_status: 0x%08x\n",
+			dll_lock);
+	spin_lock_irqsave(&host->lock, flags);
+
+out:
+	if (core_vendor_spec & CORE_CLK_PWRSAVE) {
+		/* Reenable PWRSAVE as needed */
+		config = readl_relaxed(ioaddr + msm_offset->core_vendor_spec);
+		config |= CORE_CLK_PWRSAVE;
+		writel_relaxed(config, ioaddr + msm_offset->core_vendor_spec);
+	}
+
+	spin_unlock_irqrestore(&host->lock, flags);
+	return rc;
+}
+
 static void msm_hc_select_default(struct sdhci_host *host)
 {
 	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
@@ -935,6 +1120,22 @@ static void sdhci_msm_hc_select_mode(struct sdhci_host *host)
 		msm_hc_select_default(host);
 }
 
+static int sdhci_msm_initialize_dll(struct sdhci_host *host)
+{
+	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
+	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
+
+	if (!msm_host->artanis_dll)
+		return msm_init_cm_dll(host);
+
+	if (host->mmc->ios.timing == MMC_TIMING_UHS_SDR104 ||
+	    host->mmc->ios.timing == MMC_TIMING_MMC_HS400 ||
+	    msm_host->hs400_tuning)
+		return sdhci_msm_dll_init(host, HS400_DLL_PRESET);
+
+	return sdhci_msm_dll_init(host, HS200_DLL_PRESET);
+}
+
 static int sdhci_msm_cdclp533_calibration(struct sdhci_host *host)
 {
 	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
@@ -950,7 +1151,7 @@ static int sdhci_msm_cdclp533_calibration(struct sdhci_host *host)
 	 * Retuning in HS400 (DDR mode) will fail, just reset the
 	 * tuning block and restore the saved tuning phase.
 	 */
-	ret = msm_init_cm_dll(host);
+	ret = sdhci_msm_initialize_dll(host);
 	if (ret)
 		goto out;
 
@@ -1038,7 +1239,7 @@ static int sdhci_msm_cdclp533_calibration(struct sdhci_host *host)
 	return ret;
 }
 
-static int sdhci_msm_cm_dll_sdc4_calibration(struct sdhci_host *host)
+static int sdhci_msm_cm_dll_sdc4_calibration(struct sdhci_host *host, enum mode index)
 {
 	struct mmc_host *mmc = host->mmc;
 	u32 dll_status, config, ddr_cfg_offset;
@@ -1061,7 +1262,11 @@ static int sdhci_msm_cm_dll_sdc4_calibration(struct sdhci_host *host)
 		ddr_cfg_offset = msm_offset->core_ddr_config;
 	else
 		ddr_cfg_offset = msm_offset->core_ddr_config_old;
-	writel_relaxed(msm_host->ddr_config, host->ioaddr + ddr_cfg_offset);
+
+	if (msm_host->artanis_dll)
+		writel_relaxed(msm_host->dll[index].ddr_config, host->ioaddr + ddr_cfg_offset);
+	else
+		writel_relaxed(msm_host->ddr_config, host->ioaddr + ddr_cfg_offset);
 
 	if (mmc->ios.enhanced_strobe) {
 		config = readl_relaxed(host->ioaddr +
@@ -1130,7 +1335,8 @@ static int sdhci_msm_hs400_dll_calibration(struct sdhci_host *host)
 	 * Retuning in HS400 (DDR mode) will fail, just reset the
 	 * tuning block and restore the saved tuning phase.
 	 */
-	ret = msm_init_cm_dll(host);
+	ret = sdhci_msm_initialize_dll(host);
+
 	if (ret)
 		goto out;
 
@@ -1150,7 +1356,7 @@ static int sdhci_msm_hs400_dll_calibration(struct sdhci_host *host)
 	if (msm_host->use_cdclp533)
 		ret = sdhci_msm_cdclp533_calibration(host);
 	else
-		ret = sdhci_msm_cm_dll_sdc4_calibration(host);
+		ret = sdhci_msm_cm_dll_sdc4_calibration(host, HS400_DLL_PRESET);
 out:
 	pr_debug("%s: %s: Exit, ret %d\n", mmc_hostname(host->mmc),
 		 __func__, ret);
@@ -1193,7 +1399,8 @@ static int sdhci_msm_restore_sdr_dll_config(struct sdhci_host *host)
 		return 0;
 
 	/* Reset the tuning block */
-	ret = msm_init_cm_dll(host);
+	ret = sdhci_msm_initialize_dll(host);
+
 	if (ret)
 		return ret;
 
@@ -1264,6 +1471,7 @@ static int sdhci_msm_execute_tuning(struct mmc_host *mmc, u32 opcode)
 	 * - select MCLK/2 in VENDOR_SPEC
 	 * - program MCLK to 400MHz (or nearest supported) in GCC
 	 */
+	msm_host->hs400_tuning = !!(host->flags & SDHCI_HS400_TUNING);
 	if (host->flags & SDHCI_HS400_TUNING) {
 		sdhci_msm_hc_select_mode(host);
 		msm_set_clock_rate_for_bus_mode(host, ios.clock, ios.timing);
@@ -1272,16 +1480,16 @@ static int sdhci_msm_execute_tuning(struct mmc_host *mmc, u32 opcode)
 
 retry:
 	/* First of all reset the tuning block */
-	rc = msm_init_cm_dll(host);
+	rc = sdhci_msm_initialize_dll(host);
 	if (rc)
-		return rc;
+		goto out;
 
 	phase = 0;
 	do {
 		/* Set the phase in delay line hw block */
 		rc = msm_config_cm_dll_phase(host, phase);
 		if (rc)
-			return rc;
+			goto out;
 
 		rc = mmc_send_tuning(mmc, opcode, NULL);
 		if (!rc) {
@@ -1312,9 +1520,8 @@ static int sdhci_msm_execute_tuning(struct mmc_host *mmc, u32 opcode)
 		rc = msm_find_most_appropriate_phase(host, tuned_phases,
 						     tuned_phase_cnt);
 		if (rc < 0)
-			return rc;
-		else
-			phase = rc;
+			goto out;
+		phase = rc;
 
 		/*
 		 * Finally set the selected phase in delay
@@ -1322,7 +1529,7 @@ static int sdhci_msm_execute_tuning(struct mmc_host *mmc, u32 opcode)
 		 */
 		rc = msm_config_cm_dll_phase(host, phase);
 		if (rc)
-			return rc;
+			goto out;
 		msm_host->saved_tuning_phase = phase;
 		dev_dbg(mmc_dev(mmc), "%s: Setting the tuning phase to %d\n",
 			 mmc_hostname(mmc), phase);
@@ -1337,6 +1544,8 @@ static int sdhci_msm_execute_tuning(struct mmc_host *mmc, u32 opcode)
 
 	if (!rc)
 		msm_host->tuning_done = true;
+out:
+	msm_host->hs400_tuning = false;
 	return rc;
 }
 

-- 
2.34.1

