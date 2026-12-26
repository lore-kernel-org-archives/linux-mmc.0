Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313953;
	b=OmvKWuUoblgyocqK8u13xhgNOcX0ChGFuDfnYEXwL50Agp3eIv9KaXiQXJeaHMf9zJWc
	 mb77XwaSr+ZXUdlu3TO8g4rgCZsV0eQEsxxyJVQ8WrA4lWVWDGdweMPXxm5O74B4gG6N9
	 jQnBjyI3Q+LdNTzI0Pdh/B4hVIZdgrjF1q6Ux3mKjdq1P/OVpZGQfiWasBLCtP+sBb79+
	 11COvK6wLwtVEydj3UHcwhx8R+O+VTIXNwabpHxCTP/u9TqYfVus2PvPsjftENzjAbE6Q
	 6Yns4hB1yM2p2opHXhjGytCjYZQNORhIIsP37CtaLC1ZZuJ+enBupf+E56xP8yU2mHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313953;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bGzWQfO6NnQD/EOxDC4FFSNCzB0yJWsTElg1r1EZPts=;
	b=KPWy0pQxO4tk/cvMaqvuwATrP/2IiY8Y9oOYicQ9G8M6z3U+mYm/G5k7GB2LFyV0b/oB
	 quoCuY8lJr9pxzXXDFnqdBPl/hOoF4mT1gvcS5GCLBpuONpRC9NNceHzKHX2hmaF3u/dV
	 2f+6cu7ciCdNfoXuQpRSfEWzHJLgEsopXJG9sWd8ov0avTZYNUG/uWvc6w5pW80fuS2ys
	 AST/t/lsTOPf1+pu8Y9pSwD+WV290etvL/HzcTsr4CSlj16vNRxQ+IS5DGXKludUVW1KH
	 ecbWvGz79eAKuA7aSvHs5M7SLoKglzkQuwu7dAvuSmsc78rtxA6hVE3CknTvSPCokCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7N0Y9Jf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ug2Azg4Z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC607606A31F
	for <linux-mmc@vger.kernel.org>; Sat, 26 Dec 2026 19:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC607606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7N0Y9Jf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ug2Azg4Z
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQGuScH663142
	for <linux-mmc@vger.kernel.org>; Sat, 26 Dec 2026 19:39:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bGzWQfO6NnQD/EOxDC4FFSNCzB0yJWsTElg1r1EZPts=; b=c7N0Y9JfUk7TxE5S
	WmLj/KZHCJ0mMK6/puvlD4+GDN+U0qMwvdDzkrhhe/0DCTuRA9GExZkon6Ztozu6
	ZHWshZY7DhcyW7+4oZkAxJzLCZuQxhgigOMAByfIY0i2xM1QFzjTqKXFZj+58t2I
	0vOLd7wshVJijV+J4uS+9ywpaWzrfodnLhWRMta+IdZdhPGc/auo4mOZNE0wSbGr
	eiqCRY+JEHaGLDQ9HGEFTBEYZf05byWMCcFSc5KTks98LeGt9VD4hpBzroAaw8iN
	xJNe8NqNOcB3gyzoGNKKXkOfQfPuGiuzcBVMP7MXK2PcUFWWWYKo9odWGQUjVJow
	r9/w7g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfh68v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Sat, 26 Dec 2026 19:39:12 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f77ed2aefcso42608885ad.0
        for <linux-mmc@vger.kernel.org>; Sat, 26 Dec 2026 11:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798313951; x=1798918751; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bGzWQfO6NnQD/EOxDC4FFSNCzB0yJWsTElg1r1EZPts=;
        b=Ug2Azg4ZJJihI+iKiU5bZ2lH5QNdaDhs9WthQ79UFa6BtQr6i1158mKIG/h7eSIDle
         Mmhby6pK4zq/cTDkhGd93+3X9dRhoSru8Gmq29E1O4i0qXAHsjBcSlYoC92/LWGdF32L
         CJZh5HsuBwDgySOPlElMDm3pVv6GkwIA7XAFaxuTh8kqjecaBTWjzQlMnRYJH8Jr0qLv
         l9Az6R04oPRKQPcyTp3OmbnR4zUuzesdketVNySVnLPcJ0ALtrlsUwG02mHWaau6TSNi
         7+T1ylQYXHVxP7INn/BjnjicbJ5az9kK86KZLeHX6SCwq79bj4pnbldS9XH0sK4dLVC8
         POiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313951; x=1798918751;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bGzWQfO6NnQD/EOxDC4FFSNCzB0yJWsTElg1r1EZPts=;
        b=cHytnS3s6wo3Hq6N7DwPKbJFv52GkQg0p70Xcm/wriiQaQX0sAnK6IPI2HtvMTa9ae
         +vD+zyZjvmkySSTdcsQ0tkH1REnmoXWOcRXex1ShC+snTk3y+ej+GWryV0aC5azDVmhd
         eToDbyKgdR9G4+r0E30/4KXh5xVkM83EVi6mE3xjfros7YmjzKova9rKwvaFXEFtX59K
         e7R4Tl6tb4lNVIKA+zHA7F4FPBB55bycu6fU2P9qJ/HSVwFaXlFt3mRdArzR4QrJu/Ln
         1m5LbeqYU8AnD3bKshwDsNCndAZGruWSNBAq+0a2EznmsdX7/Msv5YeRmw7Vz7pyP/gn
         YRgg==
