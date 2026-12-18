Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626643;
	b=f///nq15oCL2qUqPpRojdYcqbzjGfhWnBTm6J+CJ2L8r6ihHDWXDXAxsaf2H0q+zLBxR
	 v5VKrpVRT++eBrPZfx7WJt91AbGMfJYKZSECsgSgm0dYNWbFYHb7zPOyC/uRqGM09jYIs
	 3eLHj7s+N8ErJBGcwL4vPgyv2E4cYcPGwRttcX4KvRHnyBJ4XrcrHB13aBDBJFOKjCoCX
	 yHJCBMrH4rNw5pWg6cGlGILqwF7G23FjWCa2Mp9LcxSN8BUMg8R2+jtRQHtqh6gtv8Xye
	 toufT5W9PW8yXllZaXfkVw9Vjj0FTeZMUilJt196QSeh7sojyDMEVPUZMhJOuuztp1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626643;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=KBS628HYivJEL92JC1RoMJriptuE5ohchXoLHuzRRQA=;
	b=3Vad2W7rV/0HxYPKjkWe6ryntZPWYidfRUUi9gSW1Mb6KbwCGj/4j8/wXSqn1XXPx5jT
	 nBbqG4opr7H3iM/3tw/Sz2/J/g1V+zF5pF87Lvezx7PJxKYfkzfHUlXbKlBm6EOQUOA5n
	 X4c0PrJOzBkfHzktOWdVU5lj4wZqIUErWUUBUw/GfAdR+N7x3qc9GKUDQrWCwpEUzSVbh
	 s03uM559NtQF6MfY8/VnC6iVYBwLC2hCeoyujA6P3GQ321n6Nhfdptt0z1fthQ6U4Qfwo
	 anA3dgDT7LyGgQJ4u9v0mxpeIYIBzuhgmFlwqe7DK+UdXRejusmgfLC06gHgIgALURA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=U72Zu1aQ;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09841606A33E
	for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 20:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09841606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=U72Zu1aQ
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so1731132b3a.1
        for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 12:44:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626642; x=1798231442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KBS628HYivJEL92JC1RoMJriptuE5ohchXoLHuzRRQA=;
        b=d7XhfoWex87RPKIUb49BbDKX5zk5Wg+/sI1XDm7RM12wdVC2Wm4nDRuEUPqaXocwlk
         4gy3PrCl894tI6YZ0aawPo1+tLzBtyWbIm71b8qJhGgJStvxrS1n98FROKfcAW8ISn1z
         ePMR1nkDohb1Md9LaAhXCE43Pn3AFoGl9qtbNl/gNabbn7Eh27yL+cTBXUSsfHZjN5Ni
         on8F77c2VMa/j4TgZi+4eB9E2G9JkpcuCAb2if3K7ytglaBtcgtuGQf5uwgPpdVYHSqK
         NgZlprLn9QPc2Z8yL0AcLi12F2b3nwSrW7rHvv/X5YXmgb4ojzMczNsi3QoUaZ51oN/d
         bu/g==
X-Gm-Message-State: AB4q+uELwD64eMVLZS3fE5XNejgird2YGoSwQnfzlZRS/GcDuFZw+Wdi
	85f79KkjdsNpvhsP18AqsD7t/uAxbNpLqrGBvkGBZ6yZB1OU4bqpvJKHYa5wtp1QtAajShkWPPQ
	N9osgG/cvgo3v/Ynoy6v5+5qklADEOx/QXonGDYf2fhSfLRlG/+Yqty7VR0plurKtSK8p0wrP7l
	JJLh68JOaDPetratgb3bm3gjy7vprdQeV4qQttgtFwYLjwtgpI2pp6J6D2gXm2HVb5AcYlUV/i+
	NZ7oOfh4S5V
