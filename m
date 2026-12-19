Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797662008;
	b=YJ0EPIs3b+T+MyhdoOU7mAbPcHJ+pqpZ+VyVVIjsq0UL5W8OFmHrZhonJaJKO7tIoF0z
	 zTfDl8+V8ktnezayZeTDdCUwLvLu2pVqw2e4/1F6+CxrMyovJkZA+bd8vAsxXNi7CJLgQ
	 SohN2tdYD1Gn5p9D/jQze7IDIek63qJ7Zhl/8DvJIiShpuk7jaJgpnbCC4hUicZBLPY2J
	 dgRft6r9U0zwyODuwOQSlQ4GWZDFdzQ1uNnYs0j4uMxNtihQAhW9qdCMLHx9ruA6dnSvh
	 NIa04EFAZsVE7VbmksQU0dXJ4U5gdm3ITqfI+gIzjcHWjCjyWe0Nb7sRqImhrNiezkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662008;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=o8WutHGpHVtVKXoRANXskvvJTlleMZAkr5YfvUB2p9I=;
	b=4a1WMDDMrf/aqUiGgpCTiqNkCbA9PqqDwolLlrqNGATJwMxeUF8MrsM8clLg4BUlula+
	 O0Ym4JIjI4cPajW1ioMFFSeawaHThrcgVjeQrzRUMmfL0w/PBacD1Smah5I47Jew/PJrO
	 mvVkRRsKBNQjT17FZ4wIvgHhKQUgCQyFXd6v2PiRROJVCdfCUmEWpb8hFdUUiCMsg/pVD
	 QkCHOEAvUD1/vKCL0k91RPb/3Kajb1xgncCc9luPaBJbxA7xJa1Bzlis5J7AjCsWpMWRg
	 tB9ec7mNzdxRB+j0ZI5Awn8mLovKH+YTJmi9d28hEckwBqQnd++Y14U0CFM8je/+sRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VruYJn/9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25902606A32D;
	Sat, 19 Dec 2026 06:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VruYJn/9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797662007;
	b=JElEIDWCo23e6Jzih+ZsCh9/2m7Xf/RJsagrk+4S9Oct/MizK4pHBm6PkhZhwgIAYCK+
	 icoYku3Ul5dgfWDN3hhMOCZw1HMbasQlWOFvj0xYthcYe8tP8T9aWRhdXE/i/sMivn+bu
	 jk9G7gX4iotZr0GM8HkQ4qyiMInceTkuQY1Vf2piikvkTkGXjiW1McGVTM90VeUVsP87j
	 lxDI0b2MojpcwkPxpHEorB5xxcwzVv3VDsSGg14jumzYQAfciHRd9BTfEiKJIsRptzIpQ
	 730/lnLzQcEvfBu1ZNx3QuwqDqyq5V25jgRRGBe5G1Wg69pXFrvazSZA5lowIwIbdHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797662007;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=o8WutHGpHVtVKXoRANXskvvJTlleMZAkr5YfvUB2p9I=;
	b=p/JD9cSYH7f++I98Pr+NDIcVM6KFxxScbP/E97CuLqG9O6qT3MBkdQMpUhyn0MbL5+P1
	 ufwPezBwSToJZu7gZovw+u6a6c7MV5ag73Kj431Ji3EgJfQxDL6qJPy1dSNv/6Pge/rtw
	 rfRylnXHNccZ6QASrsfcRDDH6Nwc7WkP3cVVwMqWzrAFYT1qgTl3C6wIp4v9mQrL22yy+
	 wSmg4gI3DeWrPDSLgVDR9lCSS0uVej2adosvXQ8JitCGh7BS3I/PMHsgrVBFsJRhQ/ood
	 D83NlS7owyYgTxfcELwitTYdPQknQvtsMCcEmgG+JQAF9q7vuqIN/WZJkxubOqcVJZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 06E8D1F000D9;
	Sat, 19 Dec 2026 06:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797662007;
	bh=o8WutHGpHVtVKXoRANXskvvJTlleMZAkr5YfvUB2p9I=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=VruYJn/9p8xZIUiGPGbIKcDR+4pfCigAXsbLLO22150Wd4Ugi8WnO8yj53/vDkVjy
	 Xl7A5RXegXncxm92fK4UyBouMIsOnlvrO5UysPBawKVSMecZ1LP9UmuU3Zq7v6lLr7
	 ba06WG451MO8wnS8mjnS0UvnhWDWzPeJxwXjsNcx2ukroWhNNv4p3I0qvMblInaicm
	 zpCgedZ1M+4Y7fLIB/1Do/PJ/lHWmKDR1S8Iz9mWS/5WNdW+UJfyCIoOhZVZkS4B5u
	 IgOzscQBnxsgLamyVi9UCbMShOwv3fQvJ9uWJ+FisCGl2dI5ruQG/xgYWvyQerEp4H
	 xgulxja9q0DXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B17755714;
	Sat, 19 Dec 2026 06:33:26 +0000 (UTC)
