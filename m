Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268175;
	b=r6tWCwq7hTa0+M27jjugaxmn4KLXrzTnTAeRbBWW9gHG3bBe9VoRelmJU3c1FdUoZs6m
	 uh3U6gJU4R9pGpk4xvLH8zvPkTsLiY4wXu59FFRJe6kYFsY7n+BpDWmbS80S0Fu/PtTvo
	 l5J3NOSYy+jfQ17iedCCY5YXQ0aWTC6xoQVLJSssqqdiY3JkIZZFirDIxJUofp/sBW0N8
	 pTL4JpenpS/mPmS5yFeObnUl6pfP2+mFrZll436WCy0YkXXajiLHHQ0HoG4VzXE9U0HCj
	 U2Px16SzGvP7TizlksGmKq95Ts16cadGpo3xCBptAs7TcNEymJLRvUH/Fg/VMJ5S+FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268175;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=amakaIiFqnoTha7rAvunSmWMHrKohcHxvn4U8xc4+58=;
	b=dsaWAGwcf1Wy20gXhS5Uo+1ODnrJs4sad4UCA1ytQx3Hqf3LJK30X3ASSfZe6Et5UyLO
	 VdN6TsC266XV07MC8wZL/CJ3Xtaa9/46M0JN7+rfhl0SLFqj4xvtbMwQkaf1/1gpu8TtL
	 +i1d7k2sHRndeuJI5aER+RLAkdCnkI4pbbUeWURCD1W9M1JqzDcuChJCkLO55AfHX1tTJ
	 sd29yivJw2pvMbecsujrykIiJs0vJ0sol2CSu1JdAOOEq6HXuLsZMK2ZPQ832GTxg7Moy
	 qtQVHxNHDUuDbOn9QozbvpJpt++JT386wRASK0q7brBaJb92YmKxDsZsWi7eYCWQ1QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9211606A322;
	Thu,  3 Dec 2026 03:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9211606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAC3xpeH4BBrXnNFAg--.18009S2;
	Thu, 03 Dec 2026 11:22:48 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Chaotian Jing <chaotian.jing@mediatek.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] mmc: mtk-sd: report DMA stop timeouts as data errors
Date: Thu,  3 Dec 2026 11:22:46 +0800
Message-ID: <20261203032246.52670-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAPx+jO_6jWt2YAjzHnD56_LX5mAFkxwOiUy4Ka+BRG9WX2M0PQ@mail.gmail.com>
References: <20260625003525.22594-1-pengpeng@iscas.ac.cn> <CAPx+jO_6jWt2YAjzHnD56_LX5mAFkxwOiUy4Ka+BRG9WX2M0PQ@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:rQCowAC3xpeH4BBrXnNFAg--.18009S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYd7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE14v26r4j6F4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v
	4I1lFIxGxcIEc7CjxVA2Y2ka0xkIwI1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2
	AFwI0_Jw0_GFyl4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC2
	0s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMI
	IF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI
	42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z2
	80aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUD-B_UUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Ulf,

> Did you verify this on HW?

I don't have a hardware result for this change. I was looking at the
DMA-stop poll in the data completion path. A timeout there doesn't by
itself establish whether the transfer failed or which completion and
recovery sequence the controller requires. I'll leave the patch on
hold for the MediaTek maintainers rather than infer a data error from
the poll alone.

Thanks,
Pengpeng

