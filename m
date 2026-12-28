Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.78.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457275;
	b=x5Ezubh9GecERgRw3SK30+9knGdUMCi/RlL+nuCt25GWQuFFeQ/3IIxZIyHEyWmU6Z8F
	 tfaiPgUBgTLOfWrif1CMBwZZg5v9zBozJy0sfdWWW9ywqjU616kP8M6bipeVlkPsGQlQD
	 rh1Jhe/rW/+8z5Ap0tPLXw0WgM5L5RwaBni1ghoTE5fyl4jJLGLdCl7FV2/k3dc7cOsIL
	 3OKTXkGYJVzeZEtua8bEwFb641TJB2fdsek6CJEG+3qZrzTHnFYOZojc5fndLeyYlS6cW
	 3qajCdBkDZ9npUfS0Zx16tVuioewgKa7P7VMh7H4OQdnWahDu+x88RJ99vUHsDtNYAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457275;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Info-Out:X-JNJ;
	bh=0j1XC1UOqSAsmY3dV5jwBDxu5KGwZt4HbdURxVqLJ2w=;
	b=anieYm+HgB9gnkYAl4YKqlvScaRI5Pd+Ql+lpCfo1Ys7ralLezjK2AOUpc9cwRVhbZ8d
	 Ffqdncl+0LwkViMvbjUI7xhpGPpzzFn9XfPKawRMZLVxnRkvCNTEzFrOXw3P6KvtJZwGu
	 W2yqQVjSigO0JJ+ohZQB98lLBf5/nHgOD1hKoLLskb5NilwzOscWj0f7TAOuZ1su4izRw
	 MI+ZL9wC+G299nL/cLk4Pllo7cF3lciKqg0Yb7ZD5UlvVQkJi/hTeBKC1QNAmcy3V53ta
	 l60lYn+usIL7N7kx0Wi73rPo6PkgqWQBA7uAJORfqV9tkDXJtMvf8/TxEX1mpJu6OVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=dHkAyovE;
	arc=none smtp.remote-ip=57.103.78.192
Received: from outbound.st.icloud.com (st-2004e-snip4-1.eps.apple.com [57.103.78.192])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 681CA606A682
	for <linux-mmc@vger.kernel.org>; Mon, 28 Dec 2026 11:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 681CA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=dHkAyovE
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-4 (Postfix) with ESMTPS id 293971800174;
	Mon, 28 Dec 2026 11:27:53 +0000 (UTC)
