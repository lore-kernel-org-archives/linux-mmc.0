Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300567;
	b=BUxzZ+7C1ypiCl26DkulfBjypPl28bV8xd+Jx/CGxLiyyV+yfe2vKI6xgpiuWKN3a8L8
	 7NPO6ya+ZJuvneGKdz4eGtBrGyd7oH9NcvksXIzYdYDejQWY1mceEtfB55T2SMekU6rqq
	 rJ6RdR//IzCEQVaDjGc/ZHo10hN09WB6b6ld3l0TCulJc/l4GfHkmYZc8YwCa0hWjOos0
	 8WJKocjKKy+4L4GsVFAIgaXjxw+CMuofBA6ulply3wD1oroOl/xa+klm9U2r9n3mfld5n
	 /BmrGkdqmvlsB7lNYu5NPvZ6Ls87amZ/PkD1+lilv6u/87bfBt+Tpa/bBXBDCEtYOcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300567;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ELbxRNrrI8ZnHWgs5koCfGU8Z0P01ge6A3U+YpXcm40=;
	b=N9TQcTWkRh0xq+EwCAgAeyjEul5FBv2ht4c4cNtzuMnmf62sFvb7N2vwMw/yVWkdOk0r
	 yIPRJnsnKr1J+HgSrLP4/OCiL3Js8XPBlc+GV4X8s3emJJAtzG/uyEYmJbb4lHiTdjMfW
	 pQ2d0vr82KSx8binv3Nc4gEdsxZpVNonFSca1ozVPvN/7yW+lkCoHY/TFq/I3I3/o8rSL
	 XwAV8Xn7XiKcufH87UAewIOsMwgPqwCZNSX4vug15uOuh0jhjZUCDUnWJI3V2y5WXfyqc
	 ESacBtxsBVgbI3No4G6+A+AdOWqXb0ViXOTu/xmYMtb7EDDDcV9heDw+H8n19r+5BIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bjJKpkni;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SyQDkCq9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D43606A32D
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 12:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D43606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bjJKpkni;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SyQDkCq9
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGRiL2692217
	for <linux-mmc@vger.kernel.org>; Thu, 3 Dec 2026 12:22:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ELbxRNrrI8ZnHWgs5koCfG
	U8Z0P01ge6A3U+YpXcm40=; b=bjJKpknicIPIoNZnQZmo26lPHlhVZOPuFqbT6k
	OAN+yUeqw1sPb7fy1CbRg7qKH3+2RwhJwHVLHfiWO5A0uTRI/TrhD5zd1M2w4rhm
	hTMU1ebxjSZmwMHV6Mp1jsabOmf09xjsRdIIMbiTtdZlYwAFVinivHvTTlJP0BQs
	ht8ZyHenslobEdlYKNSIbMIeATS1wlX/54PGi16h86/9Psv/Sfjimcca4aJ8hc8a
	1+DtWKjBioJFAAKx67hs6iGfGhosIa6wp1mK6jhL8CRoO8aG4KnGoVN2X0S57NKF
	Us6GJ7/iAZmWvtirrqlk0p82nw0szqLJdHM02qrhTkebxpuw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g9rwt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Thu, 03 Dec 2026 12:22:45 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b3b4208826so737512a91.1
        for <linux-mmc@vger.kernel.org>; Thu, 03 Dec 2026 04:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300565; x=1796905365; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ELbxRNrrI8ZnHWgs5koCfGU8Z0P01ge6A3U+YpXcm40=;
        b=SyQDkCq99ZIJ5qbjW7EAjcV0R0qzQ1QSlqC37f4QhRpUvSVzAiGlV+0ox1Vgnvi/SL
         FvyJJi8OQ1Og2c9TK0A4kDH0YbDod01WmJvqKSmIl+RBXc5NmhRlppAjyQ4JQq3Gfyon
         LkaXjpjtaLcUL6kwphmv4Lipc87cYp1zv2YcOQS5DC25BoXT14JBQQchG84MvUj9z3gQ
         Y/7vbgPJ67/Hlif2IOSt58W7COBX2cRT0E8EPjRRAuB62fX92uER8Tq3Pyc17UKmJG3E
         9IBc6of0TaPQMVLS9PWt/HsbAWvX4KBqa380QSAkrrBmqVDuqQNXvaN/Xry4LREsqKxp
         OQLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300565; x=1796905365;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ELbxRNrrI8ZnHWgs5koCfGU8Z0P01ge6A3U+YpXcm40=;
        b=zfcXdKx1vgYkMGNVEM69mFHvmQjKB6ZC6cJaXyeTUK7dYB1jEV8FAsNUlkBmoKuoPO
         Vx70j9FzDaXHYJCEzfQRzLMIt4wUyHFqjH0o3hokgtqZ+lUcfbJQoRkCodetaBB514ai
         wzMKlmbz4U2PD5/3+lpxFOvxi9Ctps5rExb//ZNKjTwCJgDtMKOaMGX6pzOdvg15sFjQ
         MhB7r0r6v3i5aO1snZgawSP/tIoueISoCZx8VtSXf4vgJdfw1oD5RG/TYAhAkKof3wHD
         uwDfg7J7JdQAnhOuyN4QjWfiQILYXa38vHNDcvltvyEvUhbYhouPtBV2qE0OXIiK5YL+
         dA9g==
