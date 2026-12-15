Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 607B9606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 23:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrpFIgBp
Received: by kanga.kvack.org (Postfix)
	id 652F36B00EF; Tue, 15 Dec 2026 18:57:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 628DE6B05B1; Tue, 15 Dec 2026 18:57:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 566016B05B2; Tue, 15 Dec 2026 18:57:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 347B66B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 18:57:05 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B1D7E4066A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:57:04 +0000 (UTC)
X-FDA: 85547880768.12.CB8B936
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id F41FE18000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:57:02 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OrpFIgBp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797379023;
	b=z48oFlGaTvF0/kNvpRaJjALj+at04qe3Pnm9SbpDRB9y4w6IOCrjavAutbTfioXZcMiNLE
	YKxknWbUR1x+yw3gDu3O+O7OQEav7a54soPMZto7YOPz3CRLC4Aw6U+e730N92wpM/MnYe
	CV74Sq5+1CJncMzzx9IPwAH+M1lv4tY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797379023;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zqGkei9xnjdlIs+fXdGsENS6Ungr/Zaj/1sPAuk/OHk=;
	b=lB83VXl8h6UYb3eUPDJQcDmS05m4fHwmOHDFsS/jUgMNftNzx7w7p7uMGPiCPVT6cF95ty
	c039KB4Ztt+374ZKUUprmFWjjxFvDoVmR4O0A/t2EmCLnugMT/6ExgLnCgp3DtpHSIQ/DH
	Qai+cgG0FVNjCU9lioDb3/3gop0VeXQ=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OrpFIgBp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D8878434F5;
	Tue, 15 Dec 2026 23:57:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 721451F00936;
	Tue, 15 Dec 2026 23:57:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379021;
	bh=zqGkei9xnjdlIs+fXdGsENS6Ungr/Zaj/1sPAuk/OHk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OrpFIgBpvelS+Uph7rXZq6ucvBqrlU6R1B4zEWdHhuBxIa/xyYFX2azN3HyrxTUfK
	 4Z9qX7a+F9L2GHLhTeDDdbKuZAkqvioy+MTC7nAcb70uQFe0gf26SdyNhcNFU1x/zb
	 ThY+msFimeNaZMxvuQpQ8qyC2V9qh2K7YaA2ui/dr4RuszR9++dBzokJZHyB1VQCs5
	 1BgWe7D46qhfvJJ4TrYH+lk4hAGKrEIIDQYLyG+EcCQoGGMOJOS/CD2LAKL0ap5j17
	 ZbjsbPaE9lasdN14g2i+88cuXO6BfXiC2HX01X0c0Y0b+n8uBSS0zDLbo52RaA2SXO
	 ooPZTeUz2lM7g==
Message-ID: <sashiko-outbox-271644@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] printk: Convert /dev/kmsg read to read_iter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>, "Petr Mladek" <pmladek@suse.com>, "John
 Ogness" <john.ogness@linutronix.de>, "Steven Rostedt" <rostedt@goodmis.org>, "Sergey
 Senozhatsky" <senozhatsky@chromium.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
