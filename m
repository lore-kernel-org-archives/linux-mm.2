Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE31C606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 01:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEHcjpQD
Received: by kanga.kvack.org (Postfix)
	id 55CC96B05B2; Sun,  6 Dec 2026 20:40:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50DD26B05B4; Sun,  6 Dec 2026 20:40:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3FBE16B05B5; Sun,  6 Dec 2026 20:40:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0C63C6B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 20:40:36 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 20A40C0865
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:40:32 +0000 (UTC)
X-FDA: 85515482304.15.28EFAB4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 7DB4D1C0006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:40:30 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fEHcjpQD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796607630;
	b=2LTuBtpRa4ceRBZ0B1vK/IcJAVt2dV6T569dZvQjnmqqvkpjadCsc/QBdg4atJvlxQ2gxg
	ybBIdjcR+35NFr60TxO+Cr6+n4fHznU1flCrCPaTTxxaCxH8WVz1ijGlfsg06f1RgZ7oMm
	iN46ZqPp/q3miNJAdpte5F2Sn7Jso0I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796607630;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZhG1yM98JRNYcb7Tq/c9wzR1LRGR5yo3UKoaMCbUXAY=;
	b=NK+b3ke6sSQe1IKygJxn/4E7gNESKK4rHg8IhDw6gaaGFZMt8CKNSNoTdz4Tt05KHSCwGr
	yb7jOxvLZClLvIXCZloDpE7QwOeoOaTFirGjVuHmenVnQv3MWspUbA5zUypsAVGafDD21X
	xUPAXKHV1L4OEICRxWM2jSrYqfGKzkQ=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fEHcjpQD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BF81A60EE9;
	Mon,  7 Dec 2026 01:40:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEA901F0093B;
	Mon,  7 Dec 2026 01:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796607629;
	bh=ZhG1yM98JRNYcb7Tq/c9wzR1LRGR5yo3UKoaMCbUXAY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fEHcjpQDhUgn5ILrrzGTF7mDO8n8fDg6/vr+JmoPN2V974e5iYcOXhkakaxV5zsSx
	 TMb9C/yMBY1q4tJoTJhIy0XMAu6iZ2HBXxhIsKWHlOkspLaYpYpNvbzuW6agoKsQcv
	 NelgVMvRPE2UqYhnjimRgxHkANfJ7zL+wCWQoczo3T/mbyeaO+tcIGy305wX1eAv3L
	 4s8X/DdiLo25cLjlEMKtN9eZm5M0+RVvI+cGSgN6+aEL4cXb4KtuslUFmKERUtTlrz
	 /A5dITReYf7C9tD6FnUYpHCjYwTHL0U+iqzUNeI/EslWiYYDPdUZtX8iQ2NVrLcHAM
	 vcXL2dScG1AKw==
Message-ID: <sashiko-outbox-253093@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 3/7] treewide: Prepare for expanding comm length
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261205-tonyk-long_name-v9-3-98244983d8b3@igalia.com>
References: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
 <20261205-tonyk-long_name-v9-3-98244983d8b3@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:40:28 +0000
