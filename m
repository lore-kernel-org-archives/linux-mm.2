Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB26F606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BU9UJ9aT
Received: by kanga.kvack.org (Postfix)
	id C055B6B0666; Thu, 17 Dec 2026 16:22:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BDDEE6B0667; Thu, 17 Dec 2026 16:22:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF3AA6B0668; Thu, 17 Dec 2026 16:22:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3793E6B0666
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:22:22 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7E8F61404A2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:22:21 +0000 (UTC)
X-FDA: 85554748482.14.549AD99
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id D715640003
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:22:19 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BU9UJ9aT;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797542540;
	b=W6HhY+rG4QQKj5nwGmuVZM0v44ux6TzYvID/k7zZPeEtzPxhFoeZefZlW8096GK9WRIp65
	6WyH6IoCwIMnoDfJMWPKG2gUrL1rPLQ3YCMP3fmlNb4NlW0haglRtrwPHXUqukTCRQoLu8
	EzrudNw9u6dj1NfI2Q1H+aJ9OyaWNeI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797542540;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jDDm8gc8aeqDn8y0z78JJ0/XiU7sKuLzBR4obu8goho=;
	b=ldYmpC225U74iba8qSi+Hd6E1UElvf+6I9qh2EaaIsevfWaoWQy2IgGF4OGF8lKbCmAxTh
	F3RMcdQYghx/qnpuE9mWXJ/WxhrpFreYDp+Qp8mk/fjafUJ2/Wszz4um8Ot+Lg7RA9KQ3r
	eAIiMubbNxGJg9xN06Dl+UVrTGplH8c=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BU9UJ9aT;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6F18661108;
	Thu, 17 Dec 2026 21:22:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7B491F000DC;
	Thu, 17 Dec 2026 21:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542539;
	bh=jDDm8gc8aeqDn8y0z78JJ0/XiU7sKuLzBR4obu8goho=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BU9UJ9aTD6iof99aw2YqDbFSqje6kLPFg0rJ6VymQ126+9pW0D5n32paRD7FRry9o
	 YPUURzivoqfn45euj/3EF5Jr6Dj5nD8evX78wlq48btxwk4/GsSxsXIsFVAiaiX/5h
	 c4S9n16cAWYlxMdPtlv5xiVRAF/TR6FBYNopAMO5eNibAGpdSbYSqH45BcHIoedKz2
	 5NdclFff2uDZCVBVSlIbigyAuTumSV2yU7CIViozp8GNqcBPsBG3zqtbHzxmMV4mqr
	 y82mweVja2WKQghWVSezCf0fc+lO3T/DQlvWlpKrELCC4QgD4gEaDQV5nBpvIDgPEP
	 jDW7zkzul8vRQ==
Message-ID: <sashiko-outbox-276236@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 6/9] prctl: Add support for long user thread names
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216-tonyk-long_name-v10-6-84c6c6e7172c@igalia.com>
References: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
 <20261216-tonyk-long_name-v10-6-84c6c6e7172c@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:22:16 +0000
