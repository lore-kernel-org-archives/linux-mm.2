Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1EFA3606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ms7zIhBh
Received: by kanga.kvack.org (Postfix)
	id EC59B6B00EF; Mon,  7 Dec 2026 06:09:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E766F6B05B0; Mon,  7 Dec 2026 06:09:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D65FC6B05B1; Mon,  7 Dec 2026 06:09:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A6E906B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:09:42 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 31E40A8663
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:09:42 +0000 (UTC)
X-FDA: 85516916604.09.C3DD442
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 724821C000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:09:40 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ms7zIhBh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796641780;
	b=fmlu4Brm0+aiJvd/CvyOY56DKUyjqF6oFmEyFFg/F41JG5FZXCrK2NSQRc9Iuyf8vhcML3
	rdaUzvIwbGdOZj1Z4UwfaPxA7dmlqfIvheBlCP6cTiRb+hYtJHEt6XBt0+9LuXmyAufmLY
	FTFOXdlkxajcjAqg37sKh2FZg2GLgqY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796641780;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FspK5BS36dZcgj5hrTL5MGGxLst7jRUCm9+fdn3xTDs=;
	b=8QxGswPGN1irMF9ub1GZzM72okgozdGFqz+v+y9l2zMEc7LAadc/98Vdrl6dLx3vw1nrH6
	hNtd5xXDQ8WwR/lqo+ZDBdsk5waGaoEkCrBfAKczQgounjwrEAauACBjN6t4xGbljqb6sh
	grbZZfDma+Ci2w+ndPzJ35ROPdt3hUw=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ms7zIhBh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9627D4239E;
	Mon,  7 Dec 2026 11:09:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA6781F00A07;
	Mon,  7 Dec 2026 11:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641779;
	bh=FspK5BS36dZcgj5hrTL5MGGxLst7jRUCm9+fdn3xTDs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ms7zIhBhM9ftF5zNLAcr8AIpizDukbARWuVqCyUbqHAvtvlKiZaDelm9qCv3EAdBR
	 M+fYxdAUKb2iMLVQtMrW5/pUlT3wk+ohabckM1HXXo02Pl6cAAMG9WAbNqubjLMaoj
	 Qa3XEboePqZto9fANhdQIAgFGamcziRRPMcOdQHC3lmYqyfq7k1PT29Sa/88sg7Osj
	 eTYO050gQa1jD2yBgEG75MBUDTCEZSQPTOVg/fq4HCyZNiAA9Z4LCFFM7wVX9veh0W
	 LV9nN6xU5X9/dyWhoIqQNESSkDZfIYJeM3Gt6ZN7kUGm4Uia110oLeC07ON6nqft9H
	 +XuJj5dz63gGg==
