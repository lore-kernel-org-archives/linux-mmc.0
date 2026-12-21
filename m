Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860134;
	b=EoOxSqa2zvUBsKHAKAH2QFyCyhHJJ6ap0tzOADVHJ5YIeN8RC0TYrlpqOuMGmlQdR/h+
	 obHe+zyNM+GLNBarSdVb24z+NEM4bEiQ4m91FWxJ1u0uGJo1wnFJrvwLkc5qrTcLuOOlr
	 UhTuhbAR0fvfpSU64ZiOuEcQKQb1+CLZ2ySSya3AB77n0OB3DVdnMC4S8u7XP/5IdMEAB
	 htbTZ8qNLlJ7edfZh2p+FmkgRPFx7NT8aJD8NTIiVkDY/QVuk7tsIsclyTPvqy7ElBoIg
	 GFUTXVQg07roPqjjMSK/TtS4nYTNj+mXpBgAKjCwDNitr7UTNz+3P1E4LPDiPGst8iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860134;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=zb32f6xtWgJt/jEN+ZesDL9zQL/HoGMoiJIotQyH9qg=;
	b=XXusZVNFkxgZs9LlxqLkSrloBfcpcivWIgW5JRGZ9D//9VvVKkm0h9C/falovHa1N6gU
	 aT+atTd/n/kk6iSa/K476NRW0SpIbXs1UACfiSNrVUJ3TEreihiJpRt3AkAAKNclNUjnE
	 cRpR91N2ys1bpjURt4fFhswFiGfckJx8bcKaOntMUsWSeL/cL3enuN2pPmXYpS0dupkKg
	 x1jJU3L1s77kUkojokKkTZaZTZPLoGXOf4RW9iZwEMckHDZPGmVzUY2md5U3RExQSBQKy
	 CmuYIfJuhJ8jnreY+OWuDu+aqbj3frjI6CIjGLCXWunlJ9Ji10SwkkumVLXtMqmCjpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=W+P6RIxT;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=FCd4TtQJ;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE87D606A31A;
	Mon, 21 Dec 2026 13:35:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE87D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=W+P6RIxT;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=FCd4TtQJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797860133;
	h=Message-ID:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=E+SRJuePHarsZsnWh5tJLekvDnpssjRJUmtPYTvSflc=;
	b=W+P6RIxTV/Iq8sckeDZWlRz+aSxnh7/kLzHQnqhTdROnKJdfsPIiWX84t4njNy2S
	X9khE+a+56Ysva8PL4ZthFI+WEuMYjyVYzqr2yggWQSy9m640+hVZiBAeKqlDnOHJnR
	HU7YEDhjpBo9jpoF4WqKXv4/gsWZKG4IUelbHuNgzNZ/+Hnf/pGtP8Fouu4uagjDHe3
	dk3GIZRtk1m6HbZNxHvZEglDlCxupCTm6PN53MbMKtc4OuZyG0+tvzcK0xkGuXkI0An
	KOR1iQUcy9C2IXLMkt5+z3MKtAD204zu2Z6a0exHk6b0eMHBkiDiJMVaKFIixa4zDz9
	AluiY10GFA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797860133;
	h=Message-ID:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=E+SRJuePHarsZsnWh5tJLekvDnpssjRJUmtPYTvSflc=;
	b=FCd4TtQJCcGfafheKWTeoPEcJ6AHXVxO6EXRurPvRvaki2UZkSdz96hMjJj3qhQU
	vibUX1qjtJAWVMeC033BI0hpqjm5JDQ09o08pJom/uQAlr4f9GgzUhdMpiZ2RYBwaEP
	R6I/Ba9OzTq1tA45bp/fY7i7s4zTBZikXoX1Mk64=
Message-ID: <010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com, 
	linux-mmc@vger.kernel.org, ulfh@kernel.org
Subject: [PATCH rtw-next v6 00/13] wifi: rtw88: add RTL8189E/S9082C SDIO
 support
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 13:35:33 +0000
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
X-SES-Outgoing: 2026.12.21-24.110.104.197

This series adds rtw88 SDIO support for the SmartChip S9082C (SDIO ID
02e7:9082), an RTL8189E-compatible Wi-Fi chip found on Amlogic S905X
boards. It uses the legacy firmware file rtw88/rtw8189e_fw.bin. The
Realtek ID 024c:8179 remains excluded pending hardware testing, and
only STATION mode is currently supported.

Known limitation: TX_REPORT2 =
packets are discarded for now. In
rtw8189e_fill_txdesc(), USE_RATE is =
forced to 1 so transmissions start
from W5_DATARATE (the highest peer rate)=
 with hardware rate fallback
enabled (DISDATAFB =3D 0). Dynamic host-side =
rate adaptation will be
added in a follow-up series.

Changes since v5:
- Patch 05: Add a brief comment above rtw_sdio_write_to_port() stating
  that skb ownership transfers to rtw_sdio_indicate_tx_status() only
  when indicate_tx is true and the SDIO write succeeds.
- Patch 06 (new): Implement rtw_sdio_flush_queues() and wire up
  .flush_queues in rtw_sdio_ops, handling drop=3Dtrue (cancel work, free
  queued SKBs, wake stopped AC queues, reschedule non-dropped queues)
  and drop=3Dfalse (drain with 100 ms timeout).
- Patch 07 (new): Split out=
 the RTL8723BS OQT timeout retry fix from
  patch 10 so =
