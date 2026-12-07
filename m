Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796637334;
	b=RajFx49LgMS5z2dtHN5/4VTdWIOmlGhW48n1132h1oO8M7KZWjvvt9zQHkXFOQw5GH1A
	 VuRHAvCdaldXXVXZIZrMmdgIGB9vcCGEYcEdgMRGaMsKbDb8zjMwSDUPDjcYdJhch23GP
	 BMgTKPwCeRWariv2m4TeI8du5KbV4kz7XK/y1aCvHq4s2Sl6RopYnSkYdK+FQ0b8Fv+d5
	 MP8SeyXczDZOnBzrje5ECfQ5/iFkZoOSIXhz4+HI+i9iQa8dJCqw+WM8aYgFbYOdN6Vu/
	 93yEvigo8cwf/yqj162UnhI+pSQDdaC5i4jPhhFqu66vCz+DslYDOCa2N5DhqTTYY2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637334;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ittRb/X6oNvtXpwd+sY3AUQEaafTLe3to8tCOz6Ejj4=;
	b=rZcnmvgc5YSGW0zzBfBpDt001ROf2lAn2vrv2bIyQTZKDH1e/9Kc7bGtC267wdepcSgT
	 HQQFhzKF+kPBG6GmZxQJjd16Sx0WTmuTVjcxJPsgX7+3syxgmuy9wY0B+LbR+AhNj/lmX
	 t+3BhU4KqYl4TWZ21F/VTYIqXP2G856xJtxeH5tVoIxk0wgTNkG6HypIcD4F+M6keWDGY
	 qPVeShWhgbxo7iLP+2A/zQY17ce9c0pK13HArTC6tmayqP+hZ53fv6CRzqvomgnT3HoIB
	 aXD7yYBxqxi0iYceBcmrDeQ8H+nensBzb8uTsMoxV4YZSYawY766tt61xs3ODcf/T6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osM39o3V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C827606A31D;
	Mon,  7 Dec 2026 09:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osM39o3V
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796637333;
	b=uwIPf8Hu/F9ZsALqpsMOzHHOfi33NOoxtlCQ7LpARVhKo3oV5X8lCc9sl0gs9Fj+SIUI
	 UtSnfHRnQhIEWA3fvr3/I6BBro+RbsK+a/kptqh+mofZ3iojs79SecZeFbHGD7P+U26PT
	 PvtHJHiIx58ahy4XaCk+gnc+tZvbDsyv0sZZa07so1LfwPRzSpOdV9qoGFPAgMlzwdloH
	 oH1vWJKMkX0PRYdUywUrpAqBjSDq0VnXqVNtr52zA2DiIw7mRy5Vbr7LOx6QSZLU8+G+j
	 c2iUQTaXiVCMOzYNOXVpYfBao4xmGK0lSeeK2MQFp8KwHhW2bU+zJH6T4Dr5lO5usog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796637333;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ittRb/X6oNvtXpwd+sY3AUQEaafTLe3to8tCOz6Ejj4=;
	b=JKijts639Sr05tIwFwkjOUdcAgSSfgsmeRktopr7T8R6yfxpNkHQYEbGQoUXi583auRY
	 fMGJZ7XpLpyneCxjrK++u/RIMjviNQmy7fqnWV/udDQhhoLjZqr1gIvY1ftkqnpceNLoM
	 8iPJjXxGl94zQlMGzmLxZEPzuO7qd+vxpy6CDGQQUKjOonf3WBfec/v930IxnL718QNng
	 eOmbNKExQpAuJ+z03sA6gxvRhfqzakh/4kg24JaGynAM4cOIhuKWrZqr7DMu3dfKtZueJ
	 z8dynCDytdKoM7SCqaKSgheNXOzjs0D52aOZ9Cz+NErroj2mgaFLhOYUYivycA9nsdQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2F4801F00A07;
	Mon,  7 Dec 2026 09:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637333;
	bh=ittRb/X6oNvtXpwd+sY3AUQEaafTLe3to8tCOz6Ejj4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=osM39o3V5s2lZp9Wcv/+ooROZUyEjdR3GMo6lchpaJPIqyCAUQeE1zU1dhIx4FH1x
	 uK5JO+kxqbRrhVJq/pQAZbjFolbdX/TKRf3EVsjPPk4tlBnP/XRM43KM4LPHMXShry
	 lMRYywvZpS4bauN4aXrN4bXWXHOUhxzYxNnZi9EQi9WiVvwE3igAATR6Ke9bIWou6G
	 /FZ52lXhFxgCCyjTr/3ULbRGO9i2QodkivV4ol0KRHufyyxX+JRY5VVXuEtVjKoSem
	 zSx7DsX7e5TMikuzPokc85mKSrcPuaYhqWRzC8iGvjvKfas5xyqdXqU5J4l3CNqlIp
	 0MKrUgqrowZRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B01F950C32;
	Mon,  7 Dec 2026 09:55:32 +0000 (UTC)