X-ICL-RepId: 01a2bc68-2b23-7b72-a92c-163bd58036f6
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798457274; x=1829993274; bh=0j1XC1UOqSAsmY3dV5jwBDxu5KGwZt4HbdURxVqLJ2w=; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme; b=dHkAyovEoT3v2VtJ1O5F0KBF9C3tRQRpq/sxHrBCql0eDcdPdWUK7Gq6PSKocA+Qkc6qOVLnADkSRsHKNNdA79kacWT8xcIFrMOm0yYJ6WcvVFrA/rYeIRsgiYPsUa9gPy4aIkg/yhL+S+ZOwzOVqzaIoAh/43cAv76q8Tes1ooWPN0jOVCUEbY7UdpeLQm9dDB++0yGEDXHmkofuyFqm6MjsRCy63c8cJeJKuyML2UfRRzrbHWF1reCbLikwQpRY1GmYA9WIMsfIhl6mnFat7cFYd/nL3a6VVSxz7f0v6WSkL5Bz0XvADlq/NZWajjkeVn3H+XsOnkaJkQBpO41sg==
mail-alias-created-date: 1798386034529
Received: from localhost (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-4 (Postfix) with ESMTPSA id 1F1F31800248;
	Mon, 28 Dec 2026 11:27:50 +0000 (UTC)
From: =?UTF-8?q?Paris=20S=C3=B6zbilir?= <paris.oss@icloud.com>
To: ulfh@kernel.org
Cc: linux-mmc@vger.kernel.org,
	bvanassche@acm.org,
	adrian.hunter@intel.com,
	o.rempel@pengutronix.de,
	michael@allwinnertech.com
Subject: [PATCH v3 0/3] mmc: core: Fix shutdown and undervoltage races with card removal
Date: Mon, 28 Dec 2026 14:27:28 +0300
Message-ID: <20261228112731.489460-1-paris.oss@icloud.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0NCBTYWx0ZWRfX5KkGDSl+B35M
 LziAWuVgSIGN38WBkUYhivPX28GbTpcaqUPTyzaParMh8gBlSiMZG8ksSeWwoBMlEgC/4KuTItQ
 H1t95ljx+jRK+Hf16ndA9s8ohT/N2cE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0NCBTYWx0ZWRfX/SwhIuiOZTRT
 5UPmqNzk7/XC4OIiZmkSonf2HjRi6E7OrtQznwy5i3I1rQ8YMIbICOgJrpjkwv+Sk3ig07NN70B
 EXA2Na08npCl60Bt4XjX3tbre0hL8y3qMM8YCPvCO7rTz5M9qzgJGb2/gk2zLnucik3COB+c8KA
 plQnrnV1wILpRiUpje7b/VcyvWzT7ctOLlWLQq8A8W6QcSdZGbvjpRzwR2ijOAy2y2+ZVy6sKxT
 fAEUrNAj59dq1AXQxsVlv0/0huQA7oeW6+smRAJwrTflCYkgW8R16e8VpUDYYRJSXUccdv8YQWB
 Q/CARb/Men5p4BaCESNCx2Y/zpTsnllEQgmMc0UO9VkmPmDX1f38MjOkVHWwek=
X-Proofpoint-GUID: mFHLUwf0sTMoMhtTS0gPqHiW2N-a0QY0
X-Proofpoint-ORIG-GUID: mFHLUwf0sTMoMhtTS0gPqHiW2N-a0QY0
X-Authority-Info-Out: v=2.4 cv=FcSiV5+6 c=1 sm=1 tr=0 ts=6b3247b9
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=x7bEGLp0ZPQA:10 a=F800Xm4j85IA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22 a=AAKO-It69yxVJjVG_j8g:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=v3ZZPjhaAAAA:8 a=X1Qc4Y8rhTDsoSsiC64A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-JNJ: AAAAAAABDMsxXTs7/4oY5s71uUbQM1KzF6mbJGIxTh6YSpeeucPxmYNq/VW8QA8M+JYcX2
 H3SQ/XlC1CktXkAsiCpPbDVwfC9lxNlcQ/acrpxxW3zuq15B2Q//pKiPGniZc9sFKb4zM8
 a6ImgJh8pi7oAnrwLtVERedCtuwarL/C8HHBZloXC+VX04UXu0MXiyA3V1TrP11V1DmBad
 2xcAx9uCi49xCtIe/6t/ST4R0GaVoMzfQJpojqIwsPmc0od4px3JhsGLLbzGvIf1mL0zZA
 Xl7d384fM2ZoATbpDFhMh1wX4H8Q99cQvR4D63JL7BI65I0Fgkcvq46tCpv+92MDZDTfH4
 x40Jbbeq/fNTm1fwn9IFTh7qhOVJmjKPSMD8+ZZoMFuUU5fxsurcaWFqkwYAy+WMIaQSX/
 spy2NDr6/WJD3K+vaHZG25Caan5KDTgNVTFFqJUzVSKxXFzWY/MpNtxWyJGb45tKuJcHVj
 Dh2u78xuSnRrr2aQ/hWaGddYtly65OS8WpxlGOqsQ7p41LfF3qikgrrWgTgx/HBRIcIJ2y
 JFmgQhE6llEEvPINgJnUS43PQtTGnKjEFlu7wusjSQsQo55OwLbygyoPUjUkrSe9CXSSab
 eoF4J2kxwWGZtCZvrEmbx5yZLyTuNLcXTMXJ7D0Q/+UGdFs6VOH5i1Ej+whUxle3NmanMG
 YtTWVXye3kJNbLKx1kXnX87Wja0ryWhiPnMKSWcSDxhWAA0qApqwA33x2vwxCCgNwcHsSD
 czfA4OT7p+OCky/nIw+/560mGFvr8SZp4uVArDILOZG39XathukA0AkveZbfyAd5WUyqPG
 IFUIdtdILp0Cx184xhJiwxjUFp4AUzV5XHaSsyl6eXKvSDG94iCE/kHa1EN7lFLbXSMak9
 75xucSn30dMHvhGmaw5qd6Q+hFVGo/Mu/Hll222HSBDVJDSGB2If/QbBAJxKgoDQ90zmVx
 7D73/KeOfhSrn/HKo9cc2z9yppT3PJuZehapKrk+CH5rOwgj1cq6LhiW52QdOG8iRlhP61
 XoCDmT/28C3ozYY+CltYyzbPQK8H76klvMgt4VxIE0bHSqQ5lr9q254slxEMv4F9yJEXgk
 IdruQWn/oavL+D9G+HY9AdHQseSMoCUzk1K9nY3sxnMdl1pz0cz9dGhY8oGQjoZTT7LDGO
 UZ7vJnkDJP0qeOPqgZjcc2cP3uGOpdCIiKetcraOzJX2y4SNvAx9t2tb3EPI8pSRDLQRgx
 3axGGlyaVZO60ReOrmH+vhQ0Aj7gFvxGVyElg+nuWOa0jCV3YIfEtlWLDXpo/QnzdO4BTj
 GXADkE6Q==

Removing a card around power off or restart can hang or crash the system.
So can an undervoltage event while a card is being removed, even without
a shutdown.

Patch 1 is new. It fixes an older deadlock between undervoltage handling
and card removal, which v2 did not cause but did not fix either.

Patch 2 stops card detection before device_shutdown() takes any device
lock.

Patch 3 fixes a crash when a host is unplugged while device_shutdown() is
running.

Tested in QEMU (riscv64) only. Failures before and after the series:

                                      before      after
  undervoltage during card removal    20 of 180   0 of 180
  card pulled around shutdown         122 of 361  0 of 834
  host unbound during shutdown        2 of 65     0 of 154

The test setup was improved since v2. It can now pause the kernel at a
chosen statement and remove the card or the host right there, and it can
race two code paths in steps of less than a microsecond.

The last two rows above use such pauses, at another statement in each VM.
"Before" is sdhci-pci only, "after" is sdhci-pci and mmc_spi. The numbers
show that the races can be hit, not how often they happen in practice.

The two races Bart found in v2, repeated many times per VM:

                                                v2                v3
  card detect interrupt left on, late host      37,994 of 60,000  0 of 80,000
  update of card->state lost                    72 of 2.8 M       0 of 1.4 M

Another 360 shutdowns with v3 at varying times after the start of
mmc_rescan(), without added pauses, all completed. Smaller runs with KASAN
and lockdep were clean. 10 VMs were lost to an assertion in QEMU itself.

Not tested: real hardware, SDIO, UHS-II and command queueing. The
undervoltage tests use an emulated regulator, and the test kernel only
assumes that QEMU's eMMC has power-off notification.

Test scripts, console logs and results, including earlier versions:
https://github.com/mr-cicikus/linux-mmc-lab/tree/shutdown-v3-review/v3

Changes since v2:
- New patch 1
- Check for shutdown again after mmc_power_up(), under the same lock as
  enabling card detection (Bart)
- Read rescan_disable under that lock in mmc_rescan() (Bart)
- Mark a card that is being removed with a new field under the device lock
  instead of changing card->state (Bart). This also keeps a card that was
  only just added from being skipped at shutdown.

mmc_spi also requests its card detect interrupt after mmc_add_host(), so
that interrupt can stay enabled for a host that is added during shutdown,
as Sashiko pointed out. A separate patch removes that:
https://lore.kernel.org/r/20261227155922.353107-1-paris.oss@icloud.com

v2: https://lore.kernel.org/r/20261227210328.774104-1-paris.oss@icloud.com
v1: https://lore.kernel.org/r/20261227170911.424618-1-paris.oss@icloud.com

As with the patches, Claude (Opus 5.6) was used to write the tests, upon
my supervision and direction. GPT Astra 6.3 was used to review the series
before it was sent.

Paris Sözbilir (3):
  mmc: core: Fix deadlock between undervoltage handling and card removal
  mmc: core: Stop card detection before devices are shut down
  mmc: core: Don't shut down a card that is being removed

 drivers/mmc/core/bus.c       | 10 ++++++
 drivers/mmc/core/core.c      | 65 +++++++++++++++++++++++++++++++-----
 drivers/mmc/core/core.h      |  1 +
 drivers/mmc/core/host.c      | 38 ++++++++++++++++++++-
 drivers/mmc/core/regulator.c |  4 ++-
 include/linux/mmc/card.h     |  1 +
 6 files changed, 108 insertions(+), 11 deletions(-)


base-commit: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3
-- 
2.98.0

