Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.126.93.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684200;
	b=PShGAjmnPkYmhVFom6CcMTxvCzr5hTead/1ssii9/C76LhEsygIq9Qiz5mNqUEIrX04i
	 uPqOY4eGpUAD5dWwZtEDqiDDPbPKYf+OeYGYfP5xVbyNfRCZMxOLPqZY87YhbAHhgmYQb
	 o4WKrnQUfWENRB8dHe4fyLqdJ1mt+f/Q7DTCxgf20hNNplW/xauJGlFKadol8tIRTit47
	 v2UAJzynNc18KFSt4j+D3GAds1ziwDjfmCuSEwWXMRuaEqJ0lgY3lMN6yPq6GX0vim8hE
	 bQ7aIfxf2Ha2Z95aLYdzFe0usEWmpihfDx3OuadTQ1m7woekd6GH05NBr41QkPypMlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684200;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=C+SqmaZUqruS3NbDNLnR8vUYPLKQTfMWX6qccPKl2U0=;
	b=pzZAVrrvDXHhefu/BZ21fMVJLQLaBbV3zAGMgF7nZYurZ8lN+UktiEfvdzn0i7j4R8VJ
	 Sr/IqJHsnAmh7MAj9uJbOPFU6CkzZB9DwfTsBKZ9Io7skcvGw/1FlBFyqB37llpGgYXpz
	 2XAJFGsoHSdgpY6ppAkcFr4LHR4lw4wS+l2B5TtlRr6LR/8xZTAq68xUBwIdbf19ezuLp
	 wE32sIXfgOywG6unFBLFY1+wZ+eorBJmDuN4C2TISXgxqIwX4S2W2L7sKegIu1zBxQidJ
	 GTYF+MnvpG22BaRzphJDmyHLB/ucpLlWROADbzMbjoeri077HsjRjYv2JaqRkemn2ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=bMv2MI1A;
	arc=none smtp.remote-ip=103.126.93.181
Received: from mail-m93181.xmail.ntesmail.com (mail-m93181.xmail.ntesmail.com [103.126.93.181])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38041606A339;
	Sat, 19 Dec 2026 12:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38041606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=bMv2MI1A
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7186fbb26;
	Sat, 19 Dec 2026 20:43:07 +0800 (GMT+08:00)
Message-ID: <14aa66ff-4301-4e0e-bfc4-7e835f8bea09@rock-chips.com>
Date: Sat, 19 Dec 2026 20:43:05 +0800
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, linux-mmc@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 jh80.chung@samsung.com, ulfh@kernel.org
Subject: Re: [PATCH] mmc: dw_mmc: don't send CMD0 when no stop/abort command
 is prepared
To: Prachoday Sutar <prachodaysutar7@gmail.com>
References: <20261219092008.18685-1-prachodaysutar7@gmail.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261219092008.18685-1-prachodaysutar7@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa28e53d10403a4kunmaf2ee2c914f8e0
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQ0xLGFZJGExISR5OTU
	keSk5WFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=bMv2MI1AJQ2PEbMdRsexArKbGO/c/bbUzSC7zqIMQFVWWN8nQpN9O1d/RW/AdPHZ2G/wfw2Nyin44s8tqFIK8fhOwOAJ2KCEYa/82tOdmF/xYOt34ZrHV9RDM6stGGOTDyISjJ7mphYAuFHvQWlBJbFCEvYogGJd7fD6Rp3MwnY=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=C+SqmaZUqruS3NbDNLnR8vUYPLKQTfMWX6qccPKl2U0=;
	h=date:mime-version:subject:message-id:from;



在 2026/12/19 星期六 17:20, Prachoday Sutar 写道:
> dw_mci_prep_stop_abort() prepares a stop/abort command only for block
> read/write, tuning, GEN_CMD and SDIO CMD53 transfers. For any other data
> command, such as CMD8 (SEND_EXT_CSD), SD CMD6 (SWITCH_FUNC), ACMD13
> (SD_STATUS) or ACMD51 (SEND_SCR), it zeroes host->stop_abort and returns
> 0.
> 
> send_stop_abort() still sends host->stop_abort with host->stop_cmdr as
> the command register value. That writes CMD = START with opcode 0, so
> the controller sends CMD0 (GO_IDLE_STATE) to the card, without the
> stop/abort flag and without waiting for the data transfer. The card
> drops back to the idle state and loses its RCA, bus width and timing,
> and every following command fails until the card is re-initialized.
> 

True, it's a bug.

