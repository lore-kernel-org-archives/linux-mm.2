Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4656606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 01:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mV9Q54iv
Received: by kanga.kvack.org (Postfix)
	id 9A2DA6B05B3; Sun,  6 Dec 2026 20:40:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 953C36B05B5; Sun,  6 Dec 2026 20:40:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D7436B05B3; Sun,  6 Dec 2026 20:40:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 355486B05B3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 20:40:36 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AEE7D8088F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:40:35 +0000 (UTC)
X-FDA: 85515482430.02.5C37BA5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 1D5442000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:40:33 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mV9Q54iv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796607634;
	b=yEQT+r2Ilu3Y9BsKAftS8P036fgLw3jk5p5K5VGwMjbCreKbyMY7V72nwh9+ltHszTtCZO
	wpQcyraqwyJr16FZhBXpSGfE3u+tk3vCaInm19XfSXWEjWx9Cu5omaNWM3w6W+eq1bhy1O
	Mp3phbIGNUUmVnXkIEGf6wDyJZVI8FA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796607634;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ETYuIkZsgRJtmVHNwVV9yu7kC2ivXVF/klbH7pTNWU0=;
	b=yCKxqmaHELAnS/Eh1/ieaDcHIlyj+oJPVkuSPcEB0ZuxhQJYLA3EA72zS8U78BqpcNujtu
	MS+i/7qej2eyDHwYhAW1ushr0SBV1do/mN7QYtCkltG/JecsFVRBW46cwNnnByhZQLq25+
	bHIwEoGRUlNZoLv5QOlOuEJLEa8J8ao=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mV9Q54iv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A372A60EE9;
	Mon,  7 Dec 2026 01:40:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C4EF1F00936;
	Mon,  7 Dec 2026 01:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796607633;
	bh=ETYuIkZsgRJtmVHNwVV9yu7kC2ivXVF/klbH7pTNWU0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mV9Q54ivNQ9UXipsAgGx01SP3+0W1ic+oeQfwztjc3ZkAxe2Vc06cpzyan24pah5U
	 E6ZyrlnGWQyfCxAdpM8bH7HoW/NhSMIFB7wXRSyUkhgFxmDcaUGUYbZrrRNGJJ27bR
	 jfwm9WmvQQcwUr+fLDG6jH8xHx/avRxnS7iaXDjtA1cfhYHKbUPrJ0a1K3ipRRcmds
	 +TX3BveKhabaccD6LCspFoEplPZAzUl8gp3A/QvLiD2fbR3clSt1wlG/5DQ46809kF
	 ICBYBlsoFaa4m2ANIyd4uvb7dngMmmh11IJOIwdKJhKRJ8bcVJlJzWRtvAZJJtw/bb
	 on6kl4n3hyRqQ==
Message-ID: <sashiko-outbox-253096@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 6/7] prctl: Add support for long user thread names
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261205-tonyk-long_name-v9-6-98244983d8b3@igalia.com>
References: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
 <20261205-tonyk-long_name-v9-6-98244983d8b3@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:40:32 +0000
