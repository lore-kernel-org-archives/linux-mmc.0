Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943908;
	b=YFt234z5v8Qo9KJeBDPTISK+blm9QKElT3H9vIkiEpitrixcUGkLpZhCnJ6hx2Thf7Rn
	 3DdP/FJaFBZLwptf3twjmFRuixzqLjH4Rs9HBGTbGYs7GGJgdoC1OUdBANk3kvLJKrE5g
	 LpmjwzZpGNw1JJ9FsrnudkW4QMIomfgAxpFNdMgsLKMEU86EtZk1TGDJaADHfcMnoykaU
	 4b8WcTAmYpowmFQ940ITU1N8BASTjXghQ3L+GznzBrcyz+l4PW2BiyZZgyyA60aCjKOKw
	 tSgTffMkPLxvfG9NNR8YT9NzeXXssBSlf/518/0ZsZ6cB5Mx5wQ+ZSVlQ+MuAKrvAog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943908;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=3gwdRBFQtodVNeMqV6BayDzyM8lvXqmfuG98yEXCaTA=;
	b=W+1bmVkLWZExW/64WCLwj7O9QaPztiiBieKnasafQiTmmsWth/JoOz711XgmFJ9QXBWp
	 AJjQYOa+TcZxQy1GclV+KiEKUVdHb8RxwKDH0uWTvHpSP1tJjoYvjtCyb4qmEW/xcEfp/
	 BGAYi4LHsVvbPXjlC+mUWPl2dkqNFWY3d4PqJBCp0W/SFCX+ZLaQ1H4PjBHYhAIQwVkmK
	 qUTj/uCMzTTnaljE8RETxwockUyvn0je2uRKkM7vruV63L1IcI693Dj9I5D6J519hTOna
	 cd3mg/Bm7QOgyUExKz2DzpfMa75VOzQjJ/KawdG/VdPDs4gFjhocrrc8JOCJfgb1vVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="Ie8OO/CX";
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998D1606A338
	for <linux-mmc@vger.kernel.org>; Thu, 10 Dec 2026 23:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998D1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Ie8OO/CX
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b439e37813so5795a91.3
        for <linux-mmc@vger.kernel.org>; Thu, 10 Dec 2026 15:05:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943907; x=1797548707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3gwdRBFQtodVNeMqV6BayDzyM8lvXqmfuG98yEXCaTA=;
        b=qZT980qp8/fzZSr/XXUA+Aw/wdIXNxdFyFGXVdCG+/H1yAO2Ug0fyGbSU1L98tDhHA
         kNWQcmrhwxv0hRuEzwRbk7b0jAGy5mwp66eajdqeOiu9FA4ZpZ7djuEH7V5PPYZJYxZQ
         z1ihJPGUMLCs0CZPkipNjMNKYy5RG6E/OKFFRuqgW36XewSgIMy5kkYiz6lPM0mR5mya
         UBGeBYCLspcGyFafE6YqYmwaJVbWTx6AxU//XOpx0rF8YjvOt+GL1qL2U2ScVkMM+vBh
         mf9mjHjKjmwKZk23odDKqTvpCVZLWCV+cPJB6WvN4NKeISjKP//RhX8JNYx5J58IJUPZ
         ubmw==
X-Gm-Message-State: AB4q+uFt+09rpJUiOw0bQbMQ2aDmPIvgM+t1IofAtuZJqOHlWQXR9+cu
	ehLtito+qp5V++o3M6DBiEGmRohkyN7LjZJ/DZuJz4KPZf+c9eDDzlVLjXhV3AChFWXAhMe3yem
	CnF3qegZhDtdwwCIq1poP0blmPIPM6O7vow5WuIr2o6usznw7iJPnoEG8oBLYs6KCQylFN3opR+
	Y+yEBLHmbc4EGkgFV6xPMhclXOBEaE3TAY2SrT1/Afk79HznEmQCpjHThBn0nZpJPvJnbH5f+tM
	5TRHOUe+M7s
