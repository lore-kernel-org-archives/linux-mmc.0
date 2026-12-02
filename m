Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218418;
	b=sH/pgwVAvFpDgJabgaXXK+VT5N0HjlhuEUSVP7sZU4lysLq6qAaCg+zYiiM8knn3f186
	 SYPqyB7y0H3F2K7hoixR/hjbbWElpzLgRL7P7NRoOF7CQfQpBhq2oFcKUyRI+IUvaXfKM
	 Pcj+Y1F/gv8P5WpFj8WUWqZIz0Hvsc48uTI80xb/KwsivAtc6MH4hj7mnb3x3NHq42c3C
	 g7qe6D+hOKyIBsxMmQfl+ZKZUkG0W4CiAy3/QL6kMc7s8K+/dKOe8jENLt8tTh/ZV+4nI
	 0znFPWti6rfzbNNnB1Y0EuG5ln7OnXhY52nVaD5rIlrPM0K5IlkMsvcLq3k1FZffQAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218418;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5DlvbGppuQkRlIr4Y599axauzNAYfqltUsFcElD9+so=;
	b=BSxOxRTcoU0bRDdb1wcmNRS+xrlTwG0ZXN7qo2tUWkPfoUcAVX6OH03RvvWmZTvoeRmL
	 y8eT4BnRp+cJl0cv585V5rTsJw5GiXevEAhEzsin5TrXRJKbVZNL5MLrNe4T3YN0bQZID
	 AoQyJxsgs5maEF2S7WkY9MQpZGTh12eVqFu9MoR+sBLxw4HFHvIr4D0ha8box7k5l3gJO
	 cFhsIRSg1RqO1Dt4zNski+Qz1i9Yy3/aIMen0v+41wG0vjsej4kuvvdIQoWsFhQVpU+j6
	 nvEMrqCf4CHu0DzdJ39+A5TsaEpxEgKuASCwjyHhojZm0SJ8Y5eBpj3jKU1wn6F26UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ostDQ7iu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UO8WX2HF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D23606A322
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 13:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67D23606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ostDQ7iu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UO8WX2HF
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B2dSD848601
	for <linux-mmc@vger.kernel.org>; Wed, 2 Dec 2026 13:33:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=5DlvbGppuQkRlIr4Y599axauzNAYfqltUsF
	cElD9+so=; b=ostDQ7iuc31rt8jELYpYhdsUpkZxY5e8We8H4zBUU3D0WKO88OS
	fjX8Upbb3Q//+Y8+LyQcP6dczZyaDtepCBnMIS1yEJD76gf6jxhjiY2a6e3WOR4w
	V4h5q5ltz5hf8ig24NPfp6U0xzt3sL/CgeI2Mo92EHLgNRaay+d3M4kd4I2SkrQK
	0nFuYFhWknZiNluY3BbSbSC5kts8skGzbvmlwn9errWMoqZ62PDJRDyKdtLWUBWj
	6BZCp+YcZVCq0FCQPYrQf0agw90EkoWAJc5v85nr55UzYT+CfhKY2ot1vABYcUHR
	cq2uaZRMcG+XZVXSBhw6Dz4zOZdw41JaRBg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj430h3q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Wed, 02 Dec 2026 13:33:37 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-934963b2bc0so2274326685a.3
        for <linux-mmc@vger.kernel.org>; Wed, 02 Dec 2026 05:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796218417; x=1796823217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5DlvbGppuQkRlIr4Y599axauzNAYfqltUsFcElD9+so=;
        b=UO8WX2HFjsji5AvTNzOA+yoV/lBw4FQDP+fm/NgyIYtKBU4tnJq2yyrmM/pRG6GEEb
         mOEMZalCRUucfbJB0vQD+i7FgLYfTp2NM+K4jWAawHWv0c4bGDiMb8S2o5BB+09NYeBM
         DfbwoNyXxQF+Ytf4hzUFKESsvPtjUtWRBTj7mdUJNSTtIpJlUQ2gaE8OeJv91E+c40zF
         mw+lL4/wCcXr41MjF5pOrqbR0NXZsEuTDPDfHgC398mAuPIJbW66J7TqvJR3ZNdCyXr8
         nSZur9qcgoQwla3B/JOlfAs23rhhXvs2XN6whuuKm4tV9PTeSbzVlHEMZ7j/J/yNTu69
         thfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796218417; x=1796823217;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5DlvbGppuQkRlIr4Y599axauzNAYfqltUsFcElD9+so=;
        b=tx4xfipfToP4PVhCAB9+Dw/RV0Q0ZJfBHXr26hKrOqiIENTjHwL3nx7aR8lgT63A0f
         9M2/qteaX7Os8QCs8XC4ChGarsrQ4QB9o7rKK85R9axXfXV+/3CWfplJL555xBrkiMQR
         ubYmX+TRN2GNF7XJq7YUkLCuZYAp9vhmrfoMj7Y6XszDsFUbCCIaiQ9HJ0MjBnm0VMa4
         2AGyNcSs1RTWRGCqUcH6c8rFwD+9bGUFlfE1EP1BRwaDxEXMtidaz+R5BsR17CQBCSVm
         xX3xHJbqGToCApvAl1oB+itTpQQXcJx//0auZseuUKdYN+8bsdNQBAGhqirVZYTVNg1a
         St1Q==
