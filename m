Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.79.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457290;
	b=Z0vc2zNB7Zc3zBhBSXxnue9I+MITlFGqif0NW5Oa0bogb2WfMZK2rKgqyRL+5qy+KizV
	 t79ks3u2pbhQ3ZiZrwq6wxvx9W5xmKIdpbZ872OUO+RLaloUJErbPNSlt64DyGagkw0W/
	 Vi4/l2zxRgQSpfymDMOx/WS4bK2uq3KA0BoyLwRtn/CKgKi5g/D6pIITypb/pJWtueUt9
	 ZtWl0BIOpBG2tzQ2fFimJl/zCdwf4iPhZ9HxNVZnEJVDvrNJxSzgXZ1i3y5iTL8La94LX
	 iw+D/E8u2tKc+wlRYWOr0V9fxx4LAIlMmqY0yk2TPZWuclsqtwsjfqX3Syi3Z6HK01w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457290;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=ziZsTvdn+ufA1gGfXzQLbUigPKUi6hjjTuz4APkNOpM=;
	b=gDeIXnqk+KdwdX16LbM6r1V2wzIX37TU0W00XcBEIOSWVfbFTfNK3FtpCkZTAMFJvofM
	 6XVJxVH6EMsyk+uhgkSIem27hfV9rnLVQWuG9Y6+coRD3y9h7zHaDhW/JsIEDcBv8KOQz
	 T51I5Ok+K0QMtKiAUA7Mn5Qa4MJcXYu9TLpzPhhCs37f+IVeIzC5nK9RnW272C63wvUe8
	 fXBiwwzJkq3f6vWkNO1mk4K7wltekc5XKrl7rzzQcxGWqo/n2r6vlbhxra44qAcFzH+r9
	 zUsW+ySpgI47yocBoFtLaG4j96Bqq8SvnLxXsd+N59uyMJjljmxML6A4oF5Q9BE3FWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=VEvlKKOw;
	arc=none smtp.remote-ip=57.103.79.116
