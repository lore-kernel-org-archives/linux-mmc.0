Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.76.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456579;
	b=lgiMAiJQ/N+7gvLsPM+cFOL1fVi6a/L+eFy5iQbqc4vYwI+0HKCHVl1BEll/0ilr65cv
	 mg/INenfpXRlLfLHJvIUR54fgwROTIRJFOtauVx9kru3EpAqKANPSVmr2tfTqlTeZaAf7
	 kPgwgX0EOSdQhVOP3/Z7E5w4TWjfeA60uuIgvlbV5t+0m0/XNPE1KtpuXroJ41tMSEQkA
	 4xNpprYgedBUOuo3z0ihPPy7gqcHoy+fjfZDQXconHPlT4iMbDHxT+h41zazF+jTSNQ1F
	 YcsDa7Kmb2jVzbIMaHsDcfEH6LK5/nlIdxL7Gpzju6F8ge7sH3z+B2newUwtLlxrpvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456579;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=GPEWTjr8YY0calWRzGb9iWPAghdhSP9xx6oQu9BcU7w=;
	b=tIujFKmmpwx6P3/9U0n+LjsFUNWXS8NLPercmX5j2N9LD0Km4j1djxh/gPATMpCBozJV
	 Q98eu2B7UmXJQQyY+d4sPCsG1E7MK7FZ0G+DedThtJxo46Ozoc9rxoFnn3lT2rN08dg0t
	 fdh4P0RQQyz8gTIvQ3lSC8S5x9tLTTwHRn2DfaNSJ/BpIeAyxbqwJW8LOrGsV7TULx4n/
	 vsIO4p40J2Um25g6ASuHW3/xQKxMZszxPQIWdmzc7D2roiUXiJOBoT7p0dTcK3q94diPq
	 v/5VtjeM0K22wa9zC4pGhjwWkHi3Yp4nvc4QnjulgCfQlDxHAPYUxcRX8r/Z0Wysffg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=tOv65Fe0;
	arc=none smtp.remote-ip=57.103.76.141
