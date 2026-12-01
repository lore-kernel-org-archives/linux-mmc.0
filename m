Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141323;
	b=n+mVDUTn+gqkZo0zLqzNj7HyhAloz+F/89qc70dPRKCaThFh5Zmt7IdTeaKyXZ4BhaoR
	 dRVrMSFVtOzmdL4ITR2dvEBRNpfV2h2rqZpc88gKGNEc8J3lKz7KtJt95c+qvivuey/BP
	 KGGyE3rqc3Zu1G5mqJBLvHus0tyI6Hk2RSgT2ZYykzssZfNRc+OFQhaiqHtXzMh1naiT9
	 /QVss6RSOcq90Al+5CuE2LAccCNxca/vSER+NYRH7GQ0kYmrubOhbFpRyyMowvyf8LfNd
	 zFegL+17jifI8lQDlsg+WSuVZzLQO2KtdexeSwmBhflrMV2MPqNxrROfdyMbXQ0Kfag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n8yt7Ipzh1tnpuY1lqQn9n+QdqYu49s+xPUz94BqMuo=;
	b=sMKB/NBixM6TQTMMPudu8oT/HG2KkNdSCJC2pQPuONc53N76rMlLIRaFtyOhDkME2z2w
	 qpJy0WszkN6uwnihzdukbnctFhgLltCyzrDSgLKra0AsFWNsFsI/K8xNibkxA2sZBnGFF
	 vbIoOq/a/hH/WbdGXgwn4ngtll5jkjc04CIJ6WZOv3JD0XyZ9E37EpvelfC+mvIvhzt/y
	 YGyyxtxJ5WBV+PI3ZR8hMZmuxBVR4ReeJi3VbyOXYUmt5/wFLPqpsEIv0U+OV14oTEEKg
	 9i/rr3KpZ354zb+YcJWp6MgiOmE8L+zHisHnLwR+PdYNT+QnucyViMcgd+oZNUzvhUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmNnkogj;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B4F606A32A
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 16:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B4F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmNnkogj
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386cf1041cdso12039336eec.0
        for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 08:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141322; x=1796746122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8yt7Ipzh1tnpuY1lqQn9n+QdqYu49s+xPUz94BqMuo=;
        b=BmNnkogjYggqXw53c4MT6ugyv/M/8X4m8RVDUoeraZw6YNFWCPW4OZtSeIX6ggD2vs
         BHU2V4kT5ISj/5XaytiH5XfTsf+CKPcvmXngZJuuSAlz8oozvj01BP/rC19XWkOR+Hnz
         2UIPrFSbOY1ZpEB8gC3vU+DT/BWObQaub5DurIdMK3QN1fCRZ0peyk2pqcll4guD3Io4
         DoG4lzQekoxdNNNRz7tKu/lLukPr2tbGylmIfYbCrkPMZZFnvNX/Bmbpscf0rLzxjzAp
         pKzleEIsgOW1VrETlzJnl2NA3FDdK3YK+86Lrj44rLV1iQKG5bMZ1As1fO5rvcgCY0el
         WzBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141322; x=1796746122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n8yt7Ipzh1tnpuY1lqQn9n+QdqYu49s+xPUz94BqMuo=;
        b=OnYkpBZjYekPOc4IR1otsXSx3Ro3sQun/Pb2Y8XHpYo6AwlUWAGrgJyZbW5R0bpg3B
         itZrRTbAyoueJxc/3Fn6gyKfyuFY6OhEbT2Nd+Jt58N8hiWZVSXxUAtuuNXaDs1klBmj
         FlIkMFIvwwNIBznuMWYU+enERmdmqL/+zFOLBhyYDWDY/PXfIzBE+uqTaZuE7p2ff4UW
         xczfEVSLyKk9SeFwODTRKcEgDcNPt2YTJwHKRzQM+VnSJ5D3ZTrnFnwPdQYYgboduYm2
         9O5Mkh7Rn7U5u3HkrDKvkQbgK8QysyCrkjlkj4CxjZsRiCyb4JVzOW3PxZ7xES29UaE2
         E/uw==
