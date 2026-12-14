Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797254968;
	b=PGiy2rQPIQBiE7jiXiljDZpbnUWqrlki4R9LhYGVgQaUzqOPasWljGq1R9AG9QnFWjvk
	 gxWxcMxxbcAvm333LD+ayj1QkStydbS4tItylpfMQJ7dILOcBrWJ4dVcvqGAhZn69+Fjq
	 EZCM59rdCIQnRS0/8qhlNlgSOsYGEEq5B7pNMROFWtszsexJEpzxyU0si8fnP09qo2grn
	 Q2Gks8Db9/0i4sEQCtcXZwaPLFEi6IjaV1fEt0aH7aXGDiG653xiRQtirsknZ6txIUYtS
	 dSy7ZX439jqs6WWyw3WGc438TcFa480qJMgGo3QYMAqRsRZQNTDAjVIE+KuBwnSQ+qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254968;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3WzGPEYcmbGUBL12er+Wl++xeCC5pOb0CRrBY6QOOJU=;
	b=G3ldH/8szbG4sLU4IjAyTt+Ceicp5iH+wqX5SNFCQERl/RoQJNnAQHt7tGiU5hy3vQYn
	 Gji/ifdJkBWs1Y6JgZlcYKZO6X/sOv4KX+5bKLDS8vqTKNxMh/LWd2jPl0XCbLE7Nab2y
	 j12+G6UPVmNR9tSYBEhG+EwJmgc5xdPneGDYrqGFcJjh5YVy7Eh2326n/Lc336qJnKUoj
	 plGjqO+TmY8jo2ryZIcr9HXSZ2aSoSPGoBne/lpuF+5oLTe3dJveCSdYbFQD1ogrHOOUZ
	 xL8CEWY4x+PAc9qBtBkwIkwOBjCYADzgLgT8JGltEiCmq45YzjCZDOhHJq94/qcsUhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pCpSWvJb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CxB7aC0O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CCA606A31D
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 13:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48CCA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pCpSWvJb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CxB7aC0O
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHHJi1994972
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 13:29:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3WzGPEYcmbGUBL12er+Wl++xeCC5pOb0CRrBY6QOOJU=; b=pCpSWvJbcTFTrtY8
	wZr6yc1H6nVXS/m2wjSqtw0GxYgOthnLx115uV8UloZwKT0luxrqfpBeIrbq1Tg2
	e9z6Bsn30hQzatMgbkWaJOWkBpTvawNXJawtKKOU+XyIZkVriGMkyLAvAU0kRfPb
	QI/6ETHz1F496OyX8cA9ENUVL92wf0qMFUlILBuc95VW8Mrw0F9gGTviJJ3SDV9c
	vTtxepBp8Lzj90HYeCGyuYNaaekHjouIK+bmiRI4VZJ8r+QDWitxNLikbZIBbTXL
	iXePGN88OXlytF0nNLjKevhH3dVL37pDFvHDSLdjlb/VVgeV+WEU2d6gRxcw993u
	ojLtRg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw15ys-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 13:29:27 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb86c39250so1724552a12.2
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 05:29:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797254967; cv=none;
        d=google.com; s=arc-20260327;
        b=XYNvLwfPeRRnmBeRkROYUWAQ/KjbN8QiQTBmPPP/uGn8yLHuo8oP/+8/KFrBcRPXKn
         Y0peHBzltuJba5Y3ewGtAYEiDFzqXBd/eunfwvEQcIRdH6BbGCl4cvT9fXyYIxBAOERZ
         fhsHRmZxzHXljA2I8IhuJw6tldJlrx4mRvdnZcTfbUY6qQsdMxSGy5bTGs5/zvl1y7h+
         hyDs/+61MD9eKkzGLJ/oYZNjCFXQdZXnyHcUt8BJCvKJ946FWHfde7GjO1Yn7/o2FDOF
         kmZZfpqgvZg25woGvmKcXzIf3gCLZlgeMMLRgXC72xtSGGLodgiQHkkIYN1HvlTceGhn
         AAlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3WzGPEYcmbGUBL12er+Wl++xeCC5pOb0CRrBY6QOOJU=;
        fh=h6/ijfQOrTUpx71IiOrqfcboum1JYio1kPMWscglQlw=;
        b=sinXmgKPv1SGpZ3FY9jecxy8s5HuWs2eoq7mDqRf2A0P7ywn+1jB/AdYt58xPR5dFZ
         LlW36YkHq4o9lxMovcMqze9mSmcv5Cgr8tfS7JhNwocKTTFCi4kyOz5wzkaewOG3Of11
         uq2Oy2lPFVMlCPwgBwIckFp7A5TNQxiOWJW/PqJ6CJfE/IC5AjRmfG/JgShZmJ71Vs1q
         srKXkr409vgq89g+Y3T9SuQ0lLrDhK9CyXQsYC0ZXbFV8ZevW2LUkwsrABoJ9KlYi/rG
         nXDLQ8pH2PS8mGj8GdLgmDMIGkKc3pkRCyMZx6XuZJ5FbZ9aAINgzSncp9Bddlu5ScWI
         TaMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254967; x=1797859767; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3WzGPEYcmbGUBL12er+Wl++xeCC5pOb0CRrBY6QOOJU=;
        b=CxB7aC0Oql9OStQdmWu0OjT28QKWvfqolnN4J0s3Hpzb4wWYkZ/PyB302tCF1T5jh3
         6eLChjlBhdakJqwHXbQqIVZS3fa52bZYWB5G8nr0FAQIUgfYdVyJpXAn6SIaqZ20W+fB
         TPZ4a9mZ70sIXbbDqEOL42Yj59Vptz4PgJ45IsEP+PyNeobQAII1jLsZxiN6tHbWoybJ
         ECIJQL2GXyg4qY7HOu3RMeE08CbJVv5N1FD/17vLa967x96DQlbGTi3kPpw6tlUkWgRg
         Grxe/GEkbfXKUO98tPajUZ7E9Ou9zAkl7HQOmEp8j2Okdk4L2JGthrBvpHj/WVnbwyIC
         pr+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254967; x=1797859767;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3WzGPEYcmbGUBL12er+Wl++xeCC5pOb0CRrBY6QOOJU=;
        b=zJWPrXyzAqO9lYPu9YmLwWM1mJa/s8quANQotPpETTk6crUpfCeF+E9u/G5mMvSY/P
         DYvyB958a3XIGAfFGdGcKW0IYCdbI5jsg/w/7S6R5k2MKl88ckOvZxk69T4aQMKrxHuq
         2xHNdmOycOEQQcTjmxNx7fedy/TfG27a2/W6yVlYRcf5iD8z4DtYE7zNlVh7nB1w0BsR
         dBBrw/IijKHPCUJKUd40nXLIHdFZwNbJFq7I2wFTHlWkMB9Y/rvAAoND8nQO6LlWOi+0
         vEwdO7Sn6Zb39ep38HrIthNWfUFY0ZEq786/XuDJ52Ir63Dj+aRgTxBIKMDxBNZ5TC8u
         2JXQ==
