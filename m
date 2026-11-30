Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055331;
	b=XCxyJhC2VH/UetiHuousBadiP9QEAoZ+iLsuJ7VIVm/luqwVHE2gcsaZAQ39zFbDYeSj
	 OqfJ5RGjNASGD/LRXDPyUExQ1eAnLCUnrAteiTSBwKjcDlPGywLuqn5LKLudhVQp68ovu
	 1LwKK/JRav6MvYb+BMIin2wz6lsWQzTeHRIndOB1PHqxw0Gx3IquoYx0kh7g/iiFLSL5Y
	 M+kwOVQYA06m2H/OHT+Iu4tFj4L5a1s9u7SPB7dOJfn6gzbfdZIK/fx7PUFttfLdRQhr8
	 wna2BzwowIkpxeQT354HvBQy0IXmtLaOcb/ALakJ/d35oYs6GyEuKI4arTiMLjEhVAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eeBYyxU1kOKZfH1qLz5DXizfSRdaMhVIvOERLmYDGJ8=;
	b=3K4Y3cqiyVLhc8kQuK+jG/7QGoSULEYsk+T8UjZi0cm7hFCtOf61uksWagaa+yA/ATpG
	 8706yVwrt+9y91gvHntEbAaYfTtLX2h7yuYFm9tYyuPP3g9RLYhHoyV4CSJAY2qRxo5X2
	 7Xb5uj9oILzcLF6fZcdvS8N0xVU0Yz+WR0wufibirP8ktK9veN2p6wrj6sS2eGykquA2/
	 90qteaQWEAM/hZ1xcStMKTeP/HUPqULnH+Wf71oN1XzZuButcLhKsGw/SJGh8rJdz9y7d
	 VkScjqhVfFF5sSo3HMKGV+XOg1VioA3EUlMLNaqrPzoipVNeLPubfLRGJbOiC/+oBpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AlvVUahl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cLRGsFay;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A26606A688
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A26606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AlvVUahl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cLRGsFay
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFkFhw2837481
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eeBYyxU1kOKZfH1qLz5DXizfSRdaMhVIvOERLmYDGJ8=; b=AlvVUahlTfuwK7mx
	Y5wKWIQFPbRKMM+wdvcpWdj4K5VhI72DxyCepiPhdF4awcrtsDHa+JsL89qBvcL6
	wYs1pY+EcHGPHv1C/g8ERFgXrDFAbk+OIgTNql8dEMohhq8karMpvKUQSiiMXSao
	35PJY/ANzcmpHx4jnJS75MK0k0fs25GHljjEC29FpD3o3CO0Jngn6KsnK96QSowx
	PWQv55lnaB4RZOb4MIt6M4ufEfR2hV28tMrn8t3R84MUmpcdTVX0sZARq43MVLDQ
	Mc061JYPAQTicRX7iTT+OlkoowbHfocJJqaUki2aMPHjcs0TIqH+yaZJzBzIza1r
	rR8nQQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477j964-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:29 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cde00369ef5so6459397a12.3
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 08:15:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055328; cv=none;
        d=google.com; s=arc-20260327;
        b=npTZQWPLepZFKP4paaE4PTkfsXfeB0+qng4Yycs1NUkXffBHbq1Sj2qLMlg8u1vX74
         XwR4Ufwi+TYkfcnTu7fHiLFzzWC/OyBUMBc5UR/I14DNlO84XtymxY8NBoSGvjmETaLV
         HPlhN6ZNWjJtVWlc7m5exxfrkrBdyxq+ZmIjF1DBavIYMC9xHVM7dRubj/lvumzT4Czg
         A/wEkP9Usk3aVvCcd8eMJQRc+idJGLJ96yNW5jKRoT3Upjj2c8T2Wijn7Yv9/OjzeWV2
         emcFg2MUOKqtiVhj4MdONepzJkSouiirszRTFK4kbOKmbCqg4BRJXEE9lOx5SUnMsmOE
         usXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eeBYyxU1kOKZfH1qLz5DXizfSRdaMhVIvOERLmYDGJ8=;
        fh=TJnWjN1iK3n8ZhN/uMZ1zP9+76SX628uSPpCYTcaC4U=;
        b=CwcYburm6MZJlppw8h/tTWKMf+FnQeoypDa7mwDo2GQPxCGjByjrL+wAKEgNBm5ks7
         n6+pNMZDNVGH8larIiwK+Y7iKJO29IN279YoOtLwFU196x/M5RvRovIv6Dttkk2MwgO5
         oWeDp5zlMP5PNB2kGQczXlPH1WZcsS3ZlchZ9yvvYUBkziM6pYDgRdGAgn7JQ0zWa2Wp
         uVVTYKdI9U2kS+n5/PKn8M4QuYxdKesoax/ZW+P+/jYK/8KR3kmHEdh6X9UWUCra//kP
         M/gGFln62C1YIKqilZxtluAuqB0X33tuV22+n9q2DGaMFWSE1kOIeqI1CXdiooi6Nm64
         Xdjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055328; x=1796660128; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eeBYyxU1kOKZfH1qLz5DXizfSRdaMhVIvOERLmYDGJ8=;
        b=cLRGsFayj3j9fH+4C3T5aEHTJSCNi97XPYTx/uxRcPXFRi+SsMfYh2dnFA7/smWq4a
         xpn6WAJsMAHrX4+bKFepNqh2u2CBo6EWZW72CJzwGinXW24R2ItJ0vNiqgPnKziACo5Y
         S50N/oR+FcDLm56PPGFgmqG7drah1KMOERYlH7fGtXLOqYRwQJNKHoMTMtNg/9woReJ+
         AA2UBWCUKaU6KMFgQlvBLzy5K7naVWLopxvfsPZ7RviT4glri+b9hm4ZJRPeSq+VYGNu
         MOWtU863nnu8u1LmBrv6I/SDwwD3RY4IKJgcHqRO1Z87DAxbVltpdc8oNhMS+ZDZ7Q2k
         4W2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055328; x=1796660128;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eeBYyxU1kOKZfH1qLz5DXizfSRdaMhVIvOERLmYDGJ8=;
        b=vIZY9u0nKNEsBXRBZHjuzxIloZxNn766XPdmjFBsG5llsogZf1f1n0Z1cQ41i7xtQd
         qVrH2afqH8+WLDL/tpThEU3w9pT56l4oA/F4D0QkqcYOktCfURE+YRXWuRrVPPP4TgH9
         yASuc5nUvEAwWTkAxh8WZpyzqNo8GdgPj5KJyqnSvDW3Vp++ujOv0g/61Q1laAHZOK1b
         /TFqmaRx6q47j3JRt5rcUc/VUw18z6yhkrcjkP0Uf1nUMJipdTl+YkBdJjPiiumoSg4E
         b8u4uhVf5ARd+B8KVIC3Ml2sKG39t49+xjsJAz5vn+7CESDz/EzeYLXzXASBxExV+Ojo
         Bkig==
