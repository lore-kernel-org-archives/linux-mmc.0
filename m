Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245120;
	b=09Sj646FIkUFL2iXu0G9y6Rb6VSozcG87mufECxgylx86Se9rTMOdeyWJaUELbTm43E1
	 peRd6GpZS8ox5EtrnBuwWCqsRh/mM+mJqrkFpC/R31Rh+Mm4bCyvIREsDIVv8hiPz/Bhd
	 yq63Zox/yl4zQGIOvHDVJLOLOgOV/lZEw5+4wz20vxIGOTzFfKX/TAOIbPEe+c2lZNVQF
	 OgGmamjUQkmBbw8mmxh9OigzlEczs/DQIlvhk71erNVVIcm6iqgaPXmW98pSg5kN73/Xh
	 2XlREr5hIyQxnXCwyim6enc5W1Y6U072fbD79Zvsb1DCAWaz1vG6KBc2Y/7EwuOgtqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245120;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=L/a6KIretBAKjl/WrFaj3xz9DHIuqnvxHV5cECwWFq4=;
	b=yTDIuq0pWdZ5+9PIevhliXXit/HR8KZMWvrl8aSGRVxxOkB3r6biBdQDFtIO4QcWuUwl
	 0b8lfYg2FgrTlP2DDiOCCgUfdrs9ykfqi5uEXivFbWOWutU4PbfGRdenS9QaVJ+I6eNpt
	 WQcNWpXEPNiTkYizkvHVPXjHdUWyCp+WC8VhjfUSBILYx/Wrgf6gfXYIGpPDvT7tTbPO1
	 4JdXkT0iU5aQq4vN9rj8Lo3ZJcCEW8qlsl6E1rYdu94/RpPPzChzAe6Nahn8xKrf9Au8p
	 bn9Ifby/0NypfgjPehxx1n6cjs+hEYRGFkndR/Clou2dh2jXN9X2NAQmSaZc37dKFCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b="Jo/shuKo";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=r9FfXnaq;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5CC606A32D;
	Mon, 14 Dec 2026 10:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE5CC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=Jo/shuKo;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=r9FfXnaq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797245119;
	h=Message-ID:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=UtDoHtvs1xjIUSdqli1Xh7kGGU1Lo9wUn1uZv/AqmNc=;
	b=Jo/shuKo5CzTyA7BHvQ5VecwCR+Ht6yTsPqLjkmKq65YAgSbJAs5pEVwXdfkE1Ml
	4uJkJ4BIQaF/if/Kf2WPTUnCTe0PQpWEiW8fwUywTW6KOzDaQR6Y+0D4UnWRJF9Nu+u
	h8h5QMFdtf5UpO9q+wslGl7g6dF0hNdMd4VfxvXV3K0wNubmJIHuHvd0n0k5n/ghN7a
	LvXctot00H4Qmp+fFrTVxnaGZRbaM8MaT3Kj5Ew4ZuFzMzm4phfgSWJUmd+YtOLY0gp
	KenJsa8bMgv7rJL8vGXgWml1crtuOspKVSL/H4XgxzlcykCwrdXF7sBiJRecW8C67Eg
	5FauDyDExA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797245119;
	h=Message-ID:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=UtDoHtvs1xjIUSdqli1Xh7kGGU1Lo9wUn1uZv/AqmNc=;
	b=r9FfXnaqLoCgJlI07CFHtG6ZbEYaMp3euzqyUoAOcOIuquC/PwozgWqoC2m5BzHU
	0lXBKdSUxMoDZcn5nK+MslCwK9lHcrjBmGdHLu1cSOKdOenIBUTbPDZsQdwrmzdhPrV
	QtcjrOlUa/mxdxtsxw0Z20enO95Szxjs7zCUzUm0=
Message-ID: <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com, 
	linux-mmc@vger.kernel.org, ulfh@kernel.org
Subject: [PATCH rtw-next v3 00/11] wifi: rtw88: add RTL8189E / SmartChip
 S9082C SDIO support