X-Stat-Signature: btm74f4u361p6d76xnz5wdih3xqt3sz6
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1D5442000C
X-HE-Tag: 1796607633-52759
X-HE-Meta: U2FsdGVkX1+ADsok9eMdldi+qbbaynYGJemCoBB5SYZA+hp+0TbNmaAkVnsS65wJE/eb43JUB2d0inBAKD7emNyfC/vv/EzO/5+0ROD+kbwAUhzh6SBfdI1M3MrgtUnhwvliqf9hWFvxdxAp03+4iOHwH3MgZAPfjNW6+JMKmdsrXuJ1VMTEWpf2l5sWn/5A0igmkvRixyleTu9H841nPplx8nFbNtb5JeHQhvzGluSWdiJIpvmOv2oqofpRHURLf1pcTTM2pf0K2KclAsXSN13onG9xH2vlCz2bGPz1BJZon8gJ9+zKhGShg0U3YzXwwRkDNJkcmwu6RJanNngI7l+4TLcIHNHSRbb+p0xg5X/Snh1AZ+WOS6UQAJmlAbXvBse5L50WBvngi1HLIFkfd2LdMHvOlLYhnv5Y5cSXJtIGdtlkcQYQRVSU0EOMtyFs0LRb/pGjTakHmuLH6W1LxNEdPvmKD+GKZ55GUUo0dhtZqvXK5dhcQvwE3q5qBplx/EwLw54wGc1y92EGMecIvTiWqqcAUy58hw9N5pX5wXT7kh8YcmtwqHoeILtPIiu5C+p3/giC7X6NsmCxGOiCL/1WQZAwQ61QDLaprBTvmCkOsC0wFLvZznW79cPHsHQWg2vHH0NxxF1IxjbXu8UN7VRnkni1SHubrIJnOExVKpY0pqDLwRoZf7uJuwdTOP8OMLZrQr0TticbSYDgE+0Z93Zmerd0IAeDQ1cVl79hC+T2eDbaw05mUHe+pDnhLiPQCzMa/VErEqQh5YIYBaVExvanbw1zXDgxsNCriae1km2P3cp8I6fTTjr8h6j4NtBAV6Jemk8ziTe4c/50p3GU6+fuVaX//MNW+6WP4r0a1IaHYZLrEr3U9r1yvQ5gp7laje+L8pCeoCeXN+BztxY6hZB109x+D/GS6/xCr2fouxvMbwHJZvt0IYz0X2+5aRVCLvOm2jJtmgazlYkCT85
 ZpCXpkM9
 qG7q9D9v6aLIDA525DYEisMQExpaR99q0fSiPwHHR8zzMjzxmo7jZzUno6TlOg4HEi0c4uEZC5ppl8b7ShhDD1+Bo0psC0PkkZn5sLeW9eEG8Nzhzjs54d9nM/Njzi4mzCw/H3Y6EXT1kelmRGy0y1PLaxR53i4Z53VUiJp7yUeqVayWOVSeo9ezxoXnAczW5AokL+RS+Tp1CoflIXOAcctG1PbyPbGIE2zvIJw5SOR7OLieEUUpmW3DGiAzv1pSzYEzygQzq0PZVFWCLSwCpVTQNDw1wiLqdMEydLwm0j6PBEj3d40hAsoRWSldkJhNQ+CyuKojF7jwPtr7QxeZ3bxdro0mqyvxt/dr4vTiNoBKGpwJAjQJZAjz36E7duXToHMXeJX/rYB+n+re2/AOw6Zi/otJ7R5enfm9O+kiWnwrkKV53cOlzX77j97U8h164jlCtUnIojOUH/426Qq2D5YlUh4gmaq8fj7e+xNyCfNi5cbd8qjADASvpgfxtldr5vKyjiuoO/H8Cf3xSNedePpyPFYlZhMVq4zprRBl6hCgM8UbFKlUu3TVtjQEYR+tBMTZiwVGDcbMoVGIb5gTctZtQvqk7i57oWKdfdmcSJ+clcKoE4Lzp5fkgCRcyoH7ZDrzVfeSDe+4WUpVk7okVREZrZ+6+7YlHLQMHyItzN402AyvTcMvpDXbEK49jOYkI5AL8D8IjkUQLs6lVkiIM9b4cVPkjT8nxgp1QnEN6Pm6qKnXYYI3SkiV6G3sZE9QJ4V2SrpKDtvFrp87eVDr/2xps4+FRANbl0RvPAJ76+49GMBFfSzDS+rSnDan3tPyohaY5st4Z/kPIWPhIU3uud3oygGmR1/F6DbZ81RtNE6bc1MYycj8j4ZQ2DYRjBwaNzKTKIoLgj5WtOJrQkGa/KLRnGrtD73LofpZI4H5Y6WY2EPo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] prctl: TASK_COMM_EXT_LEN macro in uapi prctl.h collides with
  sched.h enum
- [Medium] prctl: PR_GET_EXT_NAME omits buffer length and hardcodes
  64-byte copy
- [Medium] prctl: PR_GET_EXT_NAME skips zero-padding on fortified
  strscpy_pad() race
- [Low] prctl: commit message omits new UAPI contract and sched.h change
--

commit bd547218cb27b5beda78669f9265e97944d0a7a1
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

> prctl: Add support for long user thread names
>
> Add support for getting and setting long user thread names with
> PR_{SET,GET}_EXT_NAME.
>
> Signed-off-by: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

[Severity: Low]
Could the commit message describe the new UAPI contract and the
set_task_comm() change?

It currently only restates the subject, without explaining why a new
prctl pair is added, the expected arguments and 64-byte truncation or
NUL-padding behavior, or why include/linux/sched.h relaxes the
BUILD_BUG_ON() in set_task_comm() from !=3D to <.