In-Reply-To: <20261214-nowait-printk-v3-1-e9662221de8a@kernel.dk>
References: <20261214-nowait-printk-v3-1-e9662221de8a@kernel.dk>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 23:57:00 +0000
X-Stat-Signature: gkitsmszgip8pr6jitp666czj6w3m6o8
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: F41FE18000F
X-HE-Tag: 1797379022-902542
X-HE-Meta: U2FsdGVkX1/LOenUjm7KQIvm/hw3AzLIbVctEvKFiocYc5D7vN0SEU2NQXv9ZvRdh65HjaBoRwsqxGQ4i9Xvh9yt5ySjpBSvk1Z0DsZZVMtaCRC6x2j8DVO4F+K+X8356g2sEUxG2tWTgzXYeouc2Y1Se3O5wXzdYVEjxEqEwuDp7JfaNom04hNyQGupb2RyoUKj7YtrA4aWyy+GPBwCKbKpQTZxXwRlJcUJ3kdWgH6u+XysDjAnDrgScESDGrghka5PVP4B/gwzXU53ONTYgYdR9fmIBSAVScZjknTIfTvJLcuU1jIKA/zQyih93ClBwjrkelo7V/+vhXqjYjn5gAL0DdbQp9uIK1jHuubsO/mUNzki4FJtv4V2Ay281KKAwmpedWb3qvycmPAq8AJZx+SUnaWbFOPtltlpR7Uva4i5qMLHgSRnw94z9Q8eoP+xQR9As0TcgJEU3RF+IOq3/buy5CEpDZJb1IkBz28FeYUDWq9F541GY0f+P5m8Ms4NOvgK7ByeDkiE1BCSJRHyCv/k3jB2ImWwmr8H7kL7GlC7FQfOhzEScpgnIrMUM48jY1FL8xaFo85ip3D0rLP7FcM0Gobb6bXqC7Io+or97M3+NFR2vs70FoTWpPEH5y0x16DtmlNn5E9prgX1Le/d5AcYfXWDwF79Qusykak5ABavzNyBNo1Ts1uHhA4w3kgNRwytBZGNYuvIe6HolkYKAtEV78c2hmhkXWptqZtguKh6t2jVnB7J4rxZpZBIgOvWaZiaysySOs7EnRYGHsrA4A2XfiPTHiSmFV0pDjllXi33cJ5Wa9Qg8u7QnKPcUDl3RzdEJIL5QZk4xTAxyUS/zE+9K7mT2Ar/EFbwo+J+IMd7idWxL0uBOvDJsghMTchp1HGCvVDwes1EQJhV7B5grE1MNdoh/S8RQEl02JIrTOtDtQNd/BJsVhUWU8xEGNOVvo1Y9l6qTLIL3l/fTgr
 J6qX+Ss4
 0DYEFQruj/0R+W/xocj8k0L+EamOw8+Wch9jGWO2AztaQQ4FyuZ+OT01bJy/9lJ+1ul9Hfka9QwJp1Yuu/PbPJ7GsMh1CSjUxAgfe54XR0GEkQrpxKBNupLkYZcXuHW22Pq2VBD3QUSb1U70n3knErPmqTrNHtT+P7Hh/6LAO5V8fzKoKztZ32C3oRpPeKrTG8SZOckSByQLuUpEx675KA1E7MAFxtsVaIwH3kMRRQBDBd2InS13meryJZI/5xMnoZ9t2mGpYlBX3ekLAAU/KuCTRprrSZ0vHZOjPp7iwhNRJYdJGw84Zn/xpe82Y+9PO41I0Lt/3vr60hxnV6YJj2TR+qkFs4yn6uUCi15cg8v6Ctwr1ovoEWN42TdM64QyGXBsWCFzTmsFk39bNytsAYD1Tcv//PmHCi2eHyKxAcZmRarOlhy0P6GZUZw3SbmoaRv2FVnS3D6urjpUJ2TpCW8pC6f+60u0EYhgRP8sySlh0R0T7wKPZmRdRpFUli0aGyoCz6bgjMCLBbsUUz0BF7o4AVFO4dkJUX1tydkscZtcFnyGRJHGn+H25KnFCsEzTw0tFWETrbqhHqJvMcV5kIrGxLBouuXocdNGlCET2+2A8dyayaYmHTaSXVgul8mLA0w6FfDnNbYIIVEy6lTpBv/Oi99xGQ/aTMnzAbenZZejOuw9ZzaJGa3Hzh0kmZbiZN9LV5vgdCOpXBD1D2bcys0lE1/YtIt5CYaDVu1jHhKI4Qww/gEojXqaRqIt/zZ611+AzH/Wt8bsyf/tIeUsdE2Yi5bP7Tor8vPdH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] printk: unbounded retry livelock and stack-growth EFAULT in
  devkmsg_read()
--

commit b47e4d12f231e3fc1b897ad09acaf74346f1dd88
Author: Jens Axboe <axboe@kernel.dk>

printk: Convert /dev/kmsg read to read_iter

This commit converts /dev/kmsg reads to read_iter and sets FMODE_NOWAIT
so IOCB_NOWAIT reads do not block waiting for records or page faults.
To avoid holding user->lock across a page fault, devkmsg_read() copies
to the iterator with pagefault_disable(), reverting the iterator and
faulting in the buffer before retrying on a short copy.

> diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
> index 5dbcf8a9909bb..9bf06197d27f4 100644
> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c

[ ... ]

> @@ -842,17 +854,26 @@ static ssize_t devkmsg_read(struct file *file, char=
 __user *buf,
>  		goto out;
>  	}
> =20
> -	atomic64_set(&user->seq, pmsg.seq + 1);
> -
> -	if (pmsg.outbuf_len > count) {
> +	if (pmsg.outbuf_len > iov_iter_count(to)) {
> +		atomic64_set(&user->seq, pmsg.seq + 1);
>  		ret =3D -EINVAL;
>  		goto out;
>  	}
> =20
> -	if (copy_to_user(buf, outbuf, pmsg.outbuf_len)) {
> -		ret =3D -EFAULT;
> -		goto out;
> +	/* the lock is never held over a page fault */
> +	pagefault_disable();
> +	copied =3D copy_to_iter(outbuf, pmsg.outbuf_len, to);
> +	pagefault_enable();
> +	if (copied !=3D pmsg.outbuf_len) {
> +		iov_iter_revert(to, copied);
> +		mutex_unlock(&user->lock);
> +		/* fault the buffer in without the lock, and start over */
> +		if (fault_in_iov_iter_writeable(to, pmsg.outbuf_len))
> +			return -EFAULT;
> +		goto again;
>  	}

[Severity: High]
Can this retry loop livelock in devkmsg_read() when copy_to_iter() keeps
failing while fault_in_iov_iter_writeable() succeeds?

On arm64 with MTE synchronous tag checking, a writable PROT_MTE buffer
with a mismatched tag causes copy_to_iter() to fail in
do_tag_check_fault() and return short.  fault_in_iov_iter_writeable() ->
fixup_user_fault() strips the tag via untagged_addr_remote() and returns 0.

Since devkmsg_read() reverts the iterator and jumps to again without a
retry cap, non-fatal signal check, or cond_resched(), an unprivileged
reader (with dmesg_restrict=3D0) can spin in the kernel until SIGKILL,
risking softlockups on CONFIG_PREEMPT_NONE.

Separately, fixup_user_fault() calls gup_vma_lookup(), which refuses to
expand VM_GROWSDOWN stack mappings, logs a warning with dump_stack(),
and returns -EFAULT where copy_to_user() previously succeeded.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-nowait-pri=
ntk-v3-1-e9662221de8a@kernel.dk?part=3D1

