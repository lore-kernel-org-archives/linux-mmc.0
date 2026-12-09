Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820440;
	b=PoMSqYiI4ONqvCCR31WzTresHkGOQu5VCQcmQlTCq5D4uTQZzy3bfLyO5ATvzlv+P4Mr
	 X1z7rVwJFCjFzZRkAxepAPFUFCBboxfmXv8Sofaoa0oeAmEeijHtjuz2WgeTWzoAsbOM6
	 VazGcD0T/hZwF6hPnB+U+7/hdYS04MDqyPnm3Mqz+NehnhZVaDfakBs9D8J+ag2DrONVA
	 qtRdueXkxV5RKjj0/T0zmAKX1MLfA5r17tfWFEYqdzkJmfNVaoUkQak43VYGHIwV4MLuF
	 4178fvdj8KYjnNG6q3eWwhNRp61VLp4LjLQJUAUlHinAwXSAIUqdmNCe7lxwgFkG4tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820440;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=Vf5psvzLeZmMJhZj78ljaJOe7CJa5o+5KmVbIWzF0+E=;
	b=RwdaZLBiFjeVd7KadzXzNFTRAnTVkMnURBr+RX+jjxY3dE+qmAGMy10fcH+Dzu2KsLDE
	 a/1JNu1wutbSoHReSveIqF7+xiMJAfVJfuevXO09EjiNblh97+BrLZcnAqKi6W4edSwek
	 VaOIYlxNynVCoQJhEhomWUjeXulV8kRqbsdnUTgSJBXeeZL72/UUdKl+LJV2e/gyaTXO+
	 EEaTllZg1vcwHXjAKwhuU6LL2WNvKzeTPVNeYdQ6hlcH1LdY/qZwMUrJ/dpDYlcfTz5Vq
	 2UYNsCzHgqaAIHnSMy/o/W1TR8Ik9vnPafgn4DAyLLqMEim5nSTC8uEpMTHwDRvpj/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=kfUcLKbM;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=hi2L6APB;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E819606A31D;
	Wed,  9 Dec 2026 12:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E819606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=kfUcLKbM;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=hi2L6APB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796820439;
	h=Message-ID:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=7D/WPD2xp48j22DvYgwzZvDGeMHcaHbt6b3M5p92GvM=;
	b=kfUcLKbMsQULqs0bpMq8qkBEtQtb97/lCf66o5bBCHXEp94L2MV+BfzxVJS1+zx4
	G6941nzi7e/h3gs0xVqxZgbDRX4EbCT27mDJD1huehc6bHwxE4pRtUM4+2ezkV5zQlL
	BcgAZ1CgVblSg+vziScYA6Dejt9M4C5g3RJXbqDT4ajd/HuJ1ktZSGmGQRcIfHFhI8r
	FjoHpgoHq5ufkrLCUgc5SG2g2iGk51wNiBsTOWpndirM0pFyVMDV0/E0JH//y9jpaW0
	AyhFCqWvIrPxMQobH1DJNpGwcQ2rX7HDuf8C0qqaLXYCSFWiSxy0bcDLVLDmgfjm/U9
	/C1UKAhrLQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796820439;
	h=Message-ID:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=7D/WPD2xp48j22DvYgwzZvDGeMHcaHbt6b3M5p92GvM=;
	b=hi2L6APBgh7lOGj8dyEQ8k6ZIvAm/kqlNyuyo1ry52fbvjfo0jQ7D62bneWCmBST
	29ABAc6F4D0oMn6/PT0xNI9deawrAcU10JRUUKLEl0A7h+Z3W7RAZgJywcFklD/6PR/
	6CDexJ1YHPaZhrhPeKqLJB0hzbNuUHuH+lGo5VT4=
Message-ID: <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, ulfh@kernel.org, 
	linux-mmc@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v2 00/10] wifi: rtw88: add RTL8189E / SmartChip
 S9082C SDIO support
Content-Transfer-Encoding: quoted-printable
Date: Wed, 9 Dec 2026 12:47:19 +0000
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: ::1.us-east-1.wgLmaF8RxPhbCnEDRCfKTSFPj/DjU1ePwnavZU3/96E=:AmazonSES
X-SES-Outgoing: 2026.12.09-24.110.104.197

This v2 series adds mainline rtw88 support for RTL8189E-family SDIO
hardware starting with the SmartChip S9082C (SDIO ID 02e7:9082), a
bit-scrambled RTL8189ES derivative commonly found on Amlogic S905X/S905W
TV boxes. It loads the existing RTL8188EU firmware under the rtw88 alias
rtw88/rtw8189e_fw.bin (symlinked to ../rtlwifi/rtl8188eufw.bin) with
on-the-fly nibble swapping during 8051 upload.

