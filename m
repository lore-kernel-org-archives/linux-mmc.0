Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798087097;
	b=uvVE9I75TyOjlCNqg2f34Pmtx3o968Uc+ThTkqI2bgNw+M4bZ/CqcLB8TCAl/FwZuVEk
	 k4Zp9u20oT0pl08d++02aL3PvGHkwS4bSQOv4bRaX1MJjajdXN9/gd56ZYM67Me7SJ4LF
	 LyBZxBYvhcN5bjfK1TtEocAG4ga43w+mO1EkQ+WdQl0bYRcqlZ6J89LTHVqSzZTuUt81b
	 e1ANuAxnGJpg8YWXSPODqFCiLFKpqnZRGmGQcAS8wLUkR+2682ZuAiRyZppIJZD7YmSIa
	 knYqiG3+N7JsHAJsMhvrTohhJ729soU/HNW8MbyaO2lbXxcv/rSRP07xfNyOKhU9nUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087097;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=WEZ07mmjufuWjtlaCI5+FnweYMbVjvDkcp4d3QA1h54=;
	b=wdl4yIqzLsHnRX0BB8jh8yDhTtSMU99+VSCS+vi+FzbbC1Y0vVVnm33Luha26CE0Elbz
	 ql6oUO9Ix7tfkiahLnTSc7bSLwIUUVmd5/4teDAE7ZkS97c4fLMjf/v72VRhmNVpBl9qB
	 HwAIaWKp9bKkIsRfUV2dcP9hRC8VzBwk7vnEPqUXNCGOP71bupB6gIwdNK4YEOevtfjLN
	 EcC7pXpNwTvq9MlnUcoxSxaUsj5Zo+bt1yoD2NAPc3l67IL21CFJ/wbKKA16s327J/5wh
	 hcP4vh3jULkA87OaKrpulhls1z1JffQw8eNM09qysIFnWWa4Gh7ORqk1DBAoDK9Mw4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQxrFGYs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D1B606A31F;
	Thu, 24 Dec 2026 04:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQxrFGYs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798087097;
	b=UlBg/foupUlpFDgXBi7/zxy7s0KIhb3gARonf8T7WUOVaCW1Y+WSRbKTeWarUKa/pq7K
	 tYQWISdMkCKPIWQrOZfw7lAVwC7ORXJRZ3qlQgudqSlmiskWez8m0s3YkhkNE98nmLmVR
	 8fMH1wB0VpuKPAxnIHuJPieOxeP+QReP2Af+LAW5grfMgwoXZUj2MqB8S5LUt+RhtaU5u
	 8omO4RnsozIucxaejrtzW6Uole9l0rtfmVL4XAyQxqbjDS8PZhNJgT5SO6IbcC/TDywo/
	 SCv8L9wcCXeQwWY1Opj8MYwxJKVRWrkqF4qJOoMWo/YxJ83Ipbethh8RvV07RZewAtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798087097;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WEZ07mmjufuWjtlaCI5+FnweYMbVjvDkcp4d3QA1h54=;
	b=PFuF13+jxcw8EqeS/EX5Q38ITnUGXozEFhOvcSS/N399rqt3BOzNPCAFu+7hfcIy4a5k
	 QG1dvTKOu/SrX13Dl6HJugiOTTxa0eg4h7vK4g7Zxi+jrAN4+0QHVBDyffK7mUZxEg+7i
	 ULLa5oyPW3eI+dCMJN08W8/egPP5XqHR2dDcQ6PQ4/r/CosrzFavoqCnKTGSundiyzucx
	 ADu0zZjagR+2OTnHT+enLyK6vPe/hCp2m7z+t2KzFW5fkSVvn1uIhYTHLdsqouIyVrzur
	 vF/JJgK328vH6I2vZUrtyOOKrS/3TUhAg9KzcgeMvFaa9Sw8fcyfuBomTFaChusqw4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 69FA81F000D9;
	Thu, 24 Dec 2026 04:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798087097;
	bh=WEZ07mmjufuWjtlaCI5+FnweYMbVjvDkcp4d3QA1h54=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=VQxrFGYsO8uBZKkhpfoQyJXiw9UnufVKpxt26K/lrEiwN8QzztO5QepyZy/flFZFC
	 F4UAiaR/t9foeB+0a1QPPf4w5G+Fed3Vlydg/fhmvz4DtGgm5HjXx2pboGAyW6+HI6
	 elY99eVTMOaiX580h+bA3FHKFzZxc2UUZEuXE5LNQMPmcWqK81SroDw+a/FbA8L82I
	 BNszJXvAZszWpLTGiqkeD3chf5kGc2gp2VdUkU2G75HPZfhNp6tGnvRj5/o7hLKcyy
	 Wf9zK3vzxApIWaXzmEV1AU2oxrVPWkdaV/Xce0jbcuF2V3kGMrNendr7NLNY0DDmk9
	 kOrUDARDoix/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C533B57349;
	Thu, 24 Dec 2026 04:38:15 +0000 (UTC)