X-Gm-Gg: AZFdTZfoHu1xapUyWh5RxIxRu/3A7o8/DFinMk+baKHuyd/p30j1o0zKzWqOgfIK/VR
	T44jCy1H3oqkJ0Pv2eFj40BwchPe8TMKSseJoutTfI7vGmJnL50KmZ1qOh/YeXPRAB/KfSahVx2
	yAcpWVgeoeagzBXtg+6p0Sep7vpdW4t9KqocWJiD//0U8w+I/bUgvLmEFH7OtAmLIqcmkhGdvGc
	4QQ2wv+Nm8SOmg0UQNcRKlvzmVDYiO8ojCZCkgma7fsaaclHhmcC078Ji3SSTCJrSr/wWSnuy+f
	xa1BNFR1qVCkHk9UFTPSFg559j91ZEY4w3aOcAbDUHkYo2Qb0di8bJGiDonbehaJFatFF2wk47k
	DHWrjTd9HUCOa9RJZd8cl4yJ6zwKiCIicOLnMFA74dtCrlfU+WA9eHfLg
X-Received: by 2002:a17:90a:d607:b0:3b8:adcd:7c57 with SMTP id 98e67ed59e1d1-3b8ba1c725dmr406752a91.2.1796943906907;
        Thu, 10 Dec 2026 15:05:06 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bc437c35sm105980a91.4.2026.12.10.15.05.06
        for <linux-mmc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:05:06 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so76678eec.1
        for <linux-mmc@vger.kernel.org>; Thu, 10 Dec 2026 15:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796943905; x=1797548705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3gwdRBFQtodVNeMqV6BayDzyM8lvXqmfuG98yEXCaTA=;
        b=Ie8OO/CX9sKxckI5hmnxHscz+lPPFkNaM+/Tzlh1ETRS0bqmCTw6qiANNmHGApvzVF
         cxVRBpsn3LQ4ekb1igKk7DordaEEZLt459Sjzk5hzQuNn9UVYiiGcgQ2wfEjwtpZUa8g
         ZFP7Pz7uT/pyB2fq+tZNNtbLExHixubIl+8b8=
X-Received: by 2002:a05:7300:7643:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-389e3652837mr728008eec.23.1796943904997;
        Thu, 10 Dec 2026 15:05:04 -0800 (PST)
X-Received: by 2002:a05:7300:7643:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-389e3652837mr727956eec.23.1796943904081;
        Thu, 10 Dec 2026 15:05:04 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e434677fsm895462eec.0.2026.12.10.15.05.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:05:03 -0800 (PST)
From: Kamal Dasu <kamal.dasu@broadcom.com>
To: linux-mmc@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>
Cc: Kamal Dasu <kamal.dasu@broadcom.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/4] mmc: core: Add panic-context host operations for pstore backends
Date: Thu, 10 Dec 2026 18:04:54 -0500
Message-Id: <3f20594312a0437bd054c7a7d7cca4e1a23e6465.1796941054.git.kamal.dasu@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796941054.git.kamal.dasu@broadcom.com>
References: <cover.1796941054.git.kamal.dasu@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

A pstore backend that saves crash logs to an eMMC has to write from
panic(), with interrupts disabled and the other CPUs stopped. The
normal request path cannot be used there: mmc_claim_host() and
mmc_wait_for_req() sleep, and a stopped CPU may hold mmc_host->lock.

Add three optional mmc_host_ops callbacks, panic_prepare,
panic_poll_completion and panic_complete, which let a host driver
quiesce the controller and complete a request by polling, and
mmc_panic_claim_host() to claim the host for that I/O.

mmc_panic_claim_host() refuses a host that is runtime suspended,
because resuming it would sleep. It detaches the activity LED and
clears the retune state, so that mmc_start_request() cannot take
locks or start a retune, and calls ->panic_prepare(), which has to
recover host locks first and then switch off the command queue engine
and any in-flight work. Only if that succeeds does it claim the host,
by setting claimed, claim_cnt and claimer and clearing ongoing_mrq
without taking host->lock.

The first user is the mmcpstore driver added later in this series.

Signed-off-by: Kamal Dasu <kamal.dasu@broadcom.com>
---
 drivers/mmc/core/core.c  | 47 ++++++++++++++++++++++++++++++++++++++++
 include/linux/mmc/host.h | 29 +++++++++++++++++++++++++
 2 files changed, 76 insertions(+)

diff --git a/drivers/mmc/core/core.c b/drivers/mmc/core/core.c
index 9b1de79fe95a..b69010a38149 100644
--- a/drivers/mmc/core/core.c
+++ b/drivers/mmc/core/core.c
@@ -862,6 +862,53 @@ void mmc_release_host(struct mmc_host *host)
 }
 EXPORT_SYMBOL(mmc_release_host);
 
