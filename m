Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720520;
	b=xBG7IywqCfXuQIDj1X3RpuoqfK15g+c5H5jmv1+JueLMeZPyZB8TBXi1Rw/6ei40eI1H
	 NYkNNfPCusZXT9WX2vJBh1t7DwKhsnPNhSTYoGsYiNJN4rXR0Kh9OKiIq/JaDEWIjXTqO
	 BZ/6gVT8FXUHQj6sIvvc0FKkpNl4zNmCR4Cfj+8+JLp3Qas/vWJpFj0Bax4TFt91AO1VM
	 Ni98uxsOXGbMtkUFp4eWeJJ0/BsneQURPKgJWJBf2eHqTymQ/FDY8IIzQZm/AzJjLO9iK
	 uYR9qqkC5Hu8EwkHHrvg6vQKf6ppmTJUtFpvtCtT9o/Cypk6s4C1etanG+U6a0bNiCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720520;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Emkeq8XJSHNMQsKuYea8ld441kSZfXg7kLxL/73VJks=;
	b=3EYVX95jAMq2Qc4nBlHMk1l5j9sxvfmrDPQaSoRiS8OyfDkHufhw+g3D1b/tmlEgND0Z
	 YWG6I+ZQ+nPY8d/jaWsPknXGpDNA6Q/3y+oyJtSQcUGWP3kzSIuJvtUcxbzFGk9yeLMKc
	 +V7FMtMwtaTxKPajuEzIyAO21598h7C2sOQjlYPTdq3y4PuF/wj5FZ9KZObKWWaitCLVd
	 eq3b4cbJ36e4V4EkNB20qr3aM447mCQX7m8D2iXWf4hbpO9mKb015EpPOpFqvR+gzVnEH
	 4UqqTvhFUNKr+MyD1XVEWw9ohEquyQzhIRUQUpVSHXzlmgceR7OioXg4v+JivyggmRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hYXN/Htf";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kH4OU8ju;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A77606A686
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 12:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A77606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hYXN/Htf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kH4OU8ju
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAtflx1538795
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 12:35:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Emkeq8XJSHNMQsKuYea8ld
	441kSZfXg7kLxL/73VJks=; b=hYXN/Htfz6ZkrPs16+LNg1A+cXdfla7LYmdKoh
	enxrWPCmBY1ncgOKWUa1mSsMll6r2ewPDw8KsWgEn9GbUKqzBizWE6AgIz4zq01S
	iyNLpXZF9c9Art8LM2PCmksIEJ57uhpclK/Uqn6lzyHT3CWVxCjGy6Ywiq7pyO/Q
	HSgxR9zfy4LKRXYUd/MZXWj0fKvyokyi4ATncrdEyLxOLMnsJ9kyzZYt0uhXWC9o
	lZUoruUOAVCNH4V6vaydsBBEFDV1TpYJEMTSpk9BpOOd3j/YM/xCIR3+iwiMsOhh
	8YkMmpgIXB1oBt73pqA03wP7MajdGA+ha/8XqRsH7JCddleQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5kvgv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 12:35:18 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f747a69ac6so59127055ad.0
        for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 04:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798720518; x=1799325318; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Emkeq8XJSHNMQsKuYea8ld441kSZfXg7kLxL/73VJks=;
        b=kH4OU8juC13nOejDae//s7wWGwjCQKdodxhQwoMK5syKui5QervKvHhzaq91rMVuuM
         pwdn4P1dEcCWTkU7YIim1mqeSmC0LI1kbpvXhRGMxJ1gigC0ol8ZX+PckMXqVj3SOx3M
         j6qILpKOZRKSDeAbMi9wDfnxWAXHHaZFME890zHv5j6wBy4kjUAhmXijdIK1qtsWg+b5
         lymaUn6EifUuUZwnbiDJm1sUs3cd1YVgXul5AxOIyOjHxKIZ3TMvtqSQz1S79ocqeqPr
         C5LjOWVSnwT+p+wjVbbkh9orzTbuoTVPx3W8+wi3JcIBFHpjBrTLExcOC7P/wa937Brx
         /Gyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720518; x=1799325318;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Emkeq8XJSHNMQsKuYea8ld441kSZfXg7kLxL/73VJks=;
        b=GId51NTRK+sraI/upD6NpA+EnSUF1YPCqoMpl3Yrg2lXloj83HFk9TBlOoIHElF5Fe
         M30tWU6SOdYt3X2muqqQzU4vMCbVtoiRubiRvJWlexTptLEj2FeJLOHCHRApk6DnF2xO
         DhydyUgzKnBm86beJG8t6DW1I1dAFIWcp2lCZ0kA9/iB//vs0pHEXHFiGeslamm5rA5j
         rQZD2hVMTiTVVigP+cncyF1dRNvBYf3SUi/X2f8Rd6/dWWMBEBcheFfu0fOCG5jf19E8
         GrmSFutGIu4aKDaZm8cRICDKoFiat++MnDSjVLLgGtnjr+3TjwCxPx9PwVNMDyV7TzbQ
         QOAg==