From: Athira Palliprath via B4 Relay <devnull+palliprath.chromium.org@kernel.org>
Subject: [PATCH v3 0/3] mmc: cqe: Improve CQHCI error logging and recovery
 reset handling
Date: Sat, 19 Dec 2026 06:33:17 +0000
Message-Id: <20261219-cqe-recovery-fix-v3-0-936ad520277c@chromium.org>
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
X-B4-Tracking: v=1; b=H4sIAC0lJmsC/33NQQ6CMBCF4auQWVvTlgKNK+9hXJR2gC6gOtVGQ
 ri7hZUxxuX/kvlmgYjkMcKpWIAw+ejDlKM8FGAHM/XIvMsNkstaSC6YvSMjtCEhzazzL9a2TtV
 cqUZzAfnsRpjnnbxccw8+PgLN+4cktvUPlgTjTHHVaifrzll7tgOF0T/HY6AeNi/JT6P5YchsY
 NWhViWvtDFfxrqub94qHjL3AAAA
X-Change-ID: 20261201-cqe-recovery-fix-bbd460447801
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Athira Palliprath <palliprath@chromium.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797662005; l=3938;
 i=palliprath@chromium.org; h=from:subject:message-id;
 bh=Q8FLmvFD5FzzxgLT37gRTMtu9Wb6fTDADv4BVxPLdp4=;
 b=DVGA3oGpYq1DeRMBx5Ate1POTPdNl2h++McsmeE3rfzm8f7SlczYq9NwFzJRm0uOpsWgUGxg3
 VWE0juMgOFGAmUWpMwc4hAyn+rX6m12/1qqyzc/R7CTt0O1w2/jzWjs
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
   failing data request's final retry as long as CMD48 (which ignores
   CRC) succeeds.

Patch 1 logs the error IRQ details along with CQHCI_CRI and CQHCI_CRA
via pr_err_ratelimited() once per recovery trigger.

Patch 2 changes struct mmc_cqe_ops::cqe_recovery_finish() to return int
so final halt/task-clear failures deactivate CQHCI cleanly and propagate
-EIO to mmc_cqe_recovery().

Patch 3 triggers mmc_blk_reset() before dispatching a failing data
request's final CQE retry while preserving reset throttling.

Signed-off-by: Athira Palliprath <palliprath@chromium.org>
---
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
Athira Palliprath (3):
      mmc: cqhci: Log error IRQ details and card R1 status on recovery
      mmc: cqe: Propagate error from cqe_recovery_finish()
      mmc: block: Reset card before final CQE recovery retry

 drivers/mmc/core/block.c      | 22 +++++++++++++++-------
 drivers/mmc/core/core.c       |  8 ++++----
 drivers/mmc/core/queue.h      |  1 +
 drivers/mmc/host/cqhci-core.c | 32 ++++++++++++++++++++++----------
 drivers/mmc/host/mmc_hsq.c    |  4 +++-
 include/linux/mmc/host.h      |  2 +-
 6 files changed, 46 insertions(+), 23 deletions(-)
---
base-commit: d2616724e01132376c78872b8324f38659af9f28
change-id: 20261201-cqe-recovery-fix-bbd460447801

Best regards,
--  
Athira Palliprath <palliprath@chromium.org>