X-Forwarded-Encrypted: i=1; AL+hErFbCi9k680rL32At6J2BjR/oiLmPfUHpnYIekRAfSe4kOyAE5tkJJ3HJDrphK7pFoN2d0dlwcGIjIU=@vger.kernel.org
X-Gm-Message-State: APuU4Z++dqykl9P8mtNsYVnc/XqHiscShiIL/6QMn5Y/2064ZVzp6yDi
	3En6s6b2oGNlu7uSuVTDf6NP6fzoRRNyWYjsLP+iyR7MYgIWUepN4VHwWopKq8y8dJh786CcYfA
	Zl0cQe/KexOR27rMEFp4hBYYevMpHjOWnQuM3DGsnwkwLay0fvWJ0QblYSGzdkLJbfWrHxJzHFb
	h7CxtMk+3L/NSY6dWTMmQX5kQMD+glim0CaJOT6Q==
X-Gm-Gg: AZFdTZfRDdxignnL6sh7QWnAABt7gf5kd9+lN2cu1si9d9JL6eoXRop0DNz1etmFn+5
	YqwVL7y1DIOqjqCCrJ4oWbSL3tcNXK/GHQvDHEOSKALcDAnTUaZKz6qG+sQ88e8XUP5UyupW6Qd
	9zIERFtq3H2xfPI0+B2tUTl0nAKCW4rsc9co8bmW2uVqcdknXgbny2j1/8NKgco78pG/NP
X-Received: by 2002:a05:6300:218f:b0:3fa:f23f:a1ef with SMTP id adf61e73a8af0-422f47764bcmr6419295637.61.1797254966789;
        Mon, 14 Dec 2026 05:29:26 -0800 (PST)
X-Received: by 2002:a05:6300:218f:b0:3fa:f23f:a1ef with SMTP id
 adf61e73a8af0-422f47764bcmr6419264637.61.1797254966232; Mon, 14 Dec 2026
 05:29:26 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124182911.3886897-5-wusamuel@google.com> <20261124182911.3886897-7-wusamuel@google.com>
