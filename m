Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984456;
	b=UxIxQqNB4WQvW81V0vfbFR60NsrqyrvEFtXA5sAdqgP30UaYCCMHGWW4fRY8CWQtN3aF
	 6+kJN2NqNVlnitg5VSJ86lI9mSdGQabf6DnjoxLOK2Wj8j3XGIRt3J9Y5lrymaPesdwyA
	 4rpF9MBb5Gb76gFbyGeJRESYf8oWyQV22uzSztvbO0hszR8bVzB18piqYF4XxP+NN2yMa
	 4776iHMg0+w4cDDUZTXLIQ1kbRc4B9Tv2fdftIc2lp9hAMmvcyhW3y5QLb06XWQ5o/oJ2
	 HxvDYvcTuw2oKkgGMCOtaG6lXt7rJRa5BLb3UwSq2XDUiMT3KtBRKCBut9sukUBpu5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XScE0ppTkKSOJGE+pgTZ9HMvux/WvnNdBshwqyvy4GE=;
	b=Bh8CWEaJOO91cNHkDcmkMyHhyHk2igvFN/nVhUjhbLSu6m7gwu3p7bvUWf25quW3Tyx8
	 TCjmAPenf28gwcMyo4oConEo2XOdxjEJCD4g3o/2nEmDNuRoMZ+lisme9jy6NC9xhy3iR
	 7wPy2w7q0pyQFJ2Zqy9FlKcgeACQ5Cmtee2VHauHhPSAjhR32JAy3+0rMuuF9deTdcO7s
	 9HABtVqE1wLDqYfku5QC2SSdSHPCGUzcoJbOQKTOUW81QkGeDv4H3QhN+UosMXjANUfnE
	 dImnoLhQZAP4T5xQ8I0NKW+k8qkdi0UKR71LBc+5WjG5YKSm14+Zuxtk9GA3BcEjAhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xTKzsTIb;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00BB9606A31A
	for <linux-mmc@vger.kernel.org>; Fri, 11 Dec 2026 10:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00BB9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xTKzsTIb
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce14e15a4b4so209605a12.1
        for <linux-mmc@vger.kernel.org>; Fri, 11 Dec 2026 02:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796984455; x=1797589255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XScE0ppTkKSOJGE+pgTZ9HMvux/WvnNdBshwqyvy4GE=;
        b=xTKzsTIb48b+Nja1KKlg3KUxiTjdDVOuJMoyvluausOsQOiG28cZYct/TNJcOnIsx5
         VvdyxIuzLkzTxhNgdAq4SXPf4HszMo3M0oOurXof89T4oncNsDbgvXLIy/iFyWpd2lDj
         jpIYr2szwAdc2lkCZKSm7U0zMaIPfPyeFxQbRhlhu8ZKL3R/sp0Y1VDPkDLQmWaVGwJk
         k6BvJVnVCDsYkMFQLS4EapMnWGpg00W2Na5QhAw/EwzSp/rKALt2CI3Y1s3w1XVcpRQT
         JXqALIKrfktiM0UrVIuRXb0VS77PA+c9ZfJt5YgdU1IkqOFiEwe+JZQG9lOYs1NmPa2n
         krWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984455; x=1797589255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XScE0ppTkKSOJGE+pgTZ9HMvux/WvnNdBshwqyvy4GE=;
        b=c4lKEYvykpU+Af+/9OrW+WpUw3oYds/1VELyp+yy5rirSwXzWTgpcCzHQqy13wkVvj
         uhjlKHG9+Ef60sXGXdiNyVpYTXo5oN0P/V99lrfUE1Z1jcXl3COyAEKPNg98sINlaeGh
         /V7oIjyWOBRxZoBK7GMJCJaH42SvO09ov5UyamJkzALrs1Ye2GU0s9i+oI7kwa7InPF4
         1yemkYfbuOylvGXTdXUbtgEuPk5olqwbXUg67XvuiIlO/QCPJySneP/0PFo8JASU3gSp
         jFgX8JJhDUkaRt6Xc6zCAOoQusfLppCIYC5kBjhY6ifAmS6PCyptU34YfCVBCebyf8eD
         e+DQ==
