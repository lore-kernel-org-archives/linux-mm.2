Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2CD36606A322
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCpU198K
Received: by kanga.kvack.org (Postfix)
	id 48C9E6B05B5; Mon,  7 Dec 2026 05:17:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43DB86B05B8; Mon,  7 Dec 2026 05:17:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3800E6B05B5; Mon,  7 Dec 2026 05:17:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0DFA16B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:17:34 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A312540990
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:17:28 +0000 (UTC)
X-FDA: 85516784976.03.28F5E60
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 04BA6160012
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:17:26 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BCpU198K;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796638647;
	b=skZxsyO/itL/Gt4tTmycRqLv46v/3nGsvqdV5RCBTz1KZaAIC0iu2wuLydo6DozjHxMjd5
	FqEdayrY1syTt16bh1rqdynKQzpz3N8O0n/SMY472CM1jAS50t5iWUdq0f6131zRs2o3hd
	1F1QQJEcdKzzfP8sAPeAex5AKE/CBhs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796638647;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KxTMZnVFnGdQHPVEso7kKQ9if60q8IPuhRj+JJHPuB0=;
	b=u3ZUUwl/+e5bd2SW7nA1piFpqrQJNdYvrl38fVN1W4rTrj5r2DEIHoc/6obu6tNdU5lBmd
	r+hLPSnZX1OPWwpG02jW7XmeKZ7em5IQaFAx67wt4MhNR3YaHk6tH6MenI2POEvZTj4x3Q
	4pRFL2dONcv8Kbd3PNn4VWIWADUooDg=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BCpU198K;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 41AD2612AC;
	Mon,  7 Dec 2026 10:17:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 558001F0093B;
	Mon,  7 Dec 2026 10:17:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638646;
	bh=KxTMZnVFnGdQHPVEso7kKQ9if60q8IPuhRj+JJHPuB0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BCpU198K3a/Xv2IdKtj8V/UJZ2BELPbgMuKbpNj056sQF1qciHFqdjtQVROaFd7+Q
	 S2TvCovUn619XQlXV1C+E5Rionk2XbDMbBEBtnbTRbGzO4Av/wjc+LVYhcI4o/pRSk
	 2gdK13Tyupd9keC/u/i6LUBM6lBmY8PmNxqshs+RP6NuKtWKnbJs/6b52A/XnxotJE
	 h/QryRHUB6cfZXMIxe+EvUDv51qLkdwzNC/cR8nyTIJQnI1CE9AI9qGRgbtIRWnU5o
	 H3sXArwLEWUv4H/29UBW9SeYMj02H16aipgRllo19WqUYYZWRm6fpjdpOy1OEkmqGR
	 1//SoNORQ67gA==
Message-ID: <sashiko-outbox-253777@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 19/29] exit: Support P_RUNFD in waitid()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: bpf@vger.kernel.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org, "Aleksa
 Sarai" <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov" <ast@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Andy
 Lutomirski" <luto@amacapital.net>, "Arnd Bergmann" <arnd@arndb.de>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>, "Christian
 Brauner" <brauner@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "David
 Hildenbrand" <david@kernel.org>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Eric Biggers" <ebiggers@kernel.org>, "Georgia
 Garcia" <georgia.garcia@canonical.com>, "Giuseppe Scrivano" <giuseppe@scrivano.org>,
 =?utf-8?b?R8O8bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James
 Morris" <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe" <jgg@nvidia.com>, "Jeff
 Layton" <jlayton@kernel.org>, "Jiri Olsa" <jolsa@kernel.org>, "John
 Johansen" <john.johansen@canonical.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josef
 Bacik" <josef@toxicpanda.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Kees
 Cook" <kees@kernel.org>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "KP
 Singh" <kpsingh@kernel.org>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart
 Poettering" <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Matt
 Bobrowski" <matt@bobrowski.net>, "Mel Gorman" <mgorman@suse.de>, "Michal
 Hocko" <mhocko@suse.com>, =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, "Mike
 Rapoport" <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov" <oleg@redhat.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pavel Tikhomirov" <ptikhomirov@virtuozzo.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Valentin
 Schneider" <vschneid@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Zygmunt Krynicki" <zygmunt.krynicki@canonical.com>