> This happens on a data error in one of these commands, for example a
> data CRC error while reading EXT_CSD, and on a command error such as a
> response timeout. A single failed EXT_CSD read during initialization
> thus turns into a card reset in the middle of the init sequence.
> 
> Send nothing when no stop/abort command was prepared. These commands
> transfer a single block, after which the card returns to the transfer
> state on its own, so there is nothing to abort.
> 

The reason dw_mci_prep_stop_abort() prepares a stop command even for
non-multiple-block data commands (single-block read/write, tuning,
GEN_CMD, etc.) is a controller workaround, not a strict SD/eMMC protocol
requirement.  On the dw mmc IP, after a data error the controller
may not generate the Data Transfer Over (DTO) interrupt if there is data
left in the FIFO/data path; issuing a stop/abort command with
SDMMC_CMD_STOP flushes the data path and guarantees the transfer can be
completed and cleaned up.

Given that this is already a controller-level workaround rather than
protocol-mandated behavior, why not prepare a CMD12 stop for all
non-CMD53 data commands in dw_mci_prep_stop_abort()?  That keeps
stop_cmdr non-zero for every data command (so we never send CMD0),
leaves the state machine in dw_mci_work_func() untouched, and only
requires changing dw_mci_prep_stop_abort() to default to CMD12 instead
of returning 0.  It is also consistent with the existing handling of
single-block READ/WRITE, tuning and MMC_GEN_CMD.

What do you think about it?

> In the data error paths nothing else is needed: with no command
> complete pending, STATE_DATA_BUSY already ends the request once
> dw_mci_data_complete() has reset the controller. In the command error
> path the state machine would move to STATE_SENDING_STOP and wait for a
> command complete that never comes, so do the cleanup that
> STATE_SENDING_STOP would do and end the request right away.
> 
> Fixes: 90c2143a8f6d ("mmc: dw_mmc: guarantee stop-abort cmd in data errors")
> Cc: stable@vger.kernel.org
> Signed-off-by: Prachoday Sutar <prachodaysutar7@gmail.com>
> ---
> Found on a board with a vendor DesignWare MMC controller running a vendor
> 4.9 kernel: a data CRC error on the EXT_CSD read sent CMD0 and reset the
> eMMC. The same code is still in mainline. This patch is build-tested only
> (x86_64 COMPILE_TEST, W=1); I don't have a mainline-supported dw_mmc board
> to test it on.
> 
>   drivers/mmc/host/dw_mmc.c | 34 ++++++++++++++++++++++++++++++----
>   1 file changed, 30 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/mmc/host/dw_mmc.c b/drivers/mmc/host/dw_mmc.c
> index 24caae7e830..aef460f537e 100644
> --- a/drivers/mmc/host/dw_mmc.c
> +++ b/drivers/mmc/host/dw_mmc.c
> @@ -536,11 +536,23 @@ static void dw_mci_start_command(struct dw_mci *host,
>   		dw_mci_set_cto(host);
>   }
>   
> -static inline void send_stop_abort(struct dw_mci *host, struct mmc_data *data)
> +/*
> + * Returns true if a stop/abort command was sent.
> + *
> + * dw_mci_prep_stop_abort() leaves host->stop_cmdr at 0 for data commands
> + * that have no stop/abort command, e.g. CMD8 (SEND_EXT_CSD), SD CMD6 or
> + * ACMD51. host->stop_abort is all zeroes then, so sending it would issue
> + * CMD0 (GO_IDLE_STATE) and reset the card.
> + */
> +static inline bool send_stop_abort(struct dw_mci *host, struct mmc_data *data)
>   {
>   	struct mmc_command *stop = &host->stop_abort;
>   
> +	if (!host->stop_cmdr)
> +		return false;
> +
>   	dw_mci_start_command(host, stop, host->stop_cmdr);
> +	return true;
>   }
>   
>   /* DMA interface functions */
> @@ -2101,10 +2113,24 @@ static void dw_mci_work_func(struct work_struct *t)
>   					continue;
>   				}
>   
> -				send_stop_abort(host, data);
> +				if (send_stop_abort(host, data)) {
> +					dw_mci_stop_dma(host);
> +					state = STATE_SENDING_STOP;
> +					break;
> +				}
> +
> +				/*
> +				 * No stop/abort command was sent, so no command
> +				 * complete will follow. Do the cleanup that
> +				 * STATE_SENDING_STOP would do and end the
> +				 * request here.
> +				 */
>   				dw_mci_stop_dma(host);
> -				state = STATE_SENDING_STOP;
> -				break;
> +				dw_mci_reset(host);
> +				dw_mci_stop_fault_timer(host);
> +				host->data = NULL;
> +				dw_mci_request_end(host, mrq);
> +				goto unlock;
>   			}
>   
>   			if (!cmd->data || err) {
> 
> base-commit: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3

