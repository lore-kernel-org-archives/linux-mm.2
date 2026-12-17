Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A48D606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEa6S6dB
Received: by kanga.kvack.org (Postfix)
	id 612916B0665; Thu, 17 Dec 2026 16:22:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5EA456B0666; Thu, 17 Dec 2026 16:22:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D97D6B0667; Thu, 17 Dec 2026 16:22:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 232CD6B0665
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:22:17 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 67240C04A5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:22:16 +0000 (UTC)
X-FDA: 85554748272.17.2CA5470
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id A30FB40003
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:22:14 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MEa6S6dB;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797542534;
	b=Lhy6tejOlyNB1g0C1qBTuZT6ii4/pBmIFZrpdmfF9fPhcbqHqZHijKboG5gaOU8jM7//n4
	ylsujw6Vu3yvr5DJa6bnMuf0Ma4OXLlUEm3rM5jDVWj3WVAaz1ISl/Dasu2zqv2tRUhPXY
	TX9iZNyChIdRV55jRjFDYT9Hy/FBdzY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797542534;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Tt30XK8AjRTvQeONRIEJjN+1B2Xqoo+woHQk+Ea9HIY=;
	b=egqbEr5XYQxtM+XDgMySwiDWdl39euJbMZxBzguDdMH8DDPAoU6q/oqcGSuYiVNzvVcYE2
	xllpJkN1nIMOK5mzR7BkvDDoP51z31a1fB5w8OCNEYcXeLZrIoGOgcn1df/hQ5C1zFchiM
	XyUb3VE8KMvDpxKsfdP0LA0mRW+9aUM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MEa6S6dB;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3E6F260210;
	Thu, 17 Dec 2026 21:22:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25A251F000D9;
	Thu, 17 Dec 2026 21:22:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542534;
	bh=Tt30XK8AjRTvQeONRIEJjN+1B2Xqoo+woHQk+Ea9HIY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MEa6S6dBxTJVk+E76xoBHSq4L6rdBIlfXcLPKzVE27OH+RB11Li5treWs4lgfVpHH
	 gxnL1tavXIIBf2VuD7i0HNBuPD/KR1uyOM3KwmHk9MV/ZKShvSi5oAuqbVDPESid87
	 32qHtt3YnJSLj0UMLr54mTtJWowSMZFUeMmWTRVWKnZ8oGdv6X7ro357QCIUDKOAmF
	 cdSh5WeKnqZRF9r45L+GJA6R3teBZzWiCDUUvhnI9bs2zIlamCzP8zDOy8dbylY0Nd
	 Ajb/eWPTQrmgBZ8IzQW11yI7XotIChrqld2EZnewP/5AEbCJW2sgyRO9ClnOxqMZuQ
	 tkUYu72bh9GLA==
Message-ID: <sashiko-outbox-276233@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 3/9] treewide: Prepare for expanding comm length
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216-tonyk-long_name-v10-3-84c6c6e7172c@igalia.com>
References: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
 <20261216-tonyk-long_name-v10-3-84c6c6e7172c@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:22:12 +0000