X-Gm-Gg: AZFdTZcqXmxCgqBNrUu5Li8d32d8FCY7JGkySEzFBEqJnPvpBtgke9ef6c5IvN35hXv
	jMfAd+j07ofETD8ltx322jLphaADqbO2EgIydj8sM2Q8770Y/P9YxWadYAZ9facTCu7O2abepbD
	qJQkiUzRLbN4v15kNQwa2AP/ETEQ15cpGeQ42Hlj2d4j3wNP91Sh8vBsBtnSSdDnMNu148WGfXq
	Xqv591VmPE30Ydt6yc5RNGaTAI1rOVUPbTViWYP+vQ6bRcywReeG/Hu2nyFstctfJxkd0m1JdDl
	n/5DYr/PTz5NkrD3JuB5xjD+WYvTHassCJqWInBIyiuJGZjuSLV+wD3Buu4riiVKDyVlEtz8gp4
	P+IWtlCOcRkBi5Og/Qnxf8DBJEEuwtZRSgchnVer9bdBYLPJARB/xjOiEdOf451xz6E9S3gh1mR
	EXuPbOy4ji67zXhwT5SBaSvYdMbA2hQgNTlAfhI/JbCTVpMQ==
X-Received: by 2002:a17:90b:180c:b0:3b5:8f72:e47d with SMTP id 98e67ed59e1d1-3b97029e3fdmr5181629a91.48.1797626642291;
        Fri, 18 Dec 2026 12:44:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98910bc75sm925516a91.0.2026.12.18.12.44.01
        for <linux-mmc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:44:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b6202bd000so4534614c88.0
        for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 12:44:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797626640; x=1798231440; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KBS628HYivJEL92JC1RoMJriptuE5ohchXoLHuzRRQA=;
        b=U72Zu1aQPAVtM1Q2lAmpVx8lVhiWVBgns9s6fFx7xWCunGcy4gdtc9Nxh7d/aS90AX
         Axeq0OHPkFduo8DEL3CZ+XGhPywk+3eOouzuETv7zdSv1DTTtZgZfnQVWovx/9uoYWXm
         5e9HRD2IsFD9gCXNn/Oej6AAKKM0ykAP/HlSM=
X-Received: by 2002:a05:7022:b191:20b0:1b6:2f95:597c with SMTP id a92af1059eb24-1bc0b8637b3mr7209914c88.21.1797626640410;
        Fri, 18 Dec 2026 12:44:00 -0800 (PST)
X-Received: by 2002:a05:7022:b191:20b0:1b6:2f95:597c with SMTP id a92af1059eb24-1bc0b8637b3mr7209866c88.21.1797626639522;
        Fri, 18 Dec 2026 12:43:59 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bf3f4d4bf2sm6803093c88.13.2026.12.18.12.43.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:43:59 -0800 (PST)
From: Kamal Dasu <kamal.dasu@broadcom.com>
To: linux-mmc@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>
Cc: Kamal Dasu <kamal.dasu@broadcom.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-kernel@vger.kernel.org,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Subject: [PATCH v8 5/6] mmc: block: Add a card event notifier
Date: Fri, 18 Dec 2026 15:43:39 -0500
Message-Id: <20261218204340.226441-6-kamal.dasu@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218204340.226441-1-kamal.dasu@broadcom.com>
References: <20261218204340.226441-1-kamal.dasu@broadcom.com>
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

Add an interface for code that has to follow the card behind an MMC
block device, such as a pstore backend.

mmc_blk_register_notifier() reports MMC_BLK_CARD_ADDED, with the card
and its gendisk, once mmc_blk_probe() has succeeded, and
MMC_BLK_CARD_REMOVED at the start of mmc_blk_remove(). Registering also
reports every card that is already probed, under the same lock as the
events, so a user that loads late cannot miss a removal or see a card
whose probe failed. A card reported as added is reported as removed
before its disk goes away.

mmc_blk_select_user_area() switches the card to the user area through
mmc_blk_part_switch(), so that code issuing its own requests leaves the
block driver's record of the current partition correct.

