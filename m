Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370059;
	b=L6qwf5bozidAJ2s3fg51gcxrd9xX8h+7uxlXyznQOr5uLprgnmNgr75DBaxmyJrCl8rC
	 +cM04udl70tYGb2syrz6vINJhfRfzWLEixBsBuLgT9c2Gt/576BzqZggX0KYqDQPX11hv
	 dmSaSoosGC/Nqp3PSQQ92MPGpu8bcldg0eP8K/n44ekITKYdVnfQ/bH1QMtLfnke5c4FZ
	 3+eKdrJ9VthGOr0pedVuLMzl3ksY6uc8PKHY7N+s8KavahW3sBQrHvUvwhFbKatbsxVvN
	 hzjvTOt9LEo//sgsw36ptvUHXbbSRPQOztd/zVZ9Eb2wwQocx2ZJKMfvS2uN0T8BxNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370059;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=L1voTj+3/J+qTSib1AvAqRAbY4pwXE1ccCDlkXro9H0=;
	b=gdtVpdLOgNfkVPdskZvygQ5pQV0uuAdw39q5gSmQFyxmD1fC5++0w7R01esDr+l/67Dh
	 eDM64/u3t+KhnqTUcoaL//S8jg9ai1hWfk6h+P6zq/6yQwTCpgMlOFIhahtaIkDHRvNTD
	 V5/JwGStm9Ft7kBgi28R7EV5/8x5MKF0792YknDZaBZxAfilZyVczJVLCXChawyvQgZat
	 YTQZiCZxZGF6ZZ1ny2aG4M9afRQYzpbcq4eBOybm9Ix/0eVU0h3dDba87JMEmlYqkHh/c
	 H3t+KKy3w7qBuwmEIxV95t1UheKfjc2RJ6D4Dpqr7jn7WULoBiQuMRbThaGNi6wXrgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bYP2HYRA;
	arc=none smtp.remote-ip=209.85.210.99
