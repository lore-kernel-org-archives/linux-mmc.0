Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321557;
	b=a20hHfZnK22OT/A1j79cm/36A0dc8f20ZZZto9diygd48RNYEh5crIF01gMYRb+p/j7u
	 /dDKQLdVvB1OOz5IMS/XQMs2jnHTDsN3ybWUIbj+ZYCfkJVJmXnB7Idb21LY4Reo8ARoa
	 sqSBMVjk19zb2cFx8+ubkt8E6ybqvwdS3A1wpwd0DKIQ/xNa14oXKB+qO4EoMEfT9sqHT
	 8GxzUlw/Vy2McGatQM1OpL6H9nBsBpQeBfkMqpo5sG2NACOCzXy7Fy+xShegRYiyIUcqV
	 TuPqn6zLdnD2GKuePYw6L1J0a0+rMDT+XjUxK0DQUav6QE+KibGC7537H8UZ9GJ9PxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6P1vWLcXCQb9I3+54kBiZUpEJoJSaUxsMDQYRoxEIr4=;
	b=p6UBOTiZKkju4P6I7tO70E30T/FS9A0iGfoEWC5F6buiB+i3mraQJaFDatj5HzitIWQ9
	 MY36S+8bd9Vw8rpIAi3Xb6ASxfAa4m6mzAY/KWytxEwGZBMKhohq7K2ST5SmhQRMC+XeO
	 bHMPNS/cPGSf2/j8jyI4/2pguUpmiCUKJg45vwUM3B07emUg84UUpXIdZE+mAqY6LDdpv
	 aRVasXItUTaVNmSjSQroTRphPkPtk1ipDGHUu9tiE0fEi7TFEHnh3zEHFxtkMhdD8ZPpz
	 0NAAQqYcdbo1tJVDNC0rr0UaaVzs+zDnicQMPlQG1xBzKeAAKteK4lcBmfQISVK5nXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ONPB+ST6;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F88606A31F
	for <linux-mmc@vger.kernel.org>; Sat, 26 Dec 2026 21:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F88606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ONPB+ST6
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3bca49451cdso37224901fa.0
        for <linux-mmc@vger.kernel.org>; Sat, 26 Dec 2026 13:45:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321554; x=1798926354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6P1vWLcXCQb9I3+54kBiZUpEJoJSaUxsMDQYRoxEIr4=;
        b=ONPB+ST6z38nhms2m2bbWl3B1mFgnHYz9WVzRnBNOIAbEWRWor5R8EY/DsAoEzPPNF
         pa1Pnc9dt9yEJviaOKu1obDLwFC9G08k1B4rAkmyPqfYpcoXf2zU++JA0XzUPBuxLNKT
         QUvG1b5XP85IljJdbyyoVbTl4G2iF4yNrfxavpOEiDpqSUDYAB91JpSALUdj9CZnVQPu
         tgmkPbnC18t4bfT6jxTBztqaWg4ShG1/K/ee9cYjIeJoVwqOtzFBUs09m6HQYlN/ncNh
         FRiXH9qN0FuuF0RFzaD1SPWNUfZWhm8fZ7+BmD5zyDki8CSG6quOz6g6eEZXNhjJKR22
         nFfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321554; x=1798926354;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6P1vWLcXCQb9I3+54kBiZUpEJoJSaUxsMDQYRoxEIr4=;
        b=kX2VYtU15948e0TkWwdHSFZYdDys6aXmU15mwBk4UshUTRF3GdF5fVQ1vwK4hwaJvx
         Pph4+UcF1F/iCy+cnpEPNlNVzqdzx3lVLdbN3iarGTfOvzMcbnBugJH6Jh/ojfctvyLM
         +sJXTqAaz+gqBgKpYs++jciO38Z3yvoq+DZ6VnbmTnOls1CwjCmzQPvS/By9pIHQw8vt
         t85zu0sFfiRDRgyZjzDGgNfNbdrCWxtWfNSYgkLuHxoP8jJP9EecodZrhPxalmgTBFfK
         kjGV5KRrAQ5g1jLHXhM32Hhm5dXJCoDFJKqQrMxeWM2TYvXBPXl5SXXwIRUQy2JATLXi
         e0Rg==