[ ... ]

> diff --git a/include/uapi/linux/prctl.h b/include/uapi/linux/prctl.h
> index b6ec6f6937195..b536c2fe382b6 100644
> --- a/include/uapi/linux/prctl.h
> +++ b/include/uapi/linux/prctl.h
> @@ -56,6 +56,11 @@
>  #define PR_SET_NAME    15		/* Set process name */
>  #define PR_GET_NAME    16		/* Get process name */
> =20
> +#define PR_SET_EXT_NAME    17		/* Set extended process name */
> +#define PR_GET_EXT_NAME    18		/* Get extended process name */
> +
> +#define TASK_COMM_EXT_LEN 64

[Severity: High]
Does defining TASK_COMM_EXT_LEN as a macro here collide with the
TASK_COMM_EXT_LEN enumerator added to include/linux/sched.h in commit
"sched: Extend task command name with TASK_COMM_EXT_LEN"?

include/linux/sched.h includes <asm/processor.h> before that enum.  On
arm64 (via asm/pointer_auth.h) and riscv, asm/processor.h pulls in
<linux/prctl.h>, expanding TASK_COMM_EXT_LEN =3D 64 into 64 =3D 64 and
unconditionally breaking kernel builds on those architectures.

Exposing an unprefixed TASK_COMM_EXT_LEN macro in
include/uapi/linux/prctl.h also pollutes the userspace prctl.h
namespace, where constants use the PR_ prefix.

[ ... ]

> diff --git a/kernel/sys.c b/kernel/sys.c
> index 6a72c7e644e70..e8867a276752a 100644
> --- a/kernel/sys.c
> +++ b/kernel/sys.c
> @@ -2538,7 +2538,7 @@ SYSCALL_DEFINE5(prctl, int, option, unsigned long, =
arg2, unsigned long, arg3,
>  		unsigned long, arg4, unsigned long, arg5)
>  {
>  	struct task_struct *me =3D current;
> -	unsigned char comm[TASK_COMM_LEN];
> +	unsigned char comm[TASK_COMM_EXT_LEN];
>  	long error;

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

[Severity: Medium]
Should PR_GET_EXT_NAME take a caller-supplied buffer length in arg3
instead of hardcoding a 64-byte copy?

Rejecting non-zero arg3 commits arg3 =3D=3D 0 to writing 64 bytes into arg2,
repeating the fixed-size ABI limitation of PR_GET_NAME and preventing
future comm length extensions or the len =3D=3D 0 size-query pattern used by
prctl_get_auxv().

Similarly, PR_SET_EXT_NAME rejects arg3 and silently truncates names
longer than 63 bytes rather than accepting a length or flags argument or
returning an error on truncation.

> +		strscpy_pad(comm, me->comm, TASK_COMM_EXT_LEN);
> +		if (copy_to_user((char __user *)arg2, comm, TASK_COMM_EXT_LEN))
> +			return -EFAULT;
> +		break;

[Severity: Medium]
Can this leak up to 63 bytes of uninitialized kernel stack memory to
userspace when CONFIG_FORTIFY_SOURCE=3Dy and CONFIG_INIT_STACK_NONE=3Dy?

comm is left uninitialized on the stack.  Under CONFIG_FORTIFY_SOURCE=3Dy,
sized_strscpy() reads me->comm in two unlocked passes (strnlen() then
__real_strscpy()), while a sibling thread can concurrently grow me->comm
via /proc/self/task/<tid>/comm:

CPU0 (PR_GET_EXT_NAME)            CPU1 (sibling thread)
strscpy_pad(comm, me->comm, 64)
  strnlen(me->comm, 64) =3D=3D 0
  len =3D 1
                                  comm_write() -> __set_task_comm()
                                    me->comm[0] =3D 'a'
  __real_strscpy(comm, ..., 1)
    comm[0] =3D '\0'
    returns -E2BIG
  /* skips memset() on < 0 */
copy_to_user(arg2, comm, 64)      <-- leaks comm[1..63] from stack

Because sized_strscpy_pad() only runs the zero-padding memset() when
sized_strscpy() returns >=3D 0, ignoring the -E2BIG return copies the
unwritten bytes of comm to userspace.  Zero-initializing comm or using
copy_task_comm(comm, me, TASK_COMM_EXT_LEN) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-tonyk-long=
_name-v9-0-98244983d8b3@igalia.com?part=3D6

