Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798251658;
	b=gEdC+njX83Aq94Gz4jKQAmRHs0oSYEmNuN8XiOblfAXkSHmModGTdjGbIaiFL5YSXseA
	 47ZArolnIAQ9HTOcYbQLScjoDFcdFNGS2oQQZVF/r+wimxUn7wcsvDg/WLYKoEUz/bxrl
	 gu5xRbPwSdPbi1dzEWtqz6APF60JRXZdmaI68RGeCkLw+SxAVrb6eHGguQO+H+7BbsOod
	 DdLtVfy6E0bQRA5Ha7VIHNua0Y0uYJ3gcZlJ3EVQo0WWlADCNdQdnXJKlUrEViNQ+vWnJ
	 flFjkncxK+1K6aDE4qUdOOe6kL+DFdILlUgdC1S5Vo1mGMYyuhcD5wbzKAhmUD18t/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798251658;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=ua1sB4fUaqQcQuGsZy4rsh9h6G8oHlR3SBt1fmrwuGs=;
	b=mEjq/eZ4doZD2gWsL2k91sytPzOC+KGPqdKPj4WKbNld4KvLfNoROg+tQDaQMdjk8Qtu
	 wSFuy8jou5TGOlkw63XiA1ltXEYZXq9zB+MncWhY+wqejrBSkQsDNAj8356+Eh7YPyVVn
	 vw3P7rN9bctriLc4WLRQwRVc9xNK9InWFPcH+DEYF5rHQiQ6Em73TYXxwukDZRMMKcuKW
	 4kz9m/S4lCClhLORbmbFiYBcHZYtwnpRB+g5vCUUoaGVhKPsJpx+tIVXZESd7enY9RapD
	 g9ZPv27O31IIwCH3H3WF14hoDX5xCNPToTzaSXVhbkmYtWnoIWxTVrYSpW4G3lckcrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucidmail.xyz;
	spf=pass smtp.mailfrom=lucidmail.xyz;
	dkim=pass header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=ZbdXO70p;
	arc=none smtp.remote-ip=78.46.175.68
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7ED606A31A;
	Sat, 26 Dec 2026 02:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A7ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=ZbdXO70p
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 72A1F178017;
	Sat, 26 Dec 2026 03:20:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798251655; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=ua1sB4fUaqQcQuGsZy4rsh9h6G8oHlR3SBt1fmrwuGs=;
	b=ZbdXO70pYa73iM/mZ4WPJy1zC6rWILxmy9n4dWmsiZ4fX1QwdFD6JFGOiIyR0o9yYMy/X0
	qBBMVRQC/1sHkbO40FXyHTffa0dSghtm2+xLC4b4BIhgQnL91jjsDN5WA6xEapirphZsoU
	hEwnkHE9IhE+t/rFxzUEXbluhKQNcy6iqaNss4OVcweFrVW9x6nQ9W6EAy5JuTHw1dldWW
	zwsviDEB26NIhfW2yS3PfqiUKmZSO/ZURjYerH+uUi3Sr8xJ2YzwA2SkkvuI0PTVD+XBX3
	yn5T8IKrL3TzQqULbtO0ORvec0BpzIQQhPcY0U5H2Q7wM8BncHIHiZ+apP3dng==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Marc Taylor <marctaylor700@gmail.com>
Subject: Re: [PATCH] mmc: pwrseq_simple: Fall back to GPIOs when no reset controller can be made
Date: Sat, 26 Dec 2026 03:20:52 +0100
Message-ID: <20261226022052.451969-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226014629.440806-1-leow149@lucidmail.xyz>
References: <20261226014629.440806-1-leow149@lucidmail.xyz>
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
X-Last-TLS-Session-Version: TLSv1.3

Hi Ulf,

please drop this patch. The problem is already fixed in the reset core by
commit 586a87701101 ("reset: core: honour optional resets when the GPIO
fallback returns -ENOENT"), which is in v7.4. I missed that when I moved my
older patch to linux-next. Thanks to the Sashiko review for spotting it.

Sorry for the noise.

Leonard
