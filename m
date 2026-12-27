Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.74.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405426;
	b=PKraRccdf840R25oMTc7Ei7ToPIhtVzXCWHWzsMeHYsYNuv2XIEhcxFN+KuBL4SDP8CY
	 MCDGELKSRRlLEVTam1yn0ytlvhJiitZZ2Co/nuTmO/IKv30uKU7HL/i3clfilJmFTQC5M
	 ljLghC+xqaMaJwL8BJkKHZdAPt0V+v7rgwHTqbLqXSgM0hfTtX6NxuNU1m4AqTZmjQIhb
	 zCWzjOqj0y5LcihEqnP9xiXzTkJH82qMD4wIg6zFCuYCJFc90uABF1D+AVkKpXdPN+Jsj
	 hB6q36t2HYWyJznX3L5fiIJ1bOJZ8/2ov40vO9FIkLJzyRphuaagXMaOXB6vdP3RDpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405426;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=Db4wPdmjLgn4NEOAJuGvJrTI5rJVcs5u7NxfOb2q05k=;
	b=G/7+1KWVvf3B/VLNWivsuv1PDokNeBYALDTyUME2CCbhLTSjfZjJ04HgHy21VFgQWTnw
	 vvChH0y9ZWTij/fsVU5YI9HrqABIDFj+E3tZIRdkW9k377wOkdRy/FtoKahI/tRwXubu/
	 hcFxFc2X+hZJit6STvDIjldFhgYVXlH361ngC0cT/Qzxk2RDguvtsZey6uYL4zNKMq+rM
	 H/mzZ8gNgOTFz5zwvcBEcfa4z6tLGnBOUow2xCLqZBaKorW1yCUoopT5G/z2M3jaadoHk
	 wL5k1T2cPaRYhb0NBq4atkyBl+fOsoppr8pvGiLGod+SrvPIiE0uecsy+CR//lYbt6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=DIOyCwq3;
	arc=none smtp.remote-ip=57.103.74.166