Signed-off-by: Kamal Dasu <kamal.dasu@broadcom.com>
---
 drivers/mmc/core/block.c | 108 +++++++++++++++++++++++++++++++++++++++
 drivers/mmc/core/block.h |  29 +++++++++++
 2 files changed, 137 insertions(+)

diff --git a/drivers/mmc/core/block.c b/drivers/mmc/core/block.c
index c03eb77f0348..75c77c17455a 100644
--- a/drivers/mmc/core/block.c
+++ b/drivers/mmc/core/block.c
@@ -117,6 +117,7 @@ struct mmc_blk_data {
 	struct mmc_queue queue;
 	struct list_head part;
 	struct list_head rpmbs;
+	struct list_head event_node;
 
 	unsigned int	flags;
 #define MMC_BLK_CMD23	(1 << 0)	/* Can do SET_BLOCK_COUNT for multiblock */
@@ -2538,6 +2539,7 @@ static struct mmc_blk_data *mmc_blk_alloc_req(struct mmc_card *card,
 	}
 
 	INIT_LIST_HEAD(&md->part);
+	INIT_LIST_HEAD(&md->event_node);
 	INIT_LIST_HEAD(&md->rpmbs);
 	kref_init(&md->kref);
 
@@ -3200,6 +3202,110 @@ static void mmc_blk_rpmb_add(struct mmc_card *card)
 	}
 }
 