In-Reply-To: <20261207044042.3902629-20-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-20-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:17:21 +0000
X-Stat-Signature: fc8t4rct9kdagjmsfw5iugopn3zrn4x3
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 04BA6160012
X-Rspamd-Server: rspam01
X-HE-Tag: 1796638646-624392
X-HE-Meta: U2FsdGVkX19IXojbJSo302EaZZbgoend4tzXocaiWu0c9IO53Asbm2sDrMxVZPJLH9z8VGKpv2vLADD2mK9LMHGxI+LMgN/JfXmJCtQn6A3tn9shmaloiiGH0T1EbBrOgFjlPRQ4osJJmMZGofhI1tl/PSdKOfHR9pv03Ww9gYyqQ7fcnykHEuydS0F0+UZnSkuWujQc6aLCUpLQWuBJ1zseZmSXVAwRh4e8SdKlbi0rHy/tQ4M445jJcD/34LoFevYUfpGsdu963HC4SKd8PLn1lVZrIwzjX2mwgAvO17i7MWncyIjAQEm3S8ELzDqV6Wdfe+oW3k7g9KKp/PCyHFeXOkY4J23LAZLhvSXwmELUlT/LJpXu4qoTQivxWtx2fVmoyCUybRTFcq73nl5fitdXZwxIoWYYB9YiBGR3zz7sSjLOAVqdSFZKuzuIWXKX5tHF/Bi7mqp5gSmr7cVoZPIgbqkyLEmqQszIMYb1ZuAGWd5oTA3flxrEEwzXlDLpOtzgLg2xPQ2FQCvDOBgxgGy4caBqdywtdqbwFVZusR1hsOgIZDEJEU00D6HNves3cKT2Wyx/QltIbIWGOlj+YlSlS3gWPdZCEfNoYNRdlejq7070xgNpXKylNcwQ4fWR7d6hq9aRNxPKOYZYfIgg7gzuR/W1RFv9hZmwWZs7BIL9JI5yQKvkOHwxZZ+RU67m9skEOKOhcaH5HxnSmzrg2qzIMykUnQed9/Y65lZpSeWH3b/ZmRv3IKWY2+PUoC0/WlRg3rM7xz4aPesRtb313uIDe9jL3LKo5asFodksRP2FAIZpcD7/35Ft2RApazJ5Zkm4cQufonoHNkdiMuEHaWx/6DsQ1FJuZsJc6qc/C0yp2O7/9h2QFUS16HRErEiz+ASBAR5ncV8k+xrUf5WHfaSsBm+6oGCOpJUkz/aIrLcA22SJPps3+HCzUSclP3AsOEgxfIoURuwfk6pWa2Q
 o0LZqkg2
 wX7Y3xT6qmSd9xlduubNn30H+eTqYHcEH+8pdoIsgqXWVR1coqXHPKKqsuWX4O8nuRA6Hj216WGm4Y6Z5N5p1nsnT8hSjKO1Mc+NhzSSTge9/yHmasIGpE9XZQjpAYW1EBXLrHVrbopVkwCU1BvFYYkX4uGiB/isDt8hQxIbI1w8lkhHx1Bdzuj1cEdedYzW+k75VUXVHJPXdo1g0MS43zd6nm0BZwFg2LGM7aHcfN+RqpRk2mCP/T681qFCT1SsrK+hq8BGQb6c6s7/5e3OzKDaCrhIyd3ddRKjYiYGwtGDAd+9oQYFTqx73e5qoGdO1svec4rvDHGTiZ4ezJE9t0Y2NVWIgWgc87Q0G4Szk/GoGnFi8jZruVrJT4KyBXjQXd6pu4Ij1J2+9Psomllf3EqEVymBeU0QhRQAUDWPHD56NyIBXk+PBM0RKltZSZLE1dpzs1SfYUwn8g0OdtuXEIMd1r4V8rjvI1uyGtAPI8DNhmtAgpfMTfGyCxwXNwmTFceqaGCpG2l8+dVogkJHGnTmg6EQB02chHxEyFsQZ2U58YbakRjUEv1uADhS+ch1u4psdceOjG+X+/sEdG/LvWrOQsGKf6MuCqROGljfiFximDkOVWgozfAqxPxVQlLRY7hdpuF6XO6bbimdkaEevFNVSD89Ekyo3vtXfpT+f3aLh5MU2d3uzYsIcL9/Yn3b2EnFQQE4r7MdgcX5Uexj0isWgv1kOIZf3DyO3OiIig7huZ6L8gBXsRAA1w7y0XSO9t09GXMLOmadHXn8IJJ+JATZeHDJYKG3tkdNgDMzqa5LQymuB5xksemBib+BIyUBYKbf3pW5Wf1+miCSxULxGeHLPATBLbSo+Qnuv7jvF0Ul6ks061a56Kxs5TLkUk7ulnfLbFHn9K4gQI19Hse6al/kwgLK/DClJOSlV7ohAi69h3OnaVcVEy/iUKg==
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
- [Medium] runfd: deferred fput in runfd_waitid() can deadlock
  RUNFD_AUTOKILL
- [Medium] exit: P_RUNFD overloads waitid() with non-reaping UAPI
  semantics
- [Low] runfd: missing linux/errno.h include in include/linux/runfd.h
- [Low] runfd: unused linux/freezer.h include in kernel/runfd.c
--

commit 38f7f355afbf47a4b9c2ad662145af98dc81de1c
Author: Jarkko Sakkinen <jarkko@kernel.org>

exit: Support P_RUNFD in waitid()

This commit adds the P_RUNFD idtype to waitid() and wires kernel_waitid()
to runfd_waitid() so callers can wait on a run file descriptor until it
reaches RUNFD_DEAD and read init's exit status without reaping it.

> diff --git a/include/linux/runfd.h b/include/linux/runfd.h
> index b3f425b64baae..910cbcd07fed0 100644
> --- a/include/linux/runfd.h
> +++ b/include/linux/runfd.h

[ ... ]