X-Forwarded-Encrypted: i=1; AL+hErF/GfR/BLL7qdmr3qVohD4NLmupH9gkkdPr4lzzk0ajbGWgmjnCXlvi2gb8Kc9XN13/l6RgcaqIZME=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ3jCRfSV/HKXYuwswX0yvLljPxY+xgmZH8wI2m4Rc3/B+YMSw
	DmsvFngvZCnL2+FSzyIwItu2G7djithT1JDLgUb++jQt/w49dq8TboP4FfgRr4tcYdvQ0FzEcil
	LJV76ppPNHwuf6OB7X6KrFlkYBmZMICP1lSuDkaAOvC7QhkBDoPHDkbrpCnf3kGo=
X-Gm-Gg: AZFdTZdqOsaEZ/QyfMrd+2fAm4YkQF8UM7t4I39Ul4+QhrjbJ5EAQukEojbMPNfNw44
	tC+A+nM/37dG9yQdyFMHNs+JybbV2N6kpxWr3hjGzdjoKZGs8lL8U7iflergtVBcGyfPXgKBnEF
	LJG7W08SjqBGeLtM8JODXbeJqzhBmsZ0MIMgrB5/RruKcgE0rgVtKqmfMpQLmG4vl3dYK1NnPfv
	PAhP5RcLm8cZwN9l9hi7aXD+kh4dROpBw1fBwz/e4FY6UKn0cRNJUjyWPXHSePQHFdFknvMmKhj
	CjW+apkDyGMUApcNmRbCgb4OVsRPwlJ1QjHKxvc+BqcSBmZwSoJCNkXuiHzizDClDU7DwQnUbfN
	RtdHhiOHnfLnNTvJDrKvrZhT2CuWMNxfu2AFtJrKC8fHp+GYMAglR3isk8Zv2Huk5pI6c5jg6ce
	tqgeB+JIHSwrW8pIW16es=
X-Received: by 2002:a17:903:2312:b0:2f7:27a6:bbb7 with SMTP id d9443c01a7336-2f77210bd27mr227342955ad.5.1798720517691;
        Thu, 31 Dec 2026 04:35:17 -0800 (PST)
X-Received: by 2002:a17:903:2312:b0:2f7:27a6:bbb7 with SMTP id d9443c01a7336-2f77210bd27mr227342525ad.5.1798720517143;
        Thu, 31 Dec 2026 04:35:17 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm27129217b3a.22.2026.12.31.04.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:35:16 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Subject: [PATCH v8 0/4] mmc: sdhci-msm: Rectify DLL programming sequence
Date: Thu, 31 Dec 2026 18:05:07 +0530
Message-Id: <20261231-sdhci_dll_presets-v8-0-e74ed06bbc97@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPxLNmsC/22Nyw6CMBBFf4XM2hJawkNX/ochBDpTqUGqHSAaw
 r9b0KWbSc7NvWcWYPKWGE7RAp5my9YNAcpDBLprhisJi4FBJSqXSmaCsdO2xr6vH56YRhZZi0d
 ZNsakaQ5hF3JjX7vzUn2Zp/ZGetxEW6OzPDr/3p/Oxdb7+VXxxz8XIhEoUVOuTIqIZ8ccP6em1
 +5+j8OBal3XD6qR9UDLAAAA