Only the hardware-tested =
SDIO ID 02e7:9082 is registered for now; the
untested Realtek 024c:8179 ID =
remains excluded until tested on hardware.
Likewise, RTW_CHIP_TYPE_8189E is=
 restricted to NL80211_IFTYPE_STATION
for now until AP/IBSS beaconing is =
validated on hardware.

Changes since v1:

Ping-Ke Shih:
- Renamed files, Kconfig symbols, module names, and internal prefixes to
  follow Realtek rtw88 naming (rtw8189e.[ch], rtw8189e_table.[ch],
  rtw8189es.c, CONFIG_RTW88_8189E / CONFIG_RTW88_8189ES,
  rtw88_8189e / rtw88_8189es, RTW_CHIP_TYPE_8189E).
- Mentioned "SmartChip S9082C SDIO (02e7:9082)" in the RTW88_8189ES
  Kconfig help text and commit descriptions while encapsulating
  S9082C-specific register scrambling behind sdio_reg_scrambling.

Bitterblue Smith:
- Dropped the v1 rtw_coex_supported() patch and core coex=
 guards in
  coex.c, coex.h, main.c, and ps.c; provided empty coex stub ops
  (including coex_set_gnt_debug) directly in rtw8189e.c.
- Dropped the v1 rtw_mac_{read,write}* helpers from hci.h, mac.c,
  mac80211.c, and sec.c; moved all S9082C scrambling (SDIO-local
  0x2000..0x2fff nibble permutation, register bit-reversal with positive
  rtw_sdio_s9082c_needs_bitrev(), powered-off REG_CR =3D=3D 0xea guard,
  non-bitrev BB regs, FW SRAM, and REG_EFUSE_CTRL bypass) centrally
  into rtw_sdio_{read,write}* in sdio.c.
- Dropped the custom =
dump_physical_efuse hook by handling
  REG_EFUSE_CTRL cleanly in sdio.c and=
 reusing rtw8723x_read_efuse.
- Empirically tested 8-bit vs 32-bit =
REG_MACID/REG_BSSID access on
  S9082C hardware and kept main.c/mac80211.c =
free of any 32-bit
  quirks by modeling the width-dependent silicon quirk =
inside sdio.c
  (details in the sdio commit and reply).

Luka Gejak:
- Rebased cleanly onto upstream/rtw-next (d366bccd0).
- Restricted interface_modes for RTW_CHIP_TYPE_8189E in
  rtw_register_hw() to BIT(NL80211_IFTYPE_STATION) until AP/IBSS
  beaconing is validated on hardware.
- Split rtw_sub_pwr_seq_parser() =
(RTW_PWR_CUT_ALL_MSK), the legacy
  firmware size guard, the =
rtw_phy_rrsr_update() RRSR_RATE_ORDER_MAX
  fix, and =
include/linux/mmc/sdio_ids.h (0x02e7:0x9082) into separate
  patches.
- Switched to rtw88/rtw8189e_fw.bin for fw_name/MODULE_FIRMWARE
  (companion linux-firmware WHENCE link prepared separately).
- Selected BITREVERSE (fixing the BITREV typo) under RTW88_SDIO.
- Added tx_data->offset tracking for padded SDIO TX frames and invoked
  rtw_sdio_indicate_tx_status() before releasing the MMC host;
  documented the rx_rpt_handle contract (skb ownership and host lock).
- Added tx_credit_lock serialization for generic credit checks, passed
  round_up(skb->len, 4) to sdio_check_tx_credits(), generalized TX
  queue stop/wake/reschedule helpers, and retried remaining queues on
  -EBUSY/-ENOMEM.
- Converted register tables (rtw8189e_table.c) to logical=
 addresses
  and values using RTW_DECL_TABLE_PHY_COND/RF_RADIO with =
original
  Realtek copyrights preserved.
- Reused rtw8723x helpers =
(read_efuse, set_tx_power_index, cfg_ldo25,
  efuse_grant, =
false_alarm_statistics) and rtw_phy_cck_pd_set(), aligned
  RQPN/TXDMA/LLT/CMD52/RX-agg/TX_RPT1 to logical register definitions,
  handled data_sc for 20 MHz peers on 40 MHz channels, and cleaned up
  RCT variable ordering and macros.

Hardware verification (Amlogic S905X, =
Linux 7.4.0-rc3, SDIO 02e7:9082):
- Probe, factory efuse MAC readout =
(b4:04:18:4f:30:a3), and
  rtw88/rtw8189e_fw.bin load (Firmware version 28.=
0.0, H2C version 0).
- Empirical REG_MACID/REG_BSSID register readback test=
 + WPA2
  association on try 1/3, 13-BSS scan, 0 beacon loss.
