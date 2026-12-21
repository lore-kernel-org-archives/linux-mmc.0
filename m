Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876779;
	b=GsTDY2SW6eu8ge1k/hH0HFXZWm6E+i6LyDi5uuP/xj85NBACK4Bvur0OSsUINNWmJznH
	 Tqi7qViS+NOLpzO/r+DSCHv4OOG8JUhi0HO59+cZQFlC02ehzGY1gK1DbCaPZ6oEgUhZj
	 UndhuG3Mx+xVxmCG47D8eTmIH+t5W6DuEUKlj1kod6AeOfRrbZgXuRO+94aiHsJMFr8f6
	 wpdqqZfCQ3VHYz/QtEVzJgyJX4DdqFU3KgRaPF1t0Tt6MRjYmEb94j3FfLz4Kd8T3uXDC
	 fDCKRY9q3Au0FnqeEnrFZ3bv/P9JgrtnhXf15mp6MCsZ/g0zKsSZ3gb6LRkluWrLVSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876779;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kIcsP/MfIW5Lb9Eu0u6a4FeKRoC35AAyxd4tQj4/47U=;
	b=3+HPap7zq28gmbYfdtIXGGf8xpCazSNOZJpuDHRWdJIbz2felSsPVw6jcvejg+CSufcG
	 EBf7Cos9Qn7W+w/sCrpAM2bYrCzkoVHvTOlLpBS2ha7F/spYdIqRmP6dEFd7M2IG4JbCT
	 ccKxx7H1Bnrq9aTLCxiAQHnlzvwlaqQ4v9oES87cYqUUjjhtd+7lxg9gQPv6Nqifi57xA
	 9SjjwPtDrdJdiJTRf43XvzFTjTbEfLUWDkExXIyYv1kocZtwMRiR/Mg4HgA2UR1CpYBEj
	 xNr++isLwoF/uktrIlS27Rxg745HB3dFEDUHfsZbzpe/9LPw9wlvsmLm6iTzRkD7KVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="gx7/yOFR";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="B9R/gQHE";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FE0606EB11
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 18:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33FE0606EB11
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gx7/yOFR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B9R/gQHE
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFSCna2884756
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 18:12:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=kIcsP/MfIW5Lb9Eu0u6a4F
	eKRoC35AAyxd4tQj4/47U=; b=gx7/yOFRIidHQ95nIVy313ibJTPTWAJnSajiU7
	GeqUIJW2DmfKKb+hTNBQXDaWDFPAOhmyBd2Y2vkDtfDtwu7h53f8acjGM7mvCnGJ
	moK806WNaGjtKrkUAUZEm877+2SRRDOgAlFw4NfJNny2FAh2P6iFYLHQRTbtaKJM
	KhCSwfhXH2TslxfyrCANnY5OWE6R7PmDCtMO2l/+DJcBgUFFAQIW5mJOAyIDTqEa
	InxTtEXOVgarwyAtTL+gLGr1CyYBXbvBE5BIh+PAyXC+and9t+L0JPK8bzCJai4y
	f3Hh0ejcP5LeoipyU/GdQOpKnjZMesMss3IV+9HZOAUZ0ubQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1jaed2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 18:12:57 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94d50bd21f9so965736785a.1
        for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 10:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797876777; x=1798481577; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kIcsP/MfIW5Lb9Eu0u6a4FeKRoC35AAyxd4tQj4/47U=;
        b=B9R/gQHEYQEvkPQ6V32EuTWgosGBop3B3JouJk6aF5Y3+frkNIY9RmvYYqkiH7HxgC
         ssttMm1krecEhtiB/WBqz0zc0d1KVshfgizfuDvAXWNnYJnrP+QTJ6+4kVmSw9fxcuDA
         BC5Kwae2pRovHip1mOe6SnFUA7187SoL0VbLojfN1riiJyN+ivKNg07PjIcTH6FNUZKa
         j/FNxEyD5v0PFld31enMnRuegL0xzca38aY9tDHSQctvPQgPignNHYzTxUIteIMRQ8he
         NmNsZF+cLhlXlA2/o8cpSTfOdBVnc7BinKD/sZoe0bQvZKRYufWOcrgz1/VlbdrZjEd9
         CeRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876777; x=1798481577;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kIcsP/MfIW5Lb9Eu0u6a4FeKRoC35AAyxd4tQj4/47U=;
        b=cdMtjtqwVp0hpnYfl2C5jfnkoEoQT6PfmDEwfJByQwezM1bQRrAMybrxiohXKyUQMZ
         dPsI3hgblV22Db14E4pcgjj30DDZbP8mUtrJ9JYimVxfupEbKbrUlj9JverK6qObbvTP
         KQfgTKVfQYT8NsEQDAdZPAVwNsScHU7dvr4Q2SpXXOwriUXOVYWbSoqRo5TaUZg0pFEt
         E2KqcT+teeH9BDNzcNA3ta60F2sfqn/F5x8ko4z2Pk5UklYyLqdajN/HGSAbEY9aJLWO
         nNt/EuTOgejjK8ITnFxxOT4Wn65UmhTS2rs0wKZ7GXJcj+weqvOITmkr4iaxoipJDSzC
         Lj2w==