+static RAW_NOTIFIER_HEAD(mmc_blk_notifier);
+static LIST_HEAD(mmc_blk_cards);
+static DEFINE_MUTEX(mmc_blk_events_lock);
+
+/**
+ * mmc_blk_register_notifier - get told about cards gaining or losing a disk
+ * @nb: notifier block, called with MMC_BLK_CARD_ADDED or MMC_BLK_CARD_REMOVED
+ *	and a struct mmc_blk_event_data
+ *
+ * MMC_BLK_CARD_ADDED is also sent for every card that is already probed,
+ * before this returns. Events are serialized, so a card seen as added is
+ * reported as removed before its disk goes away.
+ *
+ * Callbacks run in process context with the events lock held, so they may
+ * sleep, but must not register or unregister a notifier. The pointers in
+ * struct mmc_blk_event_data are only valid until the callback returns, take
+ * a reference to keep the card.
+ *
+ * Return: 0 on success, or a negative errno.
+ */
+int mmc_blk_register_notifier(struct notifier_block *nb)
+{
+	struct mmc_blk_data *md;
+	int ret;
+
+	mutex_lock(&mmc_blk_events_lock);
+	ret = raw_notifier_chain_register(&mmc_blk_notifier, nb);
+	if (!ret) {
+		list_for_each_entry(md, &mmc_blk_cards, event_node) {
+			struct mmc_blk_event_data data = {
+				.card = md->queue.card,
+				.disk = md->disk,
+			};
+
+			nb->notifier_call(nb, MMC_BLK_CARD_ADDED, &data);
+		}
+	}
+	mutex_unlock(&mmc_blk_events_lock);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(mmc_blk_register_notifier);
+
+/**
+ * mmc_blk_unregister_notifier - stop being told about cards
+ * @nb: notifier block that was passed to mmc_blk_register_notifier()
+ *
+ * No callback is running or starts once this returns. No event is sent for
+ * the cards that are still probed, so a caller that holds a card has to drop
+ * it itself.
+ */
+void mmc_blk_unregister_notifier(struct notifier_block *nb)
+{
+	mutex_lock(&mmc_blk_events_lock);
+	raw_notifier_chain_unregister(&mmc_blk_notifier, nb);
+	mutex_unlock(&mmc_blk_events_lock);
+}
+EXPORT_SYMBOL_GPL(mmc_blk_unregister_notifier);
+
+static void mmc_blk_card_added(struct mmc_blk_data *md)
+{
+	struct mmc_blk_event_data data = { .card = md->queue.card, .disk = md->disk };
+
+	mutex_lock(&mmc_blk_events_lock);
+	list_add_tail(&md->event_node, &mmc_blk_cards);
+	raw_notifier_call_chain(&mmc_blk_notifier, MMC_BLK_CARD_ADDED, &data);
+	mutex_unlock(&mmc_blk_events_lock);
+}
+
+static void mmc_blk_card_removed(struct mmc_blk_data *md)
+{
+	struct mmc_blk_event_data data = { .card = md->queue.card, .disk = md->disk };
+
+	mutex_lock(&mmc_blk_events_lock);
+	list_del_init(&md->event_node);
+	raw_notifier_call_chain(&mmc_blk_notifier, MMC_BLK_CARD_REMOVED, &data);
+	mutex_unlock(&mmc_blk_events_lock);
+}
+
+/**
+ * mmc_blk_select_user_area - switch the card to the user area
+ * @card: the card, with its host claimed
+ *
+ * Unlike a plain CMD6, this keeps the block driver's record of the current
+ * partition in step with the card, and leaving the RPMB partition enables the
+ * command queue again if it was on before.
+ *
+ * The caller has to keep the card from being removed meanwhile: it is told
+ * with MMC_BLK_CARD_REMOVED, which is sent before the block device data is
+ * freed, and must stop calling this and wait for its users before it returns.
+ *
+ * Return: 0 on success, -ENODEV if the block driver is not bound to the
+ * card, or another negative errno.
+ */
+int mmc_blk_select_user_area(struct mmc_card *card)
+{
+	/* The block driver may have been unbound from the card already */
+	if (!dev_get_drvdata(&card->dev))
+		return -ENODEV;
+
+	return mmc_blk_part_switch(card, 0);
+}
+EXPORT_SYMBOL_GPL(mmc_blk_select_user_area);
+
 static int mmc_blk_probe(struct mmc_card *card)
 {
 	struct mmc_blk_data *md;
@@ -3247,6 +3353,7 @@ static int mmc_blk_probe(struct mmc_card *card)
 	}
 
 	mmc_blk_rpmb_add(card);
+	mmc_blk_card_added(md);
 
 	return 0;
 
@@ -3262,6 +3369,7 @@ static void mmc_blk_remove(struct mmc_card *card)
 {
 	struct mmc_blk_data *md = dev_get_drvdata(&card->dev);
 
+	mmc_blk_card_removed(md);
 	mmc_blk_remove_debugfs(card, md);
 	mmc_blk_remove_parts(card, md);
 	pm_runtime_get_sync(&card->dev);
diff --git a/drivers/mmc/core/block.h b/drivers/mmc/core/block.h
index 31153f656f41..df1038f6dc49 100644
--- a/drivers/mmc/core/block.h
+++ b/drivers/mmc/core/block.h
@@ -17,4 +17,33 @@ struct work_struct;
 
 void mmc_blk_mq_complete_work(struct work_struct *work);
 
+struct mmc_card;
+struct gendisk;
+struct notifier_block;
+
+enum mmc_blk_event {
+	MMC_BLK_CARD_ADDED,
+	MMC_BLK_CARD_REMOVED,
+};
+
+/**
+ * struct mmc_blk_event_data - payload of the MMC block notifier events
+ * @card: card behind the disk
+ * @disk: disk of the card's main block device
+ *
+ * Both pointers are valid only until the notifier callback returns, for
+ * MMC_BLK_CARD_REMOVED only until the notifier chain returns. Take a
+ * reference, for example with get_device(&card->dev), to keep the card. That
+ * does not keep card->host: finish all accesses to it before returning from
+ * MMC_BLK_CARD_REMOVED and before mmc_blk_unregister_notifier().
+ */
+struct mmc_blk_event_data {
+	struct mmc_card *card;
+	struct gendisk *disk;
+};
+
+int mmc_blk_register_notifier(struct notifier_block *nb);
+void mmc_blk_unregister_notifier(struct notifier_block *nb);
+int mmc_blk_select_user_area(struct mmc_card *card);
+
 #endif
-- 
2.34.1

