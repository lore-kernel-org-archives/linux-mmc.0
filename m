Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830794;
	b=4BUYv364PZziW3dK4IG2CsFR7j+CAne+Ti707NwrY5uf5UsTYTx7QxrpekLraswPEU/K
	 +57SOuAE4VjU398npdGQcjhdWw4FGk3hCEeEV1dXZPds+QEvl297Bge2BhCwrf9UnVDcp
	 33Kv38eOCm+MlERi23gTsUZ6fNGBtmb/VSaNn9xzCd+wikUhBFUTeZzqOg9FOpyffsnfb
	 0J/DXKXDnBZL4Cm93mXXd/3JbUm6abq4/rY4HDrBDkev/ct5KmPe6dirOZZ1MqVZtBzF6
	 cBI1s/qdhpNXnDaqFxLfMDUaabxC/Tffs5z/dBIN70ijQxNB+/Q1GY+PnP5BuF9V7GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830794;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yA4C6mauRRGVdrDQv5A1TtYNtQBXZ/zX1+Qo/CexvfA=;
	b=3a55WNqwfszfPFfPOm/Bzsl9CRYn5sO31tADWjrq+0VXWUg3TUyWj+glrPiJom81eueD
	 VldHcNUmwN2LeI028VagYLVWD1DSn8/GLHmoXYwbwhAGvEDpDb1KhoJinf1yA0m+jDUvy
	 ZzJoKiRgQjHCcSb3N0CKN/6Hn5ReTFcLy+1N3NvoiAnZdRWeVJffTFXCDg12BsAlpaL3M
	 /RLDmR0ufN5QjBPkWrhPHws5vsj3hib+oJcvyvLFBwpA5sZY+R312SmpR0lFDCKAkNUrQ
	 ZSxbv2GLRVi+82v1jGH5jrlNmmw/0k4I1BZA8hRd/4O7/n1sMmNUZ9nyTKWuiFm/93w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LrDb3mIk;
	arc=none smtp.remote-ip=91.218.175.139
Received: from mta0.migadu.com (out-139.mta0.migadu.com [91.218.175.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D56606A32D
	for <linux-mmc@vger.kernel.org>; Wed,  9 Dec 2026 15:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D56606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LrDb3mIk
X-Envelope-To: linux-mmc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BMxhmK1uVIStgMeTY95jSCzxtjAv5ea+JAolfgouJDI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796830791; v=1; x=1797435591;
 b=LrDb3mIkv4d8imE2QkNvOJ4JuRL6lERV4+zLnZR5gh/8+MgcHPbRnDH9Pkp/QwH2Ea31OYvQ
 NYwnkh7aYJCJuPkqZmfmtP/HvIACWKqVYxIbiyBhAMNd89XgyyRO1x6oVmfUAbQf+bnrreFhKCT
 KmxaLHIGcVpVM0gq03fmJHPA=
X-Envelope-To: linux-mmc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f777a465eb458eb9;
	Wed, 09 Dec 2026 15:39:50 +0000
X-Mizu-Trace-ID: f777a465eb458eb9
X-Migadu-Flow: FLOW_OUT
Date: Wed, 09 Dec 2026 16:39:45 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>, pkshih@realtek.com
CC: linux-wireless@vger.kernel.org, ulfh@kernel.org, linux-mmc@vger.kernel.org,
 rtl8821cerfe2@gmail.com, christianshewitt@gmail.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_v2_00/10=5D_wifi=3A_rtw88=3A_?=
 =?US-ASCII?Q?add_RTL8189E_/_SmartChip_S9082C_SDIO_support?=
In-Reply-To: <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
References: <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
Message-ID: <3D809512-347D-4270-8C72-D3155AC6D13B@linux.dev>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Alex,

On December 9, 2026 1:47:19 PM GMT+01:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[...]

>- Notes / limitations:
>  - RTW_CHIP_TYPE_8189E is restricted to NL80211_IFTYPE_STATION until
>    AP/IBSS beaconing is validated on hardware.

One question regarding this part: is AP mode not tested as you want to
keep it out of the scope of this series or is it just not tested. Either
way I will look into this v2 probably tomorrow as I have bunch of other
patches piled up before this series (they piled up as I was absent for few
days for some health issues).

Best regards,
Luka Gejak
