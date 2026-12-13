Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E18A606A330
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 11:28:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUvMHvzw
Received: by kanga.kvack.org (Postfix)
	id 464F06B05B1; Sun, 13 Dec 2026 06:28:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3ECF66B05B2; Sun, 13 Dec 2026 06:28:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 267F26B05B3; Sun, 13 Dec 2026 06:28:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 033186B05B1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 06:28:14 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 86DA9A8C03
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:28:14 +0000 (UTC)
X-FDA: 85538736108.17.1D403EB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id CF0FD1C0003
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:28:12 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YUvMHvzw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797161293;
	b=hL7gei6wXC5DAQ3l6WHfyWqLosxZ20QlEoGRft6VDf5nRzl6tOVDaW5VR7cPmJ0lH7uE1C
	fUAMAfktvoBRwqcuOB74rG4ZRLzKRSwDD4MAoSyj6eADZBUMsVBpES8aBQbSGin+CkA38M
	Dp/+wiceBagOl3AZgTdRqTQTTuyF+nM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797161293;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5Evc/Ty4TnYOdo68ysrR9Hzl+OkpyJuDz1sUqGwfPuQ=;
	b=riWWYUC3aVYTpSdiGiSH7GBgUWzYYoZwsa8jDpavrcChusrWEXkB9qDZOrxc/rY7/X149h
	FGxiR37XtEla5tgoBHf8NL7QAokNjw8xrrPa+HZTX4IFrtA3ygHnqOyJFa7ZrI2gOrHuC5
	awNXGkuqqEDBehYZbKQM1u2AsH8bEYY=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YUvMHvzw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 10E0C44DFA;
	Sun, 13 Dec 2026 11:28:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E03621F01563;
	Sun, 13 Dec 2026 11:28:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161291;
	bh=5Evc/Ty4TnYOdo68ysrR9Hzl+OkpyJuDz1sUqGwfPuQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YUvMHvzwOCrcaH/CTWB38Gi8CAS8nuIU3rKekWs0QVXr+WZuhukO8b7hFBYMA6eAv
	 53EqZGAIS1xN+vYSltLMmGRlQ66ZDr6pgFBygiXerKuiBNTxmUoHVd4hqdp4ktTzsi
	 N3TfH5kHeMd6rhtRF+iC6skRjv3AfMJAF6OwkD2ItfPEgjS4blT1KKwTEb0y8NesS0
	 +2KLvb2Qpzo5nUDAvASascCxSMvKwFGOkqHxEE5AFdgLSO6SUCCjPrem7ib094ANfz
	 HhzzTiO4OEK6O/CX0sVjUiPKTRWzLEXVxa2yiKtHONFzoTvPTfONIoOUEAKlrfG/9l
	 o0e460wXh8Hcg==
