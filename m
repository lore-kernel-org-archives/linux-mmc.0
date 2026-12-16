Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441401;
	b=xd/PsMoNT/7AOfmLGYVaMM8m22RaX3hRzhx271H4As/FDSm3eRr7eFEDYhtsHSUK+hvn
	 eaV08HoknULtQM1QVMZ9sEJGIMItdXA0/2zaaT3j0D+W7dTKcZRgYIkaoUitIa9BFgKlI
	 K2xrDLgMZjmmcSw+l9ETfgijGdy5Ok6HinqwI4znNeZqTWh7IQjAGeUyn5YOn0ptA27f0
	 nKwktUpq1/W/noq99jnszXbWU2N1OcrAhPVVFb9Yk9tUlXbqRJ3i8CpEWXcIk6s0Zbbxs
	 OWXiTfbWZExFv7PFsUuxfX8CA1/xMc1f7wdyB+xqK2zYSNQyWcLT2HuYskkdBwZT/Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441401;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lRTkil+Z//6it/ILgnl0aR4Hfy+IO5BHaAVp0fNMPng=;
	b=w2nQ/hPJV8Hta2BzmFIqAoMILthC4Ew/FYaRcMw9MwaUU/XoUG8NYGJ6HUeD/V6LvCgn
	 xAu2+q31wbrTpdsM/udlU9jo64h/CMHmYSewLka1YKGV6jcNDseh68PNosrbP1CDGncg9
	 KwnFMB5pgDs7xf1aUInVkKAMVqPjuHz+ze+heSRGvqrKPLpjieh9Mr1VAvp/7Y809fh8s
	 M5syb++SwWF9H/I6CXr32upbNZsvokkTSXOWZZg2IfG0DgGVh/vB+8qSzunhcv+o6lnUQ
	 zpnw5wfAHMBUqh9UQx8suSQYKhVWeJ+b15teFYeSGznJ79SLJJH/18o4Da1SlEYcqTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V4nxmzSx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CvWE8rWn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD994606A326
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD994606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V4nxmzSx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CvWE8rWn
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpLRH831870
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:16:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=lRTkil+Z//6it/ILgnl0aR
	4Hfy+IO5BHaAVp0fNMPng=; b=V4nxmzSxpXGQfBOtCYTTxDOBQaKKnnDQThIpaE
	BOm+QeOUBVcYeKiljNbdculNhDRZdDNZlaXH7IR9ubvbVuH+peFAt58AnALwniAZ
	gBeYFGJ3K3eeVuMK3BTFOf+cNMvLqbyD6Zgze/1UyI1idrMBHh1meSELHci0Dpj8
	GJTOmr+liaGENQ5FnQAdaFkr6EsZ9NdCSvBFrqOxP0U1oArw++l9XVoarvTeAMQf
	t2OGvxFUjBOLuxxNUkqTEtBDHQ/s+wG76mai84TX1UzzFCHPs/r3ronPq/+lDR+D
	jPvVsPWuqyraMWxD/jhZv8DCWjJ1blnL11AcGqIsgajR7cSA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0hx8u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:16:39 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b58410c467so2934851a91.1
        for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 09:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441398; x=1798046198; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lRTkil+Z//6it/ILgnl0aR4Hfy+IO5BHaAVp0fNMPng=;
        b=CvWE8rWnr2AzPxh2NFfIRyLK/zpqVNa2RwR7VgIytpcBY+FFy7sgsyXYpRYI1aZ2rk
         MHsH04Z9jO0YsqgRIRKGnr8VYBXEtna8Yifb1lGgk7yqx/ZQ49CrRqx14Q0e/sevyU2o
         FZw88L815sHJ/rKyLRJ30irO53/sEFq/UA/56YgJ9k0yURM/dIPDV38xFP8sowqfOyVI
         yUexSy0yTIGT2PW+E3v6sByxZ61QlO6UDVEr40o0fYCbkZjheZEi5pSg40VeTiKnJzq3
         e9Wf+CsThHaOmVYUM4JujFh13p8Wny5RsW4yQroU9b9o/HUgxQM3digWR7YVs/ZrYAGS
         FwVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441398; x=1798046198;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lRTkil+Z//6it/ILgnl0aR4Hfy+IO5BHaAVp0fNMPng=;
        b=MZzhXKR/h1KaG8CL4U5k4K2himDu2fnyn7f6Bp5EA7FY/oFph6dB/DVAqlHWfWf3OL
         JYMTIJB+GeAiL5/cGdsm48uvg6+qHrdrefeMU/rbHwl/45iZ6QngX63g3sDLiqyBM18g
         zHAzIU3H0/Zhe599ZO5CPXzYIJIzQ1wacwLfYffciJfye6opAUdFpKxsbB0MVvxifWpi
         jRXkArYuM+m4Nl7vHd0KXUfPE1lRBWmFMWfrERWu0qK1DFAbsmJVTIc3xBqBy4ibIKwY
         xrr/pLSF8tjY5BLFrE+Ta829spXhgg0wEYTnv+VdID7M9x3vb1XcGrc1oWdcOFAE0gi+
         7fTg==
