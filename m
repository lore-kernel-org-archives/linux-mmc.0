Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270425;
	b=S0yiHfwJdInJenu0HZuQSns9ZlLhuXMrCrFjvjnWIFlWlKIhVgwyu89QHoG6S8BskOLA
	 zmt5dT1pS66K8tUbsIaFqtN++HQEnksFJu7s4f8tytzFqG1I2elxDSFVHFs1MXCHuH8H4
	 qBjFnNl+ibxwO0hAXXVdBXZ0x+D2HHFWLu0Wx98Ulfnl7jfcjETyPb4jFQHUGATflyS+b
	 WkM4AaEGcChZFrWZQEakfBiDcxUkbC2ScvUE2+m+/yPiC/iXDXqzvcSxQ/7mEEuvfxzYZ
	 B6mAxlryt3pKusynKGTupDwlzcV/jd184H5mfYLQMBCpSStreCOjCPqF3XSIWC8Px+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270425;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=EUJBbqP27i0lWxgNy21MKG5J5b2MTNucOpcXbT6GPN8=;
	b=BoS2ikBE2YKKe+Pgg5vbj8ft/BV3Cl/K7XwDGOdPSwiJ0AbOAdtajDMWDD2GSL5WpLq3
	 VV8MgthozF26AGR0kgWQBHxtSGLqAUQDdXb60IyEg6FeHCW2Daa3zPqlVAxNciqAeCxld
	 4GxdzyF3ax+Q+7OYzKdPgEi8A6KSEnuwMMqHpopMlxzhEYGogUMokzVbCvqr1CdMn0F5H
	 NoBhguilE7FwafDhn0u+Y1QL2o0XazQNteLTJmQS82J1xL/auKZhqPR8pfywGEtvnsA79
	 QQs7r7vXLL2JloPvKhoZnKEBwk2WMXdkQ3qEE1mS2u37qESgNb4ZDePc6BzJKnGqmRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72919606A32C;
	Thu,  3 Dec 2026 04:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72919606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowADn9JVS6RBr++tFAg--.30316S2;
	Thu, 03 Dec 2026 12:00:19 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Asutosh Das <quic_asutoshd@quicinc.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mmc: cqhci: keep CQE enabled if halt times out
Date: Thu,  3 Dec 2026 12:00:17 +0800
Message-ID: <20261203040017.70372-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <87ef634f-de1e-4a79-a9fd-977d62d85ead@intel.com>
References: <20260623140401.80963-1-pengpeng@iscas.ac.cn> <87ef634f-de1e-4a79-a9fd-977d62d85ead@intel.com>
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
X-CM-TRANSID:rQCowADn9JVS6RBr++tFAg--.30316S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYV7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE14v26r4j6F4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v
	4I1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2AFwI0_JF0_Jw1l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2
	zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr
	1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYx
	BIdaVFxhVjvjDU0xZFpf9x0JUD-B_UUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Adrian,

I don't have an I/O failure that the existing recovery path failed to
handle. I inferred a problem from the halt timeout in cqhci_off(),
but the queue is expected to be idle there; seeing the timeout in
the code doesn't establish that preserving the enabled state is the
right recovery action. Please drop the RFC.

Thanks,
Pengpeng