Content-Transfer-Encoding: quoted-printable
Date: Mon, 14 Dec 2026 10:45:18 +0000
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
X-SES-Outgoing: 2026.12.14-24.110.104.197

This v3 series adds mainline rtw88 support for RTL8189E-family SDIO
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

Changes since v2:

Ping-Ke Shih:
- Simplified the RTW88_8189ES Kconfig prompt to
  "Realtek 8189ES SDIO =
wireless network adapter".
- Added Copyright(c) 2026 Realtek Corporation =
alongside the author's
  copyright in all five new files (with 2018-2019, =
2026 in
  rtw8189e_table.[ch]).

Luka Gejak:
- Rebased onto current =
upstream/rtw-next (b866fd20c907).
- Documented on struct =
rtw_chip_ops::init_system_cfg that it runs after
  MAC power-on and skips =
legacy LDO/SWR setup in
  rtw_mac_pre_system_cfg().
- Split SDIO TX descriptor padding (tx_data->offset) and moving
  rtw_sdio_indicate_tx_status() before sdio_release_host() into a
  dedicated patch (05/11) ahead of the descriptor hooks (07/11).
- Moved fill_txdesc and query_rx_desc above /* for USB/SDIO only */ in
  struct rtw_chip_ops and factored standard RX descriptor decoding into
  rtw_rx_query_rx_desc_common() in rx.c.
- Fixed rtw8189e_sdio_use_cmd52() =
so the SDIO-local range check matches
  0x2000..0x2fff =
(REG_SDIO_CMD_ADDR_MSK includes bit 13).
- Replaced =
rtw_sdio_nibble_permute() with rol8(bitrev8(val), 4),
  clarified the 0x610/0x618/0x700/0x708 scrambling comment, used reg.h
  constants in rtw_sdio_s9082c_needs_bitrev(), added REG_DWBCN0_CTRL + 1
  (0x0209) to the unscrambled list (verified on hardware), fixed RCT
  ordering in sdio.c, passed skb->len directly to
  =
rtw_sdio_check_free_txpg(), and clarified the rtw_sdio_tx_handler()
  retry comment.
- Removed the Port-1 dummy writes ({0x0700, 0x87654321}, =
{0x0708,
  0x87654321}) from rtw8189e_mac_init_seq[], removed the duplicate
  rtw8189e_init_system_cfg() call in rtw8189e_mac_init(), removed the
  duplicate REG_RX_DRVINFO_SZ write and redundant REG_RCR override in
  rtw8189e_mac_postinit().
- Sorted local #include directives =
alphabetically in rtw8189e.c, reused
  reg.h definitions (BIT_FEN_CPUEN, =
REG_TX_RPT_CTRL, REG_TX_RPT_TIME,
  REG_FPGA0_XA_HSSI_PARM2, RF_LUTWE), =
fixed RCT declarations, added
  named constants for RQPN page counts, SDIO =
queue max lens, RX
  aggregation, and subchannel values, dropped the unused=
 is_main
  parameter from rtw8189e_set_rf_path_switch(), renamed raw_040 to
  gpio_muxcfg_backup, removed the dead branch in
  rtw8189e_iqk_similarity(=
), and matched rtw8189e_hw_spec field ordering
  to rtw8822c_hw_spec.
- Prevented rtw_phy_rrsr_update() from clamping REG_RRSR down to 0x1f
  when c2h_ra_report_size is 0 (8189E does not emit C2H_RA_RPT).
- Clarified in the RTW88_8189ES Kconfig help text that the driver
  currently binds the SmartChip S9082C SDIO ID (02e7:9082).

Hardware verification (Amlogic S905X, Linux 7.4.0-rc3, SDIO 02e7:9082):
- Probe, factory efuse MAC readout (b4:04:18:xx:xx:xx), and
  rtw88/rtw8189e_fw.bin load (Firmware version 28.0.0, H2C version 0),
  0 oops/warnings across boot, link, and module reload.
