Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797737151;
	b=sLzMsbQl2BmAb0gEcr/tyK7XpOJKXfCDDCxVTy/L5eft1NCzrXGmaUqiT0vi1gha3J44
	 8xlKV42X8KIMGQRhGp/pZQTvaWAcZfHT4/ilaXU7KiaWJb9IxDxmBlJPguFEmM64AKBGD
	 +KAxL+tq5b+Godob56uVED8m/u9w8AhfZ7m4T03brxGd0q9ibR3uedc19sad9564DKMR3
	 yJ6s6qxZ9QQD862qJYLQq/xx8TuoFp10RCAMcFwid1qlMm0w0wQNmHQx+xT+KBD10bwZ+
	 75D39yOF4Fkst/NyQ71s8EMqT9Z33lIdynu10jpvOCBGUsUia6EEAE9SLJIZo2hZmsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797737151;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=uKAYU4Eqypr8c2SPxe2h36JwFbUvGwRLn29qRoZyFFk=;
	b=xGLvQazGBeFdws1W6U62ltyMnoqmbIXtqWgVU1ecQZeVi5VzxTIxnec7qNRtDkh+duHp
	 yOmwChXj2qgmdWNnpyVTzF0hHVGEe7Iyn2xX4j6I1q+WPUK1YieIememLxd7iiercix8j
	 W1U/VS/rTLeq67wbBcF0E3Ykw58q4U6i3tD2s3Mi67vhqO6xR4Lc9OPDkRxngl9mHaPrO
	 ycxHDWRVd7YfVpAE0gUZzqxFi6oEDl6XOy2EOKekzsS03n6ESaXzAgK91U+FGuafdVYCA
	 eNqSHxsuRInwiUFVkPynfSxCjOKApmwfNJs9tCMdBA9tP1StmF2GNnnomdr5iXm8t0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mr0vt4cD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F290A606A325;
	Sun, 20 Dec 2026 03:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mr0vt4cD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797737150;
	b=sErdMs4Y+7cqqrEJL75HO8x+Y0hONzCHWa2t/bcwvzyQyibTVVsLWH4l+2d1Zw+Qvois
	 I6QHxf/mQkEhrfHnH+fRhfwD+MbwnciomsR56uQK+G8QnYV3J2zFHE1TYGOv+sBmHva5a
	 9/rN5AbGRJKp5axDKRYXUpoHk+HDDPgxmGGeXpdzVVcxzwx9SNTjDP/2LnGAVCypFMzC2
	 HRKs8xmqu4MjdwEWWcdUT/k6I1la7hLZhgJP5ONR96FZGC3cagp3yL2AjchkdH8Y8oqpN
	 upZ+q4GEZaFPgbs4GFVPU5R2WHZ/5wC73Ek+wQMk+f96Q/q1lFAHFbIEwlt7rJwLmlw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797737150;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=uKAYU4Eqypr8c2SPxe2h36JwFbUvGwRLn29qRoZyFFk=;
	b=RTVnoOxV+Mebf9SExIQFZfrDk0E5wzLsuCzyOc9IVUznKh77WpEBZ3uN/+IND3UBvDgf
	 jomYOdtaDm66BKA5SAmZEGXRVZVEjYgmbQsWjabP64FmXJptcnqT9g6U8IGKZqibJxAc7
	 9fOeSAGmMCpo1O7hbhUSVAbBsWVmBybKgycT5VqL9JBLkzEhqQ7Qc1qWcpEozldT73K1k
	 MnyKw0cRlYxoERD6cpyPWZrH2CnDprNCEVcIP55uGWwshluRQApxsxcJh7Fh+1Ka5Q2YW
	 PbgYqxtgV6T8Ws33LRNIc+VtyolQklaxnktdC0zMSQ2kDscxy8e9sOv+BA3vdz/IX3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DB3771F000D9;
	Sun, 20 Dec 2026 03:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797737150;
	bh=uKAYU4Eqypr8c2SPxe2h36JwFbUvGwRLn29qRoZyFFk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Mr0vt4cDyiDAFrd9fs9Ta6kN8jWBtDAQbParNEdbtARF/D8O/N537YTV/0Hqr0O3+
	 r++dszsi/gawlW6mUdOf5zen29nRV9bgmHrCEAbLDXPNyPf6+Gt5NvR6Ga3HgSZCCL
	 mq2XsgHGuX6zoMzWk+Sg0HRvJbNPFKnI4tcYMHc2WA9MFCHD8b3JLk3Kf5QGOi/ZRP
	 VxjTREuXRCaMCv3kaZYnRSiAZIe68oXKiAly9cFgO4/kQ1RqBQtPqutc620x6OasDj
	 nNa26rjw5v0d/h5l7NYe+83kPgFLtMo0TGTcW2Gn3UXnQgeb5959ZIlDjv6gqYjBGZ
	 9BlLGlCKwOMwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3FD6555AC8;
	Sun, 20 Dec 2026 03:25:49 +0000 (UTC)