X-Gm-Message-State: APuU4Z/vmUfJuXCoVq5xFT/5zwyJkgu3ZYzYYV9EC3loPgaEWAJt+i2G
	jx/UAgx+6TlhUCg+jylUzxQEE0d6XKFwoyxLruiZt48RfRSYNSxywQBGSNhIjefMyMCDQw==
X-Gm-Gg: AZFdTZdrZN4RWRimDKJZd1RwMTw3pFdPY5zHPushbn6PRBP2vyeo9ek5cc8ZcbXQWgT
	c/VYxvOEw6S7+aUK12q52m6DVMD/q3kquPIDl70NJUfK/HZ0wQ+nT4EvuBZnf3rp+H55yr8kLcI
	6zWhUKChrxsqZI/nfda4CtD/epw+Lnzw10uLUz4Mx1maMONCrztVTrjFipsURVWwXrNo1mvRN4v
	lw/FlMOE4xJHzp41dX55pmquPld8y8WKgrRpoW1HiwFUCzXQai14BeSILAbzoexTu06odt5Ei2m
	dA2SVTOnVNDnxWU1r/W6Kw2HN6yZJ/QimYBPvhMrpwbZr+4XVTPHXNasEFtmyG7HgOBJFAgkRbQ
	hVBuJrFRTRpddJK6KKhVTVHUIQ7MpVJF9eg61kpdMzEjNZvjTTAmHo7ubcCYHgVLeFtiejYov9F
	uj6hVgLpBBJNXP03QzYjsA8zE7ZjsbZA7uDLq+1AYCUYOr/U8pRWZmyedD5px7lidGHykTQwYs5
	BHaCpd/JgwXfStSrK2n90OQp6WU5IJdrytm8LaEd6JuvEZTizbptJ0ihEHJkWB94TZzKUkZwVd+
	v1jHqNYu3vys22pV6lY82U9j/r810ysDkd9aV/fmAkNE0orr
X-Received: by 2002:a05:6300:8b0f:b0:3fa:6965:fbd7 with SMTP id adf61e73a8af0-41f32d8d9e2mr2059599637.43.1796984455263;
        Fri, 11 Dec 2026 02:20:55 -0800 (PST)
Received: from HF-D-003377M.QUECTEL.COM ([162.128.108.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195be39e9sm1242471a12.1.2026.12.11.02.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:20:54 -0800 (PST)
From: Zexiong Xie <754660251xzx@gmail.com>
To: linux-mmc@vger.kernel.org
Cc: Ulf Hansson <ulfh@kernel.org>,
	Chaotian Jing <chaotian.jing@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Zexiong Xie <754660251xzx@gmail.com>
Subject: [PATCH] mmc: mtk-sd: check SDCBUSY for R1b commands without CRC
Date: Fri, 11 Dec 2026 18:20:32 +0800
Message-Id: <20261211102032.139664-1-754660251xzx@gmail.com>
X-Mailer: git-send-email 2.34.1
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

msdc_cmd_is_ready() decides whether to wait for SDCBUSY by comparing
mmc_resp_type(cmd) with MMC_RSP_R1B.  Commands that expect an R1b
response while ignoring the CRC, such as the CMD12 and CMD48 issued by
mmc_cqe_recovery(), use MMC_RSP_R1B_NO_CRC instead.  That value does not
match the comparison, so the pre-command busy check is silently skipped
for them.

Test the MMC_RSP_BUSY flag instead, which covers both response types and
matches how other hosts identify commands with a busy period.

Signed-off-by: Zexiong Xie <754660251xzx@gmail.com>
---
 drivers/mmc/host/mtk-sd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/mtk-sd.c b/drivers/mmc/host/mtk-sd.c
index c9c6367..0999098 100644
--- a/drivers/mmc/host/mtk-sd.c
+++ b/drivers/mmc/host/mtk-sd.c
@@ -1443,8 +1443,8 @@ static inline bool msdc_cmd_is_ready(struct msdc_host *host,
 		return false;
 	}
 
-	if (mmc_resp_type(cmd) == MMC_RSP_R1B || cmd->data) {
-		/* R1B or with data, should check SDCBUSY */
+	if ((cmd->flags & MMC_RSP_BUSY) || cmd->data) {
+		/* R1b or with data, should check SDCBUSY */
 		ret = readl_poll_timeout_atomic(host->base + SDC_STS, val,
 						!(val & SDC_STS_SDCBUSY), 1, 20000);
 		if (ret) {
-- 
2.34.1