In-Reply-To: <20261124182911.3886897-7-wusamuel@google.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:29:14 +0100
X-Gm-Features: Aa3M54oFCxY_PpCdyih98xbtoGkWlEfrmusyGqt0d73w0hAj-UkBmJ4LrfTTmsg
Message-ID: <CAPx+jO_49seu36MmHVa6FV2adCLB7AB1C0HPK6wovq0VTVKX0Q@mail.gmail.com>
Subject: Re: [PATCH 2/3] mmc: dw_mmc: restore IOS on runtime resume whenever
 card power is on
To: Samuel Wu <wusamuel@google.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Jaehoon Chung <jh80.chung@samsung.com>,
        Shawn Lin <shawn.lin@rock-chips.com>, Ben Dooks <ben-linux@fluff.org>,
        Adrian Hunter <adrian.hunter@intel.com>, kernel-team@android.com,
        linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: abRFQKu0ZgfPoh1U_zZAoq160L4bqNu9
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fef37 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=1XWaLZrsAAAA:8 a=I7UuT3CAPlMpmbxKkToA:9
 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: abRFQKu0ZgfPoh1U_zZAoq160L4bqNu9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX0emuRGk/GKYW
 ap+2hslu0l5bFotUI3LqOaZ6JZpONsSHLk6XFxP5qd7vONvTOXGwqvEQK3MbGvk01Ms6JMpilaP
 W40UiEgNh/fu6srUPf46uLz9KmtJGtl8q1N9DggMeOUqq9GlO6MM8g+glYd+9xC7PFQRhzlC93L
 pj5+KyWJ9vQZOcJ2tjAivklZ/cqxf4sI78O+g1PSe3tDC8rTO9gHx6xiMcqXnrIUxnnuMes+Oyv
 wc79H2Rd3uNMwQQGx8CGiEHzE+n8z8HgGprjbTE8rHxM0p7xWJYsVE/PCaaKatxgkBOIGS6UJhP
 5EoTbZPtmMvP1GRhkO70D7U6Km1w+C9HrjmZDwoZS1J7R7cBsyYoKlT1rfhOUKN46BOIrNHl8YM
 AQJ6e4Ef7Uc99JsiumwfVqVdecu0ezxofFhIHXBx2vLSixHto8MaeXywdK1DrGf8fWph4APYCU6
 FzvCkl4N1F+bXJGJQXQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX8H0+OSvzndC+
 0uDkXjRj7vIDeGX12EHqFzDVvj2CUodGV2jI02WCr0Ow1Vt6/5JlcyKxdb5yOoqDt+9TT++H7L9
 bMmia01hAhcVW8z9sk372RlwnslOsXs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140053

On Tue, Nov 24, 2026 at 7:30=E2=80=AFPM Samuel Wu <wusamuel@google.com> wro=
te:
>
> dw_mci_runtime_resume() resets the controller, so the I/O settings must
> be restored. It does this only when MMC_PM_KEEP_POWER is set. That flag
> is set for a system suspend and is cleared at the end of resume, so a
> runtime resume at any other time does not restore the I/O settings.
>
> Restore the I/O settings whenever the card is powered, similar to
> sdhci_runtime_resume_host().
>
> Signed-off-by: Samuel Wu <wusamuel@google.com>

Does this deserve a fixes tag too?

> ---
>  drivers/mmc/host/dw_mmc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/dw_mmc.c b/drivers/mmc/host/dw_mmc.c
> index 2f60bf8adeb5..9e920275868b 100644
> --- a/drivers/mmc/host/dw_mmc.c
> +++ b/drivers/mmc/host/dw_mmc.c
> @@ -3487,7 +3487,7 @@ int dw_mci_runtime_resume(struct device *dev)
>         mci_writel(host, CTRL, SDMMC_CTRL_INT_ENABLE);
>
>
> -       if (host->mmc->pm_flags & MMC_PM_KEEP_POWER)
> +       if (host->mmc->ios.power_mode =3D=3D MMC_POWER_ON)
>                 dw_mci_set_ios(host->mmc, &host->mmc->ios);

In principle this means calling dw_mci_setup_bus(host, false), but a
few lines below we call dw_mci_setup_bus(host, true);

Are both these calls needed now?

>
>         /* Force setup bus to guarantee available clock output */
> --
> 2.56.1.831.g720f3f5937-goog
>

Kind regards
Uffe