X-Change-ID: 20261215-sdhci_dll_presets-5bd918aff336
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798720512; l=6019;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=rjduNuuVKxHvPhQMm5TtwpKwjLPxPBXerAVBy4C0Q9A=;
 b=/OuB5l8O+IjmtrPmjG1N/TK9VdN8b4ulcGjZ4HUcWMPgFnstJutNxMnwd4u7bho39CZcO3zg6
 0xGTMjHnuH7C9SHBcMEpNSW0++fOmslzuLzbd80qHu16t2Bm+m3hQep
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Proofpoint-GUID: WhrzhDRiipxxbzExnn48JjFhgLVikUJg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0OSBTYWx0ZWRfX6FmhwpSd6FxG
 Wh7yQKuhcyYWIukB3eeuRmCEjrmI/S5beK/AWPKGNyATUXU6Q8WAz64XoxPRLI1no1qKQ4Gjk84
 wKR7+O5A7A2MLxeOar74P1u4lkbOwf0=
X-Proofpoint-ORIG-GUID: WhrzhDRiipxxbzExnn48JjFhgLVikUJg
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b364c06 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=v7ZrGHLYKIxG2ym819sA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0OSBTYWx0ZWRfXw3rPG4LOcetz
 9ckr6GpQhXPuII8SEjOxjeF//Cu9fH6RDyvWyy1MMHque6wHt5msEGAZ5VqhLuH6Ey2RjiXsueG
 gzvwfcFWk6pWsBTbMwqHlQnCZzj+lncAfdR4m+JRLP8VrshBH45AIxRCF+clIF0uiP/WKuwF00k
 p+y5HtHopwEqSDnT+3Qq8vMCpnwgfrHI4yAImb0qbSJUfxLAoz3ZHKxdL0shpsM6ahivekb/0zd
 dlQv6XWfJGS9ZbbSAN7GXwIFmMUH1noU84Pv7PkDt4bYyG2Id886ZM5DZLcJ70Arrz5YfakMrA2
 LLidjIMt4z+5PgPD0lVi0oAOw4Uebe5d82r3lRXe3R9961LNehWD4Xh+fdiDdjxnKKN78IjbQn+
 245xbqCc3L6F37JCZXysEYwHtkPbCRU/dA0Hmqp0lnqg0soHokiL9Dddzl89O3D05yG3C/0pCTh
 bUaNS//LEtnCoJ2j4yg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310049

SDHC instances with the newer (artanis) DLL need a different DLL
programming sequence than the one sdhci-msm implements today. In
addition to DLL_CONFIG and DDR_CONFIG, the DLL_CONFIG_3 and
DLL_USER_CTRL registers have to be programmed, with board and instance
specific values that differ between HS400 and HS200 modes. With the
current sequence, data sampling on these instances is not optimal and
CRC errors are seen in HS400 and HS200 modes:

  mmc0: cqhci: error IRQ status: 0x00000000 cmd error -84 data error 0

The artanis DLL is not specific to one SoC: it is used by the SDC2 (SD
card) instance on SM8650 and SM8750, by SDC1 on other SoCs where it is
supported, and by future targets. As there is no hardware register to
identify it, the per-mode values are provided through a new
qcom,dll-presets DT property, and its presence selects the new
sequence. Hosts without the property keep using the existing
msm_init_cm_dll() path, so currently supported targets are not
affected. QDU1000 is the first user; its DTS change will be sent
separately once the driver support is merged.

Validated on a Lassen device.

Changes in v8:
- Rebase on next-20261229.
- Drop the QDU1000 DTS patch. It was included for reference and will be
  sent separately once the driver support is merged (Krzysztof)
- Patch 4: keep the DLL in reset and powered down while loading the
  DLL_CONFIG preset, and set CK_OUT_EN only after the DLL has been
  running for 8000 input clock cycles (sashiko)
- Patch 4: do not hold host->lock across the sleeping DLL_LOCK poll
  (sashiko)
- Patch 4: use the HS400 preset while tuning for HS400, which is done
  in HS200 timing (sashiko)
- Patch 4: report any error from the DLL_LOCK poll, not only timeouts
- Link to v7: https://lore.kernel.org/all/20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com/

Changes in v7:
- Rebase on next-20261221. The binding has since been renamed to
  qcom,sdhci-msm.yaml and sdhci_msm_host gained new members; adapt
  accordingly.
- Patch 1: describe qcom,dll-presets as a uint32-matrix with an HS400
  and an HS200 entry of five named register values each, and document
  that it is used instead of qcom,dll-config and qcom,ddr-config
  (Krzysztof)
