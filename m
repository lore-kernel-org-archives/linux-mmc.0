Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368005;
	b=KKktL/KAdkPyjcv6qqhoANNDVtcoIToHRZgkt7+6T+Bv9RJeM4mikpmIJvFPp/maepzl
	 lLnjmwv8rl3HBlruqHvztKPvRI+8r5xVxZKXBY7A7QdMK0LHnZeXPTLyVp4AajWBdhDb9
	 r6swC1eteF4wNuoNhFbFjQQng/5F2jTwWafQEbnLocZ4f8+9BmqsKIWa35tzKACvTOHuX
	 PpCEWqukGPyYuxgUrJRfsm2Wi3Rql2tpo536ICYaLQhdBwRUNxmNjrtNy9AE7ksFhJlNj
	 qVhjbGkzKOrLRBUgrITrfuitA2nMb/4v9EgCbGVgevUmw0odX7AcvqDKIPpitzXQIVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368005;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=Qwf1GsFcDrN5cc56v5nuhhNxKpxVntmbJrqccW+plw4=;
	b=5oBR/YT8I925tftpLMQsdOFIjNed0Tzyf2r0BWWT7d0nRRi0XoJBvwEBsrCOz4aeiI4k
	 Ay8PsDIJY5dSWsaABRRGOA8eSuTkwnDT/oMYjuP81xa/2c0tz/8lFv6OSokI+7EMuw6vU
	 u+8I/kEpekT8/HGnS+vTe6/SkhFCQcHCgNoorAf/3ovivvUri7IqOlDA6YhSzP3NgRkuw
	 YZ5s2l6+s/Mosw/x7ORF4vi0OskeoFtYzPTMKpuQ86sKq/ruwsxX5RW16w0N5yeMMxwWQ
	 XiEXH6YtYF//b6WTfvL4coCXpfL0QARFGpp6aWvYkeaxChYZXV7XiiFM20P14nbpC6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=mZqNTN71;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=PiQ7rVry;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29E5606A33D;
	Tue, 15 Dec 2026 20:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C29E5606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=mZqNTN71;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=PiQ7rVry
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797368004;
	h=Message-ID:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=TkVb3brjKtdANvGi9C91hrMOxEfvjMeCHI+FmfVq2cI=;
	b=mZqNTN71O7XSt6ZYxIyuVLoZRkQN1GhK+qc3VBNxMtxnnkvnHI9mKkFUJu5F1pZu
	Ep82M1v2E+Rv5FWiIuMmm3NOs4u4OqvjdWMkcC4Cq4rZyG9FAFRiy5e16VojlSV6zn7
	++AJuiGzVXY+2G24Voc3YoENG5Fz2KGJioWVNqIlk1HfXK31UfI1tDQ+SeXV0Aew3a4
	wnpPGo04ZFyDeCJXnHx2F4dfCZ4oSypTWsQdFKi7P2rHj3eoJJ0oqY+9poMAb2uRPoE
	8X6RJ7EiqDCQJITfrqT8rx7ZPaOLa/V3qbmerWEu+TKfOq9fDCY64U1cGWjwJbtNSaf
	YGTiCD3QVA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797368004;
	h=Message-ID:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=TkVb3brjKtdANvGi9C91hrMOxEfvjMeCHI+FmfVq2cI=;
	b=PiQ7rVryxS5ag26jGQp/1ZOkck5yLefBPwfAZRETs7+aIFv2O22iyosFkVIOIVj5
	TIP1FH9XTMLBfqDnchqKhrg3lI8GV+4JAb81MURABWPXHgVdv3LdfenAzGXk64rIDor
	ZeZHfrnr+2Yl6uh4PC8C/O5tDnCc3BVaKuGHdceA=
Message-ID: <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com, 
	linux-mmc@vger.kernel.org, ulfh@kernel.org
Subject: [PATCH rtw-next v4 00/11] wifi: rtw88: add RTL8189E / SmartChip
 S9082C SDIO support
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 20:53:24 +0000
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
X-SES-Outgoing: 2026.12.15-24.110.104.197

This v4 series adds mainline rtw88 support for RTL8189E-family SDIO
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

Changes since v3:

Luka Gejak:
- Return -ETIMEDOUT from rtw_sdio_8723bs_wait_tx_oqt() on OQT timeout
  and abort the outer queue loop immediately in rtw_sdio_tx_handler()
  with a delayed retry (since OQT is shared across all TX queues),
  while -EBUSY/-ENOMEM continue trying lower priority queues first.