+/**
+ * mmc_panic_claim_host - force-claim a host in panic context
+ * @host: mmc host to claim
+ *
+ * Claims @host without taking mmc_host->lock, which a stopped CPU may hold,
+ * and lets the host driver quiesce the controller through ->panic_prepare().
+ * The activity LED is detached, as triggering it may take locks too. The host
+ * is claimed only if this returns 0.
+ *
+ * Runtime PM cannot be resumed from here, so a host that is runtime
+ * suspended is refused instead. The runtime PM status is checked rather than
+ * pm_runtime_active(), which also reports true while runtime PM is disabled
+ * for the device, whatever the status says.
+ *
+ * Return: 0 on success, -EBUSY if the host is runtime suspended, or the
+ * error returned by ->panic_prepare().
+ */
+int mmc_panic_claim_host(struct mmc_host *host)
+{
+	int ret;
+
+	if (!host)
+		return -ENODEV;
+
+	if (pm_runtime_status_suspended(mmc_dev(host)))
+		return -EBUSY;
+
+	host->led = NULL;
+	host->need_retune = 0;
+	host->retune_now = 0;
+
+	if (host->ops->panic_prepare) {
+		ret = host->ops->panic_prepare(host);
+		if (ret)
+			return ret;
+	}
+
+	WRITE_ONCE(host->claimed, 1);
+	host->claimer = &host->default_ctx;
+	host->claimer->task = current;
+	WRITE_ONCE(host->claim_cnt, 1);
+	WRITE_ONCE(host->ongoing_mrq, NULL);
+
+	return 0;
+}
+EXPORT_SYMBOL(mmc_panic_claim_host);
+
 /*
  * This is a helper function, which fetches a runtime pm reference for the
  * card device and also claims the host.
diff --git a/include/linux/mmc/host.h b/include/linux/mmc/host.h
index 3c0ea74e3e35..2bbd5251abdb 100644
--- a/include/linux/mmc/host.h
+++ b/include/linux/mmc/host.h
@@ -273,6 +273,33 @@ struct mmc_host_ops {
 	 * negative errno in case of a failure or zero for success.
 	 */
 	int	(*uhs2_control)(struct mmc_host *host, enum sd_uhs2_operation op);
+
+	/*
+	 * Optional ops for pstore backends that write during a panic. They are
+	 * called with interrupts disabled and other CPUs stopped, and must not
+	 * sleep or take locks that a stopped CPU may hold.
+	 *
+	 * @panic_prepare: called by mmc_panic_claim_host() before the first
+	 *	panic request. Release locks held by stopped CPUs first, then
+	 *	switch off the command queue engine, terminate or reset in-flight
+	 *	work and leave the controller ready for a new request. Returns 0,
+	 *	or a negative errno if it cannot be used, in which case the host
+	 *	is not claimed.
+	 * @panic_poll_completion: wait for @mrq, started with
+	 *	mmc_start_request(), by polling the controller, including the busy
+	 *	phase of a command with a busy response. Returns true if it
+	 *	completed without error, with the response in the command.
+	 *	Otherwise returns false and sets the error of the command and data
+	 *	of @mrq.
+	 * @panic_complete: called after @panic_poll_completion to release the
+	 *	request's DMA mapping and clear the request state so that another
+	 *	request can be started.
+	 */
+	int	(*panic_prepare)(struct mmc_host *host);
+	bool	(*panic_poll_completion)(struct mmc_host *host,
+					 struct mmc_request *mrq);
+	void	(*panic_complete)(struct mmc_host *host,
+				  struct mmc_request *mrq);
 };
 
 struct mmc_cqe_ops {
@@ -761,4 +788,6 @@ int mmc_send_abort_tuning(struct mmc_host *host, u32 opcode);
 int mmc_get_ext_csd(struct mmc_card *card, u8 **new_ext_csd);
 int mmc_read_tuning(struct mmc_host *host, unsigned int blksz, unsigned int blocks);
 
+int mmc_panic_claim_host(struct mmc_host *host);
+
 #endif /* LINUX_MMC_HOST_H */
-- 
2.34.1