Received: from outbound.ms.icloud.com (ms-2004d-snip4-5.eps.apple.com [57.103.74.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B567D606A31F
	for <linux-mmc@vger.kernel.org>; Sun, 27 Dec 2026 21:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B567D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=DIOyCwq3
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-100-percent-2 (Postfix) with ESMTPS id 20EA41800153;
	Sun, 27 Dec 2026 21:03:42 +0000 (UTC)
X-ICL-RepId: 01a2b950-ffce-7360-a4da-8ecd1fa6fdc1
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798405425; x=1829941425; bh=Db4wPdmjLgn4NEOAJuGvJrTI5rJVcs5u7NxfOb2q05k=; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme; b=DIOyCwq3zy7uyBYP/eIt5VShnoCkt7sCfwCqS4t5oxbeiCHHYfcX46nXpD/I2XPQdCvSBBemsoyJk3h3B6RiSWE5wNZm+zGz0IApheePao4ZGuZgDedZKierBnBA+2JUCQzEPH21AXc5r+Fsku9Yple5BTDJTCwP8HJjwGtuUfy7KB6TtCOYns1RVRdHdLCConHAAZIyXVDBXxDd3lhJhJyJlojTtZFynF9JzwGgt/HSJV13cqP9RE5vDtxb6Pcrz0X2XBhMiqMOZyhrZMH1X0zF+lC4amJHuATXfTz6qjxHc2OBQz5NrWkBWEVsUMmt6Otxqo//0Xiy1Sjg+vlAfQ==
mail-alias-created-date: 1798386034529
Received: from localhost (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-100-percent-2 (Postfix) with ESMTPSA id 1025A1800130;
	Sun, 27 Dec 2026 21:03:40 +0000 (UTC)
From: =?UTF-8?q?Paris=20S=C3=B6zbilir?= <paris.oss@icloud.com>
To: ulfh@kernel.org
Cc: linux-mmc@vger.kernel.org,
	bvanassche@acm.org,
	adrian.hunter@intel.com,
	michael@allwinnertech.com
Subject: [PATCH v2 0/2] mmc: core: Fix shutdown racing with card removal
Date: Mon, 28 Dec 2026 00:03:26 +0300
Message-ID: <20261227210328.774104-1-paris.oss@icloud.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4MyBTYWx0ZWRfX22Yy05HQL3NL
 SfQafj9EngE7ZFSvIEmfhvKx+a5j+TqXcEzYXHMO/3ZtiCmgQu5z+/MmnGFO/ZIe39dU/2GlIqi
 lZHm5x4gCu5VHOzZWj+lGaqCwUlU6qxz0ZfseC7TrtQdrrZmR14f04X46SnaSeOaN8BWW6nPfep
 SxKRgyjY2hTd8nnp2ip7T3WAWUaEhVmBP25EQ0c8x/VbZxpV/Ij4xCrXdMZoBhYZW77bNVHUKzD
 SzEY54AdCpoRSehYL40i0nhnmlQkVNUUa/PAOcNiPBX/orYPRrpb2DEl/o8L1g7NK7U3keXGApX
 SooLEIEQRhWxlM3h96K3i88rr8GmdH3YhnMvKim/DKX5L4SHothmgBqSF6AnE0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4MyBTYWx0ZWRfX+aoBGNgZ0/QK
 4eKwkFQ3nJorv8Q11jndFToj2ikWX5kUIFeAm/2L9zniKIo80A2nPrx3AZnYnhJq4oa8gdHPQxL
 3ltWrBHH7zPGs+XIU5Omm9HQ6hQFd64=
X-Proofpoint-GUID: G1EzeidxPX-iVUvsDIia_Vd_trGUSYrh
X-Authority-Info-Out: v=2.4 cv=a8KlZkSF c=1 sm=1 tr=0 ts=6b317d2f
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=x7bEGLp0ZPQA:10 a=F800Xm4j85IA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Lz8lNifEoAKVmCoaIBl5:22 a=zs9ObhwayD7W8QVrTWI6:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=v3ZZPjhaAAAA:8 a=T7tmho0YLtOYOlekcIwA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: G1EzeidxPX-iVUvsDIia_Vd_trGUSYrh
X-JNJ: AAAAAAABVhXVAMjxaaH4FvNlswk/BMMcoeBD8gqqNz1c2axNvF828Vvwv4yF3/Zsl3hlwp
 4xVLVgD243JsbS6xKYQvJ0Hn1PRXXqoiKvng04mAbxmUByvGxUbRk+EDkwLr9YQRmcumIk
 R28QJcNACYeErtZ8AeW6VHGiOe6ZeDRbGBPS+Cvu79LMEhJCEMEpouhdrzfwDlCY5e/Po6
 EjtuB5CGCu08M+FNJS+IGz6DMTTN74CD6Hn9XEr6msBxtkxiPtFSPrQod3eBNZXjN+9STo
 2bWiEFDar/sHzpJiFbDh2s6FF7mop83N0y2AqBYk6C+E2TLCvuZ8nP2CmoANYCoC5f5MVL
 QixaH49uxRQeihfg5IrtuBzepcs7CO6O0hv8r56ZoDi3rCBSEgNoY5Ak1lIlmT8yyLMXd1
 7IzEcsQb73kiDILJN/tGJUSazop7Nfus6YclKPTsezPXZzpn65qMOVHd+wR81W6NUlr615
 kliiQ9XbmU7zaqcCKuZjPHI4F8If0bFrGcVRWAfD6WaqTz3BnIjItXwtywbiAiY1D9K1jj
 sTvH2MCZqETZkRxV4cGxSlknOFzpzzyMA95dXz5RgW2Sxvp0QFPujoE3fbdvTNqKdrCTqB
 XCU6yUAB4Qk+Qx3t6ansBmREwy2Tk5EtyelOGYS7SbV9fl/NvgQu/0osI2FwDgOYqpOFRz
 MYgX1S1g8oRm7h8Mp/xTtrAO7/3RnIDnIM81TwitDRxdGs1BliVxSHJbu1oIWdn+Z4H1ep
 SadB5EzBynbsJ804BoDdcvnSamvaskiIimhpqmA/VcvpLgT8hSpJeLAOW1P9U9A1js3fzx
 L6CVUWGxwy372BysEhXMchKYrA9DHosrqMhWJVeAN9VKBpvDRuQwL0I927gOqgMDIfACx9
 P47VE/OAB1x2k52xmBmeGxPVB9j1tfxsD6AxYaQiKeIritFYmVifILUJS11gCcFhFrf92M
 TXc47l4RwJmhl96IWHZL6QvP5xExKexSMoWBj8b8vdUnnjXcxZHHHb/6ZMoCIOX2qgSizm
 O2i9F7Te+/pdkLi2smsvSGPob7twcAhxyQtoklJFXI1SSfI9GfhO6hpEEgbCQYEBpPEeA5
 J7xt/cDB8t5+WSvSc5HB1vbXdcdK9sHGKHtKyW+bGBSsy8/DlK0djymFolmFTINvIQFxOt
 PsUOwhhZ2e1Vw0318rHodBYeFV0RwC

Removing a card around power off or restart can hang or crash the system.

Patch 1 stops card detection before device_shutdown() takes any device
lock. It replaces v1 and follows Bart's review.

Patch 2 fixes a separate and older race that Bart pointed out: a host that
is unplugged while device_shutdown() is running.

Tested in QEMU only. Real hardware, SDIO and UHS-II were not tested. The
test scripts and the result of every VM run, including failed and invalid
ones, are at:
https://github.com/mr-cicikus/linux-mmc-lab

Changes since v1:
- Use one reboot notifier for all hosts instead of one per host (Bart)
- Don't start card detection on a host that is added after the notifier
  has run (Bart)
- Cancel the detect work on every call of __mmc_stop_host(), and protect
  the function with a mutex (Bart)
- Run the notifier after the one of the firmware loader, so that shutdown
  does not wait for firmware requested by a card driver
- Correct the changelog: the call to __mmc_stop_host() that is kept in
  mmc_bus_shutdown() is only a fallback for when another notifier ends the
  chain early. It can still deadlock then, as it does today.
- New patch 2 for the unplug case

v1: https://lore.kernel.org/r/20261227170911.424618-1-paris.oss@icloud.com

As with the patches, Claude Code (Claude Opus 5.6) was used to write the
tests, upon my supervision and direction.

Paris Sözbilir (2):
  mmc: core: Stop card detection before devices are shut down
  mmc: core: Don't shut down a card that is being removed

 drivers/mmc/core/bus.c  | 10 ++++++++++
 drivers/mmc/core/card.h |  1 +
 drivers/mmc/core/core.c | 38 +++++++++++++++++++++++++++++++-------
 drivers/mmc/core/core.h |  1 +
 drivers/mmc/core/host.c | 38 +++++++++++++++++++++++++++++++++++++-
 5 files changed, 80 insertions(+), 8 deletions(-)


base-commit: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3
-- 
2.98.0