- Move the QDU1000 DTS patch to the end of the series, after the driver
  support, and use the "qdu1000:" subject prefix (Krzysztof)
- Use lowercase hex in the QDU1000 DTS and fix whitespace (Krzysztof)
- Patch 3: rewrite the commit message in imperative mood and explain
  why the change is needed, how the artanis DLL is detected and that
  existing targets are unaffected (Bjorn, Konrad); shorten the probe
  comment (Konrad)
- Patch 4: rewrite the commit message to explain that the sequence is
  needed for all targets with the artanis DLL, not only QDU1000 (Bjorn)
- Patch 4: take the DLL_CONFIG_2 MCLK reference rate from the XO clock,
  as msm_init_cm_dll() does, instead of a hard-coded TCXO frequency
  (Bjorn)
- Patch 4: drop sdhci_msm_get_clk_rate() and use mmc->actual_clock,
  which already accounts for the HS400 clock divider (Bjorn)
- Patch 4: drop the SDHCI_HS400_TUNING flag handling changes in
  sdhci_msm_execute_tuning(), not needed anymore with actual_clock
  (Bjorn)
- Patch 4: drop the single-value dll_init_context enum and the
  init_context parameter (Bjorn)
- Patch 4: rename the mode values to HS400_DLL_PRESET/HS200_DLL_PRESET,
  merge sdhci_msm_dll_config() and sdhci_msm_init_dll() into
  sdhci_msm_initialize_dll(), and rename sdhci_msm_configure_dll() to
  sdhci_msm_dll_init() (Bjorn)
- Patch 4: use dev_err() instead of pr_err() (Bjorn) and fix the format
  specifier warning (kernel test robot)
- Trim the Cc list, dropping internal addresses and lists (Krzysztof)
- Link to v6: https://lore.kernel.org/all/20251215120009.3877889-1-quic_rampraka@quicinc.com/

Changes in v6:
1. Addressed Adrian Hunter's comments:
   a. SDHCI_HS400_TUNING flag handling
   b. Use of readl_relaxed_poll_timeout api instead of loop.
   c. Reording of variables.
2. Krzysztof's request for DTS user.
- Link to v5: https://lore.kernel.org/all/20251013145316.1087274-1-quic_rampraka@quicinc.com/

Changes in v5:
1. Addressed Rob Herrirng & Konrad Dybcio comments:
   a. Regarding naming of dt entry.
2. Addressed Adrian Hunter comments:
   a. Regarding parsing of dt and storing variable in driver.
3. Additional change:
   a. Changes in patch 4/4 according to parsing change.
- Link to v4: https://lore.kernel.org/all/20250929113515.26752-1-quic_rampraka@quicinc.com/

Changes in v4:
1. Addressed Dmitry Baryshkov comments:
   a. Regarding clk division by in V2 patchset
2. Addressed Konrad Dybcio comments:
   a. Renaming of parameters
   b. Memory allocation
   c. couldn't address __free, as didn't fit here
3. Addressed Krzysztof Kozlowsk comment:
   a. Regarding the dt binding
   b. commit message to reflect the need of dt
4. Additional change:
   a. DT parsing logic
   b. Maintain backward compatibility

Changes in v3:
1. Addressed Dmitry Baryshkov comments:
   a. Regarding TCXO frequency.
   b. Regarding clock rate.
   c. regarding checkpatch.

Changes in v2:
1. Addressed Tengfei Fan comment, added missing semicolocon
   in sdhci_msm_host structure.

---
Monish Chunara (2):
      dt-bindings: mmc: Add dll-presets values for HS400 and HS200 modes
      mmc: sdhci-msm: Rectify DLL programming sequence for SDCC

Sachin Gupta (2):
      mmc: sdhci-msm: Add core_major, minor to msm_host structure
      mmc: sdhci-msm: Add Device tree parsing logic for DLL settings

 .../devicetree/bindings/mmc/qcom,sdhci-msm.yaml    |  22 ++
 drivers/mmc/host/sdhci-msm.c                       | 278 +++++++++++++++++++--
 2 files changed, 286 insertions(+), 14 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261215-sdhci_dll_presets-5bd918aff336

Best regards,
--  
Monish Chunara <monish.chunara@oss.qualcomm.com>