X-Forwarded-Encrypted: i=1; AL+hErFyl2ZWiO/IIQeZgqL7OIie3cig6+l9SBk4X/BOvoQVylXwg9wMWTpInyYjK+zgddcOaebmaPYqIc4=@vger.kernel.org
X-Gm-Message-State: APuU4Z++pihgCUJ5CiZq5MBCS0wGkqFFC10aIlxKVzMvT7rk2CH7hrGZ
	jIBOHuBsllYTw7r4nTPalEqFcX7rGYbF+qL3fBsx6ggkQb/k9UUWpOr7RHXxbrzD8u2rCbDvv74
	PkgHjGKipUSqitB3WOcoOGOtd9pBG9A0wPS0ggTgfLEf5f5KiPXMVEinYdOv7Zh2vOLuHHzRVk8
	lvgK87WpOnf92myAq/F6VYrM7VCmKMLe7O+XVP1g==
X-Gm-Gg: AZFdTZeTQajVu1A9zKARPkQk45Uvtz0chiIataU11csDAOO4+zqXTIGVBRFb73tLze8
	HLo7JJ7R541Libhtm19lpdDakkfEupF755jBTiRf2wadeOJxuweBrqg+jScWfdJixCwPLPu6rRa
	B3TqGgkyKlhzHjwvuBSltZ7jmIp7IyG4Ds+tyRiG9IsUMkD+NfI5BvkbKgUA==
X-Received: by 2002:a17:90b:2ecb:b0:3b3:c45e:c715 with SMTP id 98e67ed59e1d1-3b41c95e7bcmr30980457a91.50.1796055327854;
        Mon, 30 Nov 2026 08:15:27 -0800 (PST)