X-Stat-Signature: z6b1krf7swpozdtn7j785dijx8uebfyn
X-Rspam-User:
X-Rspamd-Queue-Id: D715640003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797542539-446034
X-HE-Meta: U2FsdGVkX188LUSnmdRh1Q14PG0151CmEY3bZer+FcyxOgqZ92gU9wPW9AQoMui1vUljvyLErDGmbgX4IjlzHUczjdYjJCNQzf1wM1ihgVhZrMw41fGq7L/nsEQUl8q2zY1G77XWhr159YFXgpT3b1mY+1yTzCXJf6DCBCOFLubmPQccUzM37+VrCX2VF8J4wMzNosMNlAqR0WDU/zlVsIVJ4yCfTG1mIW+Lv3jbfY4eFfZ13lEOE9qdZN8PlpJgAuLOHQ/G1gsuCgdeLItiRhMzO6E6Z3DAr4xSoGXC5jBWPnblHDwL/h98BZ6ydKHZMBto+sqiQiInYRPYkwGXSZFpMZRmaKl6xCw5FDQFXJZkuKTsBfLHl9xYnweZfUJsMax4YFKfQB65fBatg5Eez1o9jvI3HN4JyCkrmMsjFRIfDyPwkb5RkHBb3Ks1ygR2XUe1SSZJk43U6CypJ977xQ2zY+znu6lsrr9yeCmUw0UoOavsE8xKYO5xZGLadjJFDDOAe6YCpKt9GuE2kDkIY7QsA39WKgTnsatMvsD5a3o3dis58H9laZQIGFj9MH+vwCX7VcjXPJKJK1pVOKIWLUCKOAVHUv0+a6o2Ds1+QPM/dI9DDSKoih8txaJlUGEig6kIHnHEqPBH7n/BiYD2f/4HlhHwNlNCWbp+7QMuzndAiZIqIaA0WjsQvhyJdF4ydlKe3o/LsYseyL7WsBRxyvvjkBj6qlf3Tqua9F50NhxRdY2QHfyx43i91Zmw42E3okRUgaROc2u1NqNOGwXi3tgFkvx3+ScffXEg+FgerAbAqWpDRUP5KKvD95z923h3KasmkEYC7ubjqu2qpuLc7ADJcAii+j9iIhn/cqnbb7cj9sC+OGbfOQXm/oF0/XQxlwAkOqGRtqTZX/5iX+rX/J5jbt+hmu5Zlx8Oclg9muDuuBTQvH/DEdo1pG/O9jBNZE7/ZTfJMqgXFrFE4dl
 NSTt2K6z
 CpZZ/tof2dvFtbdUoHnfQi5l7GQV9tDhV1EyQe4Q8zeclHTp2h1nsSn6WqNtKO2j/IEd1BiuLlK0INQfm64zw85bjA7UvsyOgEsaTdur5HEa1QBmsAf77GSM2+8bThugfjoNgw4AJk0GnTUqiiMbrii8rf3yq3vWUP02QSmQ7o22aceeyZst15gSzM68ZoStdB+MUGSufYh01hsZSLXFlYTv4oVGyN6Y0OPmX0vzUFOlSN7/CjD4cv/8EIjodcHraXhvEvgdp8nSl+yVV5Ns9hd+C4ma0h1UGqggfhOmG1HhnMz7X6ipdoydRYO/wASZ26BrU0pDSpLKsc/e9RMhFva6DOGOsXEk/pHqOWn7mbiZxWDSu8OVJBIEOAAsJatR+jfdfal2czgPlqs4pxkWdTSE2mH6Zo/OIpztC2YZZ5F7x6rAlGRjKH/nJYxKP8QWGwaYJhH1knZcdvHdyxrx+xOWSxUIpR8IOYpW+5sNzaE1BVbvoHr07sopSE8lw85/XIM2cX+xBZtbqaS5++98HomK2OaXAX7m1HzfhLShuNukZTJ9USl+ZYdITSEfnX7qe7DDFjMEK9C6S8l/MMB5hirzIA1w8eEWFZKcG/PI+8wugot+8wW6LV0liGGOL/lksnoUx2npt0KE4/VskbmyEgGdStuewAGtmiqwRarYuBCYa848R1tlJ0/5MceJxO/1kbpzdikLiwIYL+IB4ZLEuMcBjq6wo7Kx9qYUHG2XK4SBw5TZrCg0Wl1l6LLVwFi+kG2D6PMkkD5/kEFkHtxIVXpiefwOhPeP/oSxc6m0mICrVHq0lvcXD2uvA+osWB3djJPp9MmUO8UPunybMdcaKIkaa1c3W9NdNx77EbkhLwMC3DQVa7EmQRPsxHoJjnYXyjV2q
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] prctl: PR_{SET,GET}_EXT_NAME backfill skipped UAPI numbers 17
  and 18
- [Medium] prctl: PR_GET_EXT_NAME omits buffer length and unguarded size
  coupling
- [Low] prctl: unnecessary top-level 64-byte comm zero-init in
  sys_prctl()
--

commit 2314bda6691221924661599ad01d45ca88a27c16
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

prctl: Add support for long user thread names

This commit adds the PR_SET_EXT_NAME and PR_GET_EXT_NAME prctl options to
set and retrieve thread names up to 64 bytes, relaxes the set_task_comm()
size assertion, and enlarges and zero-initializes the comm buffer in
sys_prctl().