X-Forwarded-Encrypted: i=1; AL+hErG7i/rhBdR+RW5lTFMSSJTTvdbsCxSJNXfNoDUCK9soXDAYA37be9lL0hSEAn+wb3/2j4OqmXWxZW4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhYpSlRspL3I4HN19f5Z9yXN8hNdjhp12zwhFa5yM+HOkUOd8d
	2C6Ty0NghK9O4Nw6KDaPeyJKu0tvxftThMXuNVaeT619V8TbOYqG1ZKzfEBKO7RoTdSCJiiP6XC
	CK+G58giD58ThL+xfSCTZociHBh/XR1kthy7zLiGmg15WnqZUUFrNBHZkjoSbrgI=
X-Gm-Gg: AZFdTZcsJpYvMuDnrvAiv/aecoAWtKn0IyhcQg1/DntweNc2y8COLEmT7zWK1cVRa4s
	8D+63gIAxbAnlRGoGMfp1fMw6F0qHy1fveqSCBK/FqJ/pHErZLrvGZpvKcHGYvqANKKK93ZFVmh
	uO4tgblGedd71Gv9bBs35BgNnLHRU+mhJa1td4X4ZhcmfEHWp75n8L1q62UCFBFI9MozoVYvwL1
	uIx/lAy/4nbBublkf9a/IE1fsDlsOcwitj7Y4PgLk/DzbjImLMP04WJVc7kw2mnUhIK5Djrlh4x
	+rHEIvaDIX5GvqMkUVDTeK/EAV8xp9DxKk63Yk88hOndWgOkgS2bhsTKn/31MjvqbiGBS4SBPAY
	edaP0QSckhauBZq5pmCPEM6CcURRml5Uo/VAd38y7CZSEN5YuE1vknxiN85mR+fmjfXxa1lITrQ
	lragQT0zK6ZsH3Fg6pvfc=
X-Received: by 2002:a17:903:3783:b0:2f7:77fc:1794 with SMTP id d9443c01a7336-2f777fc1796mr155970535ad.58.1798313951445;
        Sat, 26 Dec 2026 11:39:11 -0800 (PST)
X-Received: by 2002:a17:903:3783:b0:2f7:77fc:1794 with SMTP id d9443c01a7336-2f777fc1796mr155970195ad.58.1798313950638;
        Sat, 26 Dec 2026 11:39:10 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm73418445ad.47.2026.12.26.11.39.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:39:10 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 01:08:51 +0530
Subject: [PATCH v7 3/5] mmc: sdhci-msm: Add Device tree parsing logic for
 DLL settings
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
Message-Id: <20261227-sdhci_dll_presets-v7-3-d1dce62f3ddd@oss.qualcomm.com>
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
        Sachin Gupta <quic_sachgupt@quicinc.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798313931; l=3576;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=iWWFEnBE771QaHlnMVAhfZw1Ov9k5CfG8jTYG+0kEjc=;
 b=R7hZP9POptvkGXiuLZghsQUbivO7dOnPc9/xKUjujiW68wYtVpJR2iQxsIShu8JR63r6V3jOb
 gdP4qjdbyR/C7qlJZApIQ9ENsbm5baIJk5JSDi2mOAp4e4Ovq1UWkkZ
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfXwhNpoyKBSMwP
 GldsMcyB7f9Srg2FZDmHLFXltjXTMQH0/Ewr4/A/nW6Cca2YkaNLjRhSgIKT3uzLJZQmzdEfRbE
 jdR75hwj9aUjD10rlX4SloloSuTus5HLSytUdiE3JwSLSEUOS+1em2MjNumzJzlm/Kng7rRaJ9S
 evLWgRXQJjo+0rHDVh7glI8LUK9Csiehm4qPxZeGycULvmHK5xLPkae4j6RD6V4d+IahT3GtfG4
 fYm4IttLuPONg6XibZFqVTr3uQChJrvnS4BURAwDexQkCTUIf0x396frS+wPBXKIZiIrXbCJmxm
 1uchZknbF/eST2u6EBbDtj0r3pbAiEo0IC/xbVBhfAvHB3slj1++5gLeC4jyU9vOgVFcNYk37E4
 XSPEVHhLDOp5nH6kjQXoO6Dzr+G2wNCTMIVbYWMsdjCiW6C/mKOGDCwtwQTTp+vcyLNCzdjz61H
 Qf8FCbPTx/71wgoxMzg==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b3017e0 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=at_1g-YjuaRH0cmTjh4A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: SmJ4qCeXz_uuVt0Va2N3knW-3Ij-ojD6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfX4HDGeziMqHzF
 vdGaN/pQxZT3QajyI+a4CKBjz/pw7PqsHhlfsuQa+3wkSUszNAYhScAqZRHatAeFmKoKmprB8ho
 ZOPGwBeMQgNGPeMTrA7zTAeqkspTq/8=