X-Forwarded-Encrypted: i=1; AL+hErEadJJZsD+dckDw7dMP17AUkNGNbSDysyY1/JIaOdm1LE16e0Aytq25LVcP2N7t6iUHuDylLVMYkMc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HUm6gqp1XTtIa0pJmLChxPqH9camlEuRkgbVugJ+fjKH512GF
	Z6jixrFR9feyQwJoQ9qDFr1OHltdNLxuXO9WB2oPtukd7DVfC90nKcQBenuwJhRnnMOplTt1xFQ
	4n2Pcw0U3al5fsZjCe8yolm/j8MXrXy5MSbtGcXT2/v8ZO2S/FmX7YRH7i028si4vnE7EC0s=
X-Gm-Gg: AZFdTZet9+TqjnpC4U3pHKSI12KL8jQV8JzCOB8PZPFFApAs6w2UoEOkAX6gXfYGAyC
	flFYYF2kCRQ68+O/4XAJkumQfVXPTiP6L8ir5+WDeJYEp8i22QnfiLFd2sY9iIW16b6xMB9akSv
	6dC5t8Ai1mMXINi21liarhezwonJouNt1Ktq2VbMFkKHWnlAGGpDqqojDJ1EmNjumDDHun5tIMj
	9+AmKEvjqfJLwOltbbwkUe+PAvQyFvG0JYrK8VB53vRa417TI9tt929ckpLSeUWfWp7PFESNEc6
	CA2+biV7m7QM/bAAcwSWC2BUoy7hLes8kQiQM/c68O949uRssKFXX8uxcTT1NtOoIaT9hVTvBS5
	VgHUjUU+EYdoiJA5xwr44CYR+JfF2jxugbKL3UdAG8yEMBq8Ggkcpw+phIdHvPfGU8OLdRyb1tw
	U2SJnB4g==
X-Received: by 2002:a17:90b:5684:b0:3b5:8f72:e476 with SMTP id 98e67ed59e1d1-3b5cb6571b7mr1214790a91.15.1796300565024;
        Thu, 03 Dec 2026 04:22:45 -0800 (PST)
X-Received: by 2002:a17:90b:5684:b0:3b5:8f72:e476 with SMTP id 98e67ed59e1d1-3b5cb6571b7mr1214775a91.15.1796300564522;
        Thu, 03 Dec 2026 04:22:44 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:22:44 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Subject: [PATCH v3 0/6] ICE: Enable runtime PM support and fixes
Date: Thu, 03 Dec 2026 17:52:21 +0530
Message-Id: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAP1eEWsC/32Nyw6CMBBFf8V0bUk7lJcr/8MYUsogNbwLjYbw7
 7a4cEPcTHKSO+esxOCk0ZDLaSUTWm103zkIzyeiatk9kOrSMQEGMWcAdFR9m2uF+dDm2MmiQRq
 qqAReZBkKIO5xmLDSr116u3/ZLMUT1exNflFrM/fTe69a7nd/A5ZTRqtEpoKlsYojfu2NCcZFN
 m7bBu4Q37HwM3F+bAJn4kmCIhJlXAEcmLZt+wBgM85xFwEAAA==