X-Forwarded-Encrypted: i=1; AL+hErFdGTN4jvIs9HJqPPnbUou+zgm/3/zUOPXEMXn8RreYO6Ny+tJMa/QMPxvY+d/AqlwtFOV0VSeupL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJKMD7nEFrijjzUXTmSjLqTicfJRNZOpqasP8FzHu3DMbJakrf
	M6RCEafc5kcagJwmcI26CKZjPcc/9YfI5lUxKVV6e+Ipt49IHrvUz3MdPJWEX0LsNzymOeH08eF
	LnthkfmIBPyFSlovbBj/RiXM8oUzb3+qdWqBXsvxBK+xea9gP8/z80ANy3iS+B+7z+ng8nHk=
X-Gm-Gg: AZFdTZdknH8FVBOdBOwc2xkA7Tr7htFYuuatFGnPnmS6y1zOknk6lS6vgMfPpPysZJh
	J6beesLYU9zwFS2mwjJxNxqDARLYlLVJMdf31xjh2Rw44W3DIVYedluxXH0UA/j01DKDpBPAn+h
	J2I3bZNzI3WvYb+Hnob+fZB96HuusWU5ncNqA0PCVuB6O8ouOA9C3ey86//VrTDlDCuhDVD7xhj
	BFJu6M+IHf5Dw7Yxt6KjvEDIlh65l+ME4nqmMCvf6/gBqKJeK7BXsnjR+8KFMCletrj9DLGR/Qt
	0mZ6uUwgxD3g15PfO04P6mgWh2e9lPMzalckagohFl6r/IubRqJK5rzVweJOYScvsIYSXpV5Tko
	V5HJai79J+NSs3MdRPEYobIXAF+YPOgyujzyk7bk1VvJEHDJpwyYfdcWeL1OkZOt5geph9PdDSa
	S9cclUgiJs1XuQL0RPXw==
X-Received: by 2002:a17:90b:5112:b0:3a4:f75d:d194 with SMTP id 98e67ed59e1d1-3b94c9f81abmr2757148a91.36.1797441398025;
        Wed, 16 Dec 2026 09:16:38 -0800 (PST)
X-Received: by 2002:a17:90b:5112:b0:3a4:f75d:d194 with SMTP id 98e67ed59e1d1-3b94c9f81abmr2757113a91.36.1797441396990;
        Wed, 16 Dec 2026 09:16:36 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:16:36 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Subject: [PATCH v4 0/7] soc: qcom: ice: Add runtime PM with the fixes
Date: Wed, 16 Dec 2026 22:46:08 +0530
Message-Id: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFjHImsC/33NQQ6CMBAF0KuYri1ph1LAlfcwhkAZpAYoUCAaw
 t0tuGCDbib5yZ/3Z2Kx12jJ5TSTHidttWlcEOcTUWXaPJDq3GUCDCRnALRTpk60wqStE2zSrEL
 qqyAHnsUxCiDuse2x0K8Nvd2/2Y7ZE9WwSmuj1HYw/Xtbnfja+zswccpoEaaRYJFUMuBXY63Xj
 WnlurXnDll3Jtglzo8lcBIPQxSByGUB8EPydwmYfyj5TopkEcYKhYyy4EBaluUD1+pF12EBAAA
 =
X-Change-ID: 20261022-qcom_ice_pm_enable-3c5d21b99e42
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Satya Tangirala <satyat@google.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Avri Altman <avri.altman@sandisk.com>,
        Anjana Hari <anjana.hari@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: ZNAfNwNmMfAaeKGhYIObqBO6OpUCVrKp