X-Proofpoint-ORIG-GUID: SmJ4qCeXz_uuVt0Va2N3knW-3Ij-ojD6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260078

From: Sachin Gupta <quic_sachgupt@quicinc.com>

SDHC instances with the newer (artanis) DLL need five DLL related
registers, DLL_CONFIG, DLL_CONFIG_2, DLL_CONFIG_3, DLL_USER_CTRL and
DDR_CONFIG, to be programmed with board and instance specific values,
separately for HS400 and HS200 modes. Programming only the single
qcom,dll-config and qcom,ddr-config values results in non-optimal data
sampling on such instances, and CRC errors are seen in HS200 and HS400
modes.

There is no hardware register that identifies the DLL type, so the
presence of the qcom,dll-presets property is used to determine it.

Parse qcom,dll-presets during probe into per-mode DLL settings and mark
the host as having the artanis DLL when all ten values are present. Fail
the probe if the property is present but malformed. The parsed values are
used to program the DLL in a follow-up patch. Hosts without the property
keep using the existing qcom,dll-config and qcom,ddr-config values, so
older targets are not affected.

Signed-off-by: Sachin Gupta <quic_sachgupt@quicinc.com>
Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Co-developed-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 drivers/mmc/host/sdhci-msm.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index 364786d95661..3e7bca263516 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -277,6 +277,15 @@ struct sdhci_msm_variant_info {
 	const struct sdhci_msm_offset *offset;
 };
 
+/* DLL registers which needs be programmed with dll-presets. */
+struct sdhci_msm_dll {
+	u32 dll_config;
+	u32 dll_config_2;
+	u32 dll_config_3;
+	u32 dll_usr_ctl;
+	u32 ddr_config;
+};
+
 struct sdhci_msm_host {
 	struct platform_device *pdev;
 	void __iomem *core_mem;	/* MSM SDCC mapped address */
@@ -285,6 +294,7 @@ struct sdhci_msm_host {
 	struct clk *xo_clk;	/* TCXO clk needed for FLL feature of cm_dll*/
 	/* core, iface, cal and sleep clocks */
 	struct clk_bulk_data bulk_clks[4];
+	struct sdhci_msm_dll dll[2];
 #ifdef CONFIG_MMC_CRYPTO
 	struct qcom_ice *ice;
 #endif
@@ -314,6 +324,7 @@ struct sdhci_msm_host {
 	u32 ddr_config;
 	bool vqmmc_enabled;
 	bool non_cqe_ice_init_done;
+	bool artanis_dll;
 };
 
 static const struct sdhci_msm_offset *sdhci_priv_msm_offset(struct sdhci_host *host)
@@ -2654,6 +2665,23 @@ static int sdhci_msm_gcc_reset(struct device *dev, struct sdhci_host *host)
 	return ret;
 }
 
+#define DLL_SIZE 10
+static int sdhci_msm_dt_parse_dll_info(struct device *dev, struct sdhci_msm_host *msm_host)
+{
+	u32 *dll_table = &msm_host->dll[0].dll_config;
+	int ret;
+
+	msm_host->artanis_dll = false;
+
+	ret = of_property_read_variable_u32_array(dev->of_node,
+						  "qcom,dll-presets",
+						  dll_table, DLL_SIZE, DLL_SIZE);
+	if (ret == DLL_SIZE)
+		msm_host->artanis_dll = true;
+
+	return ret;
+}
+
 static int sdhci_msm_probe(struct platform_device *pdev)
 {
 	struct sdhci_host *host;
@@ -2700,6 +2728,13 @@ static int sdhci_msm_probe(struct platform_device *pdev)
 
 	msm_host->saved_tuning_phase = INVALID_TUNING_PHASE;
 
+	/* Parse optional DLL presets from DT */
+	ret = sdhci_msm_dt_parse_dll_info(&pdev->dev, msm_host);
+	if (ret == -ENODATA || ret == -EOVERFLOW) {
+		dev_err(&pdev->dev, "Bad DLL in dt (%d)\n", ret);
+		return ret;
+	}
+
 	ret = sdhci_msm_gcc_reset(&pdev->dev, host);
 	if (ret)
 		return ret;

-- 
2.34.1