rtw_sdio_8723bs_wait_tx_oqt() returns -ETIMEDOUT and
  rtw_sdio_tx_handler() aborts the queue scan immediately.
- Patch 10: Change sdio_check_tx_credits and rtw_sdio_check_free_txpg()
  to take enum rtw_tx_queue_type queue, and replace raw 0x0c4c / 0x0c58
  addresses in rtw_sdio_s9082c_needs_bitrev() with
  =
REG_OFDM_0_ECCA_THRESHOLD and REG_OFDM0_XBAGC1 from rtw8723x.h.
- Patch 12: Document c2h_ra_report_size =3D=3D 0 in struct rtw_chip_info,
  update rtw8189e_sdio_check_tx_credits() to enum rtw_tx_queue_type,
  add rtw8189e_rate_id() to map RTW_RATEID_* values to the 8188E
  hardware RATE_ID table, and force USE_RATE =3D 1 with W5_DATARATE and
  hardware fallback.

Hardware verification (v6) on Amlogic S905X (p212, =
MAC
b4:04:18:xx:xx:xx), Linux 7.4.0-rc3-s9082c-test-gdea7bfe95866:
- Boot/init: Firmware version 28.0.0, H2C version 0, zero oops,
  warnings, lockdep issues, or deadlocks in dmesg.
- station dump: no bogus=
 tx bitrate reported; rx bitrate 65.0 MBit/s
  MCS 7 at -30 dBm.
- iw dev wlan0 set bitrates legacy-2.4 1: Operation not supported (-95).
- DebugFS read_reg (>10 s post-assoc): 0x0458=3D0xb972a841,
  0x0026=3D0x3541, 0x0440=3D0x0000015f, 0x0209=3D0xf8.
- Isolated wlan0 iperf3 (15 s, eth0_tx_delta 228 B / 84 B):
  Box TX: 32.2 Mbits/s sender, 30.8 Mbits/s receiver, 0 retransmits.
  Box RX: 31.9 Mbits/s sender, 29.8 Mbits/s receiver, 0 retransmits.
- Flush test (iw dev wlan0 scan): clean scan results, 0 flush timeout
  warnings, post-scan ping 5/5 (0% loss, avg 11.099 ms).
- Router ping: 20/20 (0% loss, avg 12.512 ms).
- ip link down/up =
(drop=3Dtrue): 5/5 after reconnect (avg 10.364 ms).
- modprobe -r / modprobe: 5/5 (0% loss, avg 14.490 ms).

Link: https://lore.kernel.org/linux-wireless/010001a292ffa5da-a9168576-8108=
-42ca-846e-e0b950545b67-000000@email.amazonses.com/

Alex Novak (13):
  wifi: rtw88: match RTW_PWR_CUT_ALL_MSK in rtw_sub_pwr_seq_parser
  wifi: rtw88: check legacy firmware size before reading header
  wifi: rtw88: preserve upper REG_RRSR bits in rtw_phy_rrsr_update
  mmc: sdio_ids: add SmartChip S9082C SDIO vendor and device IDs
  wifi: rtw88: sdio: fix TX padding offset and status ordering
  wifi: rtw88: sdio: implement flush_queues HCI callback
  wifi: rtw88: sdio: abort queue scan on 8723bs OQT timeout
  wifi: rtw88: add chip hooks for system init, firmware download, and
    TRX init
  wifi: rtw88: allow chip-specific TX/RX descriptors and =
report handling
  wifi: rtw88: sdio: add chip hooks and central register =
scrambling
  wifi: rtw88: add 8189e register tables
  wifi: rtw88: add 8189e chip core
  wifi: rtw88: add 8189es SDIO driver

 drivers/net/wireless/realtek/rtw88/Kconfig    |   18 +
 drivers/net/wireless/realtek/rtw88/Makefile   |    6 +
 drivers/net/wireless/realtek/rtw88/mac.c      |   15 +-
 drivers/net/wireless/realtek/rtw88/mac80211.c |   10 +-
 drivers/net/wireless/realtek/rtw88/main.c     |   11 +-
 drivers/net/wireless/realtek/rtw88/main.h     |   32 +
 drivers/net/wireless/realtek/rtw88/phy.c      |    6 +-
 drivers/net/wireless/realtek/rtw88/reg.h      |    4 +
 drivers/net/wireless/realtek/rtw88/rtw8189e.c | 1684 +++++++++++++++++
 drivers/net/wireless/realtek/rtw88/rtw8189e.h |   11 +
 .../wireless/realtek/rtw88/rtw8189e_table.c   |  657 +++++++
 .../wireless/realtek/rtw88/rtw8189e_table.h   |   22 +
 .../net/wireless/realtek/rtw88/rtw8189es.c    |   37 +
 drivers/net/wireless/realtek/rtw88/rx.c       |   27 +-
 drivers/net/wireless/realtek/rtw88/sdio.c     |  491 ++++-
 drivers/net/wireless/realtek/rtw88/sdio.h     |    2 +
 drivers/net/wireless/realtek/rtw88/tx.c       |   38 +-
 drivers/net/wireless/realtek/rtw88/tx.h       |    1 +
 include/linux/mmc/sdio_ids.h                  |    3 +
 19 files changed, 2945 insertions(+), 130 deletions(-)
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e.h
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e_table.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e_table.h
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189es.c


base-commit: b866fd20c9077c979a6269594f9cf7f77df09119
--=20
2.56.1