Message-ID: <sashiko-outbox-266675@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/23] nitro_enclaves: Stop sending commands to a
 broken device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Stefano Garzarella" <sgarzare@redhat.com>, "Stefan
 Hajnoczi" <stefanha@redhat.com>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <101cacf874915c6eeaa87b10bbfc8e8d17a285f4.1797067714.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
 <101cacf874915c6eeaa87b10bbfc8e8d17a285f4.1797067714.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 11:28:10 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: xgtdxp9bdhqkiqz8kiojxncgkbem9xaa
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CF0FD1C0003
X-HE-Tag: 1797161292-568356
X-HE-Meta: U2FsdGVkX1/6f3p35pXFDt7E8XEyLR7jAfqoipp2VUajUgjHZaJRm22lymFWYCXaisuRIggueA7w6nSXazRT0eYahhQG1rcbQqRFMBfs/ZEKsc/YXuFfvA2AI+uoTCjVJh/yqWAsP6a+Q9dqA3o/dvybX8GtlNPtXOL2QKxrCcKwStd+f3FnMvR/o5pR22oPfGKupKyILltq0qWOyWdSU6MYzYLxH9ogWZv/je3m9xfgiP7DZwTYr2jyqKkXiJuCDvFyqoBwlV9Qa0oouTS+EN1/q5kmXwenamdTAJNnz/UoW86kVLOegvTDPNoZNzaLG86t2eetDcXhPoLedD03SWK3lu2h9qbzl2QQfzZFzsIEmsKCdbM7mkBofJkyIqst3WeDBsgcL/2UOHS2kc0z112hhF7YFc8zERZtypEV496qYZMaEPppHcFBiEYIAlQgpOHl6S9IAY+NxMKxYQ8dVem02QhF8wqgiw7/S4BXXzH1UlAHQ9tXnfGuyo0uM/SNVYYWQuH22NwM119IIzH0Nk8iyLwZNEv4oR5Uw7lD+EN89DQjkjqQNzfGs6jt2ymCQvwHlPFygnoMEJLr6zqXe3TFDNi7Lcckpt+H8PFgay+67q1dfiotFF4topg3nrOEMi2tudKzqivwerh7AZkkgY+SnVKvU2yST3SeKiOi9ikD1U08INjx4aogD3BFYdgKNWtuyzNYyLOQsYXTrV/7cn0pDUGBxRGCQrE23OyxZ86IDCvpeSo8x0HOr8xmhOEdml1oGhVy3yv5wLCllleTk/gvyLTogtDUvhi5KAfT4E4DTjNMxsy06akl1x/0G8DLgoUPTUdUrxKMJ8jUf4Mz0xWlsroz1Mj297sFU1JDBua5vuEy3l/IvO0jOPebIqE0lvhzk1zQ7K/vgERHdhW4UllRi3rBPKKHo5oJzDElP3mhBxUFy4PQhfR46maIb3hvjLuuTvSWuPX84Kal7U/
 7iI4FP39
 DgNHdgsrFwinI86v2F2iuCch1eL0PMn3MyXUt3G0Xqzv1Ly+zB2jK36trR5keyoQS/DRCkhHOppedCqLtzyzk2/fX1WwNt/uhZzME1tMauHHARDFDq3QLLZ5vLGSB6FAtTejWo08Q+MBukBGPaRmc57e8gktIpUX6VfwpNrK2aTzskuNatyqISTS8jSYHjiIALWi4M/KrzD2K+Cs1k1HmUxcu4rSHXantYAiN1CPZh2SDoYU/1zIy42MRdR7YJdWlzd3CejFxMD/nFxncTJb9PJBwxeXZOeFdt7N70llM938KxBDXipyBEY6A+u6JRghCfcuMo95jMF2Ilv7/UfktQlZj8KNVqbMa+rSQS4+JoKeYD2rUQc5FjXODsEHI6nNilVNYNkQoz/APMfP1jtD4TOwtF6t0eDUMVGr6ZkFipnPcw1UtRGchcUlx8nU8Ewe8ylZDOKKik8BHuplEJcss75fGjPLhbUVzTV+COXDcPpFMC42PcbMHRj8DbaiqSBylGIruYvSFuj8QlVVIT2MgYbY9Kg3CQJXpQDWlrkl1C+m7di9OD+JUi8BMz0F5JnEjem9zfgzTy5iXlAA6C8aZmd/GaHX4JyjDQ+dGtbPkxOOqjYYSWpLutBn/cwIZbkBHvhmI+cVo3qgZLCB6IsSKSPS1/2Hy85CV8p2Z30QzbIRMBkt4ewnmuqVezAfshWJDcuWLXR4IBwJTd1Si8ey6X1IFenXEgMsbMaNUBe4gCnTI6EMr6k+3saggpS4d97GkfV916qbBMHazRrIzpy49vYr42hWokMEV0rFU7jxOrRuEeHxFM9QQOtSEcof8DYTdBCMO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] nitro_enclaves: ne_do_request() -EAGAIN retries ignore
  SIGKILL
- [Medium] nitro_enclaves: ne_mutex_lock_idle() on pci_dev_mutex can
  starve release
- [Low] nitro_enclaves: commit message omits device failure-latching
  cases
--