Message-ID: <sashiko-outbox-253863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 21/29] fork: Support CLONE_INTO_RUNFD in
 clone3()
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
In-Reply-To: <20261207044042.3902629-22-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-22-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:09:36 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: iw1hbj9ha3jrog38as7naqc9psbxi8sz
X-Rspamd-Queue-Id: 724821C000E
X-HE-Tag: 1796641780-290359
X-HE-Meta: U2FsdGVkX19U9MZZnwXghDx++47EmZ+Gz3IihUIFWiWDqBtlPX2loIM0CrHIkZ32ARfDpQ7eKrCIvkHV+AWUXWUNbcUrc2adFSlFjU/gktZSGyhVPgDvIvH80Xu1fzcPrxDn3n+U8iGkk7wnliODXBR1Crl6wkXrKyqJrr8EJvEJV3btLj1umuoyXNOzfK+0T10tDPsLdU0FRoY3imIiMjmipVqzlXW++HmiO5jxtomOzX0GuvZdfoHb0nwlDuEqpFNVSU7M73LrCbULak96ewzmkb/jDWw6mPnS0sLKNuXjyfosnA2xp9WJazrDwKJGL/MQckoSuuxfkzNvXViSE3sIZ8EMK1YnrWP2lpVui5Viz6ga0IXw+O078+v8LJuOSI9MdCwF7GspZUadFvjCqk4ivyT6BQyeEAsb3fchE+hvVdrOx4r/rQJEoVU09lgdHvWtre/sjadPPnTewXf9UU6bBDnjV9IyfcyMf4a0t3YiiZJcKbAXcnlLoY1LaBlK8Zw3YUnSB0+1GLCLXz8Hly9gG0XBsr9m39u+7eAmUHudg0NSKm9EoZ6kY4GQEF5aQtb+FpvYECpfoSjVNSDNIIcJHDXFYIBtqeFoC0KaX3g6i0POKz6sEkyup5z/1Y6W+BtLAViIqAquL2POu1qkqNDWxSoL7zicGI5QvjIhWl77VuIz7XdPeQ0IIcVyQrtGclCu2rM4yy7FirXxIMWyDD4uQTDWeVI59XFj1dyzpEhr2AegRH5IwuUzJIm5vsed0CgWh2iETgEriaK0MVigvSCkHZ9y31ObChvS0jsXT+n5/ifV2TbfMks+Z9LCTUZHCv6nJyPe7EgjQhUnhc7Wk1KlxmKUulXmhzzEjpo68sP1XiYUZ3wPvouxfM9JG1Pb4WgPSQ3aAq0AfKDeJPl+UpIpjZu3LClwlXl+lcAkdGJMuZWgV0+yaPNxEOh3oiaHBzeWI8AXwFWAlt7AhlU
 wiLgHX7+
 9mLLfU5uNvgIAKKpvsb7DKPfClrgB/+4a+rNR/PO2NE6r+UWhbn2hRocWtQmEkM9xqLDGJVmjmeUMs03rx2a5crIXIecMDyqlOWPJwczhNw+HM/AxxM7djB/GCGR+mMOpXhUPMHpi31OTapMV8GYuE90uaihoBbbPouMLsIWWA1coiP1fGN9sDlBBm+cdsh1M2UUclAdPQJKH8g6yMFSCBOwtdetWNNBm6F94Ed6O0p0cOezk/z1Vpeh0LM55Kko1BbwFuPoBKoXIlMwboVdf4p15Ge6qUKgvr5vcj7t+MnWg4U6DWIPiSonxU2eke0lMK8waY0Ve5c9yL4sq2kyRxUOvOisNStJj2LeQxoXt2tSfC4Qvu/7YGI4poX2hfhs2TjdNkHooEaaTfUd4b3cQat06JLoFJk6wactJEPvWKVjQlGPFMx9F4Dl0/e61ga6M9svNWKhbc/CzWdsACQa7QNH7shVMVGpQOEW0evVJm+kDqF7VHIEjt5tMvc5lKUqiup30HxRVqsFNchqgvXOIvLJBl0nx7bBy03LWSN0r8bzFevJJ6+8M2yh3WInki5q9ZQ4M6MXCf9z3G3Tu/LRU9fcNtjjo2pdhAa0tH1CmioOZtGiYL/shXacg5yStEEtZ3BCXGeDbqhR4GkjdAa4bB2Ce8J1U1XEfU1YeelIhntnqnuT63z6Xx+JL88Aqbp0NUmqGGT8q1oZr3KSfJE9QoTgCmLr0H505D3yu1M/woHDb1+/Bo47RXrTksYLZCHG0ko3Lo1j+QCVTzzvf2fVo0rCdrtO2k2acImrVb3f9XFRuKsEt47W/SevxtzWgEa9F97/fw03qTagOWkaxz+VTS6kYZM2cjn21jP6XM53PqE4KfrMkEoAPzXRsd2FtGU+dqnyIHgiqodiZemtss/+IpPvXvJnijozo7PibJB6Q3okmYtxDONTvfTF2Tg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] fork: global init_fs.seq contention and throwaway refcounts
  in copy_fs()
- [Medium] cred: copy_creds() unconditionally overwrites dumpable with
  suid_dumpable
- [Medium] runfd: race between bootstrap wakeup and timens_commit()
  vvar_page init
- [Low] fork: unconditional path_put() overhead on non-runfd paths in
  copy_fs()
- [Low] runfd: runfd_abort() races with pid_ns error check in
  runfd_finish_fork()
- [Low] runfd: runfd_prepare_fork() mixes cleanup helpers with goto
  error handling
--

commit 0f99322208416a8f7a74a02d5177529da9f250a5
Author: Jarkko Sakkinen <jarkko@kernel.org>

fork: Support CLONE_INTO_RUNFD in clone3()

This commit adds CLONE_INTO_RUNFD and struct clone_args.runfd to clone3() so
callers can spawn child processes directly into a run's namespaces and root
mount. It also serializes concurrent bootstrap callers until PID 1 is creat=
ed
and checks ancestor PID namespaces before publishing a cross-namespace chil=
d.

> diff --git a/kernel/cred.c b/kernel/cred.c
> index d01df40a9a386..920970e07b1f6 100644
> --- a/kernel/cred.c
> +++ b/kernel/cred.c

[ ... ]

> @@ -287,6 +290,20 @@ int copy_creds(struct task_struct *p, u64 clone_flag=
s)
>  	if (!new)
>  		return -ENOMEM;
> =20
> +	if (user_ns) {
> +		struct task_exec_state *exec_state;
> +
> +		if (new->user_ns !=3D user_ns) {
> +			ret =3D install_user_ns_cred(new, user_ns);
> +			if (ret < 0)
> +				goto error_put;
> +		}
> +		exec_state =3D rcu_dereference_protected(p->exec_state, true);
> +		if (exec_state->user_ns !=3D user_ns)
> +			WRITE_ONCE(exec_state->dumpable,
> +				   READ_ONCE(suid_dumpable));
> +	}