From: Athira Palliprath via B4 Relay <devnull+palliprath.chromium.org@kernel.org>
Subject: [PATCH v4 0/4] mmc: cqe: Improve CQHCI error logging and recovery
 reset handling
Date: Sun, 20 Dec 2026 03:25:42 +0000
Message-Id: <20261220-cqe-recovery-fix-v4-0-2515595659a4@chromium.org>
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
X-B4-Tracking: v=1; b=H4sIALZKJ2sC/33OTQ6DIBAF4KsY1qXhT9Cueo+mC4RRWSgttKTGe
 PeiK9OYLt/LzDczowjBQUSXYkYBkovOjzmIU4FMr8cOsLM5I0aYpIxQbJ6AAxifIEy4dR/cNFZ
 IIoSqCEV57REg1xt5u+fcu/jyYdouJLq2f7BEMcGCiKayTLbWmKvpgx/cezj70KHVS2xvqAODZ
 QPKFirBSVlpfWDwnUHrA4Nno+ZS2zIPKfX7x7IsX+cU3CA7AQAA
X-Change-ID: 20261201-cqe-recovery-fix-bbd460447801
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Athira Palliprath <palliprath@chromium.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797737146; l=5942;
 i=palliprath@chromium.org; h=from:subject:message-id;
 bh=S5ss0Rw+BXbC8DDWBTd4m3v50/WqKKj/cC/JLaoBSeE=;
 b=Y9wujinPx1ThtzI3qYLFpmczlWM6f0EoqErO6wwsCbWGCQV5EOO1r4I7BEP2ESyJw1OWX1WkU
 jlbtwm6ywq4AHzguUWkVi+0U3DhTxpcbFzLUBsARphr/7T4YOQFG0aG
X-Developer-Key: i=palliprath@chromium.org; a=ed25519;
 pk=tumKET4w5oWCmHTf0TugEzwRThbeZ+jP/wMfBOM/w9U=
X-Endpoint-Received: by B4 Relay for palliprath@chromium.org/default with
 auth_id=1651
X-Original-From: Athira Palliprath <palliprath@chromium.org>
Reply-To: palliprath@chromium.org

This 4-patch series addresses diagnostics and recovery gaps in the eMMC
CQE / CQHCI error handling path observed in field crash logs:

1. cqhci_error_irq() currently logs status/cmd_error/data_error/TERRI
   only at pr_debug() level and never reads CQHCI_CRI or CQHCI_CRA,
   making bus CRC errors, host timeouts, and card NAND ECC errors
   indistinguishable in production crash logs.
2. mmc_mq_recovery_handler() claims the card with &mq->ctx without
   waiting for an already-in-progress mmc_mq_queue_rq() to finish,
   allowing cqe_request() to race with CQE recovery and card reset.
3. cqhci_recovery_finish() discards failures from its final cqhci_halt()
   and cqhci_clear_all_tasks() calls, leaving CQHCI wedged when CMD48
   succeeds.
4. Unlike non-CQE recovery, CQE never performs mmc_blk_reset() before a
   failing data request's final retry as long as CMD48 (which ignores
   CRC) succeeds.

Patch 1 logs the error IRQ details along with CQHCI_CRI and CQHCI_CRA
via pr_err_ratelimited() once per recovery trigger.

Patch 2 waits for any in-progress mmc_mq_queue_rq() (mq->busy) to finish
before starting CQE recovery.

Patch 3 changes struct mmc_cqe_ops::cqe_recovery_finish() to return int
so final halt/task-clear failures deactivate CQHCI cleanly and propagate
-EIO to mmc_cqe_recovery().

Patch 4 triggers mmc_blk_reset() before dispatching a failing data
request's final CQE retry while preserving mandatory err != 0 resets,
flush durability, and reset throttling.

