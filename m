Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672030;
	b=OQyc/rfaoe7x7Goio2y7+e1Oq+4J5/mmSnSwXBrgLvcFxobJi1AByY0oiEF0Q+uRrKQf
	 ekqRKMJszBnFeSKPZ323aQFJr2zf5dXTA7B+DS0Ek+QslQBv/VIum9tpUBx6G7bJIYUl+
	 TIzrFz4mQPIUKlT86GhctEQYT+VXscg3UQWBxa1c3JL/lLIcizCmuGF/1ZspUQT+ya1rn
	 YLBKqwdN+aNJ6v7l7d3kGSVwsw7nuHsGCeDy32qQ4xig+pWkH4AD7b0Wh2Uz736WyWYZO
	 M0Q+QfBn1W3WL7GUgMvUqqJVMqoWP543xtnEW+EBjWViQMroO8J49Andw2fe96Vq59Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+3jz4rs/wKhl3DQOXd03bsj1mo4pIZJxHKL2Adjrs0E=;
	b=wfVaiI58gVMyDgPo/71T/5YUyDdGWKJpfKVsm1ZvzeNIFfoapSz7PAwIEqUERgPPQVQC
	 VaxeSClVfJF0uUVNMzDji51MAhioMuorbOLOg2NvLseiBkSCcFoRA4/o2A7MAdD/xyvfm
	 aJ7WP4IHcIoulPzYv2XmD7f8TLV1xBPcSS5qWeqm8uX4dHEkFiITlODW1Fwbd3vM2XbSi
	 jkHXODBaF7Pdea8rcdrQny4Ip7fGRatxxk0i0iFcFuakDmA0QXiml6HFt8ZrKI+9YpLJ3
	 nQtM6cXTKFrqjcE0zAUNXv/WRKRuzsfQzSAdGEfrRyF+4HMRH/V5SMIChh1Xo8loLpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GAAvE2sY;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B79F8606A332
	for <linux-mmc@vger.kernel.org>; Sat, 19 Dec 2026 09:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B79F8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GAAvE2sY
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b546061d58so6754115c88.1
        for <linux-mmc@vger.kernel.org>; Sat, 19 Dec 2026 01:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797672029; x=1798276829; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+3jz4rs/wKhl3DQOXd03bsj1mo4pIZJxHKL2Adjrs0E=;
        b=GAAvE2sYoI6xvf7r42AfJ+cmH0ieioHg4elLMXWrdAibrSfqxNBLY/IWAS9vStrqLV
         4T/n4v42HLnfe4tyZNByhzghI/cYIjXDxMkVgXp7h0bacYfl1JnLRmGMgyWFdSMasVlZ
         HJ3aXC25aYRV/qOXzkD2LcTFoel25CldNTd1zI/+HwOzkVEZ2vPmAYe5sjUTnoZXfHuS
         3n508jrnQ8PLJFxhFHEA3zlDN0xaSsaQb6lIy3BDvqkaaFUEHnvGq32tSHfUbkp6FGGW
         NVTPvc/YEudQlS8G6B0o65I1x3qqByUPa5+fCu8zsziJI2AFTj3P3NziQI+0vQB2TNee
         u/Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672029; x=1798276829;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3jz4rs/wKhl3DQOXd03bsj1mo4pIZJxHKL2Adjrs0E=;
        b=QZcTXjNb5YIpIypgkEe4AZMvpQyh5IqACOlgArW6lkqm1zmnVF8jhPSmcCuwdy2/DY
         /VzguZyJdtFfh58E6D96QjgnOZE5a8v2qqEcFIkKtFVXhOpz/hnrFevJmP4RUU4mgswq
         v01KWc7JkOjZB3qbIcYrF5lpkIKG91lw55ECr6G5BKIcDQQB3aWMGLZHJLhBi8n+dydh
         8bioD1rqpEG0UplH7kDQsHLUjYOZobSca9wuYj5z19br6mOoAxI1PyrQIjAPCDmil4Wd
         pqMCAXkXOB/HRj0AgoUQWKN/ABsY5ara7jPHv4md/yBf9FtvPS8y8HoZTQfGDUEOdKtx
         ElLw==
X-Gm-Message-State: AB4q+uERND16ZPwo37/3Xy5K75zfxzYzGsrO+LJF5k7HnvUrr3ZxQiDQ
	Y7Xk9iMP6ggIQONskwo2kA1kqJS9GeyvZ8ZN6M1XrfsqvrNEkMTq2R4R
X-Gm-Gg: AZFdTZfUak3VN/Vz1sXt2h8Av8zCZsOHUXupx79HtvAq9A8ys6bxROSsCxkTTA7TaC2
	4iGC48/6BY3uLlDqjlpIzaH0dMXTbPQuhSJvv/8Cw0IF3yhFhSFWzXLdRG3eBtjEBFAYbp2kX5C
	OGq3Zxnntbq/ljJITGQVQdjLMEH5nK7LgSKtqJA7UXrKUsP9si55jTm65y+w9KSdB6qbrP2duCW
	8FlILaUKMUk0zU/N8RNmsneJFCqAMdW/eDVKQSVgELjFP7mJag2myEnm9QwQUeF/Mwo9KxC189A
	2bO2JbI7gA0tuEaV9GIEvu1d7+nTAHwLGgjudyIGXoYrnUUEWZit+fODH6udnHjuzS8pYFMEhx/
	iGqOl9BMeVtk+bhLlPLdiT5uWGrBy8qFTNnYoERPd6CbHNxw2+0isK7jP9s8bw69S6RKxXXoCwU
	uvKlo9mUBMDA0iYP6WL2BFn+eEJcNniYNdPeDap9evshkiMDNo/+bsEhV0jifLggycDxXGTB3nS
	JJvwy1kTkC2cNXv5fKaSsH8yNwiIHnYWLERz8dlvhtUR3siORzTqv7q1Jpqld5rJYXFoQbAvZcD
	EAECxLlLh+dw+KyKduBJxO0QBpDctDkaHSV7NQ//zMYRooFrettRLO6SUBRM/43PGv9T01G1QBl
	eYb4=