- Add REG_IQK_RES_TX (0x0e94), REG_IQK_RES_RX (0x0ea4), and
  REG_IQK_RES_RY (0x0eac) to rtw_sdio_s9082c_needs_bitrev() as
  unscrambled (leaving REG_IQK_RES_TY 0x0e9c bit-reversed), verified
  directly on S905X hardware.
- Change S9082C_XTAL_PLL_FIX from 0x7000 to =
0x3541 (which bit-reverses
  to 0xac82 on the bus), verified via readback =
on hardware.
- Extend rtw8189e_sdio_use_cmd52() to cover the H2C mailbox =
range
  REG_HMEBOX0..REG_HMEBOX3_EX + 3 (0x01d0..0x01ff) on mac_bus_addr.
- Swap the two declaration lines in rtw8189e_query_phy_status_ofdm()
  for strict reverse Christmas tree ordering.
- Gate =
NL80211_STA_INFO_TX_BITRATE reporting in rtw_ops_sta_statistics()
  on rtwdev->chip->c2h_ra_report_size so chips without C2H RA reports do
  not expose a bogus 1.0 MBit/s tx bitrate.

Hardware verification (Amlogic=
 S905X, Linux 7.4.0-rc3, SDIO 02e7:9082):
- Probe, factory efuse MAC =
readout (b4:04:18:xx:xx:xx), and
  rtw88/rtw8189e_fw.bin load (Firmware =
version 28.0.0, H2C version 0),
  0 oops/warnings across boot, link, and =
module reload.
- iw dev wlan0 station dump: tx bitrate is omitted rather =
than reporting
  a bogus 1.0 MBit/s (rx bitrate 65.0 MBit/s MCS 7).
- DebugFS register checks (>10 s after WPA2 association):
  - REG_AFE_XTAL_CTRL + 2 (0x0026, 2B): 0x3541 (0xac82 on bus).
  - IQK results (4B each): 0x0e94 =3D 0x00fe0000 ([25:16] =3D 0x0fe),
    0x0e9c =3D 0x00000000 ([25:16] =3D 0x000), 0x0ea4 =3D 0x00ff0000
    ([25:16] =3D 0x0ff), 0x0eac =3D 0x07ff2000 ([25:16] =3D 0x3ff, TX/RX =
OK).
  - REG_RRSR (0x0440): 0x0000015f; REG_DWBCN0_CTRL + 1 (0x0209): 0xf8.
- Ping (-I wlan0 -c 20 -i 0.2): 20/20 (0% loss, min/avg/max
  13.026/26.073/136.200 ms).
- Isolated wlan0 iperf3 (eth0 TX delta <=3D 90=
 bytes):
  - Box TX (15 s): 24.6 Mbits/sec sender, 23.4 Mbits/sec receiver
    (0 retr).
  - Box RX (15 s): 27.6 Mbits/sec sender, 26.1 Mbits/sec =
receiver
    (0 retr).
- Interface down/up (5/5 ping, 0% loss) and module =
reload
  (modprobe -r / modprobe, 5/5 ping, 0% loss).

Link: https://lore.kernel.org/linux-wireless/010001a274282a10-299ff039-876c=
-4382-8313-fdde871aae71-000000@email.amazonses.com/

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
 drivers/net/wireless/realtek/rtw88/mac80211.c |    7 +-
 drivers/net/wireless/realtek/rtw88/main.c     |   11 +-
 drivers/net/wireless/realtek/rtw88/main.h     |   30 +
 drivers/net/wireless/realtek/rtw88/phy.c      |    6 +-
 drivers/net/wireless/realtek/rtw88/reg.h      |    4 +
 drivers/net/wireless/realtek/rtw88/rtw8189e.c | 1632 +++++++++++++++++
 drivers/net/wireless/realtek/rtw88/rtw8189e.h |   11 +
 .../wireless/realtek/rtw88/rtw8189e_table.c   |  657 +++++++
 .../wireless/realtek/rtw88/rtw8189e_table.h   |   22 +
 .../net/wireless/realtek/rtw88/rtw8189es.c    |   37 +
 drivers/net/wireless/realtek/rtw88/rx.c       |   27 +-
 drivers/net/wireless/realtek/rtw88/sdio.c     |  381 +++-
 drivers/net/wireless/realtek/rtw88/sdio.h     |    2 +
 drivers/net/wireless/realtek/rtw88/tx.c       |   38 +-
 drivers/net/wireless/realtek/rtw88/tx.h       |    1 +
 include/linux/mmc/sdio_ids.h                  |    3 +
 19 files changed, 2780 insertions(+), 128 deletions(-)
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e.h
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e_table.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e_table.h
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189es.c


base-commit: b866fd20c9077c979a6269594f9cf7f77df09119
--=20
2.56.1