Signed-off-by: Athira Palliprath <palliprath@chromium.org>
---
Changes in v4:
- Sending v4 early to address edge cases found after posting v3:
- Patch 1: Unchanged; retains Acked-by from Adrian Hunter.
- Patch 2 (new): Wait for any in-progress mmc_mq_queue_rq() (mq->busy)
  before entering mmc_blk_cqe_recovery() so a preempted cqhci_request()
  cannot race with cqhci_recovery_finish() or mmc_blk_reset().
- Patch 3 (was Patch 2):
  - Clear CQHCI_IS_HAC | CQHCI_IS_TCL along with CQHCI_IS_MASK on error
    so stale HAC/TCL bits do not survive CQHCI re-enable.
  - Read back CQHCI_CFG after __cqhci_disable() and CQHCI_IS clear to
    flush posted MMIO writes before cqhci_recover_mrqs() unmaps DMA.
  - Add Fixes tags.
- Patch 4 (was Patch 3):
  - Keep mmc_blk_reset_success(MMC_BLK_CQE_RECOVERY) after
    mmc_blk_reset() in mmc_blk_cqe_recovery() so mandatory err != 0
    resets are never blocked by -EEXIST and softirq completions never
    race with synchronous erase paths on md->reset_done or dirty md's
    read-mostly cacheline.
  - Track speculative retry-reset throttling under mq->lock using
    mq->cqe_reset_done and a generation counter (cqe_reset_gen) stamped
    at dispatch so stale pre-recovery softirq completions cannot clear
    the throttle prematurely.
  - Snapshot mq->in_flight[MMC_ISSUE_DCMD] before recovery and skip
    speculative retry reset when a REQ_OP_FLUSH DCMD is in flight.
- Link to v3: https://lore.kernel.org/r/20261219-cqe-recovery-fix-v3-0-936ad520277c@chromium.org

Changes in v3:
- Patch 1: Unchanged; picked up Acked-by from Adrian Hunter.
- Patch 2: On -EIO in cqhci_recovery_finish(), call __cqhci_disable()
  and clear/keep CQHCI interrupts masked so legacy commands during
  _mmc_hw_reset()/mmc_init_card() do not run against an enabled,
  unhalted CQHCI, and cqhci_request() cleanly re-enables CQHCI even on
  MMC_CAP_HW_RESET hosts that do not power-cycle.
- Patch 3:
  - Only set mq->cqe_reset_needed for data requests (mrq->data != NULL)
    so a failing REQ_OP_FLUSH DCMD never triggers a reset that could
    drop volatile write cache and complete with BLK_STS_OK.
  - Move mmc_blk_reset_success(MMC_BLK_CQE_RECOVERY) out of
    mmc_blk_cqe_recovery() to successful non-recovery CQE completions
    (under mq->lock) so reset throttling is preserved.
  - Pass an explicit `bool in_recovery` parameter to
    mmc_blk_cqe_complete_rq() to eliminate the race between softirq
    completions and recovery work on mq->in_recovery/cqe_reset_needed.
- Link to v2: https://lore.kernel.org/r/20261207-cqe-recovery-fix-v2-0-e5fe843058aa@chromium.org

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
Athira Palliprath (4):
      mmc: cqhci: Log error IRQ details and card R1 status on recovery
      mmc: queue: Wait for in-flight queue_rq before CQE recovery
      mmc: cqe: Propagate error from cqe_recovery_finish()
      mmc: block: Reset card before final CQE recovery retry

 drivers/mmc/core/block.c      | 37 ++++++++++++++++++++++++++++++-------
 drivers/mmc/core/core.c       |  8 ++++----
 drivers/mmc/core/queue.c      | 38 ++++++++++++++++++++++++++++++++------
 drivers/mmc/core/queue.h      |  4 ++++
 drivers/mmc/host/cqhci-core.c | 36 ++++++++++++++++++++++++++----------
 drivers/mmc/host/mmc_hsq.c    |  4 +++-
 include/linux/mmc/host.h      |  2 +-
 7 files changed, 100 insertions(+), 29 deletions(-)
---
base-commit: d2616724e01132376c78872b8324f38659af9f28
change-id: 20261201-cqe-recovery-fix-bbd460447801

Best regards,
--  
Athira Palliprath <palliprath@chromium.org>