X-Change-ID: 20261022-qcom_ice_pm_enable-3c5d21b99e42
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Gaurav Kashyap <quic_gaurkash@quicinc.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: 6sK104FfJ_D_x7HDGqARqZ-kIgnyCf6C
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfXwp7TMBvwPZxK
 YNN2/63M1ez52bhdl+EInX5uC4lzyTx5CMi2AIykjJ4QRmy6WkJplY7KYtuaV72pE0/kjELd3P8
 6+F1lTUlVdXd9l1k+vRFocJuMmVUCVDqADDiESUA/CEnEyCfATj50Z1PHZnKCjspkn6FYxuspkP
 IveWXcb6SWBAM3Zk9jGZ+tigVfWhyfrH9yzqotjARnLI7pLFdBn00A8lHCd20FJKsJ+E/UtV8+j
 Obxktuz7axjMZYpO1Fp8A70R+gHSFkSuRwgNsRfu8aeLCN8XwGkar26FQVxLxGLV5g3s1S6VFMa
 XajHeKWwdXKqVyAotAat/p5MdUlbhQT99NF7r26RSHytqmaYVbiUWryUFlIgKlkROKYOvlFEgS3
 Pl3+zV+DWl4znvgKq1jN4NBUvj5+IMwdn7bcPC7mui75lfVBrksJosG/YW+zH7CxVPIK7XN0sc7
 nVRYxUaxXgskex7l2zA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX7aoA3fyC2Fki
 uJe8IHVkQpCFSs6W/mofRkfYHAO8qp9l5tUIzFL90+q9jGTfLFSb9HVbNnHubNfEHIqQlXGygH6
 Eon02n2STJkKBNnbRJ80Qjif4oZ2wqc=
X-Proofpoint-GUID: 6sK104FfJ_D_x7HDGqARqZ-kIgnyCf6C
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b115f15 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8
 a=COk6AnOGAAAA:8 a=QyXUC8HyAAAA:8 a=bLk-5xynAAAA:8 a=w2cEhakF2iJFWMo25o0A:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=TjNXssC_j7lpFel5tvFf:22 a=zSyb8xVVt2t83sZkrLMb:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030049

This series fixes ICE initialization sequence where ICE is modeled as a
standalone device and referenced by storage controllers through
qcom,ice.

Currently, ICE driver enables clocks during probe and keeps them
prepared after probe completes. This keeps the ICE clock voted and
hence, any key programming call from blk-crypto succeed even when
storage driver don't have valid ice instance.

Add runtime PM for ice and link with storage consumer so that PM core
will take care of calling ice suspend/resume sequence. Post that there
will be no consumers of exported ice resume/suspend APIs and hence, drop
them too.

While implementing runtime PM on ice, I noticed couple of other issues
like core clk left enabled on failures of iface clock enablement, and
require polling to complete hwkm bist tests. Make these fixes along-with
this series.

The sequencing bug i noticed in initial versions is fixed with
device_link_add as ice clocks are necessarily on when storage is runtime
active.

=====================
Merge strategy
=====================
There are fixes in storage drivers(sdhci-msm.c and ufs-qcom.c) alongwith
ice driver so better to merge from soc tree with ACK from relevant
maintainers.

Validation:
- Standard and wrapped keys
- Hibernation sequence

Tested on shikra-evk, kodiak rb3-gen2 and sm8750-mtp.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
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
To: Harshal Dev <harshal.dev@oss.qualcomm.com>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
To: Eric Biggers <ebiggers@google.com>
To: Ulf Hansson <ulfh@kernel.org>
To: Bartosz Golaszewski <brgl@kernel.org>
To: "Martin K. Petersen" <mkp@kernel.org>
To: Gaurav Kashyap <quic_gaurkash@quicinc.com>
To: Adrian Hunter <adrian.hunter@intel.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-crypto@vger.kernel.org
Cc: linux-mmc@vger.kernel.org
Cc: linux-scsi@vger.kernel.org

---
Kuldeep Singh (6):
      soc: qcom: ice: Fix clock unwind behaviour
      soc: qcom: ice: Wait for HWKM BIST to complete
      soc: qcom: ice: Fix error path on resume failures
      soc: qcom: ice: Add runtime PM support
      ice: Link storage consumers for runtime PM
      soc: qcom: ice: Drop exported resume and suspend APIs

 drivers/mmc/host/sdhci-msm.c |  36 +--------------
 drivers/soc/qcom/ice.c       | 105 +++++++++++++++++++++++++++++++++----------
 drivers/ufs/host/ufs-qcom.c  |  37 ++-------------
 include/soc/qcom/ice.h       |   2 -
 4 files changed, 88 insertions(+), 92 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261022-qcom_ice_pm_enable-3c5d21b99e42

Best regards,
--  
Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