> @@ -39,6 +43,12 @@ static inline void runfd_exit(struct pid_namespace *pi=
d_ns,
>  			      struct task_struct *tsk)
>  {
>  }
> +
> +static inline long runfd_waitid(int upid, struct waitid_info *infop,
> +				int options, struct rusage *ru)
> +{
> +	return -EINVAL;
> +}
>  #endif /* CONFIG_RUNFD */
> =20
>  #endif /* _LINUX_RUNFD_H */

[Severity: Low]
Does include/linux/runfd.h need to include linux/errno.h for -EINVAL in
the !CONFIG_RUNFD stub?  Right now it only includes linux/types.h, so
including the header standalone when CONFIG_RUNFD is disabled fails to
compile.

> diff --git a/include/uapi/linux/wait.h b/include/uapi/linux/wait.h
> index 85b809fc9f118..fc36f4e12d6e9 100644
> --- a/include/uapi/linux/wait.h
> +++ b/include/uapi/linux/wait.h
> @@ -18,6 +18,7 @@
>  #define P_PID		1
>  #define P_PGID		2
>  #define P_PIDFD		3
> +#define P_RUNFD	4
> =20
> =20
>  #endif /* _UAPI_LINUX_WAIT_H */

[Severity: Medium]
Should P_RUNFD be exposed as a waitid() idtype when its semantics diverge
from the rest of waitid()?

For P_ALL, P_PID, P_PGID, and P_PIDFD, WEXITED without WNOWAIT reaps the
zombie and consumes its exit status.  runfd_waitid() instead leaves the
status reusable on every call and accepts WNOWAIT as a no-op, while
rejecting non-NULL rusage and standard waitid() options.

Because kernel_waitid() short-circuits P_RUNFD before
kernel_waitid_prepare(), IORING_OP_WAITID also fails with -EINVAL for
P_RUNFD unlike the other P_* idtypes.

When pidfd needed repeatable, non-reaping exit status retrieval from
non-parents, fs/pidfs.c kept waitid(P_PIDFD) reaping and paired poll()
EPOLLHUP with an extensible PIDFD_GET_INFO ioctl.  Since runfd already
reports EPOLLHUP in runfd_poll() and has runfd_ioctl(), a RUNFD_GET_INFO
ioctl would avoid locking in an inconsistent waitid() UAPI.

[ ... ]

> diff --git a/kernel/runfd.c b/kernel/runfd.c
> index 065112119c106..7650e2f04b571 100644
> --- a/kernel/runfd.c
> +++ b/kernel/runfd.c
> @@ -19,6 +19,7 @@
>  #include <linux/wait.h>
>  #include <uapi/linux/wait.h>
>  #include <linux/file.h>
> +#include <linux/freezer.h>
>  #include <linux/fs.h>
>  #include <linux/anon_inodes.h>
>  #include <linux/runfd.h>

[Severity: Low]
Is linux/freezer.h needed here?  wait_event_freezable() is defined in
linux/wait.h (already included above), and nothing in kernel/runfd.c uses
any declarations from linux/freezer.h.

[ ... ]

> +	{
> +		CLASS(fd, f)(upid);
> +
> +		if (fd_empty(f) || !runfd_is_file(fd_file(f)))
> +			return -EBADF;
> +
> +		f_flags =3D READ_ONCE(fd_file(f)->f_flags);
> +		run =3D fd_file(f)->private_data;
> +		refcount_inc(&run->usage);
> +		/* Don't pin the file across the wait: release may kill init. */
> +	}

[ ... ]

> +		ret =3D wait_event_freezable(run->waitq,
> +					   READ_ONCE(run->state) =3D=3D
> +					   RUNFD_DEAD ||
> +					   READ_ONCE(run->state) =3D=3D
> +					   RUNFD_NEW);

[Severity: Medium]
Can deferred fput() when leaving the CLASS(fd, f) block deadlock
RUNFD_AUTOKILL if a peer thread closes the last control fd concurrently?

In a multi-threaded process with a shared file table, CLASS(fd, f)(upid)
takes a reference on the struct file.  If another thread closes the last
fd before the block exits, fdput() drops the final reference via
__fput_deferred(), which queues ____fput -> runfd_release() onto current's
TWA_RESUME task_work:

CPU0 (waiter)                      CPU1 (peer thread)
runfd_waitid()
  CLASS(fd, f)(upid)
    file->f_ref: 1 -> 2
                                   close(run_fd)
                                     fput_close_sync()
                                       file->f_ref: 2 -> 1
  fdput(f) -> fput(file)
    file->f_ref: 1 -> 0
    __fput_deferred()
      task_work_add(..., TWA_RESUME)
  wait_event_freezable()           <-- sleeps with ____fput queued

Because TWA_RESUME only sets TIF_NOTIFY_RESUME, wait_event_freezable()
does not wake up or run task_work_run().  runfd_release() never fires
SIGKILL on init, leaving waitid(P_RUNFD) blocked until externally
signaled.

Dropping the verified runfd file reference synchronously (for example via
__fput_sync()) or draining task_work before waiting would avoid this
deadlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D19