X-Stat-Signature: 689wzo511ex51th8no1myxs3s3m5ppaw
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A30FB40003
X-Rspamd-Server: rspam01
X-HE-Tag: 1797542534-77588
X-HE-Meta: U2FsdGVkX1+zX9ku+nlExJLkTjaS5T59rmZJJn0wiVZt3aETXD+RcE8eqjiy2e809tSJJXScDzYKKs0Ubq3B+3wQj1vzLqElRGttQX6ZbuOyeB047GvwWCgx7hRpClZZ8eZIz81vM6h1UZZP6+yFJ/LQCSW5oBXFjAmS9q1HSE/TQ/rO5D/BT3y2jno/RJd6fT2bkg1ZW9vL6UYXGngrvGqo9i3p2MvTbQG+vFIFRW9x2Ie29FaMw52auah0m+vCBwL17/dhyqqnKXuFOrU6LE+tbMCQHVy4LLlcdNDv8HcX20xcu1yCdOpe9XGJ8wgwE7FJ7NY4L3NJR9R2PqLarf+WwaZvch1K9Rrzae29tw6t/k2Z9/ZcZwcpy+P0bzlXAXs8sgUjaAvzdJHDLmszyF4LKomdhV7ZIyw9EZJf2hu+B27PpnSyskfUvGa8GdmmoJIRb5uQ6di8Mg3O2cPnpWK38JrIHZytsqPrlLRMMA4vIhgzLE5k8SUuFq/zgHtQIjIECyX86KXl7XIN+6fW9jXxyDtbUefJGMTTMBza2TQZg6E2IvlUv4VxroeEZ8ms9dRLS5Ey1UGNt5xAspjzn+WvwoWDaI0pABMHjI8VkI5pGWKatNSclhuzIFz3FgcR+/Hvv2KURtxcOfK+1WGQ1vl1+ZEV5MuAs5IR2GFgv2I3MAMxI8UKdvBcEvj5SdfdQOMgS7oVVMKEpbHoQLemjOmzHCiveQmYAiBmHP7mUKpQZkoW5SPR0NgWbbjZkKZ/YTNG3Kd0LwboEbzVQxG0PJ4s+Ds/pzLTtub6DizJkN5O1+0NvYe2e99XIlMdxdNUyqCAOTgr2c96YPENtqBlxsSSPeGDkjlR+zb86yauttcZXylli4NJ2va70qtxzPYJl40+FPSyrmSULS23BaewWYYNocn8cu2BG8Jh8Gj1rmFjpRBhB7Kji1qoL8bKdzUCVpd+T30l60PqbrGY7/n
 uZsLh45a
 EA8VsKhSe3Uavjj5mJFE2lNNTTw1hLLeCxLDTokeCzmPqntzyihFBOUNMc+5lrRmuQhknN8Ol9EckJRvhTYRQor27eU/YfVgmorjhoDYJtyerQo2TvgFGDSZZ4fgByCCmAGSOFiZss8t3fMPLcH9EQ1/3PPAGNQjpONCAUvTRHtse5Hd71e8WBQHNR7ovzAHy4TOA5a2Y/NjuEj7BPTAx1DIWYvUdymsEqtAuOSrrusiTkMx7hq9jVEwqP5OPC+kjyHtQXAYsnzxm/qnuenLR/YI49NJI512wTqge+37ve6SQw4ZZ5mP3Tj38ukxilNTNlgDPCCIMjcX4IWkT4otFvEj++aNAFSJMMtlysMQYYckHrW965o8AE4mXWfBXEfYiIJTvI6eoeuAzJSxVkELczXnhltz3ZO5z2C1tU4GdMMZcYLni31ihTMGhIfVpAvCiCpRKax/TRxWGN1KmKLOvcpi84OU+WYVnbDT7Up8/nHIDHUQZ0ztGwNaEuL5vuBTFaZEVj4UXbQFYYVmfM720uhs+MMV2mGtR4fKPOsAV7c/HZoeVdaquhy/JQw1/EwTQhCMhmQACOvk7K6+f1TrBxVWx4qQwjZebJeT9QHh/5lgk6QNa81DUAll9ng8I1L1P9vXvtl3YMv7vrKjkTPIhsFCDhIyri2Xy8rSifWJJHD0F+8Vj+A0uBcBx3KSmUzffBWPvwt8/9Xkr433+BHSIZrSQyXjZkyyq3Befc0L0kNAiXyt7RHe3yRrRDWGesnSBPbRYfX3uGQpga+evMQSzQb7bW+24MoMuIzvJJwJ6EUb3hfwpbKQOud5tifEdbTjS1RLbXwjdd51/Eom0tyRH+7anWIK6p8F7ILh7phfhWDwv2mVOpdMZ0UB3Jtg9qNyayT++
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: oss: off-by-one comm length limit in snd_task_name()
- [Low] treewide: commit message states TASK_COMM_LEN instead of
  TASK_COMM_LEN - 1
- [Low] blktrace: uninitialized stack leak in trace_note_tsk() via
  strscpy_pad()
--

commit 7b11ee9a4fffac86ecad44c5e6704de56513a218
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

treewide: Prepare for expanding comm length

This commit prepares various subsystems for expanding task_struct::comm
beyond TASK_COMM_LEN by capping comm formatting, copies, and comparisons
to the existing TASK_COMM_LEN subset.