[Severity: Medium]
Can this raise an inherited TASK_DUMPABLE_OFF back up to suid_dumpable?

If the parent called prctl(PR_SET_DUMPABLE, 0), copy_exec_state() copies
TASK_DUMPABLE_OFF into the child, and this unconditional write overwrites it
with TASK_DUMPABLE_ROOT when fs.suid_dumpable=3D2 or TASK_DUMPABLE_OWNER wh=
en
fs.suid_dumpable=3D1. Because coredump_skip() only skips dumps when dumpabl=
e is
TASK_DUMPABLE_OFF, fs.suid_dumpable=3D2 re-enables core dumps of the copied
parent address space before execve().

When fs.suid_dumpable=3D1, task_still_dumpable() also returns true immediat=
ely
for TASK_DUMPABLE_OWNER without checking CAP_SYS_PTRACE in
exec_state->user_ns, allowing processes inside the run to ptrace the child =
or
read /proc/<pid>/{exe,mem,fd} before execve(), contrary to DOC:
CLONE_INTO_RUNFD. Only demoting exec_state->dumpable when it is
TASK_DUMPABLE_OWNER avoids raising an explicit TASK_DUMPABLE_OFF.

[ ... ]

> diff --git a/kernel/fork.c b/kernel/fork.c
> index 46032e74e6299..29e63c016c8e8 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c

[ ... ]