X-Received: by 2002:a05:701b:450e:20b0:1b5:a9e0:7f with SMTP id a92af1059eb24-1c1c1a1645cmr905665c88.6.1797672028533;
        Sat, 19 Dec 2026 01:20:28 -0800 (PST)
Received: from DESKTOP-0MCCH07.localdomain ([103.250.137.32])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm4596038c88.1.2026.12.19.01.20.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:20:28 -0800 (PST)
From: Prachoday Sutar <prachodaysutar7@gmail.com>
To: jh80.chung@samsung.com,
	shawn.lin@rock-chips.com,
	ulfh@kernel.org
Cc: linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prachoday Sutar <prachodaysutar7@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] mmc: dw_mmc: don't send CMD0 when no stop/abort command is prepared
Date: Sat, 19 Dec 2026 14:50:08 +0530
Message-Id: <20261219092008.18685-1-prachodaysutar7@gmail.com>
X-Mailer: git-send-email 2.25.1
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

dw_mci_prep_stop_abort() prepares a stop/abort command only for block
read/write, tuning, GEN_CMD and SDIO CMD53 transfers. For any other data
command, such as CMD8 (SEND_EXT_CSD), SD CMD6 (SWITCH_FUNC), ACMD13
(SD_STATUS) or ACMD51 (SEND_SCR), it zeroes host->stop_abort and returns
0.

send_stop_abort() still sends host->stop_abort with host->stop_cmdr as
the command register value. That writes CMD = START with opcode 0, so
the controller sends CMD0 (GO_IDLE_STATE) to the card, without the
stop/abort flag and without waiting for the data transfer. The card
drops back to the idle state and loses its RCA, bus width and timing,
and every following command fails until the card is re-initialized.

This happens on a data error in one of these commands, for example a
data CRC error while reading EXT_CSD, and on a command error such as a
response timeout. A single failed EXT_CSD read during initialization
thus turns into a card reset in the middle of the init sequence.

Send nothing when no stop/abort command was prepared. These commands
transfer a single block, after which the card returns to the transfer
state on its own, so there is nothing to abort.

In the data error paths nothing else is needed: with no command
complete pending, STATE_DATA_BUSY already ends the request once
dw_mci_data_complete() has reset the controller. In the command error
path the state machine would move to STATE_SENDING_STOP and wait for a
command complete that never comes, so do the cleanup that
STATE_SENDING_STOP would do and end the request right away.

Fixes: 90c2143a8f6d ("mmc: dw_mmc: guarantee stop-abort cmd in data errors")
Cc: stable@vger.kernel.org
Signed-off-by: Prachoday Sutar <prachodaysutar7@gmail.com>
---
Found on a board with a vendor DesignWare MMC controller running a vendor
4.9 kernel: a data CRC error on the EXT_CSD read sent CMD0 and reset the
eMMC. The same code is still in mainline. This patch is build-tested only
(x86_64 COMPILE_TEST, W=1); I don't have a mainline-supported dw_mmc board
to test it on.

 drivers/mmc/host/dw_mmc.c | 34 ++++++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/mmc/host/dw_mmc.c b/drivers/mmc/host/dw_mmc.c
index 24caae7e830..aef460f537e 100644
--- a/drivers/mmc/host/dw_mmc.c
+++ b/drivers/mmc/host/dw_mmc.c
@@ -536,11 +536,23 @@ static void dw_mci_start_command(struct dw_mci *host,
 		dw_mci_set_cto(host);
 }
 
-static inline void send_stop_abort(struct dw_mci *host, struct mmc_data *data)
+/*
+ * Returns true if a stop/abort command was sent.
+ *
+ * dw_mci_prep_stop_abort() leaves host->stop_cmdr at 0 for data commands
+ * that have no stop/abort command, e.g. CMD8 (SEND_EXT_CSD), SD CMD6 or
+ * ACMD51. host->stop_abort is all zeroes then, so sending it would issue
+ * CMD0 (GO_IDLE_STATE) and reset the card.
+ */
+static inline bool send_stop_abort(struct dw_mci *host, struct mmc_data *data)
 {
 	struct mmc_command *stop = &host->stop_abort;
 
+	if (!host->stop_cmdr)
+		return false;
+
 	dw_mci_start_command(host, stop, host->stop_cmdr);
+	return true;
 }
 
 /* DMA interface functions */
@@ -2101,10 +2113,24 @@ static void dw_mci_work_func(struct work_struct *t)
 					continue;
 				}
 
-				send_stop_abort(host, data);
+				if (send_stop_abort(host, data)) {
+					dw_mci_stop_dma(host);
+					state = STATE_SENDING_STOP;
+					break;
+				}
+
+				/*
+				 * No stop/abort command was sent, so no command
+				 * complete will follow. Do the cleanup that
+				 * STATE_SENDING_STOP would do and end the
+				 * request here.
+				 */
 				dw_mci_stop_dma(host);
-				state = STATE_SENDING_STOP;
-				break;
+				dw_mci_reset(host);
+				dw_mci_stop_fault_timer(host);
+				host->data = NULL;
+				dw_mci_request_end(host, mrq);
+				goto unlock;
 			}
 
 			if (!cmd->data || err) {

base-commit: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3
-- 
2.25.1

