Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943911;
	b=1QwLn2Pi5HbrkHFmt53qa5TQ6wEu+bTOrGqTiHGRPLP1xiJIL/uecVF1qclX99I2CTGs
	 OKAkEpRkpn4te4+Sqc4K+Hrrh0oareSaftml8ZGO/bJYFK/lPuL29qQ2CupFjdutoVJYQ
	 MjsaMcKhoAbxdLkgQBIf8CLZtmDgaae1G8exfFrHj7Ze7356szVPRo6FC55BlfSwplDjr
	 t1gKv8TPZM0lyAmhK6Vjh3bZq3sz+xGVCgI7YwUk4vr87yq2UGTq/Z8K+0iks3b7nJt7n
	 XumMhLkt2vWEKHNMxIdhwPZ+oJtUFh79cPpxBHB9dphp4wyWYUHtaQ5v9voG4RRKNLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943911;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=mHCB6VNgD0VB65ccHlCoRcdCItYWTjL8TcwjV1dmbG8=;
	b=2BaDlIekd4RdolJiLkb1u/+Y8So702Jpsi6FR38Tyqtba2hJcV8MtiOw6c75RpRP5Rok
	 eOKB8ebs4fNQ76BjaM012cR4de9EJmhCVH+g3aRBvGHh4/TIgy+SN5esBdAGLFXxPcwg3
	 jiMIwT00wYNfOGvk1+V4xZwnrj9RTVJkG1uUM3deUQ0zuUD2CY50O5iRWY5DajnrjINXV
	 oTq/5d57ltF9bX4uV33JN2lfK4TvOzXfmBTt4HVwUHocmeFsSRKClZ1XPLs6XumHfiw7i
	 9A31xJqyQPqt4FZ0jPos34EjYxfNuxVnCilr3QUsdweymIwcgYIn1e7J3WUKmkbEUrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="MSoqwVh/";
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B53E606A32E
	for <linux-mmc@vger.kernel.org>; Thu, 10 Dec 2026 23:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B53E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MSoqwVh/
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso134072a91.1
        for <linux-mmc@vger.kernel.org>; Thu, 10 Dec 2026 15:05:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943911; x=1797548711;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mHCB6VNgD0VB65ccHlCoRcdCItYWTjL8TcwjV1dmbG8=;
        b=AfwNk3WgxC8Qs0+q9TwOBHVb4EnQny1u9nRWB+O3bho3g8s/erjLDywFGxtOV8fFlI
         02UO8ndGOEwvI4ZQuBQLIvv5WnMda16E48/XTUqPxESzh4VQJVVnqG7fYeDnOFv6oVdz
         aOncTJ59fRCb2D2ZasdanDOJY4bVkU1Cec/Fh14Fqf3vvjE7o5ncp5ndtroRUS5K1TEV
         aJ/okd41S/lEtoBqnspIJyTnwxuxfjDZp+eshgXOGd+LN4cPiRuMTM/HqeU8cMtWP+BC
         sf1HKsIFQAPyHLoQC+mgqI3JS3uiRwQULHm/o+7vuEehRarOZOX1OxzcsYI4kM75IzFL
         ti6g==
X-Gm-Message-State: AB4q+uGtK9nNlWa+94yhNYmqhpvaWJrXOnaCHFBUnjbJUKdi3vKsKyWY
	VMciu0QlrMAU3hAOcD6L+kvi715SYhhfiHE0kGgVN6/n1tk4465jPyuk+IjrtVVLqZNpHJpv5Yz
	aKDE06TYUI3QWDdXU5x6l/C/qO7h5fZDH612LhHVWcDqXXUK4FOlG9rlh+Hh9Tmp+qXjvlRANkl
	vfjiaOvAx0BF+xH7P72Hj6LF+xTZB/ymQFFveL5DlciAirCwgzWK+ohkbSxqMy/Abeo2Cw3+cwt
	MmAcS0pQwZW
