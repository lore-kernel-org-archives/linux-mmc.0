Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762558;
	b=h9fiKv0E/5XHe2rxQzI+FV233yPVkCEblZ8injXVchzSBT1A0Y9/sQzqAhByMq9+nwTY
	 /PPkeHTr4hCXpHB+EG/rTShbn5w6J/qW2jwLRoQzg5jjUvYVuo1aWgNPyHuKe/c5VzQEW
	 6+XxHYzfpXeLMKNxjbrk8HAiRxBwHocRcaIxY9REd8sEeiRyZhbuBSMVfRA12cnfkMwvx
	 agBiug0Sq37Bg12haS9/G2ObAzDN7f28Syo1P1gBy+I+SA7ho8AR81FBY5aJwOrghmgOV
	 AwiNKVe5Pi466FnJybPoaoOF7XlvPfyZEomSBZ/23Me3z4E24T3D9ljMK2jKSps6iDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762558;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=9D3qhIDmYgxGK0fyWgKtZmdJn40pM6Ms2OBv6sfp2bE=;
	b=cWVRlKomsrHN0MHAZUxNKmNur8n+2poek31Yz2SZEF3BIyZurFbSQyYYrXz72tAsO6OG
	 mz3LSQHaY4PGq2aSUhTaa2cu8y9YU2VFf9tFDETuo0//LToE8F3Tt3mHfkt28JjH4Pop6
	 JJ84Ya/4SuLdODKJPrg8RAN7ylDPkWUSXB5Go6EL4aEFQJAhCvf7mrdZakGUFLXIjupUy
	 yChfNj7iDWcTbqh5XODTtuOi2zV0SY9dIeStIE5Wn6/iRcb2LnV6vdKr6s4AzbvxIhGC2
	 Jcv4T7VeWJ/yuUsub+JugYbBfWZqydG20c28XXj2UiGC79F46m78n5Ol355VxVH83Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=AOM1Z6Od;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=KkKlCKQa;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6290D606A31A;
	Sun, 20 Dec 2026 10:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6290D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=AOM1Z6Od;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=KkKlCKQa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797762557;
	h=Message-ID:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=icmEnZZedFwJgJ4clevFkQYNWiq7uhQ5TcJysrSqUQM=;
	b=AOM1Z6Odt/n35nlUzUgK5Sq43jYggERW8+l6yftr0tGOJAowaIYgubG7rduxxFrr
	K1VwjPPQBBUxmt/46VhZpQfMocT0wnU+RUmGm2UBwWw8uwCcIxHx2Jxz/+WNKAB6mv3
	GkEVTw+cBWBmGKCY2id+WHGDl4DZUsmoVQv1N4y68aXMPDOyvMnlQrlKP5kH8QUs8wr
	xcOsZKpdX2MvY8Ag65xdfwJYm9GN1s1ZUEn23c+0a2akt+YymnF3y4aFHVSwJ7Tjs9F
	YgQ4cc2Lt5oyBKayEQMymId5sA9FJ8DXwqcLq2sqI5IWImu8ceASzIsHvMDjQ9zxnle
	YajOrO5ZjA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797762557;
	h=Message-ID:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=icmEnZZedFwJgJ4clevFkQYNWiq7uhQ5TcJysrSqUQM=;
	b=KkKlCKQath0o8iEepAVcohAu5D3QlICI1jky2Kzlt2VDrPTJUL8tKpX99jdxUNwa
	ANIOs5pCSnEJdHTYh72bzCLjOcrKMGKJ57UwVzRXy9qt8tp7tP0B4mpsS2j85jHCzww
	Y8mfljBR1zm8QXyP7TaWDXe1H4MJ+8quab3OR9zk=
Message-ID: <010001a292ffa5da-a9168576-8108-42ca-846e-e0b950545b67-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com, 
	linux-mmc@vger.kernel.org, ulfh@kernel.org
Subject: [PATCH rtw-next v5 00/11] wifi: rtw88: add RTL8189E/8189ES
 (SmartChip S9082C) support
Content-Transfer-Encoding: quoted-printable
Date: Sun, 20 Dec 2026 10:29:17 +0000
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
X-SES-Outgoing: 2026.12.20-24.110.104.197

This series adds RTL8189E/RTL8189ES (SmartChip S9082C, SDIO ID
02e7:9082) support to rtw88. Firmware is requested as
rtw88/rtw8189e_fw.bin (symlink to ../rtlwifi/rtl8188eufw.bin).
024c:8179 is intentionally not bound yet, and RTW_CHIP_TYPE_8189E is
restricted to NL80211_IFTYPE_STATION until AP and IBSS beaconing are
validated on hardware.

