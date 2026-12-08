Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85C33606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 00:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdA81uN8
Received: by kanga.kvack.org (Postfix)
	id 94EAA6B05B1; Mon,  7 Dec 2026 19:15:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 900016B05B2; Mon,  7 Dec 2026 19:15:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 815AC6B05B3; Mon,  7 Dec 2026 19:15:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5D8E06B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:15:47 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CBBB11C4651
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:15:46 +0000 (UTC)
X-FDA: 85518897492.11.8603D97
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 30C72180010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:15:45 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DdA81uN8;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796688945;
	b=1Dj44cGeki998jrIBcpnBmwIeRoA1w75CYFHxmzTMM7Rz1CmrJZz0CY7uW7I9NkNnPDAnI
	t0BEgcv0P7F/KCD6asyGPJwefQwxWwAMA+v5ZA1aTuW1YjFrsUs8iUP/Xu9vRmheugri0T
	knhvTqn9pKglN+hYFlg/s23JyBnXW2s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796688945;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uZ/J6K3yb/FsX3BHqQ7SOTZuvFv9Qg3S1wXkiOytCRw=;
	b=BmSF3L9jFFjpxDNP4kYodyhfdXGdk742lyNIRVrAx+ols1f9tNSFWdk593tK3Yom9GpIVH
	DhMLmkbwx9bGbD6zVl1GFmuTvrtlKC+CMfJtOqkayTT5RCXEhfhMLg5a8lpwZCD03Bcaca
	x8e+W8Ei2QVo4l4ZwZ7n0F6WTi2mAAM=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DdA81uN8;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 657F36187E;
	Tue,  8 Dec 2026 00:15:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9064D1F00936;
	Tue,  8 Dec 2026 00:15:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796688944;
	bh=uZ/J6K3yb/FsX3BHqQ7SOTZuvFv9Qg3S1wXkiOytCRw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DdA81uN8RjXOK+TkL1Z9U8rIwHPRUWubwamePuUCThNKIGVmWPfB70M+FjA3uzbFU
	 oTUN58Kv60a0YR8c6EzpHUo63CSigueBELaoHDx7PCjtNvjrLqsjByJFA0IojgU94T
	 9EfCQYF58lQIACvL+M65GACqJ2Qv5jkmfViBOZiaVQdsteztBdZ3OVlPjK6xYuBpte
	 eq7hva9pM2kmKW8aUfyjPONuDSelfaVRtdvRfeiEI/6nS+Xk+13bE+/2ntWkTjDQDQ
	 Dm7lTCNfKcPdT1cZik0dz8FSHCK+luqWgRi5k4eTjdPkbn4/5R3RBfxnqyqLZlYE/R
	 aAtw8111jZ0Kg==
Message-ID: <sashiko-outbox-255448@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 14/21] exec: drop exec_update_lock after the
 credentials are committed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-14-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-14-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:15:43 +0000