X-Forwarded-Encrypted: i=1; AL+hErFd+gddwC4LAF5b53Hswcni36lbzjSwgoOVcDRB5U/EmFDzUahHv+ersKr/jzXgsbBlJ44X4jfYd1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFt+3gxaOCuuceHW6b3T/NfPb8IHY/hq39Y5lioNAr8dgJyCsNb
	boMF3FvG+sS5Rls5d2oEqsa9HSVGQj9WZZK82dJsQwagucyqRxsVspS/2XL7z8fOYkOvkuUXVdE
	0hdhuv6Rrxy3vtQ7pLtC7zPh9XXgQ6W8wGf0jQdhUUzNwQWRoJzoM1cYxcOdPvy0=
X-Gm-Gg: AZFdTZeN6BgBmE6WJhskNdERI8FTmpEunhqdkXHHGtGhLXAGDO3r/ojyiCQCiNsmiAP
	Spwfa9SzoNgAvBLpk3TRB0/5fawCJUJT5rcax+dKSbX7vDXf+YrHycHRKbHRIJy4/z3UKjEbvS5
	ADLS1OXazMPZZ3AXVQrA2HYXiSo/6R+hC9QSM9bdsajBPQPE/EV3le0QIn7vdwmx53U6nU07iJS
	bce4tKC2V4nkS+CyrBq1vQCMMrbSUNMt2qv9yO4fD2MV76WrhTf3oGymSsQoG9n/XNszqEs7cg6
	IHTLU7Kr5lprb0/HKITx0sLw2H6bDoh6xjdMhg/u4MQYPevlu/uzmDd7NeUdk/KGO6JInr6ofUy
	YddBY+ZV8S+vrfI0DAANZyWz4guYPfrknYad+r8Gczy59L38PfLoeqT8ocHZrEiz1eeVIlO6bvG
	1kWHVvq5u0Kz0Jx3kHnjj7LnH5xGC0lUVharmWvEJytw==
X-Received: by 2002:a05:620a:1a0f:b0:953:2649:e4a5 with SMTP id af79cd13be357-9532649e744mr1055973285a.82.1797876776665;
        Mon, 21 Dec 2026 10:12:56 -0800 (PST)
X-Received: by 2002:a05:620a:1a0f:b0:953:2649:e4a5 with SMTP id af79cd13be357-9532649e744mr1055965785a.82.1797876776052;
        Mon, 21 Dec 2026 10:12:56 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d0b9893065sm926378a12.34.2026.12.21.10.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:12:54 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Linus <torvalds@linux-foundation.org>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Cc: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Subject: [GIT PULL] MMC/MEMSTICK updates for v7.5