X-Proofpoint-GUID: ZNAfNwNmMfAaeKGhYIObqBO6OpUCVrKp
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22c777 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8
 a=QyXUC8HyAAAA:8 a=bLk-5xynAAAA:8 a=InJrZTXqAAAA:8 a=a_smZ_kABI8NK_lPgBgA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=zSyb8xVVt2t83sZkrLMb:22 a=WwJ7OKCui7YMbFU4sWpb:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX1Odhx72rfXQx
 1P3ug59ntia88V6+Xa2LrHdW9PZ386eH2cHoyDwwMC1NpqrM6BZitwIHWhE2DcYpMYz8IVrQCNx
 HH6pUBZ19cEU1hQNZLQ60OuYBvZ1o7U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX1GpfBKq30Vu5
 s+4k6s8L23ZY0YpQzDBEETi8WI+TN1ZCGi2ASjDo7OTqrZYKyPIVekl5aL6jscZ5OkAyjDR4Ul0
 5FLMu48S3AoZXCkxzQLPVEaY9wpDOjB97nLF5tCpjZMTgYAxnWsgan7Kx9SzF/xOiIAex+kv1T5
 2fICAcFAecZFKucf50ZlllUotf0310TUbxr0umgP7bqUUUNBgDSx/ItiFuFDDqTNwEx/xDwF8QK
 iiPX9E2ClNUcAY3EygAmPu/bIlYZoXrY2ywGXKYGBN9g8uihBtPP4bwR3rN/Hc/0svWpOF6CWlJ
 IRUc1BG9d6IXXtwQj6irtgZrqqwWk3evJm+ymIPbD03ItADV8ry2a1Rd+9GANOFrYeu9Rb7U5Zm
 xxlpnXldTfe2uTd4h0/UDvBWe91iJdK3kVlC/Jr6Tyw7muSow2DLllkVrBhe51Mc+TUXVvFwtu0
 g/dtFPzFmsTlCWXLZNg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

This series fixes ICE initialization sequence where ICE is modeled as a
standalone device and referenced by storage controllers through
qcom,ice.

Currently, ICE driver enables clocks during probe and keeps them
prepared after probe completes. This keeps the ICE clock voted and
hence, any key programming call from blk-crypto succeed even when
storage driver don't have valid ice instance.

Add runtime PM for standalone ICE devices referenced through qcom,ice,
while retaining storage-driven power management for legacy ICE.

The first 5 patches are fixes patches which fix different unwinding
issues in ice, sdhci-msm and ufs-qcom drivers. Rest 2 patches are
enabling runtime PM support for legacy and standalone ICE.

=====================
Merge strategy
=====================
First 5 patches can go independently without waiting for ice driver
runtime PM changes(6/7 and 7/7) via respective trees.

Validation:
- Standard and wrapped keys
- Hibernation sequence

Tested on shikra-evk, kodiak rb3-gen2 and sm8750-mtp.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
Changes in v4:
- Rebase to latest tag next-20261216
- Collect R-b tags for patch 1 and 2,
- Add 2 new fixes for MMC and UFS qcom driver.
- Introduce legacy vs standalone distinction along-with runtime PM
  change.
- Address CONFIG_PM=y/n both scenarios for legacy and standalone ice.
- Link to v3: https://patch.msgid.link/20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com

Changes in v3:
- Rebase to latest tag next-20261201
- Add 3 new fixes in this series.
- Link ice PM to storage consumer.
- Drop exported ice suspend/resume APIs from storage and ice driver.
- Link to v2: https://patch.msgid.link/20261112-qcom_ice_pm_enable-v2-0-177e454d6f22@oss.qualcomm.com

Changes in v2:
- Drop patch 3/3 and post separately once 1/2 and 2/2 are merged.
- Tag stable kernel for storage fixes.
- Link to v1: https://patch.msgid.link/20261022-qcom_ice_pm_enable-v1-0-f7a84086c651@oss.qualcomm.com

To: Abel Vesa <abelvesa@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Manivannan Sadhasivam <mani@kernel.org>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
To: Harshal Dev <harshal.dev@oss.qualcomm.com>
To: Eric Biggers <ebiggers@google.com>
To: "Martin K. Petersen" <mkp@kernel.org>
To: Bartosz Golaszewski <brgl@kernel.org>
To: Ulf Hansson <ulfh@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>
To: Satya Tangirala <satyat@google.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
To: Avri Altman <avri.altman@sandisk.com>
To: Anjana Hari <anjana.hari@oss.qualcomm.com>
To: Shazad Hussain <shazad.hussain@oss.qualcomm.com>
To: Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-crypto@vger.kernel.org
Cc: linux-mmc@vger.kernel.org
Cc: linux-scsi@vger.kernel.org

---
Kuldeep Singh (7):
      soc: qcom: ice: Fix clock unwind behaviour
      soc: qcom: ice: Wait for HWKM BIST to complete
      soc: qcom: ice: Fix error path on resume failures
      mmc: sdhci-msm: Unwind resources when ICE resume fails
      scsi: ufs: qcom: Unwind resources when ICE resume fails
      soc: qcom: ice: Distinguish legacy and standalone ICE instances
      soc: qcom: ice: Add runtime PM support

 drivers/mmc/host/sdhci-msm.c |  11 ++-
 drivers/soc/qcom/ice.c       | 160 ++++++++++++++++++++++++++++++++++++-------
 drivers/ufs/host/ufs-qcom.c  |  12 +++-
 3 files changed, 154 insertions(+), 29 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261022-qcom_ice_pm_enable-3c5d21b99e42

Best regards,
--  
Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

