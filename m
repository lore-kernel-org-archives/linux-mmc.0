Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145611;
	b=STJmggYKmgkLu2d4RrH9ZUreKBp9YkNnoFMh3PFazF58fHSdjvpstEwBBufUOmmg5y6t
	 9vp1ecmWod9qJ2WcpDwfzt8kpeKuZLJiNz1FsbjIEOoBASb9vGvz+mj9tShmZFErPsOTB
	 y+5p1wO+vz4HBAT6SsEaWKxmig9vm0MDar5QbgjVmZmzQx/SigyYSwOsK5OajKfiyo6/E
	 wtfCCCj4lzM7yesJ1iF+z7rpGDzFG0lyKC3BtRV1TDzgmw5/cq5PIZoUwIZ7pyOycWnBe
	 IxSjKQ2AsL9EIAPjmUj00tJei0ZWeQeP8UsYKvkUt5tVk+WBvDw+W358nRzplqRXfeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145611;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=wA2+hfBGqfEh+/jDyCwB0d/FeHbAIrGrguX1Ud+vKrA=;
	b=XREu41eiiIvq4bzzCsvfwntnOsVNC5I5BOk4hTqzT6sqVDeFU92mlce7JRg4VGVBi+Bx
	 Dkd7m4RXldXjSw4GMenxwQ+yH0f+XJJwuLMsTj2EjUHg2a95z1+L8sy1gy7wtw6E8Upzu
	 9Rlrd10mAuLKGmFvqZpjSzHP4Qa4TLnj0yI4kY28jswN1mC77lFy0rTaNclQIcXJtQ/Gj
	 ZUUwzLQBpWxCVv0j8yv1dbiE4o8tmLfAvWu/pLeDh3xoXuC1Z7XDj7yZW3qzsoP0UTYiB
	 0ndSpL9RNjIUl5egGEBaV8aHGlbhjQbCdB1fltP/vsNjScBRU//lzMqDYiXUe5/A5QQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BYCC+6Ef;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A4B606A327;
	Tue,  1 Dec 2026 17:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BYCC+6Ef
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796145611;
	b=I+yWgDnBP5vjp4ADeYGD0BkpO44U97Zmd6blpuFJx4/AermNl/EELIHasWKeVK7chiCZ
	 omqmOY6ZeDq7c6HAXXPnnqA5ofZfesYVRBAKO1+4qYyeguiHpCFjNyhYPJNNHX9Fo/F4v
	 EiXcZVvtdrDlj8pMlyw7iyCSXsaGtQPEKoHlI7FWh9SQtZVup3XWediZUn9WSVbCHbzjK
	 CV1fLELb4UKqRDNJSlHv1e51/invpRoHvDB+Uq2sQKNY0F1COKbxBJyQb6cedZmVR1vp5
	 pl1PdHUjiRSljySeSE22SsPG8s2fp0D5xh5jtbikeCZtrmUWJARObBswm9QCz3MuMTA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796145611;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=wA2+hfBGqfEh+/jDyCwB0d/FeHbAIrGrguX1Ud+vKrA=;
	b=WELORohQDxwJhAsKuaPNCbnmWs8CYx4qyvyXnvw2Dx2uboG7ak5wWbXXUMZTfjnOYmNH
	 2qiaVmi6D4mSlm7DOqrof9hWntNMwb+kav15fwKi9jrlCNjxSNer0ZJee2pIPV0r8DXG7
	 8+DDdRfv2qI69WrYE7nigEx8h6bObq5igCMrs62LmSxRv7vZViwMs7VAz68c6MmnmMVsA
	 fhNujffKOgluTL/ex90aqy68p3rZdjxYmFtrxre1NFaRMOiaICHrz4fwzyPbDvcF4MDAj
	 t4Cp2//1E57FJdBXdWwkqkx4oa/6KLsLqTPEiuMqx/qATQOYr6sYQHzYY7LpzprntFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C3DCA1F0089C;
	Tue,  1 Dec 2026 17:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145611;
	bh=wA2+hfBGqfEh+/jDyCwB0d/FeHbAIrGrguX1Ud+vKrA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=BYCC+6Ef2KvDFwQ0ZucwhSHYiO2savs/fDx6Ywor+tZHpmfpiEeAg0qqJ9zR6DAhf
	 aN5iEBKdoWKefKh8LPnjMF+YNSLjC/I0nouURgNrIALCo+dt9Qem4wPEtixhLswZH3
	 LWzluyXGWFCEjazCa7TsV6q6b7mZJ8uz15Xb334d1LRzTYTRd48vLf9dq2ERKiRIGh
	 iiCOaYpdTpIEj+KHIS/2F1LHmp7JwC/V8dD6aZpl0wWM6wP7dkguP5po9FAlMseQK6
	 teuIOeYUUago62QsH1puHuaQ4YfwrTLH96sVz0TWGnCKFQS6vcJ4x4K2EQ9P7Q1Q51
	 vJwB0RVBil1fQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5229B4EEE5;
	Tue,  1 Dec 2026 17:20:10 +0000 (UTC)