commit d7d6c81bf0be5ca50b929f823715e3d4c61f1a47
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Stop sending commands to a broken device

This commit adds a 10-minute reply timeout for ENCLAVE_STOP and SLOT_FREE
commands, switches reply waits to TASK_IDLE and pci_dev_mutex waits to
idle/killable modes, and marks the PCI device failed after a timeout or
slot-free failure so no further commands are sent.

> If a STOP/FREE command failed to respond in time (10 minutes), the
> device is clearly broken. Switch to a mode then where it no longer
> accepts any new commands.

[Severity: Low]
Does this paragraph understate when ne_pci_dev->failed is set?

In ne_do_request(), ne_pci_dev->failed is also latched to true when any
other command hits the 120-second reply timeout, or when ENCLAVE_STOP or
SLOT_FREE gets a negative error reply or exhausts its -EAGAIN deadline.

Because that permanently returns -ENODEV for all subsequent commands on
the device, those cases should be described here too.

[ ... ]

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index 199c3c7f8c42e..af70c9140dfe6 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c

[ ... ]

> @@ -179,9 +184,23 @@ int ne_do_request(struct pci_dev *pdev, enum ne_pci_=
dev_cmd_type cmd_type,
>  retry:
>  	/*
>  	 * Use this mutex so that the PCI device handles one command request at
> -	 * a time.
> +	 * a time. A slot being freed can hold it for minutes, so let a task
> +	 * that waits for it be killed, unless the task frees a slot itself:
> +	 * release has to do that for a process that is being killed too.
>  	 */
> -	mutex_lock(&ne_pci_dev->pci_dev_mutex);
> +	if (ne_cmd_frees_slot(cmd_type)) {
> +		ne_mutex_lock_idle(&ne_pci_dev->pci_dev_mutex);

[Severity: Medium]
Can ne_mutex_lock_idle() on pci_dev_mutex starve ne_enclave_release()?

ne_mutex_lock_idle() polls mutex_trylock() every 10 ms without joining
the mutex wait list or participating in MUTEX_FLAG_HANDOFF.  Concurrent
ne_set_user_memory_region_ioctl() calls submit back-to-back SLOT_ADD_MEM
commands via mutex_lock_killable() without holding enclaves_list_mutex.

Direct handoffs between those queued waiters can starve
ne_enclave_release() while it holds enclaves_list_mutex.  If a retrying
ENCLAVE_STOP or SLOT_FREE is starved past NE_FREE_TIMEOUT_MSECS,
ne_do_request() returns -EAGAIN and permanently sets ne_pci_dev->failed.

The 10 ms poll also causes 100 Hz wakeups during stalled commands and a
10 ms latency floor on brief contention.  Serializing commands with a
busy flag and wait queue (wait_event_idle() for slot-free commands and
wait_event_killable() for others) would avoid both starvation and polling.

> +	} else {
> +		rc =3D mutex_lock_killable(&ne_pci_dev->pci_dev_mutex);
> +		if (rc)
> +			return rc;
> +	}

[Severity: Medium]
Does the -EAGAIN retry loop still ignore SIGKILL for non-free commands?

On a -EAGAIN reply, ne_do_request() unlocks pci_dev_mutex, sleeps via
msleep() in TASK_UNINTERRUPTIBLE, and jumps back to retry:.  If
pci_dev_mutex is uncontended, mutex_lock_killable() returns 0 via
__mutex_trylock_fast() without checking fatal_signal_pending(current).

A killed task then keeps submitting retries for up to 40 seconds, and a
command submitted after SIGKILL can block in wait_event_idle_timeout()
for up to 120 seconds.

For ENCLAVE_STOP and SLOT_FREE, msleep() sleeps in TASK_UNINTERRUPTIBLE
for up to 10 minutes instead of TASK_IDLE, inflating load average.  Using
schedule_timeout_killable() with a fatal signal check for non-free cmds
and schedule_timeout_idle() for slot-free ones would fix both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062400.gi=
t.graf@amazon.com?part=3D7