Known limitation:
TX_REPORT2 frames are currently =
discarded, so dynamic initial TX rate
adaptation is not performed. Frames =
use the initial rate with MAC
hardware fallback; host rate control is =
planned as a follow-up patch.

Changes since v4:
- 04/11: Add Acked-by: Ulf=
 Hansson <ulfh@kernel.org>.
- 08/11: In rtw_sdio_tx_handler(), treat =
-EAGAIN like -ETIMEDOUT to
  abort the queue scan immediately and schedule =
a delayed retry on
  shared OQT depletion.
- 09/11: Update Realtek =
copyright years to 2007-2017, 2026 in
  rtw8189e_table.[ch], document exact=
 source files (vendor driver
  v5.8.9_35085.20190919, =
hal/phydm/rtl8188e/halhwimg8188e_{bb,rf}.c,
  Image2HeaderVersion: 3.5.2; =
hal/rtl8188e/hal8188e_s9082c_tables.c)
  with a Link: tag to the full =
commit hash, and note Ping-Ke Shih's
  confirmation of GPL-2.0 OR =
BSD-3-Clause licensing.
- 10/11: Sign-extend IQK results via iqkxy_to_s32()=
 before abs() in
  rtw8189e_iqk_similarity().
- 10/11: Implement =
rtw8189e_set_ampdu_factor() to cap
  REG_AMPDU_MAX_LENGTH (0x0458) nibbles =
per peer HT AMPDU factor.
- 10/11: Return -EAGAIN instead of -EBUSY on =
empty OQT in
  rtw8189e_sdio_check_tx_credits().
- 10/11: Return =
-EOPNOTSUPP in rtw_ops_set_bitrate_mask() when
  c2h_ra_report_size is 0.

Hardware verification (Amlogic S905X, Linux 7.4.0-rc3, SDIO 02e7:9082,
MAC b4:04:18:xx:xx:xx):
- FW 28.0.0, H2C 0, 0 Oops/warnings/traces.
- iw dev wlan0 station dump: rx bitrate 65.0 MBit/s MCS 7, -27 dBm,
  0 beacon loss, bogus tx bitrate omitted.
- iw dev wlan0 set bitrates =
legacy-2.4 1: rejected with Operation not
  supported (-95).
- Post-assoc debugfs read_reg: 0x0458 =3D 0xb972a841 (clamped by
  .set_ampdu_factor), 0x0026 =3D 0x3541, 0x0440 =3D 0x0000015f,
  0x0209 =3D 0xf8.
- Isolated wlan0 (eth0_tx_delta=3D354 B): iperf3 Box TX =
25.7/24.9 Mbit/s,
  Box RX 28.4/26.6 Mbit/s (15 s each, 0 retr).
- Router ping 20/20 (0% loss, avg 13.580 ms), down/up 5/5 (0% loss),
  modprobe -r/modprobe 5/5 (0% loss).

Link: https://lore.kernel.=
org/linux-wireless/010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-00=
0000@email.amazonses.com/

Alex Novak (11):
  wifi: rtw88: match =
RTW_PWR_CUT_ALL_MSK in rtw_sub_pwr_seq_parser
  wifi: rtw88: check legacy =
firmware size before reading header
  wifi: rtw88: preserve upper REG_RRSR =
bits in rtw_phy_rrsr_update
  mmc: sdio_ids: add SmartChip S9082C SDIO =
vendor and device IDs
  wifi: rtw88: sdio: fix TX padding offset and status=
 ordering
  wifi: rtw88: add chip hooks for system init, firmware download,=
 and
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
 drivers/net/wireless/realtek/rtw88/mac80211.c |   10 +-
 drivers/net/wireless/realtek/rtw88/main.c     |   11 +-
 drivers/net/wireless/realtek/rtw88/main.h     |   30 +
 drivers/net/wireless/realtek/rtw88/phy.c      |    6 +-
 drivers/net/wireless/realtek/rtw88/reg.h      |    4 +
 drivers/net/wireless/realtek/rtw88/rtw8189e.c | 1656 +++++++++++++++++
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
 19 files changed, 2807 insertions(+), 128 deletions(-)
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e.h
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e_table.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e_table.h
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189es.c


base-commit: b866fd20c9077c979a6269594f9cf7f77df09119
--=20
2.56.1