X-Forwarded-Encrypted: i=1; AL+hErG1mhwtWMG6CtPpFltGbDDgskGU/lv5i1SvKeeJ5X7lSq7tsnADBVLNz7WO328qA7a7IUKvZaMnCvo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFx43oTveWq+qjNMJQ7V+RpQCn3DLVSPsXl+chwKwIF/jiQWVSt
	wwSv2qIZi3cjPEC2sM3y/Akwxgpdh/yPTAowaPlMqH/4hm3ynNLVMqa7swDTbyMR+Jtvr9Ib
X-Gm-Gg: AZFdTZc6Xyz1Cc7sjGGL9c14EurwDaiBNEKui/P1JzBSVs95lgRDmPdfsxPTOPLySPH
	HpAGuJ5vt+avLD/HfYWKT/ZpzUblH/BxSqnbsykmez+aUTP1eZxx8XZNG0WJljG1iYN133sP9KX
	vh8A4no0Pt/OxXVJ8zp/TQtjKsUL81nUS44r+gKtZhJGlCEsMudQUtWQxns+Ph8JugIPP3BwSX2
	S/R8zUhDN1NqUt11TrbeBM9JiaQ6kjRcTOT2hBMgkAStgcfyQwbh509d58h9O8H0eO0fYcrAisg
	yJg4Ozke0TIMqGxl9kTb1WSOF1wYOCt2udBlPQPLHq/XoVQWkfsB2FyZ32hyTJnGl2V7GAQVDd2
	RtqVfRDemn6dH4/AXQhnO9CFYwWq/JWchUIREtStj9BfrNjb/7k52JUQf11SboLQoAbcSKbFETV
	VwRChVLJlgqVT2BJo9UJWHp950lNH3jLx2um91ZPqKW7FphRumEc4nBH6lSf1W0Pq+PxV6ej+xl
	QttSTFC4fDoMIeGEDevF3xyX58u3ce4G1yjbVBjsSCRy0JJh6K3DkQl68xNvRJHT2Lc9SydOhUw
	smK9p6nM9yrLsMKkZOQO7Ibj4PtaOfi9huAp7jjag+m/P8I0GYT2gWDaK5nuo9dtl1UaFKsGJ3h
	IRkOzlqDviBLhBCBAtRok09NJnKGAp66mf1JWJlbMsCH0KhS6
X-Received: by 2002:a05:6512:b9b:b0:5c5:cb38:ffb7 with SMTP id 2adb3069b0e04-5c5cb39004dmr2593144e87.34.1798321553924;
        Sat, 26 Dec 2026 13:45:53 -0800 (PST)
Received: from [127.0.1.1] (p200300c8273c0500cf4bd438186579b1.dip0.t-ipconnect.de. [2003:c8:273c:500:cf4b:d438:1865:79b1])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5ddc8f0a9sm1104363e87.25.2026.12.26.13.45.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:45:52 -0800 (PST)
From: Alex Novak <alx.linux.dev@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	luka.gejak@linux.dev,
	christianshewitt@gmail.com,
	linux-mmc@vger.kernel.org,
	ulfh@kernel.org
Subject: [PATCH rtw-next v7 00/13] wifi: rtw88: add RTL8189E/S9082C SDIO support
Date: Sat, 26 Dec 2026 22:45:49 +0100
Message-ID: <20261226214549.244656-1-alx.linux.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This series adds rtw88 SDIO support for the SmartChip S9082C (SDIO ID
02e7:9082), an RTL8189E-compatible Wi-Fi chip found on Amlogic S905X
boards. It uses the legacy firmware file rtw88/rtw8189e_fw.bin. The
Realtek ID 024c:8179 remains excluded pending hardware testing, and
only STATION mode is currently supported.