From: Athira Palliprath via B4 Relay <devnull+palliprath.chromium.org@kernel.org>
Subject: [PATCH 0/2] mmc: cqe: Improve CQHCI error logging and recovery
 reset handling
Date: Tue, 01 Dec 2026 17:20:05 +0000
Message-Id: <20261201-cqe-recovery-fix-v1-0-404b8d26fdcc@chromium.org>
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
X-B4-Tracking: v=1; b=H4sIAMUBD2sC/x2MQQqAIBAAvxJ7bkFFLPpKdCjdai9aK0QR/j3pO
 AMzL2QSpgxD84LQxZlTrKDbBvw+x42QQ2UwyjhtlEZ/Egr5dJE8uPKNyxKsU9Z2vdJQs0Oo6n8
 5TqV8NBDwnGIAAAA=
X-Change-ID: 20261201-cqe-recovery-fix-bbd460447801
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Asutosh Das <quic_asutoshd@quicinc.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Athira Palliprath <palliprath@chromium.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796145609; l=1812;
 i=palliprath@chromium.org; h=from:subject:message-id;
 bh=R4S46pHg46OpIzf1TmN5esly7fMCwGInjCjPFeM0Wvg=;
 b=NmRbebULumfECHrh8KRX874ZD5CqDvpQO4Zg+kBzG72J9dFAUnVlFeeztpJd4C2hIjSpZFiCB
 jn71rjR/nYkBsBcl6mP6KtH2JhYnrLksS7uXW/uvP/O7QzqAsXTaHAV
X-Developer-Key: i=palliprath@chromium.org; a=ed25519;
 pk=tumKET4w5oWCmHTf0TugEzwRThbeZ+jP/wMfBOM/w9U=
X-Endpoint-Received: by B4 Relay for palliprath@chromium.org/default with
 auth_id=1651
X-Original-From: Athira Palliprath <palliprath@chromium.org>
Reply-To: palliprath@chromium.org

This 2-patch series addresses two diagnostics and recovery gaps in the
eMMC CQE / CQHCI error handling path observed in field crash logs:

1. cqhci_error_irq() currently logs status/cmd_error/data_error/TERRI
   only at pr_debug() level and never reads CQHCI_CRI or CQHCI_CRA on
   Response Error Detected (RED), making bus CRC errors, host timeouts,
   and card NAND ECC errors indistinguishable in production logs.
2. cqhci_recovery_finish() discards failures from its final cqhci_halt()
   and cqhci_clear_all_tasks() calls, and unlike non-CQE recovery, CQE
   never performs mmc_blk_reset() before a failing request's final
   retry as long as CMD48 (which ignores CRC) succeeds.

Patch 1 logs the error IRQ details (plus CRI/CRA when CQHCI_IS_RED is
set) via pr_err_ratelimited() once per recovery trigger.

Patch 2 changes struct mmc_cqe_ops::cqe_recovery_finish() to return int
so final halt/task-clear failures propagate -EIO to mmc_cqe_recovery(),
and triggers mmc_blk_reset() before dispatching a failing request's
final CQE retry.

Signed-off-by: Athira Palliprath <palliprath@chromium.org>
---
Athira Palliprath (2):
      mmc: cqhci: Log error IRQ details and card R1 status on recovery
      mmc: cqe: Reset card on finish halt/clear failure and before final retry

 drivers/mmc/core/block.c      |  6 +++++-
 drivers/mmc/core/core.c       |  9 ++++++---
 drivers/mmc/core/queue.h      |  1 +
 drivers/mmc/host/cqhci-core.c | 25 +++++++++++++++++++++----
 drivers/mmc/host/mmc_hsq.c    |  4 +++-
 include/linux/mmc/host.h      |  2 +-
 6 files changed, 37 insertions(+), 10 deletions(-)
---
base-commit: d2616724e01132376c78872b8324f38659af9f28
change-id: 20261201-cqe-recovery-fix-bbd460447801

Best regards,
-- 
Athira Palliprath <palliprath@chromium.org>