Received: from outbound.st.icloud.com (st-2006c-snip4-11.eps.apple.com [57.103.76.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B072606A31F
	for <linux-mmc@vger.kernel.org>; Mon, 28 Dec 2026 11:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B072606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=tOv65Fe0
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-4 (Postfix) with ESMTPS id E5490180027C;
	Mon, 28 Dec 2026 11:16:14 +0000 (UTC)
X-ICL-RepId: 01a2bc5d-834c-78bc-9c45-c025c7508b1f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798456578; x=1829992578; bh=GPEWTjr8YY0calWRzGb9iWPAghdhSP9xx6oQu9BcU7w=; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme; b=tOv65Fe0rh7Wk8YsUJa9GEC4nyKuSZGBs3HbyHAVTj1WfLFk6Izsfok27ClbQgeO1MzylETVRMo+uiYZ+PjfujlZlsAA05dmySlujZxtxhBz35LUjyDq8l5JMxuX20W45VDX7TWK8PizEPDNBXf3oLmoMn8RfQQwPiTT97g3olwylImdCRcdJmw9YNRhv2nakC7PLFPbkVd6v/N1Gf8+0TqFpJTU4zXUsJyrb9Ek5F+gBp1QPgdBFWIjGuuti8upT68CSCu3cGPlVrQQXc6fHTk77O0tb0zWhQFzywFDr+jcv6hnTMFAbdkRfyCWB0Bgn1FGVMfwut/JFE4Infc98g==
mail-alias-created-date: 1798386034529
Received: from localhost (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-4 (Postfix) with ESMTPSA id 079591800425;
	Mon, 28 Dec 2026 11:16:11 +0000 (UTC)
From: =?UTF-8?q?Paris=20S=C3=B6zbilir?= <paris.oss@icloud.com>
To: bvanassche@acm.org
Cc: ulfh@kernel.org,
	linux-mmc@vger.kernel.org,
	adrian.hunter@intel.com,
	michael@allwinnertech.com
Subject: Re: [PATCH v2 1/2] mmc: core: Stop card detection before devices are shut down
Date: Mon, 28 Dec 2026 14:15:56 +0300
Message-ID: <20261228111556.486549-1-paris.oss@icloud.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <b8f77bb0-81ed-4599-9af7-45d416d27c6f@acm.org>
References: <20261227210328.774104-1-paris.oss@icloud.com> <20261227210328.774104-2-paris.oss@icloud.com> <b8f77bb0-81ed-4599-9af7-45d416d27c6f@acm.org>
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
X-Proofpoint-GUID: fPaaO6xTneJbFWTxb66x7lIvQ0P47YiJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MyBTYWx0ZWRfXydC9QWX2Y/dC
 7ZkBl2g8Y/BiiMuqQis+MfonUUD2dkrg35CfBWCRWPpTaz1g2ZZQw11yP+PdfMvd9nUN1xoE2fA
 ASiJQ+hf+CPz7Alm9Ge+Bg7hiFphLGw=
X-Authority-Info-Out: v=2.4 cv=LMfz05W9 c=1 sm=1 tr=0 ts=6b3244ff
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=x7bEGLp0ZPQA:10 a=F800Xm4j85IA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=EYaFdmsEC1CjpenOt5ir:22 a=DQNyVv6Damu5ko3fWwIu:22
 a=VwQbUJbxAAAA:8 a=v3ZZPjhaAAAA:8 a=CTErWJ0uu5yLDabzcxEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: fPaaO6xTneJbFWTxb66x7lIvQ0P47YiJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MyBTYWx0ZWRfXwKgp34FicVjv
 nE/+mC3wJxvHlXxRJ44kmPX0IOuSt19baZP8fEvEfUMBqZGQj2EPxZhFXe1PBHhQ+mFP1Z7KKju
 kCpxQxGoyWyhAseWEzojw5AuMIZsaxvo+P2kYVS0Bsfev7D/KiuCUOCVGwSHIAHKAfKoKA9+pXe
 BxKbB0XGbT+zTlqi/KJIPa4/DzvedR/HgR8v4a6Uj433imaZX1xhB29mx7mRw4eKxrfwYtsJldG
 pl7HpS1Ce/xebllSU8q0lIVUa4LS1m+N29SC65pwU9CyYyyUKGYMdRMRwLjVn8zT4Awme2/tgmE
 SBkpeu5XdNJjQNxz+dQ/f/oTzvY988s3zEH846z9xwRf32AEroWp3RUx234Xq4=
X-JNJ: AAAAAAABtslct2Xh6FsO5EgFoTVWYd7+b/GIjNaCKJgsCXWFH8xXRDdFuV4AqoW07qJsTf
 5MyO6DxBnTx/BFopvzgkCOJkqRFMNsqJ/OFtZig1V59INoFgwREoTLUQQtlTEvPk7LAXO+
 qkqQRdUgHbwakTPgnU9kwBy7Bfjk6ZPbLXviXSxOq269Aq+2ArFSl0C2BgQpDDzhIfjHGC
 jtPgI2L6YUXMQCDtcqyVS8OL+5yeWr7a8vQ8gyyRsBmVQ9S2nPYIXcLCCusq8gSdLfeYXm
 DbQJ5QJ1lGDf5zkcbtixIj0h/vxk/pMzmfIzw2rOqHF9yc4NiIfwe0rvLqFvUzeAkqEGbH
 Kr/ueqfJBuFXidsQt//GAzOBBhRGjAB9USmp9xc2GY5+665NDTk8Xap50Rt0E6caq7KOIr
 n3X8LQVMC8zs5JZjeHWcUwwbFPMhh+e4NQru5Fb8CoHwbin/1QWkxHghCuSh32/LDpAqJf
 2IMLx/Vou8XlJ8t3EfrJxLcIUqU2aNCWGEOtpnR4uYVgFH3imv7zOaSD+Pn4vEceYe5i/Y
 1RQ9TIb1fPqofkj3+N0OOhzxTY8kSIHtxtyYfnt6up8AhzUlsM4oMDfHQRNVuipIzAshPe
 JIrkLeyq7DfrHSyVWTUBHQzHMgJD9CkOpwJmzDgjFHc/CLrEXwLHRDb7XV0noENqy9pmOk
 8fXgDEHhtQc0xd2OF2jPCsQLVCiHTRxglY86xLPL/Xg6xXX4oJ8I9xZ/+kan5QU9GGXIuC
 tHirmp6lzC+h+W0Y4tUsNIbfY5f9ll0TYyv+BomaKH9Ngx8aH5OWFQeSdk1GQ8wyqzF14b
 VFdsxR3H9yQrT5BcB+cWbazSzsQzOZ/UMiGgg5HjcdKmKgdommJlzsLU+Q1vVcUZSxDGtB
 OsIbYJFkASDCoQJdgz1ceNbeB/Sa0FvZjxGkohosk1fv6K4ye1ky9Bh6LzjKPt6DL/ha2H
 5g+353RU6tSG289J9/rdS1TEokOmyJcz1BWUNmv3dFHMTRrS1B+EWlgzBrk0PZaDIuYI96
 eqNSMDpoX6ykD2fc2FnoFg8NwGofyofoPzY/u5uNUA8wJBMqUMUe4u55CnTW5ztnPLLqtF
 1ZD0SIoCz9NvB1L6udcL1m78RkLruM1Dtu6bBgZ0d6MOnn4FlM9nI2nBjJ4PrLm1FQfGRZ
 BcObaaMkMGCu06c4zfJHQ7XfYSGsrOhsIUf/iQNdSkN9bKnYpT4HzxJ4npmVyR+uHPeKF1
 f0tQZIPotmgBtvshBaJ/grEQiwhTQSWKYSgokqBrKSjhGWn3JO9DxhmAvcrTk0qLQsQA4Q
 KUXTQRoFZ9lLLW2reTs6Ll9g==

On Sun, Dec 27, 2026 at 21:21:48 +0000, Bart Van Assche wrote:
> There is still a race window here if mmc_host_reboot_notify() runs
> after mmc_start_host() drops mmc_detect_lock and while mmc_power_up()
> is sleeping:

Thank you for the heads-up. I have since improved my QEMU test setup. It
can now vary the timing of two racing code paths in steps of less than a
microsecond, and it can pause the kernel at a chosen statement and remove
the card right there.

With that I can reproduce the race you describe. When I raced
mmc_start_host() against the notifier on v2, without the power up delay,
the card detect interrupt stayed enabled in 37,994 of 60,000 tries. I did
not see mmc_rescan() get past its rescan_disable check afterwards.

v3 does what you suggested. mmc_start_host() keeps the first check and
checks again after mmc_power_up(). The second check, clearing
rescan_disable, requesting the interrupt and queueing the detect work
share one mmc_detect_lock section. If shutdown came first, the slot is
powered off again. mmc_rescan() reads rescan_disable under the same lock.
The interrupt was not left enabled in 80,000 tries of the same race.

mmc_spi also requests the interrupt itself after mmc_add_host(), so there
it can still stay enabled. The patch I sent separately [1] removes that.

I am really grateful for the time and thought you have put into this. The
single notifier, the flag for late hosts and now this check all came from
you. You saw where this fix had to go well before I did, and I have
learned a lot from your reviews.

[1] https://lore.kernel.org/r/20261227155922.353107-1-paris.oss@icloud.com

Thanks,
Paris