Known limitation: TX_REPORT2 packets are discarded for now. In
rtw8189e_fill_txdesc(), USE_RATE is forced to 1 so transmissions start
from W5_DATARATE (the highest peer rate) with hardware rate fallback
enabled (DISDATAFB = 0). Dynamic host-side rate adaptation will be
added in a follow-up series.

Changes since v6:
- Patch 06: Address review feedback on rtw_sdio_flush_queues():
  * Extract the drop path into static helper rtw_sdio_drop_tx_queues().
  * In the drain loop, always call flush_delayed_work() before checking
    whether selected queues are empty so frames already dequeued by an
    active worker cannot race with flush completion.
  * On 100 ms retry deadline expiry (e.g. if an active worker pass such
    as the 8723bs OQT poll runs long), warn, cancel the worker, and
    drop remaining frames via rtw_sdio_drop_tx_queues() so nothing is
    transmitted across a channel or key change.
- Patches 01-05 and 07-13: Unchanged from v6.

Link: https://lore.kernel.org/linux-wireless/010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com/

Hardware verification (v7) on Amlogic S905X (p212, MAC
b4:04:18:xx:xx:xx), Linux 7.4.0-rc3-s9082c-test-gdea7bfe95866:
- Boot/init: Firmware version 28.0.0, H2C version 0, zero oops,
  warnings, lockdep issues, deadlocks, or flush timeout warnings.
- station dump: no bogus tx bitrate reported; rx bitrate 65.0 MBit/s
  MCS 7 at -47 dBm (avg -46 dBm), 0 tx retries/failed/beacon loss.
- iw dev wlan0 set bitrates legacy-2.4 1: Operation not supported (-95).
- DebugFS read_reg (>10 s post-assoc): 0x0458=0xb972a841,
  0x0026=0x3541, 0x0440=0x0000015f, 0x0209=0xf8.
- Isolated wlan0 iperf3 (15 s, eth0_tx_delta 452 B / 586 B):
  Box TX: 27.2 Mbits/s sender, 26.1 Mbits/s receiver, 0 retransmits.
  Box RX: 30.9 Mbits/s sender, 28.9 Mbits/s receiver, 0 retransmits.
- Flush test (iw dev wlan0 scan): 11 BSS entries, 0 flush timeout
  warnings, post-scan ping 5/5 (0% loss, avg 13.970 ms).
- Router ping: 20/20 (0% loss, avg 12.597 ms).
- ip link down/up (drop=true): 5/5 after reconnect (avg 12.059 ms).
- modprobe -r / modprobe: 5/5 (0% loss, avg 11.293 ms).

Note on sender address: This v7 series is sent from my new address
alx.linux.dev@gmail.com because agentmail.to is currently blocked by
Spamhaus DBL on vger.kernel.org and kernel.org (an earlier attempt at
v7 00/13 from agentmail.to was rejected there). Author, committer,
Signed-off-by, Copyright, and MODULE_AUTHOR lines were updated
accordingly; no functional code changes were made.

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
  wifi: rtw88: allow chip-specific TX/RX descriptors and report handling
  wifi: rtw88: sdio: add chip hooks and central register scrambling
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
 drivers/net/wireless/realtek/rtw88/sdio.c     |  511 ++++-
 drivers/net/wireless/realtek/rtw88/sdio.h     |    2 +
 drivers/net/wireless/realtek/rtw88/tx.c       |   38 +-
 drivers/net/wireless/realtek/rtw88/tx.h       |    1 +
 include/linux/mmc/sdio_ids.h                  |    3 +
 19 files changed, 2965 insertions(+), 130 deletions(-)
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e.h
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e_table.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189e_table.h
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtw8189es.c


base-commit: b866fd20c9077c979a6269594f9cf7f77df09119
-- 
2.56.1