> Use `%.*s` with TASK_COMM_LEN to specify how many characters should be
> printed, to match the current buffer length.

[Severity: Low]
Should this say TASK_COMM_LEN - 1 instead of TASK_COMM_LEN?  All six
%.*s format sites in the diff pass TASK_COMM_LEN - 1, which is the right
precision since TASK_COMM_LEN includes the NUL terminator.

[ ... ]

> diff --git a/kernel/trace/blktrace.c b/kernel/trace/blktrace.c
> index 8cd2520b4c99e..1bf122e7bf893 100644
> --- a/kernel/trace/blktrace.c
> +++ b/kernel/trace/blktrace.c
> @@ -214,12 +214,14 @@ static void trace_note_tsk(struct task_struct *tsk)
>  {
>  	unsigned long flags;
>  	struct blk_trace *bt;
> +	char comm[TASK_COMM_LEN];
> =20
>  	tsk->btrace_seq =3D blktrace_seq;
> +	strscpy_pad(comm, tsk->comm);
>  	raw_spin_lock_irqsave(&running_trace_lock, flags);
>  	list_for_each_entry(bt, &running_trace_list, running_list) {
> -		trace_note(bt, tsk->pid, BLK_TN_PROCESS, tsk->comm,
> -			   sizeof(tsk->comm), 0);
> +		trace_note(bt, tsk->pid, BLK_TN_PROCESS, comm,
> +			   sizeof(comm), 0);
>  	}
>  	raw_spin_unlock_irqrestore(&running_trace_lock, flags);
>  }

[Severity: Low]
Can this leak uninitialized stack bytes from comm[] into blktrace
events?

With CONFIG_FORTIFY_SOURCE=3Dy, sized_strscpy() computes len with
strnlen(tsk->comm, 16) and then passes len to __real_strscpy().  Because
__set_task_comm() updates tsk->comm locklessly, a sibling thread writing
a longer name can race in between:

CPU0                              CPU1
trace_note_tsk()
  strscpy_pad(comm, tsk->comm)
    sized_strscpy()
      len =3D strnlen(tsk->comm, 16)
                                  __set_task_comm()
                                    writes longer name into tsk->comm
      __real_strscpy(..., len)
        returns -E2BIG
    sized_strscpy_pad()
      skips trailing memset()
  trace_note(..., comm, 16, 0)  <-- copies uninit tail bytes

When sized_strscpy() returns -E2BIG, sized_strscpy_pad() skips the
trailing memset() and leaves comm[len..15] uninitialized.  trace_note()
then copies all sizeof(comm) bytes verbatim into the blktrace buffer,
exposing up to 15 stack bytes to privileged trace readers.

Zero-initializing comm (char comm[TASK_COMM_LEN] =3D {};) and using
strscpy() would avoid this.

[ ... ]

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 35a5fa67d6f9b..a85729ee62546 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c
> @@ -2486,7 +2486,7 @@ static int snd_task_name(struct task_struct *task, =
char *name, size_t size)
> =20
>  	if (snd_BUG_ON(!task || !name || size < 2))
>  		return -EINVAL;
> -	for (idx =3D 0; idx < sizeof(task->comm) && idx + 1 < size; idx++)
> +	for (idx =3D 0; idx < TASK_COMM_LEN && idx + 1 < size; idx++)
>  		name[idx] =3D task->comm[idx];
>  	name[idx] =3D '\0';
>  	return 0;

[Severity: Medium]
Should this bound be TASK_COMM_LEN - 1 instead of TASK_COMM_LEN?

snd_pcm_oss_open() passes a 32-byte task_name buffer to snd_task_name(),
so idx + 1 < size stays true at idx =3D=3D 15.  Once task->comm expands
beyond 16 bytes, a process with a 16+ character name has a non-NUL byte
at task->comm[15], causing this loop to copy 16 characters before
terminating at name[16].

snd_pcm_oss_look_for_setup() then compares task_name with strcmp(), so
existing 15-character procfs OSS setup entries will fail to match.
Bounding the loop at TASK_COMM_LEN - 1 (or using strscpy() with
min_t(size_t, size, TASK_COMM_LEN)) would preserve the 15-character
limit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tonyk-long=
_name-v10-0-84c6c6e7172c@igalia.com?part=3D3