X-Forwarded-Encrypted: i=1; AL+hErGWzsbuf5F/4F6RoHjC9Ud7OjciJAM0zq5wTMDbTd7N+/ffoEHLVOvMsyKV5TgF3IUww7E2gU2tjMs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hLbYLW7DLWf6lFu7KraMkCiSSw2qJB+ZNQd0oznbPek7nLsEF
	vGdUm3FAEcHrc3Y8WsGCIJOjl4ZzEA5L1AsET301qqH7Es692x77xXXWDbmZ4xWjK9ldZnKrM87
	gAjS+9IXt2vQuev5QoIbFDRfLKVE7f66LYrZbw+DKUAwdndTBvWhaj9Gqw0ae96s=
X-Gm-Gg: AZFdTZcEURbSUYqF8qJODhu9pCXQ3T50OqGl7C90rLCrhwae6OJ+XNzlKc8QErGeQGb
	0ZqBqAqDVCFx5VDzqfnThbjbQBHD6pB6kGsSVSzUH9H17T/AFxbASZYiPTlshoSJjeu5ZfrfjRV
	Z4wLoelDzocP9vLRrPk2rhQtJZ6idzAq+5E5adA1al5kpCBPimsnoWKoZmIvq60nLzpydbWb/4Q
	eFRdmFAWrFDtCLySiyxHk23hi5jfY+ftxJzC9VBoW+6h8BuC806VNecAMdaH4XNohqZ/K+Lo06y
	TQRV8Fa/eDYydALwUz4Zs/tt5JlbUU6TwO1bozeKhygUCulDiIxc9EUs/ePCxRcVjrECK5RKRMk
	fYWRA2LmXdVplqzgFSG+BZFyoi1LErOfix9r0m8cELBokuBACElxneZpueopucW9mjIVmfpPFA4
	ybqSRBuxnvWkahJ7YlFWEqXImhO9OUYj8=
X-Received: by 2002:a05:620a:730d:20b0:94a:96e:82c with SMTP id af79cd13be357-94a096e0bc1mr3256763685a.6.1796218416488;
        Wed, 02 Dec 2026 05:33:36 -0800 (PST)
X-Received: by 2002:a05:620a:730d:20b0:94a:96e:82c with SMTP id af79cd13be357-94a096e0bc1mr3256759785a.6.1796218415899;
        Wed, 02 Dec 2026 05:33:35 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba854bed08sm14517001a12.30.2026.12.02.05.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:33:33 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Linus <torvalds@linux-foundation.org>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Cc: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Subject: [GIT PULL] MMC/MEMSTICK fixes for v7.4-rc6