Received: from mail-ot1-f99.google.com (mail-ot1-f99.google.com [209.85.210.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD1D606A31F
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 21:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CD1D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bYP2HYRA
Received: by mail-ot1-f99.google.com with SMTP id 46e09a7af769-864aea1604bso630431a34.2
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 13:27:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370058; x=1797974858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L1voTj+3/J+qTSib1AvAqRAbY4pwXE1ccCDlkXro9H0=;
        b=v0LMmZP8Xf8n7jH8sJpaZILfIwXuwOzoDiwjwcmCEGjBYhSkVOfYEVtawJqdvT5v74
         Q87iGt2s+rqBUnGR4OE9WbcrWElIv0QLm9aJ6gwxrQLtb0kolqG06lnhYLwV8BpeAxrH
         3rpNEeuoyxa63bjwN/ZjA35zELtws+/HNCu8D0a8LzEctlCXCRCN+HX1jK7agb1Bakm/
         kJC8GN0jcanmLcQvlCL9OCmFq5hZJtVgPOEpq9TzQbhNJz5gXNRP1QAo64gslg5gRzCH
         Qr3nUZzaOuTMLkojpIxIKj+yh43lONcGGsYO0n4sPwUp6ZlxiCPZl15RtqOdpgTFW9ZE
         obGw==
X-Gm-Message-State: AB4q+uFrhAmIZxLnEhfYBPJ2n/0JrDluU0rBJa3M651ncmu/ecDnzfak
	7791lYRxf4TxQjaxx2boh/drGDbkJ+yqP4PLhvhF7KT8eNvP6KFJuleNAkjgRGu8YstDqwT/O/8
	KjFB8V+QQhtnPgd+EE8fcpPkoBn532VFeNetWPiKeejM1RPs1yIUemJrxAZheNu0Y20i0JFicRU
	GmGcGKjpY2s6vnoI6TT/Vs++zW21q27dp22yVW7dN0/RuTI+GAXIUHOgJfW94cAz9eRVT9cDXt7
	VI0vZgz6gZd
X-Gm-Gg: AZFdTZdCH5lQGJU69PovguzeBz9pW61qid99rc0dGkcLGE+l/mSBVDT6Na3t5/q2ESS
	grzE9ME3RjMHhlm1SPUGYZHBXlcj33ukj/EG5YUY/puc2dEPYE3qu7oC9xKiYk+dcyq3656LWg/
	DTeLqUnEiIExfDpy34vTvyDoElDNVq9NgdX5524ii0oC19OT4dRLUiyOHCouu7/IHsvMww00Hxu
	YZ8DVGIjg9+Yad6mArrBHwYcIBxfdzqyb1oAOpkhlormV5O7vYax3Ec62ZgcTqUADzE1J8cBSAg
	5GaSW3nBawjlHUbgSVZOqXDmTSgbCaMKqFAxh+dIyRQLO/zitk90bQCi5y/xpMdIqt2VulEK0m6
	i/hFi+7J6Cl0neQiKJCxT28H+FrvC+a/RT1SYsznqT8wHyLyvrd9UT39kc6bX94Tfe2vXZ2Y1Fw
	s0CBH656udK2E3vEL+Ly2EadcROcpbvg==
X-Received: by 2002:a05:6830:230d:b0:862:ba3a:f057 with SMTP id 46e09a7af769-866196c1063mr656045a34.5.1797370057893;
        Tue, 15 Dec 2026 13:27:37 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 46e09a7af769-865920d0c57sm104299a34.2.2026.12.15.13.27.37
        for <linux-mmc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:27:37 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5ffcf15feso768428c88.1
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 13:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797370056; x=1797974856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L1voTj+3/J+qTSib1AvAqRAbY4pwXE1ccCDlkXro9H0=;
        b=bYP2HYRAdUStbl/wRgVwMZAA7O3RZeO71+xqsOmVqf9JFYJcdZdNNvIszpRYtcEoLh
         ySNsMXX4XxzLa/5l8kYacIIDRe1g5aM4hYyQUhqVCpLvsbpuWDCUDAyIzosaLJvl9ITJ
         QhFzXBzfHQOeGDCWOX05pjLbwvflKe8fckT7w=
X-Received: by 2002:a05:701a:6982:20b0:1b6:3987:ec5d with SMTP id a92af1059eb24-1b84ce12620mr854304c88.0.1797370056335;
        Tue, 15 Dec 2026 13:27:36 -0800 (PST)
X-Received: by 2002:a05:701a:6982:20b0:1b6:3987:ec5d with SMTP id a92af1059eb24-1b84ce12620mr854272c88.0.1797370055458;
        Tue, 15 Dec 2026 13:27:35 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm6121651c88.0.2026.12.15.13.27.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:27:35 -0800 (PST)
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
Subject: [PATCH v7 4/5] mmc: block: Add a card event notifier
Date: Tue, 15 Dec 2026 16:27:17 -0500
Message-Id: <20261215212718.4053829-5-kamal.dasu@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215212718.4053829-1-kamal.dasu@broadcom.com>
References: <20261215212718.4053829-1-kamal.dasu@broadcom.com>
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
 drivers/mmc/core/block.c | 103 +++++++++++++++++++++++++++++++++++++++
 drivers/mmc/core/block.h |  27 ++++++++++
 2 files changed, 130 insertions(+)

diff --git a/drivers/mmc/core/block.c b/drivers/mmc/core/block.c
index c03eb77f0348..25d2612f1d7d 100644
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
 
@@ -3200,6 +3202,105 @@ static void mmc_blk_rpmb_add(struct mmc_card *card)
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
@@ -3247,6 +3348,7 @@ static int mmc_blk_probe(struct mmc_card *card)
 	}
 
 	mmc_blk_rpmb_add(card);
+	mmc_blk_card_added(md);
 
 	return 0;
 
@@ -3262,6 +3364,7 @@ static void mmc_blk_remove(struct mmc_card *card)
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