X-Stat-Signature: 3hyxod39fy8xbqrh7f5pabrbj5pfcukh
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 30C72180010
X-Rspamd-Server: rspam01
X-HE-Tag: 1796688945-112026
X-HE-Meta: U2FsdGVkX18kxxH4q2EcLYq4EGFcQZYOST4akZntkv7b8UE8Cq0kk8YEXZF4o/RiukV+JYNjWCJFp5Yvpvv4VJzaAxQ+4mWKYxxtZg4PGRqxuweLTc4OWWAFUsntOIIoq9Vp01O5pBakitZh/uBqHnmRfRUASQz14cpi8x6qimGbHreHHaPQvI27vYq+AsjvVvJRtQCLCR3NyKAkA1rPRyv5a7XFHnR3/Ay646KLvKn8AXooVacVzppcuANgdKfYOnxfHjUUOcw/2AK7A1NxkN5mRPiOEmd7Lz67OAdrozYMDwiKtoMbJaH5MNGPM5F0++TlsAUIDVVgBPDFvjSlmdYO44/uRi5X/+ME/LbPxm206x5e2xTMjVwrNWVp5LQTEoJiNNv5w3b3M5U4hVinjx+88SIO5i7KqDohn7vvXR+/3/u654NWPJcFdoHaZndXochEbeWErvesbR+v4dZGyz+8/dQXHKOFVEeHZKY9rOv6L/1X5Eus3gzDB8Q8ZYgl+UlOcNVMNRCws44Ij/XtqFqp5wHTbDCExgRW/TShbZRQ9ZtKWblqZ8PZqd3f6ldpPtiLT6bTJJYKgJAq3pX1NtRX7cLDvlXH13DIc8uZ0yDyjlyydx+l4ZT3evul7dpdiHt2wgwgFXL8K8j1FessG1KjqWmZTbxxlszDHApb7alcE7uCFx+0UYt46IT6/A3Zu59fHt/O0gcbwt5fVpurzd54YA5W9zz4SyJzJzhhkEdUNZiEmpD1fqGGONpd+PR1JiwG1/Jmg+QVlLuTfSbK3lZ0H1XE5/G+Q6YZ+IlLDso1KuUHrdgCAulb6laIutyA0kPW3ygV1U/mPs1hqLw0c2fcA+iyrosbK5o1Onl1FrvXT6Es3rIz9Ivzb1Q+TRm2v80o/7Z7dJTZ+Qq4WH39bTEmnXQVbMT0W6fPohemnVrMaV1FUbgfYov7mYUs4g1ftJ2KeZoNr0hxdlY3prO
 sZ9lHAjS
 wz/BZg0J1gUnQLisTRv4xb2KccIGxCUK51w6XanuEMgSPlCpKo9bJoZPAG3AFGMtt/K4jFvTHujjkiHJTi/WAk/E6TUqkGDLPHSh148ZtLMz+y+23KWQ0DfHsy3EglcnFD846KH+ElEzmXDK15hpoVThN/MOX/fzqR1c/IW+6QG8PF2cWAnFY/bvTRYfruZt1u2DV3EeX6nu58CMYdPHEZRL28o2bakX7iKZwKtHgqC1HJC5SZpG2emgfXmw3f5N+jgqxGJCRehd7GQZgpiKgd2ZMr/+u0YeuiyV4AIkyzES1L5WG/pgUCRgLVfPGaVLcJCcSnSd7ibnfe+9jW8GHS+/UrxBsdUuPN4SuPuZb7GRm7C6AaBnCGj86hbaxyjKluRlzSg15WnDA/fp8g7yFKLAmsqtnrT9glo/s3WFu2U2xoFCElMYbKJ5UpizkS5zLugl0gZaSduS+dc+Rft+7RcKvq21k0KjU43q8WusdzwT69kAb4P9fse/vDNj+C2ih2+1SEd81t8BpUHS5IGSjLa3SaoLixpUQZNFpK8H2L5xh9ZNLSSYu5sQJXZJ046+lnOgNrSj/w4ZMa9FCrieRr8xVbaBfn4dJd533pd7eEY/vRrWrgbfG2eOdpzUPXOqNnvZE10FvLmywh3EdVY/T2+a8oBa/qlxvC7vRT/FpnBJxorna8dVI3f9xL7v5Lrn9wstX/kopGiO6nvTpKo0Lgc4PJJiY3XA/iELzJRQ6lyxUq+jFNmJX25NBPnGg77z4MBP9oqYsKon9Dnhm72+4n4ukTEXUr0JjAFGTd74dmc+Z4DVz9lhL0UrLIzMA2BDIUC+twCKVSlPYElbI3cJ7uGKQGdxYw4ceiZ92BDZzCc0vtsIARtTc9mOIWkY4IWt2kAbV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] exec: early exec_update_lock drop races x86 mm->context.flags
- [Medium] exec: drop exec_update_lock before setup_new_exec() sets
  mm->task_size
--