> @@ -1617,8 +1618,9 @@ enum copy_fs_flags_t {
>  };
> =20
>  static int copy_fs(u64 clone_flags, struct task_struct *tsk,
> -		   enum copy_fs_flags_t flags)
> +		   enum copy_fs_flags_t flags, struct nsproxy *nsproxy)
>  {
> +	struct path root __free(path_put) =3D {};
>  	struct fs_struct *fs;

[Severity: Low]
Does declaring root with __free(path_put) at the top of copy_fs() add an
unconditional path_put() call to every non-runfd fork and thread creation?

__free_path_put expands directly to the out-of-line path_put(), which calls
dput(NULL) and mntput(NULL) on every exit even when nsproxy is NULL. Handli=
ng
the nsproxy case in its own branch or helper would keep this off the normal
copy_fs() hot path.

> @@ -1635,6 +1637,12 @@ static int copy_fs(u64 clone_flags, struct task_st=
ruct *tsk,
>  		fs =3D userspace_init_fs;
>  	} else if (flags & COPY_FS_IDLE) {
>  		fs =3D &init_fs;
> +	} else if (nsproxy) {
> +		int err =3D mnt_ns_get_root(nsproxy->mnt_ns, &root);
> +
> +		if (err)
> +			return err;
> +		fs =3D &init_fs;
>  	} else {
>  		fs =3D current->fs;
>  		VFS_WARN_ON_ONCE(current->fs !=3D current->real_fs);
> @@ -1655,6 +1663,11 @@ static int copy_fs(u64 clone_flags, struct task_st=
ruct *tsk,
>  	tsk->real_fs =3D tsk->fs =3D copy_fs_struct(fs);
>  	if (!tsk->fs)
>  		return -ENOMEM;
> +	if (nsproxy) {
> +		tsk->fs->umask =3D READ_ONCE(current->fs->umask);
> +		set_fs_root(tsk->fs, &root);
> +		set_fs_pwd(tsk->fs, &root);
> +	}
>  	return 0;
>  }

[Severity: Medium]
Does routing every CLONE_INTO_RUNFD clone through copy_fs_struct(&init_fs)
introduce unnecessary global lock contention and cacheline bouncing?

copy_fs_struct(&init_fs) takes the single global init_fs.seq spinlock and
increments init_fs.root and init_fs.pwd refcounts, only for set_fs_root() a=
nd
set_fs_pwd() to drop both references right afterward. Concurrent
clone3(CLONE_INTO_RUNFD) callers into independent runs will serialize on
init_fs.seq and bounce the global root dentry lockref four times per clone.
Allocating and initializing a fresh struct fs_struct directly with root and
READ_ONCE(current->fs->umask) would avoid this.

[ ... ]

> diff --git a/kernel/runfd.c b/kernel/runfd.c
> index a8df3d78534a8..6758bf7ce2804 100644
> --- a/kernel/runfd.c
> +++ b/kernel/runfd.c

[ ... ]

> +int runfd_prepare_fork(struct kernel_clone_args *args)
> +{
> +	struct file *file __free(fput) =3D fget(args->run_fd);

[ ... ]

> +	ret =3D runfd_check_namespaces(run);
> +	if (ret)
> +		goto err_forking;
> +
> +	ret =3D runfd_check_namespace_use(run);
> +	if (ret)
> +		goto err_forking;
> +
> +	args->run_file =3D no_free_ptr(file);
> +	args->nsproxy =3D run->ns;
> +	args->user_ns =3D run->user_ns;
> +	args->run_bootstrapping =3D bootstrapping;
> +	return 0;
> +
> +err_forking:
> +	if (bootstrapping)
> +		runfd_abort(run);
> +	return ret;
> +}

[Severity: Low]
This isn't a bug, but runfd_prepare_fork() mixes scope-based cleanup helpers
(__free(fput) and scoped_guard()) with goto-based error unwinding
(goto err_forking) in the same new function.

> +int runfd_finish_fork(struct kernel_clone_args *args,
> +		      struct task_struct *p)
> +{
> +	struct file *file __free(fput) =3D args->run_file;
> +	struct run *run =3D file->private_data;
> +	struct pid_namespace *pid_ns =3D run->ns->pid_ns_for_children;
> +	int ret;
> +
> +	args->run_file =3D NULL;
> +	args->nsproxy =3D NULL;
> +	args->user_ns =3D NULL;
> +	if (!IS_ERR(p)) {
> +		if (args->run_bootstrapping)
> +			wake_up_all(&run->waitq);
> +		if (current->nsproxy->time_ns !=3D run->ns->time_ns)
> +			timens_commit(p, run->ns->time_ns);
> +		return 0;
> +	}

[Severity: Medium]
Can waking waiters before timens_commit() expose an uninitialized timens
vvar_page to a concurrently spawned child?

runfd_copy() publishes RUNFD_RUNNING during copy_process() and
runfd_finish_fork() wakes run->waitq before timens_commit() initializes
ns->vvar_page. Inside timens_set_vvar_page(), ns->frozen_offsets is checked
locklessly on entry and set to true before timens_setup_vdso_clock_data()
populates the page:

CPU0 (bootstrapper)               CPU1 (concurrent caller)
runfd_copy()
  run->state =3D RUNFD_RUNNING
runfd_finish_fork()
  wake_up_all(&run->waitq)
                                  runfd_prepare_fork()
                                    sees RUNFD_RUNNING
                                  copy_process() -> p2
  timens_commit(p1, ns)
    timens_set_vvar_page()
      lock(&timens_offset_lock)
      ns->frozen_offsets =3D true
                                  runfd_finish_fork()
                                    timens_commit(p2, ns)
                                      timens_set_vvar_page()
                                        if (ns->frozen_offsets) return;
                                  wake_up_new_task(p2)
                                  p2 faults ns->vvar_page  <-- uninitialized
      timens_setup_vdso_clock_data()
      unlock(&timens_offset_lock)

If p2 maps ns->vvar_page while it is still zeroed or partially written, vDSO
clock_gettime() can return {0, 0} for coarse clocks or torn offsets for
monotonic and boottime clocks. Deferring RUNFD_RUNNING publication and
wake_up_all() until after timens_commit() completes (or using release/acqui=
re
ordering on ns->frozen_offsets after populating vvar_page in
timens_set_vvar_page()) would close this race.

> +	ret =3D PTR_ERR(p);
> +	if (args->run_bootstrapping) {
> +		runfd_abort(run);
> +		if (ret =3D=3D -EINVAL && !args->set_tid_size &&
> +		    (READ_ONCE(pid_ns->child_reaper) ||
> +		     (READ_ONCE(pid_ns->pid_allocated) & ~PIDNS_ADDING)))
> +			ret =3D -EBUSY;
> +	}
> +	if ((ret =3D=3D -ENOMEM || ret =3D=3D -EBUSY) &&
> +	    !pidns_is_adding(pid_ns))
> +		return -ESRCH;
> +
> +	return ret;
> +}

[Severity: Low]
Can calling runfd_abort(run) before inspecting pid_ns misclassify ret on a
failing bootstrap clone?

If a bootstrap call fails in copy_process() with -EINVAL (for example,
CLONE_AUTOREAP with a non-zero exit_signal), runfd_abort() resets run->state
to RUNFD_NEW and wakes any waiting clone3(CLONE_INTO_RUNFD) caller. That
woken caller can immediately allocate PID 1 or exit before the failing call=
er
reads pid_ns->child_reaper, pid_ns->pid_allocated, and pidns_is_adding(),
turning its -EINVAL into -EBUSY or -ESRCH. Finalizing ret before calling
runfd_abort(run) would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D21