From: Athira Palliprath via B4 Relay <devnull+palliprath.chromium.org@kernel.org>
Subject: [PATCH v5 0/4] mmc: cqe: Improve CQHCI error logging and recovery
 reset handling
Date: Thu, 24 Dec 2026 04:38:00 +0000
Message-Id: <20261224-cqe-recovery-fix-v5-0-ff13d46fb4b3@chromium.org>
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
X-B4-Tracking: v=1; b=H4sIAKihLGsC/33OwW7DIAwG4FeJOI8KiE2SnfYe1Q4EnIRDy0Za1
 KrKu8/tKarQjv8v+7MfYqUcaRWfzUNkKnGN6cwBPxrhF3eeScbAWRhlrDZKS/9LMpNPhfJdTvE
 mxzGAVQBdr7TgtZ9MXL/I4zfnJa6XlO+vC0U/23+woqWSoGDsg7FT8P7LLzmd4vV0SHkWT6+Yv
 dFVDMMG4UQ9tAp75ypGuzP0UDFaNobWuoA81HW1P2BnGFUxgA2DGnFAi4ODN2Pbtj8HixRwfwE
 AAA==
X-Change-ID: 20261201-cqe-recovery-fix-bbd460447801
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Athira Palliprath <palliprath@chromium.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798087094; l=6983;
 i=palliprath@chromium.org; h=from:subject:message-id;
 bh=TB8GHGXYp2BWKE2LzwJx9gou6T84QCtvNH3WJ3EMvBQ=;
 b=hftJy8cgtwPu9Yd+9u9gPniKLZtD1THki5OTG2l5aRcV/XTh0MMeut5W0wgJRiRx9uMb6yS6T
 jZInuH205fGB5DFCkckGnc4OUwlmgndpIvKjlcJdlfMmjrWKzfCg9vG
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
Changes in v5:
- Patch 1: Unchanged; retains Acked-by from Adrian Hunter.
- Patch 2: Simplify per Adrian Hunter's feedback: drop unnecessary
  READ_ONCE/WRITE_ONCE annotations, shorten the wait_event comment, and
  share a single smp_mb() + wake_up(&mq->wait) after the if/else in
  mmc_mq_queue_rq().
- Patch 3: Add mb() after the relaxed cqhci_readl(cq_host, CQHCI_CFG)
  readback so MMIO completion is ordered before cqhci_recover_mrqs()
  unmaps DMA buffers on weakly ordered architectures.
- Patch 4:
  - Copy mqrq->cqe_reset_gen into a local variable before ending or
    requeuing req in mmc_blk_cqe_complete_rq() to avoid use-after-free
    and tag-recycling races.
  - Replace the mq->in_flight[MMC_ISSUE_DCMD] check with
    mmc_flush_cache(host) before a speculative retry reset (skipping the
    reset if cache flush fails) to preserve flush durability across all
    CQE hosts, including non-DCMD hosts and bounced flushes.
- Link to v4: https://lore.kernel.org/r/20261220-cqe-recovery-fix-v4-0-2515595659a4@chromium.org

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

 drivers/mmc/core/block.c      | 40 +++++++++++++++++++++++++++++++++-------
 drivers/mmc/core/core.c       |  8 ++++----
 drivers/mmc/core/queue.c      | 21 +++++++++++++++++++--
 drivers/mmc/core/queue.h      |  4 ++++
 drivers/mmc/host/cqhci-core.c | 38 ++++++++++++++++++++++++++++----------
 drivers/mmc/host/mmc_hsq.c    |  4 +++-
 include/linux/mmc/host.h      |  2 +-
 7 files changed, 92 insertions(+), 25 deletions(-)
---
base-commit: d2616724e01132376c78872b8324f38659af9f28
change-id: 20261201-cqe-recovery-fix-bbd460447801

Best regards,
--  
Athira Palliprath <palliprath@chromium.org>