X-Forwarded-Encrypted: i=1; AL+hErHA6+wvadHZk4IpB3O5zXq5buQTM/bf9Fx3kf8VE72IBQYcc1fdRsuNdI0gBEfAUJR7W9yu5WrcYIs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UTTJrDBrL0MG8kHbogv8HS17bJP0ntUw5tbF17+kHeAQr8f5x
	NAwrVDBkL9F+9YqeUIHt+ZkkgumyFUdd2V6RwlMo+LIw4yDCKJa1zEuS
X-Gm-Gg: AZFdTZdHoyg7kOtVU7Xbny8jbmDtUwyasjywXMKFa3Uh4+AWCzT/d0e6sTLQIJxNGar
	PWJfLFRpPOftTIOvSny7snjSvbX8wrsaVB2Vc/A3urgoFlIoRnnoTmIm21ZV/q+TaYm6OhDQXt3
	wjl9yYVbMnn96wJCG5okGzVOV2lw4YESfgruVh/7Q2lKbRAb0sQzRyo45d52j2WZ49mAtSo00TD
	iaCvqA4DCH1ya3h1uWXijy2JCp919M+h3KiS5mBes636vKkimJb/tG1iaIqxg6m/TmvViy4tfRl
	0pho7NcFKeAgE8M++lCXl5BCoTImM2aZh+XCak6XUMtIZaltH8LJAntknuwRME7EtjTsZHKedbg
	UINwvpu4XjgRVHGZtV3UiPs+Nla934hnRZ6rCKKz4Si/TgTv5/4eCZlswZtvaDo/WIphL0pDzTl
	zq0Is83Se5RUP0s4qQ1ofZqYc4IXr/R6E11ndCRAztIHvHlDhg/QFs06Jr1asLR8GGaGzUtXNtb
	kqzrbLZ77AzT8EcHnw+YkGAm3de3RRG9JYIb5GD6AZo10SoHJDV7CdacDx9nS6n7/aP4WH9L5xp
	eC6YAGQMRjrhwENUp2MztA578Mo=
X-Received: by 2002:a05:7300:1909:b0:383:f646:9feb with SMTP id 5a478bee46e88-3856c4b8304mr54531365eec.2.1796141321670;
        Tue, 01 Dec 2026 08:08:41 -0800 (PST)
Received: from debian.corp.tfbnw.net ([2620:10d:c090:500::4:aaae])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm45280743eec.4.2026.12.01.08.08.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:08:41 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 00/12] wifi: cw1200: add XRadio XR819 support
Date: Tue,  1 Dec 2026 16:07:13 +0000
Message-ID: <20261201160713.20869-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

On Tue, Dec 1, 2026 at 9:39 AM Arthur Heymans <arthur@aheymans.xyz> wrote:
> The vendor firmware is not redistributable, and it speaks a dialect of
> WSM that cw1200 does not: it reads bits 6-7 of the message ID as an
> interface number where cw1200 puts a link ID,

cw1200 only uses non-zero link IDs in AP mode. In station mode these
bits are 0, which is interface 0 for the vendor firmware.

[...]
> It is licensed MIT OR Apache-2.0 and builds the three files the driver
> requests, xr819/boot_xr819.bin, xr819/fw_xr819.bin and
> xr819/sdd_xr819.bin (this one is pure calibration data).

These are the names the vendor firmware already has in Armbian and
other distributions, so on those systems the driver loads the vendor
firmware, which then asserts on the first WSM_SWITCH_CHANNEL_REQ.
Could the open firmware use different names?

My series "[PATCH wireless-next 0/4] wifi: cw1200: add XRadio XR819
support" from Nov 2 handles that, and runs the vendor firmware in
station mode.

Thanks,
Pablo