- Ping (-I wlan0 -c 30 -i 0.2): 30/30 (0% loss, min/avg/max
  1.660/11.502/22.747 ms).
- Isolated wlan0 iperf3 (with eth0 TX delta <=3D=
 354 B over >100 MB):
  - Box RX (15 s): 28.5 and 30.8 Mbits/sec (sender 29=
.9 / 32.8
    Mbits/sec, 0 retr), up to 65.0 MBit/s MCS 7 (phy_info reports=
 HT
    MCS4-7 RX).
  - Box TX (15 s): 23.9 and 23.4 Mbits/sec (0 retr).
  - Bidir (15 s): 7.76 Mbits/sec TX + 21.3 Mbits/sec RX (0 retr).
- Interface down/up (10/10 ping, 0% loss) and module reload
  (modprobe -r / modprobe, 10/10 ping, 0% loss), 0 oops/warnings
  across lifecycle cycles.
- Notes / limitations:
  - RTW_CHIP_TYPE_8189E =
is restricted to NL80211_IFTYPE_STATION until
    AP/IBSS beaconing is =
validated on hardware.
  - rtl8188eufw.bin (v28.0.0) emits TX_REPORT2 =
(observed on hardware at
    len=3D40 off=3D24) instead of C2H_RA_RPT and =
does not implement rtw88
    firmware RA (fw_ractrl is disabled in the =
8188E reference driver).
    The driver currently transmits with =
use_rate=3D0 and MAC hardware
    rate fallback (old_datarate_fb_limit =3D =
0x1f, rate_id configured),
    reaching a stable 23.4-23.9 Mbit/s TX (0 =
retries) on hardware;
    debugfs phy_info Tx Rate stays at 0 (CCK_1M) =
without C2H_RA_RPT.
    Host-side rate control using TX_REPORT2 (or =
mac80211/Minstrel)
    is a logical follow-up once base support lands.
  - One "failed to get tx report from firmware" message was seen across
    >100 MB of iperf3 traffic.

Link: https://lore.kernel.=
org/linux-wireless/010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-00=
0000@email.amazonses.com/

Alex Novak (10):
  wifi: rtw88: match =
RTW_PWR_CUT_ALL_MSK in rtw_sub_pwr_seq_parser
  wifi: rtw88: check legacy =
firmware size before reading header
  wifi: rtw88: preserve upper REG_RRSR =
bits in rtw_phy_rrsr_update
  mmc: sdio_ids: add SmartChip S9082C SDIO =
vendor and device IDs
  wifi: rtw88: add chip hooks for system init, =
firmware download, and
    TRX init
  wifi: rtw88: allow chip-specific =
TX/RX descriptors and report handling
  wifi: rtw88: sdio: add chip hooks, =
central register scrambling, and TX
    retry fixes
  wifi: rtw88: add 8189e register tables
  wifi: rtw88: add 8189e chip core
  wifi: rtw88: add 8189es SDIO driver

 drivers/net/wireless/realtek/rtw88/=
Kconfig    |   18 +
 drivers/net/wireless/realtek/rtw88/Makefile   |    6 +
 drivers/net/wireless/realtek/rtw88/mac.c      |   15 +-
 drivers/net/wireless/realtek/rtw88/main.c     |   11 +-
 drivers/net/wireless/realtek/rtw88/main.h     |   26 +
 drivers/net/wireless/realtek/rtw88/phy.c      |    3 +-
 drivers/net/wireless/realtek/rtw88/reg.h      |    4 +
 drivers/net/wireless/realtek/rtw88/rtw8189e.c | 1629 +++++++++++++++++
 drivers/net/wireless/realtek/rtw88/rtw8189e.h |    9 +
 .../wireless/realtek/rtw88/rtw8189e_table.c   |  659 +++++++
 .../wireless/realtek/rtw88/rtw8189e_table.h   |   22 +
 .../net/wireless/realtek/rtw88/rtw8189es.c    |   35 +
 drivers/net/wireless/realtek/rtw88/rx.c       |   55 +-
 drivers/net/wireless/realtek/rtw88/sdio.c     |  354 +++-
 drivers/net/wireless/realtek/rtw88/sdio.h     |    2 +
 drivers/net/wireless/realtek/rtw88/tx.c       |   38 +-
 drivers/net/wireless/realtek/rtw88/tx.h       |    1 +
 include/linux/mmc/sdio_ids.h                  |    3 +
 18 files changed, 2761 insertions(+), 129 deletions(-)
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e.h
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e_table.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e_table.h
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189es.c


base-commit: d366bccd01cdf2c712a046a55a75b3227b3ec298
--=20
2.56.1