> diff --git a/include/uapi/linux/prctl.h b/include/uapi/linux/prctl.h
> index b6ec6f6937195..7fe4afd30926d 100644
> --- a/include/uapi/linux/prctl.h
> +++ b/include/uapi/linux/prctl.h
> @@ -56,6 +56,10 @@
>  #define PR_SET_NAME    15		/* Set process name */
>  #define PR_GET_NAME    16		/* Get process name */
> =20
> +#define PR_SET_EXT_NAME    17		/* Set extended process name */
> +#define PR_GET_EXT_NAME    18		/* Get extended process name */

[Severity: Medium]
Should PR_SET_EXT_NAME and PR_GET_EXT_NAME be appended after PR_SET_CFI
instead of backfilling 17 and 18?

Those numbers have been unused since commit 651d765d0b2c ("[PATCH] Add a
prctl to change the endianness of a process."), and newer options have
been allocated sequentially at the end of the range.

Reusing 17 and 18 lets existing seccomp-BPF policies that filter prctl
options by numeric range (such as option <=3D PR_SET_ENDIAN) silently
permit the new calls, and collides with tooling expecting unassigned low
numbers to return -EINVAL.

[ ... ]

> diff --git a/kernel/sys.c b/kernel/sys.c
> index 6a72c7e644e70..019e64841fc58 100644
> --- a/kernel/sys.c
> +++ b/kernel/sys.c
> @@ -2538,7 +2538,7 @@ SYSCALL_DEFINE5(prctl, int, option, unsigned long, =
arg2, unsigned long, arg3,
>  		unsigned long, arg4, unsigned long, arg5)
>  {
>  	struct task_struct *me =3D current;
> -	unsigned char comm[TASK_COMM_LEN];
> +	unsigned char comm[TASK_COMM_EXT_LEN] =3D {0};
>  	long error;

[Severity: Low]
Does comm need to be zero-initialized at the top level of sys_prctl()?

The commit message says =3D {0} prevents PR_GET_EXT_NAME from leaking stack
memory without CONFIG_INIT_STACK_ALL_ZERO, but strscpy_pad() already
writes all TASK_COMM_EXT_LEN bytes (zero-padding after the NUL, and
writing every byte on truncation).

Keeping a 64-byte zero-initialized array here adds 48 bytes of stack
frame and redundant zeroing to all unrelated prctl options.  Moving the
PR_{SET,GET}_{EXT_,}NAME handlers into static helpers (like
prctl_get_auxv()) and dropping =3D {0} avoids both.

[ ... ]

> @@ -2616,6 +2616,23 @@ SYSCALL_DEFINE5(prctl, int, option, unsigned long,=
 arg2, unsigned long, arg3,
>  		if (copy_to_user((char __user *)arg2, comm, TASK_COMM_LEN))
>  			return -EFAULT;
>  		break;
> +	case PR_SET_EXT_NAME:
> +		if (arg3 | arg4 | arg5)
> +			return -EINVAL;
> +		comm[TASK_COMM_EXT_LEN - 1] =3D 0;
> +		if (strncpy_from_user(comm, (char __user *)arg2,
> +				      TASK_COMM_EXT_LEN - 1) < 0)
> +			return -EFAULT;
> +		set_task_comm(me, comm);
> +		proc_comm_connector(me);
> +		break;
> +	case PR_GET_EXT_NAME:
> +		if (arg3 | arg4 | arg5)
> +			return -EINVAL;
> +		strscpy_pad(comm, me->comm, TASK_COMM_EXT_LEN);
> +		if (copy_to_user((char __user *)arg2, comm, TASK_COMM_EXT_LEN))
> +			return -EFAULT;
> +		break;

[Severity: Medium]
Should PR_GET_EXT_NAME take a buffer length in arg3 instead of
unconditionally copying TASK_COMM_EXT_LEN bytes?

Permanently binding arg3 =3D=3D 0 to a fixed 64-byte write repeats the
extensibility limitation of PR_GET_NAME instead of taking (addr, len)
like prctl_get_auxv() and returning the full length.  PR_SET_EXT_NAME
likewise rejects arg3 and silently truncates names past 63 bytes.

In addition, PR_TASK_COMM_EXT_LEN in include/uapi/linux/prctl.h is only
linked to internal TASK_COMM_EXT_LEN by a comment, with no static_assert
or BUILD_BUG_ON.  If TASK_COMM_EXT_LEN is ever increased, PR_GET_EXT_NAME
will compile cleanly and overflow 64-byte userspace buffers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tonyk-long=
_name-v10-0-84c6c6e7172c@igalia.com?part=3D6