commit 732b9813591598624797c50625b3714220f0d40d
Author: Christian Brauner <brauner@kernel.org>

exec: drop exec_update_lock after the credentials are committed

This commit moves up_write(&me->signal->exec_update_lock) from
setup_new_exec() up into begin_new_exec(), right after
perf_event_exit_task(), and updates related comments.

> diff --git a/fs/exec.c b/fs/exec.c
> index 29c81c39bc3eb..e039313cefee9 100644
> --- a/fs/exec.c
> +++ b/fs/exec.c

[ ... ]

> @@ -1340,6 +1342,10 @@ int begin_new_exec(struct linux_binprm * bprm)
>  	 */
>  	if (task_exec_state_get_dumpable(me) !=3D TASK_DUMPABLE_OWNER)
>  		perf_event_exit_task(me);
> +
> +	/* The mm, exec state and creds are switched. Let readers back in. */
> +	up_write(&me->signal->exec_update_lock);
> +
>  	/*
>  	 * cred_guard_mutex must be held at least to this point to prevent
>  	 * ptrace_attach() from altering our determination of the task's

[Severity: Medium]
Can dropping exec_update_lock here race with x86 personality setup on
mm->context.flags?

mm_alloc() zeroes the new mm_struct, leaving mm->context.flags at 0.
On x86-64, load_elf_binary() calls SET_PERSONALITY2() after
begin_new_exec() returns, where set_personality_64bit() updates
mm->context.flags using non-atomic __set_bit() without locking.

CPU0 (execve)                    CPU1 (/proc/pid/maps)
begin_new_exec()
  exec_mmap() /* flags =3D=3D 0 */
  up_write(&exec_update_lock)
                                 proc_maps_open() -> mm_access()
                                 m_start() -> get_gate_vma(mm)
                                   test_bit(MM_CONTEXT_HAS_VSYSCALL,
                                            &mm->context.flags)
                                     <-- data race, returns NULL
load_elf_binary()
  SET_PERSONALITY2()
    set_personality_64bit()
      __set_bit(..., &mm->context.flags)

Once exec_update_lock is released, a concurrent /proc/pid/maps reader
can acquire the new mm via mm_access() and race with
set_personality_64bit() in get_gate_vma().  The reader can see
MM_CONTEXT_HAS_VSYSCALL as 0 and transiently omit the [vsyscall] VMA.

[ ... ]

> @@ -1410,7 +1419,6 @@ void setup_new_exec(struct linux_binprm * bprm)
>  	 * some architectures like powerpc
>  	 */
>  	me->mm->task_size =3D TASK_SIZE;
> -	up_write(&me->signal->exec_update_lock);
>  	mutex_unlock(&me->signal->cred_guard_mutex);

[Severity: Medium]
Does moving the unlock out of setup_new_exec() expose mm->task_size as 0
to concurrent readers?

mm_alloc() zero-initializes mm->task_size, and nothing sets it until
setup_new_exec() runs this plain store.  With exec_update_lock already
dropped in begin_new_exec(), a concurrent /proc/pid/pagemap reader can
pin the new mm via mm_access() before TASK_SIZE is written.

CPU0 (execve)                    CPU1 (/proc/pid/pagemap)
begin_new_exec()
  exec_mmap() /* task_size =3D=3D 0 */
  up_write(&exec_update_lock)
                                 pagemap_open() -> mm_access()
                                 pagemap_read()
                                   end_vaddr =3D mm->task_size;
                                     <-- data race, sees 0
setup_new_exec()
  me->mm->task_size =3D TASK_SIZE;

pagemap_read() reads mm->task_size without locking, creating a data race
with setup_new_exec().  When it sees 0, it skips the page walk and
returns a spurious 0-byte read on a live process.

On x86, arch_setup_new_exec() also calls mm_reset_untag_mask() unlocked
after exec_update_lock is dropped, racing with untagged_addr_remote() in
pagemap_read() (though init_new_context() already set untag_mask to
-1UL).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D14