Date: Wed,  2 Dec 2026 14:33:31 +0100
Message-ID: <20261202133332.143246-1-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfX2yKbPnJSHrs5
 7OrJrwIhhLaU40GWJb/pww+MgRz1HclM42lVAbjiZ0qgBWLOejfQYHEcCQ0pgS6lOzBw7v1MgM2
 C26xv2pn7cUyaIhjFj2k1khp05lIsV3F/AtdnRfqfOD9Sjz+BxDCJPyZR6dhgetidQz2FG0vEo5
 uYMk7knUFwBuGMmVHbSUJwUp2rPVvtMlrU21Te2xGq1jGNzIzvTwbBzZzdmiESz4RRByWF+SHTX
 RVnHYbueTosUvTVMQ9K+Mn9tYPwwQ1bSBH9Z3S4DwoEKPkmjgS9korTckvfzHq6YI/O1zz+7NTl
 e8ZtL81rf5+GB+Hgqov+j6WKuY7o1TYT/j1pZpGGjoBikeAXFXR2UR6qbrGAJooRHbk5LvSZmB8
 qlU2wIa1hRplCm2xPz4wKBUIqok4VB4HIjut6s0nHu0HhpL9FBdTuTtv0ptx2bZolk7Hz+Dg8Xz
 NzZu6pVDAc0czo1RU4A==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b101e31 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=xeHmFgyXb40my9BPrb0A:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfX9wu8WKXtYZyq
 kw5OODvz629LdbnYS4uiJ6YKfPfLPHD9CZzeGBltUxa1ceoAf0h7lEyVl5Avvc1VxBja5ilmY7i
 VPJ1UNJrRbTG6wEODW2hkn5CSzlF56c=
X-Proofpoint-GUID: slOKZ1kEqPlt7TVdboMMsrCQH2khzfZM
X-Proofpoint-ORIG-GUID: slOKZ1kEqPlt7TVdboMMsrCQH2khzfZM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020053

Hi Linus,

Here's a pull-request with some MMC/MEMSTICK fixes intended for v7.4-rc6.
Details about the highlights are as usual found in the signed tag.

Please pull this in!

Kind regards
Ulf Hansson