X-Received: by 2002:a17:90b:2ecb:b0:3b3:c45e:c715 with SMTP id
 98e67ed59e1d1-3b41c95e7bcmr30980415a91.50.1796055327423; Mon, 30 Nov 2026
 08:15:27 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113065859.i.967-kees@kernel.org>
In-Reply-To: <20261113065859.i.967-kees@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:15 +0100
X-Gm-Features: Aa3M54pXX7vU9qouPiA63ImH0xIPKd4wyA9dMmj7_Q4AxJykxW_CGZPc44B14YQ
Message-ID: <CAPx+jO-ZjKeZBwY2kcU1Nz-6PrYZAfMUUwFbCUBAE75zuEhyZQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: mmc_test: Set "cnt" to the allocated size explicitly
To: Kees Cook <kees@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Shawn Lin <shawn.lin@rock-chips.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
        linux-mmc@vger.kernel.org, linux-hardening@vger.kernel.org,
        stable@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: pPqxC944rphdfH-pUP66zdzk7FcRMRKZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX9lDxx2l8DAMM
 amWynNAgK9St/21/ZKs4lPXOEBEC/Fb/ZAboeFk2dgICYXoVLz1d5j2D8vTRhvIkPRMN32xKaAd
 wOszsYtHtJlXpPPi61TfPEtWRVp01bc=
X-Proofpoint-GUID: pPqxC944rphdfH-pUP66zdzk7FcRMRKZ
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0da121 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=ifahejcEFcTRDaEeqccA:9
 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX6xtds28mgvtw
 Bp+B9Y92Uyr4cro84Ks5kRbl7bpZgQjuKFlWY1YrdhapkUo2+vBPLxY8JJYdmszjiBYH5P8Wv4D
 UHl/JPgoWARKihTBmH1jEuZ8UoRG4ZJbc/S9GVtbkmcCZ9fyesiYsiEF7AYU9th3DT29nL/thYW
 loRR2PTURIw/LDMsIiWUCID9F56BAXhbvijTV+8h9oF6HFoP9chK2NTW4dgGwXG9FuGa3jloiG3
 Gpun/kTBmczr3RiKXmprE9Z8YVc6nM3Jvih+ov3C1o3CR6i1C6Y+8EfXGTg+wwjw0EJkjjGs+xQ
 0AeUd6bwi2yw5D34aUHIZtwVchL8Y5eei4ysDmJcFJZsXMpw9bIi52KnfDBaSj/j154Yu/3ouup
 GbWeosZuGWdfj+ORW5X0ZkKEpn3iPduYTW/7RwasRQ4tiwIh+L782w6zdT/4FpWgYB0fYJqZcXK
 N0/c1+ycCW6aK3tHlVQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064

On Fri, Nov 13, 2026 at 7:59=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>
> Since commit c35fac6481a1d ("mmc: mmc_test: Fix __counted_by handling
> after kzalloc_flex() conversion"), mmc_test_alloc_mem() bounds its fill
> loop with mem->cnt, relying on kzalloc_flex() to have set it to
> "max_segs". kzalloc_flex() only sets the __counted_by() counter when the
> compiler supports __builtin_counted_by_ref(). Otherwise mem->cnt is still
> zero after the first segment is stored.
>
> Set mem->cnt after the allocation, as that commit's description intends.
>
> Build tested ARCH=3Dx86_64 defconfig with CONFIG_MMC_TEST=3Dm and W=3D1, =
with
> GCC 16.2.0.
>
> Fixes: c35fac6481a1d ("mmc: mmc_test: Fix __counted_by handling after kza=
lloc_flex() conversion")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kees Cook <kees@kernel.org>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/core/mmc_test.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/mmc/core/mmc_test.c b/drivers/mmc/core/mmc_test.c
> index 4dc16649e61d..aa30df9d33d8 100644
> --- a/drivers/mmc/core/mmc_test.c
> +++ b/drivers/mmc/core/mmc_test.c
> @@ -357,6 +357,7 @@ static struct mmc_test_mem *mmc_test_alloc_mem(unsign=
ed long min_sz,
>         mem =3D kzalloc_flex(*mem, arr, max_segs);
>         if (!mem)
>                 return NULL;
> +       mem->cnt =3D max_segs;
>
>         while (max_page_cnt) {
>                 struct page *page;
> --
> 2.55.0
>