Received: from outbound.st.icloud.com (st-2005j-snip4-3.eps.apple.com [57.103.79.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C789606A31F
	for <linux-mmc@vger.kernel.org>; Mon, 28 Dec 2026 11:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C789606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=VEvlKKOw
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-4 (Postfix) with ESMTPS id 40625180027C;
	Mon, 28 Dec 2026 11:28:07 +0000 (UTC)
X-ICL-RepId: 01a2bc68-6220-749c-b5ea-77ebf006794c
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798457289; x=1829993289; bh=ziZsTvdn+ufA1gGfXzQLbUigPKUi6hjjTuz4APkNOpM=; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme; b=VEvlKKOwnidtWOkXZUiFQ6cve0HzPpYzqs6LxZCW/bEpmbSmYWLMp4e8zFn/0kEn8rJShGnbVEY/iqE1/I/+RK061IkVIWsKCFKz5lk/DHzNN2Y5UKWKdzorPy6CdnFCUl6xRHwdZUq2PG+q4xOnai9j+MmupY1sOfUMumOEWJJQA1GP6RIUW78RlektJXe4n1oSQJ9a9Xr8z5s/S9KJL9c788GVH9Us/YhwjuytKmaIYyEV5im6+/ii+G/eFITIwJ6bXjktcvOprIyMgpW5AOE6eas2vDDuPf7w9kBcWXW0udrhxpMVbeZjkyCN4USaPlswi5nccJqe6zVyFq2RfQ==
mail-alias-created-date: 1798386034529
Received: from localhost (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-4 (Postfix) with ESMTPSA id 0DF4B18000AD;
	Mon, 28 Dec 2026 11:28:04 +0000 (UTC)
From: =?UTF-8?q?Paris=20S=C3=B6zbilir?= <paris.oss@icloud.com>
To: ulfh@kernel.org
Cc: linux-mmc@vger.kernel.org,
	bvanassche@acm.org,
	adrian.hunter@intel.com,
	o.rempel@pengutronix.de,
	michael@allwinnertech.com
Subject: [PATCH v3 3/3] mmc: core: Don't shut down a card that is being removed
Date: Mon, 28 Dec 2026 14:27:31 +0300
Message-ID: <20261228112731.489460-4-paris.oss@icloud.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228112731.489460-1-paris.oss@icloud.com>
References: <20261228112731.489460-1-paris.oss@icloud.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0NCBTYWx0ZWRfX3VFVgrOh5jbJ
 lA3vDQLRoenPXtFJTPqui3teDVpiFp6+5RweiXnWr3GrPErURWF8xb+Z/7L5cqKPTyyPoWnqlPL
 9x/FNUyyZF3icH+Hv74hvboUgR++eqfmOPtU1jmxJYE1pPUrMbdkQnCOT9TPAfBjddmHJd36ftf
 LT0HQTsOrC7ny1fvtlezKPfYvIpfCEUeJf7TE6kWFw6u4pntUscNuy1syxKF1kXOhOTQgtBk1y5
 GXZQRLt42quB0o3nAzrXerUtfk02Mh3H7izc3kYqtqwbyraLegSWn/taen43qq+ydlPV4Tct/om
 NqI4uBMfTLqGaJRQaHHHun5trLYj1KjsfJAhw/IKsR/dear++po45Fl120ydiY=
X-Proofpoint-GUID: OUZHST7hbdujD6hh_c5zQHOmL48orlYX
X-Proofpoint-ORIG-GUID: OUZHST7hbdujD6hh_c5zQHOmL48orlYX
X-Authority-Info-Out: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b3247c7
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=PzO6kgHvDVgH5d8B:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=x7bEGLp0ZPQA:10 a=F800Xm4j85IA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=HxOO8S7qDNDRVQTpMkN7:22 a=0OSefl1wAvM1iDVUJ7Ah:22
 a=VwQbUJbxAAAA:8 a=N54-gffFAAAA:8 a=v3ZZPjhaAAAA:8 a=FKtZ5EiqNRbtW-p1u2cA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0NCBTYWx0ZWRfX4iOccbvebhAN
 fszUGaRbTNjA45KysFcd8xKAcC/yBFpgk3YAjHT0ACQJhieK4u607afSwWr0uJCWiJ6ze8p1kuf
 CuEhsowfD7Vkx1Yw/6MfynXN5KGRgHs=
X-JNJ: AAAAAAABWObq0TqKs+30ZbUyU2cL2w00TNeIh+ZwBHcq468cUdrX7wDgGQyJi63NTOb3OY
 QNT4MNEeI4EJRQ1t+51I/Q/dhybogWDDAbPznuFOYmnl8m01XemD22/BFx/rhhJV6+CJGj
 r2KpkFiNHbeEa4hqeyNjTTN+NYH9RzOikGWIo/cJB1eRz4GrSabFlCOWlvCbdc6MjM7CNT
 wYm7cUvZH5091dblBL/7rCfjPkDj69rNuMmIwFxHyIk187nafy+lehBsuY3X7QmFabxANm
 tfn472HZLoCtraClJB+oYW8akUY3t643iEhxhcqixUG3EhcfAQlT6F/RahL2RagYu/qFS4
 FYI0oCcGu9yXsPsr9ssZAaxRV3qjqTABi7rvizc4g1WBC6CRYY/wwmwibqXtl+qnStXhta
 +QwlJlYKU1rPOevF2n+PBAiKKdeF2zCkn6TRQ2/dNZ7/WuyQyN0ousMKu5IJeVyLhDEuUq
 HsjjTDBaV6iIKmi6ERndqinHBc+EjnE3j8GxrU2k6q07usZ4iONlZbT4EUcffym6HTsBgw
 opTNXC/NsC4PnqmqfTgA7Q7v+uKmApyqqiOeMAFIsz7KxZ8/TRzihMnZassALFCeiNt3uG
 cKs5BgMDaa3JSl77rSQjlL8WBu/LPe5s2puB8lkdq9y4NbcR+q+k4ceJem6Zxzzkib6SA2
 L4NYsYCVTmdlFpDwbHzqnI8tV84aDDLLssvdsHRRc7DvEWOoORRvAyRawNizgAmITMv5zY
 q+m9RvWJ0ICyumk/CVlgvKCKWtj5AY1NnWxc6sM8Q6HkCaGktM1Ndda/qKTLLUUIqQuDVZ
 TeX1VKao+SoBkXX9XpQj/gEBE6ULPGQFFfUExzJrURL1RV4TLA==

When a host is removed during device_shutdown(), for example because it is
unplugged, device_del() drops the device lock of the card before it takes
the card off the list that device_shutdown() walks. device_shutdown() can
then still pick the card and call mmc_bus_shutdown(), while the other task
goes on to clear host->card and host->bus_ops. mmc_bus_shutdown() or the
->shutdown() callback of the bus then dereferences a NULL pointer.

Mark the card under its device lock before calling device_del(), and let
mmc_bus_shutdown(), which runs with the same lock held, skip a marked
card. The removal takes care of such a card. If mmc_bus_shutdown() gets
the lock first, the removal waits until it is done.

Use a separate field for the mark. card->state is also changed under the
host claim, without the device lock, so updates could get lost there.

Tested in QEMU only. No failure was seen without changes to the timing.
With shutdown paused at one statement after another while the host driver
was unbound, 2 of 65 shutdowns oopsed before (sdhci-pci only). With this
series, none of 76 with sdhci-pci and 78 with mmc_spi did.

Claude (Opus 5.6) was used to analyse the problem and to write the patch,
the tests and this changelog.

Fixes: 6b086bde7124 ("mmc: core: Extend shutdown sequence to handle bus operations")
Reported-by: Bart Van Assche <bvanassche@acm.org>
Closes: https://lore.kernel.org/r/66213853-5959-4a5d-bb34-1646381f58b7@acm.org
Signed-off-by: Paris Sözbilir <paris.oss@icloud.com>
---
 drivers/mmc/core/bus.c   | 9 +++++++++
 include/linux/mmc/card.h | 1 +
 2 files changed, 10 insertions(+)

diff --git a/drivers/mmc/core/bus.c b/drivers/mmc/core/bus.c
index cc2bea658..6a7252ee3 100644
--- a/drivers/mmc/core/bus.c
+++ b/drivers/mmc/core/bus.c
@@ -147,6 +147,10 @@ static void mmc_bus_shutdown(struct device *dev)
 	struct mmc_host *host = card->host;
 	int ret;
 
+	/* mmc_remove_card() got here first, the host may drop the card anytime */
+	if (card->removing)
+		return;
+
 	if (dev->driver && drv->shutdown)
 		drv->shutdown(card);
 
@@ -417,6 +421,11 @@ void mmc_remove_card(struct mmc_card *card)
 			pr_info("%s: card %04x removed\n",
 				mmc_hostname(card->host), card->rca);
 		}
+
+		/* Keep mmc_bus_shutdown() away from a card that is going away */
+		device_lock(&card->dev);
+		card->removing = true;
+		device_unlock(&card->dev);
 		device_del(&card->dev);
 	}
 	of_node_put(card->dev.of_node);
diff --git a/include/linux/mmc/card.h b/include/linux/mmc/card.h
index aa69a99bf..8c9822ff5 100644
--- a/include/linux/mmc/card.h
+++ b/include/linux/mmc/card.h
@@ -334,6 +334,7 @@ struct mmc_card {
 
 	bool			written_flag;	/* Indicates eMMC has been written since power on */
 	bool			reenable_cmdq;	/* Re-enable Command Queue */
+	bool			removing;	/* Being removed, protected by the device lock */
 
 	unsigned int		erase_size;	/* erase size in sectors */
  	unsigned int		erase_shift;	/* if erase unit is power 2 */
-- 
2.98.0