Date: Mon, 21 Dec 2026 19:12:49 +0100
Message-ID: <20261221181253.361602-1-ulf.hansson@oss.qualcomm.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MiBTYWx0ZWRfXyzU1CEiu/XBI
 Y8wq/Lj0c3s9wOMae9WYKR0xRj4wPP6jejRmnV+PnIk1tx7tFIJ3t+LhoXicKU1Z421mXz80xPQ
 opo62IxMNUm9vcue9Sf6WCIqlAqJEeY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MiBTYWx0ZWRfX4F9mZQhkx5vk
 GbkH8fDqGhFRB8T1x1JuQRFc6TiSjvFQLDQMx7xR02AQbPkZn+cR47G+dAk2rxwzLlpg79C2h2w
 vNWpstR6HbnCbXwHLpJEMRqy/WfUt6O0TgATrQtK3AXxZo/TC0BSB18HP2ITuWBYaP/cZPasNFM
 sjHOi3gEgqjC7tV2pIp9N/Q0+U0lQbCLhwv4oByM+SD1jmc9EMG5SO8iSLmunD6PxHnohVKBFKQ
 87g6ybi1kEH+IMFS4uIJz3QIRNIg2gfoTdaZ2ZcHsBVvetNpRRxvk4jEnfDU4WpBjUeLJPbT2Rl
 WV9zAuRu5IT6AndsDyTnI/OI128MArp8UH4nNrO89SNHhGF/dXKlyn3vzXvbiFk2bssF/7eiGi0
 9i6z+5RlPsVKa+tSMpms9l0wDEzZM/4xMMeCHm1ecARsIJvtE7hlJSNycEuXJtlumH80e4O4YJg
 5xBwvYaU0JbW/h+c4iA==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b296c2a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=hsrKT81l_YtjkM1KWUYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: Z3OVN5JTXeoxOkZsbMsIBeQxNAHN0oL4
X-Proofpoint-GUID: Z3OVN5JTXeoxOkZsbMsIBeQxNAHN0oL4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210042

Hi Linus,

Here's the pull-request with the updates for MMC and MEMSTICK for v7.5. Details
about the highlights are as usual found in the signed tag.

Note that, I have received a few reports about merge conflicts with other trees,
but those should be trivial to resolve. Let me know if it causes problems.

Please pull this in!

Kind regards and enjoy the holidays!
Ulf Hansson