X-Gm-Gg: AZFdTZdgOGBj8EgQZyuvnFDnW6fBiCR7WWgsVfDF03ST6BpHEq4zK2CTmUyckV1Uw+b
	HGhm8pyCSQ6AIlJBHrLF98nRrL+/yzHLKUnVRWYB6mjzv5Tykd8N5SDfgemZF0bygE9UFaKPcWT
	13ZJ3EbpKIf6w78smLfya2gCGROTakayXm1QYQoBsoQ6ogqAUrUzc2/oVj0XJrNsVOggMXqLExd
	OD+8RguztJQJCDAEEhwcjZx+9aB3v1dotkET2MXy1XweUTNRDL0W68E90Ib71P3kmZf3zaA9liP
	ZG4hv0c7XfKQ229r20Prxjnq8QOvscDChhtc4RDzzrPcM2DR5drkdBpPhA/DpQnOjw69Eg6fo7f
	xHJjrELl/8u8a69Gej86NDJZtnF0lTEF676KNOsmzLahd7RuSSw43t+Dy
X-Received: by 2002:a17:90b:3143:b0:3a8:7096:9b48 with SMTP id 98e67ed59e1d1-3b8ba421018mr547459a91.1.1796943910528;
        Thu, 10 Dec 2026 15:05:10 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b91484absm197446a91.0.2026.12.10.15.05.10
        for <linux-mmc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:05:10 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1383723dfddso552329c88.0
        for <linux-mmc@vger.kernel.org>; Thu, 10 Dec 2026 15:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796943909; x=1797548709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mHCB6VNgD0VB65ccHlCoRcdCItYWTjL8TcwjV1dmbG8=;
        b=MSoqwVh/3zA7Xk5O5kessO+57y7td8cp8rjVpd6HKPVLbkFllxozelWjVVJUS8Cihr
         GpK29tS2aJIYjHUkThf2iHk9zMBf9FeUWvz6xD5s7kh59rKAGtvtvV+7pqQT/ZzA88KG
         tdQEBBeJKp9wjjBrXBT9tccqz7lxP/0hRYX4o=
X-Received: by 2002:a05:7301:e2b:b0:386:a816:ca16 with SMTP id 5a478bee46e88-389e3623316mr638832eec.15.1796943908655;
        Thu, 10 Dec 2026 15:05:08 -0800 (PST)
X-Received: by 2002:a05:7301:e2b:b0:386:a816:ca16 with SMTP id 5a478bee46e88-389e3623316mr638791eec.15.1796943907809;
        Thu, 10 Dec 2026 15:05:07 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e434677fsm895462eec.0.2026.12.10.15.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:05:07 -0800 (PST)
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
Subject: [PATCH v6 3/4] mmc: block: Add a card event notifier
Date: Thu, 10 Dec 2026 18:04:56 -0500
Message-Id: <20845d91d6f48537396c78f41684d96fd0c4c728.1796941054.git.kamal.dasu@broadcom.com>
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
 drivers/mmc/core/block.c | 98 ++++++++++++++++++++++++++++++++++++++++
 drivers/mmc/core/block.h | 27 +++++++++++
 2 files changed, 125 insertions(+)

diff --git a/drivers/mmc/core/block.c b/drivers/mmc/core/block.c
index c03eb77f0348..9f957bb390e9 100644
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
 
@@ -3200,6 +3202,100 @@ static void mmc_blk_rpmb_add(struct mmc_card *card)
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
+ * partition in step with the card.
+ *
+ * Return: 0 on success, or a negative errno.
+ */
+int mmc_blk_select_user_area(struct mmc_card *card)
+{
+	return mmc_blk_part_switch(card, 0);
+}
+EXPORT_SYMBOL_GPL(mmc_blk_select_user_area);
+
 static int mmc_blk_probe(struct mmc_card *card)
 {
 	struct mmc_blk_data *md;
@@ -3247,6 +3343,7 @@ static int mmc_blk_probe(struct mmc_card *card)
 	}
 
 	mmc_blk_rpmb_add(card);
+	mmc_blk_card_added(md);
 
 	return 0;
 
@@ -3262,6 +3359,7 @@ static void mmc_blk_remove(struct mmc_card *card)
 {
 	struct mmc_blk_data *md = dev_get_drvdata(&card->dev);
 
+	mmc_blk_card_removed(md);
 	mmc_blk_remove_debugfs(card, md);
 	mmc_blk_remove_parts(card, md);
 	pm_runtime_get_sync(&card->dev);
diff --git a/drivers/mmc/core/block.h b/drivers/mmc/core/block.h
index 31153f656f41..753fb65bd94f 100644
--- a/drivers/mmc/core/block.h
+++ b/drivers/mmc/core/block.h
@@ -17,4 +17,31 @@ struct work_struct;
 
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
+ * reference, for example with get_device(&card->dev), to keep the card.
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