From: Athira Palliprath via B4 Relay <devnull+palliprath.chromium.org@kernel.org>
Subject: [PATCH v2 0/3] mmc: cqe: Improve CQHCI error logging and recovery
 reset handling
Date: Mon, 07 Dec 2026 09:55:28 +0000
Message-Id: <20261207-cqe-recovery-fix-v2-0-e5fe843058aa@chromium.org>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJCCFmsC/32NQQ6CMBBFr0Jm7Zi2aSpx5T0MC2kHOguoTrGRE
 O5u5QAu30v++xtkEqYM12YDocKZ01zBnBrw8TGPhBwqg1HGaaM0+hehkE+FZMWBP9j3wTpl7aV
 VGursKVT1kbx3lSPnJcl6PBT9s39iRaNCq2zfBuOG4P3NR0kTv6dzkhG6fd+/gk9aBLMAAAA=
X-Change-ID: 20261201-cqe-recovery-fix-bbd460447801
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Athira Palliprath <palliprath@chromium.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796637331; l=2730;
 i=palliprath@chromium.org; h=from:subject:message-id;
 bh=azdRCXKJJZjhRJtLuY3zxN0fT/oMR5xSCx1Xj0b5KG0=;
 b=cN4B8/qTNoSK+9vY7aPccUiVoPUf1KEMh0A+VqI7TXFEK4JNyklAndlh70B+ip5NlOl1kBHEu
 ctocJk4jKkXCeXDsEqjtJXccOlR4IjY6tY1nz2WYmZeHCsikJGht/Ds
X-Developer-Key: i=palliprath@chromium.org; a=ed25519;
 pk=tumKET4w5oWCmHTf0TugEzwRThbeZ+jP/wMfBOM/w9U=
X-Endpoint-Received: by B4 Relay for palliprath@chromium.org/default with
 auth_id=1651
X-Original-From: Athira Palliprath <palliprath@chromium.org>
Reply-To: palliprath@chromium.org

This 3-patch series addresses diagnostics and recovery gaps in the eMMC
CQE / CQHCI error handling path observed in field crash logs:

1. cqhci_error_irq() currently logs status/cmd_error/data_error/TERRI
   only at pr_debug() level and never reads CQHCI_CRI or CQHCI_CRA,
   making bus CRC errors, host timeouts, and card NAND ECC errors
   indistinguishable in production crash logs.
2. cqhci_recovery_finish() discards failures from its final cqhci_halt()
   and cqhci_clear_all_tasks() calls, leaving CQHCI wedged when CMD48
   succeeds.
3. Unlike non-CQE recovery, CQE never performs mmc_blk_reset() before a
   failing request's final retry as long as CMD48 (which ignores CRC)
   succeeds.

Patch 1 logs the error IRQ details along with CQHCI_CRI and CQHCI_CRA
via pr_err_ratelimited() once per recovery trigger.

Patch 2 changes struct mmc_cqe_ops::cqe_recovery_finish() to return int
so final halt/task-clear failures propagate -EIO to mmc_cqe_recovery().

Patch 3 triggers mmc_blk_reset() before dispatching a failing request's
final CQE retry.

Signed-off-by: Athira Palliprath <palliprath@chromium.org>
---
Changes in v2:
- Patch 1: Document why debugfs err_stats is not sufficient for panic /
  pstore crash logs, drop the redundant pr_debug() and CQHCI_IS_RED
  branch, and inline cqhci_readl() for CQHCI_CRI/CQHCI_CRA into a single
  pr_err_ratelimited() call (Adrian Hunter).
- Split v1 patch 2 into separate patches 2 and 3 (Adrian Hunter).
- Patch 2: Rename local `ret` to `finish_err` and use
  `return err ?: finish_err;` in mmc_cqe_recovery(); order local
  declarations by descending line length in cqhci_recovery_finish()
  (Adrian Hunter).
- Patch 3: Rename `cqe_recovery_reset` to `cqe_reset_needed` and remove
  the unnecessary pre-clear before mmc_cqe_recovery() (Adrian Hunter).
- Drop bouncing address quic_asutoshd@quicinc.com from To:.
- Link to v1: https://lore.kernel.org/r/20261201-cqe-recovery-fix-v1-0-404b8d26fdcc@chromium.org

---
Athira Palliprath (3):
      mmc: cqhci: Log error IRQ details and card R1 status on recovery
      mmc: cqe: Propagate error from cqe_recovery_finish()
      mmc: block: Reset card before final CQE recovery retry

 drivers/mmc/core/block.c      |  6 +++++-
 drivers/mmc/core/core.c       |  8 ++++----
 drivers/mmc/core/queue.h      |  1 +
 drivers/mmc/host/cqhci-core.c | 20 +++++++++++++-------
 drivers/mmc/host/mmc_hsq.c    |  4 +++-
 include/linux/mmc/host.h      |  2 +-
 6 files changed, 27 insertions(+), 14 deletions(-)
---
base-commit: d2616724e01132376c78872b8324f38659af9f28
change-id: 20261201-cqe-recovery-fix-bbd460447801

Best regards,
-- 
Athira Palliprath <palliprath@chromium.org>