The following changes since commit 428260df6b8740cfbcbd83c6279109c996366d08:

  mmc: bcm2835: restore scatterlist after DMA setup failure (2026-11-30 17:01:45 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/mmc.git tags/mmc-v7.5

for you to fetch changes up to 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3:

  mmc: dw_mmc: restore IOS on runtime resume whenever card power is on (2026-12-16 16:12:04 +0100)

----------------------------------------------------------------
MMC core:
 - Add documentation for writing SDIO function drivers
 - Add secure erase/trim timing quirk for Kingston MW2816
 - Add support via DT to keep an eMMC powered on at system suspend
 - Add support via DT to reset a powered on eMMC at system resume
 - Fallback to retry without UHS for SDIO if UHS init fails
 - Limit the CMD23 block count on eMMC
 - Skip CMD11 for SDIO if I/O voltage is already 1.8V
 - Use the correct ios vdd when calculating vqmmc for 3.3V I/O
 - Wait for idle before switching partitions

MMC host:
 - Various small fixes/improvements for probe, remove and error paths
 - dw_mmc: Restore all settings at runtime resume when a card is powered on
 - dw_mmc-hi3798mv200: Fix CIU clock management
 - jz4740: Apply DMA max_seg_size limit to unified tx-rx channel
 - mtk-sd: Add support for MT6797 and Airoha AN7581
 - renesas_sdhi: Add RZ/G3L SDHI support
 - sdhci-cadence: Enable probing from ACPI
 - sdhci-cadence: Improve support for tuning and DDR speed modes for SD6HC
 - sdhci-of-dwcmshc: Add support for StarFive JHB100
 - sdhci-of-k1: Add support for TX tuning parameter from DT
 - sdhci-pci-gli: Add support for the Genesys Logic GL9768 variant
 - sunxi: Build IDMA descriptors from mapped SG list
 - sunxi: Distinguish CRC and timeout errors
 - usdhi6rol0: Remove the driver for the obsolete HW

MEMSTICK:
 - bcm577x5_ms: Add Broadcom BCM57765/BCM57785 memstick host driver
 - ms_block: Wait for a power cycle to complete

misc/cardreader:
 - rtsx_pci: Fix support for system sleep

----------------------------------------------------------------
Adrian Hunter (1):
      misc: rtsx: Avoid wakeup events from runtime resume during system sleep

Andrew Goodbody (1):
      mmc: omap_hsmmc: Do not log error on probe defer

Arnd Bergmann (1):
      mmc: sh_mmcif: fix error handling

Avi Weiss (1):
      memstick: tifm_ms: use the correct DMA direction on removal

Bart Van Assche (1):
      mmc: block: Wait for idle before switching partitions

BeaCox (1):
      mmc: dw_mmc: cancel the watchdog timer on remove

Ben Chuang (1):
      mmc: sdhci-pci-gli: Add Genesys Logic GL9768 support

Ben Grisdale (2):
      dt-bindings: mmc: mtk-sd: Add MT6797 compatible
      mmc: mtk-sd: Add support for MT6797

Biju Das (11):
      dt-bindings: mmc: renesas,sdhi: Document RZ/G3L (r9a08g046) SoC
      mmc: renesas_sdhi: Clean up whitespace and add OF table sentinels
      mmc: renesas_sdhi: Add clk_mask to support wider clock dividers
      mmc: renesas_sdhi: Add max_divider field to support SoC-specific clock ranges
      mmc: renesas_sdhi: Add SDHI_SD_CLK_CTL_DIV1 macro for 1/1 option
      mmc: renesas_sdhi: Make clock divider mask configurable
      mmc: renesas_sdhi: Add tuning delay support for RZ/G2L
      mmc: renesas_sdhi: Add TMIO_MMC_INTERNAL_DIVIDER flag
      mmc: renesas_sdhi: Add optional axis/axim reset controls
      mmc: renesas_sdhi: Add write32_hook for CTL_SD_CARD_CLK_CTL register writes
      mmc: renesas_sdhi: Add RZ/G3L SDHI support

Changhuang Liang (4):
      dt-bindings: mmc: snps,dwcmshc-sdhci: Add starfive,jhb100-dwcmshc
      mmc: sdhci-of-dwcmshc: Add support for StarFive JHB100
      mmc: cqhci: Add support for setting the Send Status Command Idle Timer
      mmc: sdhci-of-dwcmshc: Set CQHCI command idle time for StarFive JHB100

Christian Marangi (2):
      dt-bindings: mmc: mtk-sd: Document support for Airoha AN7581 SoC
      mmc: mtk-sd: Add Airoha AN7581 MMC compatible

David Yang (1):
      mmc: dw_mmc-hi3798mv200: stop treating the CIU clock as the card clock

Deomid rojer Ryabkov (2):
      mmc: core: sdio: retry without UHS if UHS init fails
      mmc: core: sdio: skip CMD11 if signalling is already 1.8V

Eric Curtin (1):
      mmc: mmc_test: Allocate the scratch buffer with the test buffer

Francesco Saverio Pavone (1):
      mmc: dw_mmc: Demote the data timeout message to dev_dbg

Frank Li (2):
      mmc: use dmaengine_get_dma_device() instead of chan->device->dev
      mmc: use dmaengine_desc_set_callback()

Guanxin Li (3):
      mmc: wmt-sdmmc: release DMA descriptors after stopping the host
      mmc: atmel-mci: fix PDC bounce buffer use-after-free
      mmc: moxart: Stop host before releasing DMA channels

Ho Jie Feng (3):
      memstick: Add Broadcom BCM57765/BCM57785 host driver
      memstick: ms_block: keep the power off during a full msb_reset()
      memstick: ms_block: add the missing newline to the parallel switch error

Jernej Skrabec (3):
      mmc: sunxi: Set the IDMA DMA mask
      mmc: sunxi: Build IDMA descriptors from mapped SG list
      mmc: sunxi: Distinguish CRC and timeout errors

Jiawen Liu (1):
      mmc: sdhci-s3c: handle interface clock enable failures

Jun Yan (1):
      mmc: sdhci-of-dwcmshc: downgrade HS200/HS400 clock-reduce message to dev_dbg

Kamal Dasu (2):
      dt-bindings: mmc: Extend keep-power-in-suspend beyond SDIO
      dt-bindings: mmc: Add reset-card-at-resume property

Krzysztof Kozlowski (1):
      MAINTAINERS: mmc: Drop Asutosh Das

Lee Jones (11):
      mmc: cavium: Remove MMC slots before destroying slot platform devices
      mmc: cavium: Prevent slot_pdev[] out-of-bounds write during probe
      mmc: sdhci-msm: Resume runtime PM before accessing registers on remove
      mmc: meson-gx: Fail request when descriptor chain DMA mapping fails
      mmc: jz4740: Skip DMA cleanup in PIO mode during post_req
      mmc: tifm_sd: Synchronise timeout handler with request completion
      mmc: omap: Shut down cover timer before disabling cover BH work
      mmc: renesas_sdhi: Disable internal DMAC BH work items on release
      mmc: jz4740: Apply DMA max_seg_size limit to unified tx-rx channel
      mmc: dw_mmc: Disarm central watchdog when ending a request
      mmc: sdhci-brcmstb: Handle absent optional sdio_freq clock in probe

Long Wan (3):
      dt-bindings: mmc: spacemit,sdhci: Add tx delay property
      mmc: sdhci-of-k1: Add TX tuning parameter
      mmc: sdhci-of-k1: No pinctrl state switching

Luo Yifan (4):
      mmc: mtk-sd: roll back clocks when msdc_ungate_clock() fails
      mmc: sdhci-of-at91: handle clock enable failures in set_clks_presets()
      mmc: mvsdio: handle clk_prepare_enable() failure in probe
      mmc: mmci: handle clk_prepare_enable() failure on runtime resume

Maoyi Xie (1):
      memstick: ms_block: reject an invalid bad block table size

Ovidiu Panait (1):
      mmc: core: Limit the CMD23 block count on eMMC

Paul Cercueil (1):
      mmc: sdhci-cadence: enable probing from ACPI

Pengpeng Hou (1):
      mmc: meson-mx-sdhc: select REGMAP_MMIO

Rosen Penev (1):
      mmc: sdhci-pxav3: use managed clock enablement

Samuel Wu (2):
      mmc: sdhci-s3c: runtime-resume host before system suspend
      mmc: dw_mmc: restore IOS on runtime resume whenever card power is on

Shawn Lin (7):
      mmc: sdhci-msm: Initialize the local ios in msm_toggle_vqmmc()
      mmc: core: Use the ios vdd when calculating vqmmc for 3.3V signaling
      mmc: core: Fix max_dtr passed to SD drive strength selection
      mmc: core: Fix wrong comments in the regulator helpers
      mmc: core: fix wrong comments in mmc_ops.c
      mmc: dw_mmc: enable MMC_CAP_DONE_COMPLETE
      docs: mmc: add introduction to writing SDIO function drivers

Stefano Radaelli (1):
      mmc: core: Add secure erase/trim timing quirk for Kingston MW2816

Tze Yee Ng (3):
      mmc: sdhci-cadence: abort failed tuning command on SD6HC
      dt-bindings: mmc: cdns,sd6hc: add SD6HC DDR50 read-path tuning
      mmc: sdhci-cadence6: tune SD6HC DDR50/DDR52 read path

Ulf Hansson (11):
      mmc: Merge branch fixes into next
      mmc: Revert "mmc: dw_mmc: enable MMC_CAP_DONE_COMPLETE"
      mmc: Merge branch fixes into next
      mmc: Merge branch fixes into next
      mmc: core: Add option to keep an eMMC powered on at system suspend
      mmc: core: Split sdio_set_host_pm_flags()
      mmc: core: Move and split reset functions for eMMC
      mmc: core: Add support for resetting an eMMC at system resume
      mmc: Merge branch fixes into next
      mmc: Merge branch fixes into next
      mmc: Merge branch fixes into next

Uwe Kleine-König (1):
      mmc: Don't include <linux/mod_devicetable.h> in <linux/mmc/card.h>

Wolfram Sang (1):
      mmc: usdhi6rol0: remove driver

Xiangwu Lai (1):
      mmc: sdhci-acpi: Fix free_irq() of a never requested IRQ

Yixun Lan (1):
      mmc: sdhci-of-k1: Handle clock probe deferral

Yuanfu Xie (2):
      mmc: rtsx_usb_sdmmc: init led_work before LED registration
      mmc: alcor: init cmd_mutex and timeout_work before requesting the IRQ

 .../devicetree/bindings/mmc/cdns,sd6hc.yaml        |   19 +
 .../bindings/mmc/mmc-controller-common.yaml        |   10 +-
 Documentation/devicetree/bindings/mmc/mtk-sd.yaml  |    5 +
 .../devicetree/bindings/mmc/renesas,sdhi.yaml      |  109 +-
 .../bindings/mmc/snps,dwcmshc-sdhci.yaml           |   74 +-
 .../devicetree/bindings/mmc/spacemit,sdhci.yaml    |    9 +
 .../devicetree/bindings/mmc/usdhi6rol0.txt         |   39 -
 Documentation/driver-api/mmc/index.rst             |    1 +
 .../driver-api/mmc/sdio-function-drivers.rst       |  212 +++
 MAINTAINERS                                        |    9 +-
 drivers/memstick/core/ms_block.c                   |   10 +-
 drivers/memstick/core/mspro_block.c                |    2 +-
 drivers/memstick/host/Kconfig                      |   10 +
 drivers/memstick/host/Makefile                     |    1 +
 drivers/memstick/host/bcm577x5_ms.c                |  880 +++++++++
 drivers/memstick/host/bcm577x5_ms.h                |  157 ++
 drivers/memstick/host/tifm_ms.c                    |    4 +-
 drivers/misc/cardreader/rtsx_pcr.c                 |    8 +-
 drivers/mmc/core/block.c                           |   55 +-
 drivers/mmc/core/core.c                            |   10 +
 drivers/mmc/core/core.h                            |    1 +
 drivers/mmc/core/host.c                            |   20 +
 drivers/mmc/core/mmc.c                             |  111 +-
 drivers/mmc/core/mmc_ops.c                         |    7 +-
 drivers/mmc/core/mmc_test.c                        |    7 +-
 drivers/mmc/core/quirks.h                          |    2 +
 drivers/mmc/core/regulator.c                       |    8 +-
 drivers/mmc/core/sd.c                              |   25 +-
 drivers/mmc/core/sdio.c                            |   16 +-
 drivers/mmc/core/sdio_io.c                         |    7 +-
 drivers/mmc/host/Kconfig                           |    8 +-
 drivers/mmc/host/Makefile                          |    1 -
 drivers/mmc/host/alcor.c                           |    6 +-
 drivers/mmc/host/atmel-mci.c                       |   17 +-
 drivers/mmc/host/bcm2835.c                         |    3 +-
 drivers/mmc/host/cavium-octeon.c                   |   17 +-
 drivers/mmc/host/cavium-thunderx.c                 |   15 +-
 drivers/mmc/host/cqhci-core.c                      |   45 +
 drivers/mmc/host/cqhci.h                           |   13 +
 drivers/mmc/host/dw_mmc-hi3798mv200.c              |   16 +-
 drivers/mmc/host/dw_mmc.c                          |   23 +-
 drivers/mmc/host/jz4740_mmc.c                      |   14 +-
 drivers/mmc/host/meson-gx-mmc.c                    |    7 +
 drivers/mmc/host/mmci.c                            |   21 +-
 drivers/mmc/host/moxart-mmc.c                      |   33 +-
 drivers/mmc/host/mtk-sd.c                          |   69 +-
 drivers/mmc/host/mvsdio.c                          |    4 +-
 drivers/mmc/host/mxcmmc.c                          |   17 +-
 drivers/mmc/host/mxs-mmc.c                         |   19 +-
 drivers/mmc/host/omap.c                            |   15 +-
 drivers/mmc/host/omap_hsmmc.c                      |   19 +-
 drivers/mmc/host/owl-mmc.c                         |    7 +-
 drivers/mmc/host/pxamci.c                          |    7 +-
 drivers/mmc/host/renesas_sdhi.h                    |   10 +-
 drivers/mmc/host/renesas_sdhi_core.c               |  305 +++-
 drivers/mmc/host/renesas_sdhi_internal_dmac.c      |   64 +-
 drivers/mmc/host/renesas_sdhi_sys_dmac.c           |   16 +-
 drivers/mmc/host/rtsx_usb_sdmmc.c                  |    3 +-
 drivers/mmc/host/sdhci-acpi.c                      |    7 +-
 drivers/mmc/host/sdhci-brcmstb.c                   |    6 +-
 drivers/mmc/host/sdhci-cadence-core.c              |   33 +-
 drivers/mmc/host/sdhci-cadence-phy-v6.c            |   61 +-
 drivers/mmc/host/sdhci-msm.c                       |   10 +-
 drivers/mmc/host/sdhci-of-at91.c                   |   21 +-
 drivers/mmc/host/sdhci-of-dwcmshc.c                |  178 +-
 drivers/mmc/host/sdhci-of-k1.c                     |   29 +-
 drivers/mmc/host/sdhci-pci-core.c                  |    1 +
 drivers/mmc/host/sdhci-pci-gli.c                   |    7 +
 drivers/mmc/host/sdhci-pci.h                       |    1 +
 drivers/mmc/host/sdhci-pxav3.c                     |   38 +-
 drivers/mmc/host/sdhci-s3c.c                       |    6 +-
 drivers/mmc/host/sdhci.c                           |    3 +-
 drivers/mmc/host/sh_mmcif.c                        |   17 +-
 drivers/mmc/host/sunxi-mmc.c                       |  116 +-
 drivers/mmc/host/tifm_sd.c                         |   16 +-
 drivers/mmc/host/tmio_mmc.h                        |    7 +
 drivers/mmc/host/tmio_mmc_core.c                   |   20 +-
 drivers/mmc/host/uniphier-sd.c                     |    3 +-
 drivers/mmc/host/usdhi6rol0.c                      | 1905 --------------------
 drivers/mmc/host/wmt-sdmmc.c                       |    8 +-
 include/linux/memstick.h                           |    2 +
 include/linux/mmc/card.h                           |    2 +-
 include/linux/mmc/host.h                           |    1 +
 include/linux/platform_data/tmio.h                 |   12 +
 84 files changed, 2738 insertions(+), 2394 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/mmc/usdhi6rol0.txt
 create mode 100644 Documentation/driver-api/mmc/sdio-function-drivers.rst
 create mode 100644 drivers/memstick/host/bcm577x5_ms.c
 create mode 100644 drivers/memstick/host/bcm577x5_ms.h
 delete mode 100644 drivers/mmc/host/usdhi6rol0.c