- DebugFS register checks (>10 s after WPA2 association):
  - REG_RRSR (0x0440): 0x0000015f (no watchdog degradation to 0x1f).
  - REG_DWBCN0_CTRL + 1 (0x0209): 0xf8, matching REG_BCNQ_BDNY (0x0424):
    0xf8 (page 248).
  - REG_RCR (0x0608): 0xf410408e (clean scan and WPA2 =
with default RCR).
  - Verified stable operation without {0x0700/0x0708, =
0x87654321} and
    without the duplicate init_system_cfg() call.
- Ping (-I wlan0 -c 20 -i 0.2): 20/20 (0% loss, min/avg/max
  8.253/20.464/58.785 ms).
- Isolated wlan0 iperf3 (eth0 TX delta 228 =
bytes):
  - Box RX (15 s): 26.8 Mbits/sec receiver (28.2 Mbits/sec sender, =
0
    retr), 65.0 MBit/s MCS 7.
  - Box TX (15 s): 23.6 Mbits/sec receiver =
(24.6 Mbits/sec sender, 0
    retr).
- Interface down/up (5/5 ping, 0% =
loss) and module reload
  (modprobe -r / modprobe, 5/5 ping, 0% loss).

Link: https://lore.kernel.org/linux-wireless/010001a25ad812a1-5ca8e341-a2cb=
-41c4-8dda-db5365a5f081-000000@email.amazonses.com/

Alex Novak (11):
  wifi: rtw88: match RTW_PWR_CUT_ALL_MSK in rtw_sub_pwr_seq_parser
  wifi: rtw88: check legacy firmware size before reading header
  wifi: rtw88: preserve upper REG_RRSR bits in rtw_phy_rrsr_update
  mmc: sdio_ids: add SmartChip S9082C SDIO vendor and device IDs
  wifi: rtw88: sdio: fix TX padding offset and status ordering
  wifi: rtw88: add chip hooks for system init, firmware download, and
    TRX init
  wifi: rtw88: allow chip-specific TX/RX descriptors and =
report handling
  wifi: rtw88: sdio: add chip hooks, central register =
scrambling, and TX
    retry fixes
  wifi: rtw88: add 8189e register tables
  wifi: rtw88: add 8189e chip core
  wifi: rtw88: add 8189es SDIO driver

 drivers/net/wireless/realtek/rtw88/Kconfig    |   18 +
 drivers/net/wireless/realtek/rtw88/Makefile   |    6 +
 drivers/net/wireless/realtek/rtw88/mac.c      |   15 +-
 drivers/net/wireless/realtek/rtw88/main.c     |   11 +-
 drivers/net/wireless/realtek/rtw88/main.h     |   30 +
 drivers/net/wireless/realtek/rtw88/phy.c      |    6 +-
 drivers/net/wireless/realtek/rtw88/reg.h      |    4 +
 drivers/net/wireless/realtek/rtw88/rtw8189e.c | 1629 +++++++++++++++++
 drivers/net/wireless/realtek/rtw88/rtw8189e.h |   11 +
 .../wireless/realtek/rtw88/rtw8189e_table.c   |  657 +++++++
 .../wireless/realtek/rtw88/rtw8189e_table.h   |   22 +
 .../net/wireless/realtek/rtw88/rtw8189es.c    |   37 +
 drivers/net/wireless/realtek/rtw88/rx.c       |   27 +-
 drivers/net/wireless/realtek/rtw88/sdio.c     |  369 +++-
 drivers/net/wireless/realtek/rtw88/sdio.h     |    2 +
 drivers/net/wireless/realtek/rtw88/tx.c       |   38 +-
 drivers/net/wireless/realtek/rtw88/tx.h       |    1 +
 include/linux/mmc/sdio_ids.h                  |    3 +
 18 files changed, 2761 insertions(+), 125 deletions(-)
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e.h
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e_table.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e_table.h
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189es.c


base-commit: b866fd20c9077c979a6269594f9cf7f77df09119
--=20
2.56.1