The following changes since commit 6b8b1e8827837bf4cf1f87219038fddae9e81b0b:

  mmc: jz4740: Remove the host before resetting the controller (2026-11-05 18:56:25 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/mmc.git tags/mmc-v7.4-rc1-2

for you to fetch changes up to 428260df6b8740cfbcbd83c6279109c996366d08:

  mmc: bcm2835: restore scatterlist after DMA setup failure (2026-11-30 17:01:45 +0100)

----------------------------------------------------------------
MMC core:
 - Saturate erase timeout instead of overflowing
 - Use GFP_NOIO for SD cache flush buffers
 - Fix probing of SDIO functions on ACPI systems
 - Mark the end of a truncated scatterlist
 - Clear MQRQ_XFER_SINGLE_BLOCK for new requests
 - Add ISSI IS22TF128G eMMC to fixed secure erase time quirk

MMC host:
 - bcm2835: Restore scatterlist after DMA setup failure
 - dw_mmc: Fix support for clk-phase in DT
 - dw_mmc: Fix races at remove
 - mmci: Fix support for tuning for stm32
 - mmci: Do not count a data CRC error as a complete transfer
 - mmci: Reset and restore SDMMC state on system resume for stm32
 - rtsx_usb_sdmmc: Allow legacy SD init after CMD8 timeout
 - sdhci-pci-gli: GL9767: Wait for UHS-II wakeup before LPM
 - sunxi: Report manual stop errors correctly
 - sh_mmcif: Fixes for DMA and sg_miter handling

MEMSTICK:
 - Remove the host ID after device_del()
 - ms_block: Fix memory leaks and double free
 - mspro_block: Wait for running dispatches
 - mspro_block: Don't hand a finished request back to the host
 - rtsx_usb_ms/r592: Fix races at remove

----------------------------------------------------------------
Arnd Bergmann (1):
      mmc: sh_mmcif: rework sg_miter handling

Artem Novak (1):
      mmc: bcm2835: restore scatterlist after DMA setup failure

BeaCox (1):
      mmc: dw_mmc: drain bh_work on host removal

Brandt, Oliver - Lenze (1):
      mmc: dw_mmc: Read clk-phase DT settings earlier

Changyul Lee (1):
      memstick: core: Remove the host ID after device_del()

Christophe Kerello (3):
      mmc: mmci: stm32: reset and restore SDMMC state on system resume
      mmc: mmci: stm32: release the delay block before enabling it
      mmc: mmci: stm32: use the delay block above 100 MHz on stm32mp25 SoC

Guangshuo Li (1):
      memstick: ms_block: Fix potential block buffer leak

Hans de Goede (1):
      mmc: sdio: Set acpi_device.power.flags.ignore_parent flag on sdio_func companion

Ho Jie Feng (3):
      memstick: mspro_block: don't hand a finished request back to the host
      memstick: mspro_block: wait for running dispatches in mspro_block_stop()
      memstick: ms_block: don't erase the old block of an unmapped LBA

Jernej Skrabec (1):
      mmc: sunxi: Report manual stop errors correctly

Jonathan Schmid (1):
      mmc: core: clear MQRQ_XFER_SINGLE_BLOCK for new requests

Kees Cook (1):
      mmc: mmc_test: Set "cnt" to the allocated size explicitly

Mateusz Nowicki (1):
      mmc: mmci: do not count a data CRC error as a complete transfer

Matthew Schwartz (1):
      mmc: sdhci-pci-gli: GL9767: Wait for UHS-II wakeup before LPM

Michael Haener (2):
      mmc: add ISSI IS22TF128G to fixed secure erase time quirk
      mmc: core: saturate erase timeout instead of overflowing

Myeonghun Pak (2):
      memstick: r592: shut down the detect timer on removal
      memstick: rtsx_usb_ms: disable poll_card work on removal

Samarth Narang (1):
      mmc: sh_mmcif: unmap DMA buffers only after the transfer has stopped

Sean Rhodes (1):
      mmc: rtsx_usb_sdmmc: allow legacy SD init after CMD8 timeout

Thomas Fourier (1):
      memstick: ms_block: fix double free in msb_ftl_initialize() error path

Xiaolei Wang (1):
      mmc: core: use GFP_NOIO for SD cache flush buffers

Zhu Ling (1):
      mmc: core: Mark the end of a truncated scatterlist

 drivers/memstick/core/memstick.c    |  2 +-
 drivers/memstick/core/ms_block.c    | 13 +++---
 drivers/memstick/core/mspro_block.c |  9 ++--
 drivers/memstick/host/r592.c        |  2 +-
 drivers/memstick/host/rtsx_usb_ms.c |  2 +-
 drivers/mmc/core/block.c            |  1 +
 drivers/mmc/core/card.h             |  1 +
 drivers/mmc/core/core.c             | 19 ++++++--
 drivers/mmc/core/mmc_test.c         |  1 +
 drivers/mmc/core/queue.c            |  2 +
 drivers/mmc/core/quirks.h           |  9 ++++
 drivers/mmc/core/sd.c               |  4 +-
 drivers/mmc/core/sdio_bus.c         | 24 +++++++++-
 drivers/mmc/host/bcm2835.c          | 13 +++++-
 drivers/mmc/host/dw_mmc.c           |  9 +++-
 drivers/mmc/host/mmci.c             | 63 ++++++++++++++++++++++++-
 drivers/mmc/host/mmci.h             |  4 ++
 drivers/mmc/host/mmci_stm32_sdmmc.c | 28 +++++++++---
 drivers/mmc/host/rtsx_usb_sdmmc.c   |  8 ++--
 drivers/mmc/host/sdhci-pci-gli.c    | 29 +++++++++++-
 drivers/mmc/host/sh_mmcif.c         | 91 +++++++++++++++++--------------------
 drivers/mmc/host/sunxi-mmc.c        |  6 ++-
 22 files changed, 252 insertions(+), 88 deletions(-)