X-Stat-Signature: fk5u8pqcwiq5zzdcamuss37wtcixrg6o
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 7DB4D1C0006
X-HE-Tag: 1796607630-650521
X-HE-Meta: U2FsdGVkX18quEaZ8aUn5FACLdswHZkDDtZw2KlsihJ37FHW1yQnFWbQSPpyGmv28uxGa3ahcL5717yMFIDrWFDYyXPMkQwG3KFK8Js4ONB75b69Elg4K4uz3zgCCFF/UpVuU8PwLTu1t3pGxaBM53ArYXF4TmVdQmUgkEyDFiHXRi3+iaLCbxNfQxOZsUiKLho70CK93emv531d4U6Y5nPSexcUjX5eY7puCoPYNUQqaRMLoRvslXVuoNGr7EF2zDqv+8oWNEB7Ipvg5CBneAE29WgsIMlCofcMP0s3g5cAdBW4SprdYVQxpFp6IGD0WyGSkpMOvMK8IC2HTOh93ydBZrK6DpOd6ZQU8vQ7HX4w53FE83mP2YZ0BMbsSIt8klBw8Ehl/mDT/CDVgYlc1OYjwoDSgNeSi5OzyqeE0LeuE68n6pXUX0LUolmsJ7iyXCjeatQj4hBFdFkjSEUIEZ+GSkT/dVrKluRVF9O31/FWLTjRxcNBR67DP5cD+dfRQeJmIe/LSOUfCQqL6gY4XYBV15EeDHRpaAyyRVvMdfY4fNY6fjNUrKMlHfMJSPr0DB6IH9ctKM/H2rI+yucPmA++5n/eoptY1/xGvlF3e3KZ9Bn4gRSgsu5K+/Sp014eKrnZ7xM1V4LLqgGN9rP66kdmXGuGlW5muuXaeKQKE5M9Wme9KtgHjlHXt/3OrA0F53e8p+EAavI7FSJEzawIQRknFFTknqTM8YjdGu6VoWWCqnbRRsDrcbaN5ouPb+/iI/1oUqijwexj6tccOHxDO7UxdZug6CEmvqOYREVayni0rTU47KcutbWm5NNaaopm2LFs9B9qLXbWQNZzlYJhZ9uekvtARpKW/5HPsFP8mXvKCy+FXRkeXxHWol4LHD+n+WXISpShLnv6qDzlREpMDHI+yti3QpTc7Y+llh3hjIZ2y/YATStSEQTTB/QyF8kP1K7Sk2/RXg2FdEACwLH
 YEqB0Q88
 uZaGSyBWBRN3sUZDq0YTRxz6mIrYvQrniWINyl2PHiXOpCgmVUSZlxmzpt4WqRRelLl88HoJzlHZgIYh0OmZob9ToI+3NrjsPYr85alY3V4ZBmoh7/+5KplWeUREd4tb8NFIw4mIunfPNTqfCxUjHWZ+GF2SN4ieEXEolBk2f7OAdP1dlMH7Jm17qMC7Ga/OKBKcrNdwmuXoUh/3uhdxGPPEa3vE9+7RiIXOLSkMrik6NcEHK1EazixCPxqFe4+HG3PjPwrU18ve038OU1Hd9y2sqR4DXRf6zu70y3//SlVvElDyPL/Hfc7UJnj10fdkkQH9IOLUZ5BdhfrP0hzINjV1ZC8e8Za6NOe3Cvbd5KazuTkR+HUYtbzrSdhkoL6CRO8SZblENzeCU6CS7c5yq0EnZSeakDi8YCcpw8AzTUzhVc5dbnY0hWxlhK5y/TC4BmMZQ/iX7fynbtFVYyuCPCYD2QqeLwXDoNw4yShdaQhyAV/20umEVH4R+6+PrOOLPydU1xq6YhvetrO/2idzNCQN/84q5T8itqId0h+cGsVgfIXwpfMF3T/tJgsveZDdEvgrzD4mKNNE6m1SqgLPRNzSmlFeLOWOn/vRX4Tg0XlJNyRKPYEk3Z1fgjNt3RsxfjJ4Nt1ieSkUSejdv8yHjw9BnRf5XqD4MqhLEiHOFfVgKgigNJ6qstBNteOl9dFAfba4LOZMqGU3I/QaaK2A1HwfHZh/5u/NBY7oE3sPFw8UZFhmkkFMKrcXm1YFqcObUAtbM6CxCwFIUqjHWk+nXBc2TRGzsQ9u7BTTNAr3HB0fLx3SCfjeqtPuGGsfb1xHF/8cUBKFTHJpL6xhL82TH5YINBg2jPcKQv75G1OjzGcZcRj6ah6MnoS70A6m8ELasqVvrWpwOAoh7dGRI/sRIpShj0C5/tjkIVICsxjraZqato1g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] stm: strscpy_pad() in stm_char_write() omits current->comm and
  breaks build
- [Medium] drm/i915: intel_display_driver_check_access() misses
  allowed_task comm cap
- [Low] drbd: drbd_thread_setup() caps current->comm to TASK_COMM_LEN
- [Low] treewide: commit message has \n typo and inaccurately describes
  changes
- [Low] blktrace: redundant strscpy_pad() under raw spinlock in
  trace_note_tsk()
--

commit 78cf69b4efad616f2cbe2d0c0640f37b21fd0a13
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

> treewide: Prepare for expanding comm length
>
> A lot of code make assumes correctly that current->comm has a length of
> TASK_COMM_LEN. Before expanding struct task_struct::comm, prepare the code
> to work with only the TASK_COMM_LEN subset of it.
>
> Use the optional size argument for snprintf to make sure the copy will
> match the destination size. For strncmps, set the compare to one less byt=
e,
> so the compare can work if one string is capped by TASK_COMM_LEN and have
> a \n as the final byte, while the other string has a character on this
> position.
>
> Signed-off-by: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

[Severity: Low]
Is this commit message accurate?  A TASK_COMM_LEN-capped string ends with a
NUL byte (\0), not \n.  Also, snprintf() does not have an optional size
argument; the i915 and nouveau hunks add a %.*s precision specifier to the
format string instead.

The changelog also omits the changes in kernel/trace/blktrace.c,
kernel/trace/trace_events_filter.c, and drivers/hwtracing/stm/core.c.

> diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_mai=
n.c
> index 890d1c898f239..c2f4929a10282 100644
> --- a/drivers/block/drbd/drbd_main.c
> +++ b/drivers/block/drbd/drbd_main.c
> @@ -304,7 +304,7 @@ static int drbd_thread_setup(void *arg)
>  	unsigned long flags;
>  	int retval;
> =20
> -	snprintf(current->comm, sizeof(current->comm), "drbd_%c_%s",
> +	snprintf(current->comm, TASK_COMM_LEN, "drbd_%c_%s",
>  		 thi->name[0],
>  		 resource->name);

[Severity: Low]
Should this keep sizeof(current->comm) instead of shrinking the bound to
TASK_COMM_LEN?

drbd_thread_start() creates the thread with kthread_create() using the same
format string, so copy_process() populates current->comm up to
sizeof(current->comm).  Once task_struct::comm is expanded, writing only
TASK_COMM_LEN bytes here truncates names for longer resource->name values a=
nd
leaves stale non-zero bytes past index 15, breaking the zero-padding invari=
ant
of task_struct::comm.  Keeping sizeof(current->comm) or using set_task_comm=
()
avoids both.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_display_driver.c b/driver=
s/gpu/drm/i915/display/intel_display_driver.c
> index 204810a11e463..782d1590e7c67 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_driver.c
> +++ b/drivers/gpu/drm/i915/display/intel_display_driver.c
> @@ -443,8 +443,8 @@ bool intel_display_driver_check_access(struct intel_d=
isplay *display)
>  	    display->access.allowed_task =3D=3D current)
>  		return true;
> =20
> -	snprintf(current_task, sizeof(current_task), "%s[%d]",
> -		 current->comm, task_pid_vnr(current));
> +	snprintf(current_task, sizeof(current_task), "%.*s[%d]",
> +		 TASK_COMM_LEN - 1, current->comm, task_pid_vnr(current));
> =20
>  	if (display->access.allowed_task)
>  		snprintf(allowed_task, sizeof(allowed_task), "%s[%d]",

[Severity: Medium]
Should the sibling snprintf() for allowed_task also cap
display->access.allowed_task->comm with %.*s and TASK_COMM_LEN - 1?

allowed_task has the same TASK_COMM_LEN + 16 size as current_task, and
display->access.allowed_task is a struct task_struct whose comm will expand
too.  Since drivers/gpu/drm/i915/Makefile enables -Wformat-truncation
unconditionally (and -Werror under CONFIG_DRM_I915_WERROR), leaving this
call unbounded will trigger a build warning or error once task_struct::comm
is expanded and truncate the [pid] suffix in the debug message.

[ ... ]

> diff --git a/drivers/hwtracing/stm/core.c b/drivers/hwtracing/stm/core.c
> index c7715439964e8..387f7596c0a9f 100644
> --- a/drivers/hwtracing/stm/core.c
> +++ b/drivers/hwtracing/stm/core.c
> @@ -634,7 +634,7 @@ static ssize_t stm_char_write(struct file *file, cons=
t char __user *buf,
>  		char comm[sizeof(current->comm)];
>  		char *ids[] =3D { comm, "default", NULL };
> =20
> -		strscpy_pad(comm, current->comm);
> +		strscpy_pad(comm, TASK_COMM_LEN);

[Severity: High]
Does this drop current->comm and break the build when CONFIG_STM is enabled?

The two-argument strscpy_pad(dst, src) treats its second argument as the
const char * source string and enforces __must_be_cstr(src), so passing
TASK_COMM_LEN fails to compile.  If the policy lookup is meant to use only
the TASK_COMM_LEN prefix, declaring char comm[TASK_COMM_LEN] and keeping
strscpy_pad(comm, current->comm) also avoids leaving uninitialized tail byt=
es
in comm once task_struct::comm is expanded.

[ ... ]

> diff --git a/kernel/trace/blktrace.c b/kernel/trace/blktrace.c
> index 8cd2520b4c99e..edc1377c3e3cb 100644
> --- a/kernel/trace/blktrace.c
> +++ b/kernel/trace/blktrace.c
> @@ -214,12 +214,14 @@ static void trace_note_tsk(struct task_struct *tsk)
>  {
>  	unsigned long flags;
>  	struct blk_trace *bt;
> +	char comm[TASK_COMM_LEN];
> =20
>  	tsk->btrace_seq =3D blktrace_seq;
>  	raw_spin_lock_irqsave(&running_trace_lock, flags);
>  	list_for_each_entry(bt, &running_trace_list, running_list) {
> -		trace_note(bt, tsk->pid, BLK_TN_PROCESS, tsk->comm,
> -			   sizeof(tsk->comm), 0);
> +		strscpy_pad(comm, tsk->comm);
> +		trace_note(bt, tsk->pid, BLK_TN_PROCESS, comm,
> +			   sizeof(comm), 0);
>  	}
>  	raw_spin_unlock_irqrestore(&running_trace_lock, flags);
>  }

[Severity: Low]
Can strscpy_pad(comm, tsk->comm) be hoisted out of the loop and before
raw_spin_lock_irqsave()?  tsk->comm does not depend on bt or
running_trace_lock, so copying it once beforehand avoids repeating the copy
inside the IRQ-disabled global raw spinlock when multiple block devices are
traced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-tonyk-long=
_name-v9-0-98244983d8b3@igalia.com?part=3D3

