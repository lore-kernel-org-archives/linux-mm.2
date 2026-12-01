Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE86D606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 06:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3g8Na6A
Received: by kanga.kvack.org (Postfix)
	id C9C6D6B00EF; Tue,  1 Dec 2026 01:18:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C4D8D6B05B1; Tue,  1 Dec 2026 01:18:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B15586B05B4; Tue,  1 Dec 2026 01:18:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 886B46B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:18:57 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 13E37A8C5D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:18:57 +0000 (UTC)
X-FDA: 85494411114.13.D679EC5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 73B8D180003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:18:55 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E3g8Na6A;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796105935;
	b=vgdZ+MGq8MR4b27diVt2wBTuwnK59gnORVUXBJ60Sg/MKRIBvf2vT+7r3NyW2FW8Bu2FDk
	r7m03Id/1DqDVd5WMFdM8Y69wuhoDwlC8RTiEgBp36eYK95k9X05cwvavs1aMvBxb9klvP
	josJE8rPIKzTviiNX31bjiSluRXJwj0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796105935;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WG0c0hmC14DpDv2O0G3jOp1jOF7ZDb3gw6uEtu/y2+M=;
	b=5OzM6icpYTB5MImUX6aORi5GaItlUFl4/9lHEtMUOu9QB53L3YvyeolY431aARngrzYV5W
	oZof0bIYuqbh6MRjGRfIUJjfyjGev89iZxphU4q8AyW6g33PQeyx5mA3qkHhYo+dr5gpMt
	OOa9g9xK1FuEKy5M9N0kWMd6issfKvc=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E3g8Na6A;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 300E360D7F;
	Tue,  1 Dec 2026 06:18:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2765A1F000C1;
	Tue,  1 Dec 2026 06:18:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796105933;
	bh=WG0c0hmC14DpDv2O0G3jOp1jOF7ZDb3gw6uEtu/y2+M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E3g8Na6AXLRzuVmRkEr4Fr1hQYbezaJcQ2J1AumHcQDeEqSlja2+M75R/PA5nEpUc
	 1AjEIdKP8NW1FXShW1ZefnmsAOX1UHkiWXhFgerMgBYJ/slmAsPMbCaWr3eAF6H/+G
	 ASr+1Iw4mCP93JxAxkGXmnsLajD5mPQhoSLBpdwl4L4QrYQJjpRujskOZRyogJ5xKB
	 aBEf0+JU23kOZMcIxpuDIwPl+nPgG/whUF7YOGfiRa/5uC+kbY7KtJ4sie0ROb/Mbe
	 Z1U3jAcJpsL8U6WVimFn0WDsECa6UxBSQLfX5nvt9ccvyOGQLEFjXt+0ki6R+LqMX9
	 JXgVvxwxSUahw==
Date: Tue, 1 Dec 2026 08:18:49 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>, Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>, Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>, Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v9 14/29] nsexec: Add nsexec_open() system call
Message-ID: <aw5myTdJZks2SZIm@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
 <20261201031002.593830-15-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201031002.593830-15-jarkko@kernel.org>
X-Stat-Signature: c7eu7rj9imk5159fygt8agctfosif6si
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 73B8D180003
X-HE-Tag: 1796105935-568508
X-HE-Meta: U2FsdGVkX1+PMlmXX+++HL/IulEwEN4mCWoQF+a921ylFS4VuN5eiL39rylU29+EQaUtyyWPAemktM1/Ohf0PR/9XL+TmfI6LLiHqgBR0dkwlcOI70faw9KT1J5RBWjmPDeyLJZ38p24gbNY9QFFNyYPyu2vO5w/19M0C16Wfe1UgRhovCFtFoKrN6whMyioI1eHFLIkGy65vFxU6atIn+f506+qLD4+r2nSC3QdH4FYrWQlOn+6pe3FrXIDNYb5wPNVtdoyd3T3up7R3Ri3LaUPN0U+AWp84PEkL5zdwRbHCHQ3IXZAkcka8rtYQ3XJYecohhKjklAF0aiodeaJUfJhS9sJQuu1F6zyhAfEWDiEteXsajOrKACrRKGOE8bS214e+9aWt7qM0Z+5OfC8AUwWhzcRiC9rqmowD8DBGF6zeTqQ8f5lORiefxp9GFYgHqkSC7yy0UWv8UGprd5BO6tkt2JG+V2R8FxET37aG+HQVJ7A04vaEnn2gdw4wbBpgjsT0yBt9Ylrd3S3+KRODpXCI5O1soAyvSqmVEJ1ryqjJeld2fzIWcwy2uH3hretrw41yT+skzWiF0W02odLE0mAOIKX8Nuy5ZPsbp6mLLkYdnGf/jd22cn2Bi+fgvhT9VWppB6Yzsan9AthiTnOWuyAhgPZFscvFVB7VMNoKs5HAc0/JmPv73nSCSv5zQ3DYSnU4I6dW9HAc7wu/58wFhHFN6SmCMW8yfmQng3viAO0A+1f1Ll8SL7mmlWqv/yx8wEJtG/kH/2HoI4BCXZsF4VdhWa/fztuxpLmEsl/20h789OPKVOw2UsX1mveiysVk3MJQpShLr1yxcxXjUmMv+KHb/w/sDSWrae1oE03IUZMdmDa7cITjO5mUowOZfNKBvedzRuOsdD87RYSyDwCVy3nQoq9J8qf4djuhUjBR7NhG8x6KwJDxPjYMPdFHPbcT7fE5XszVKNAGdltD6o
 67FbEjye
 u7UlGyOQbLnOB1VSaHImEnFX8UgifA7IQw4GBfhCLP6UD7i1q+HAN7FbLzn96BnAMCMaQo0tHFZTAfOWBvRajP5rWOysuWSMRxnMQCCTYJ5rOylAOJgRw6PBe3dQ4w1rmgS+SEs700x6WSMPYedsxB1ZpUjRvtIHKmC2OnUMvVpwMqGtj212ctqOBccfar+fta6DyILa8R72SLDbc9dUjOnDOeJ5XvopUN9BIl/NnKm1Wx+HX6alVU0OEqW54o70nufk8YYRYxt/q25YcMJwuocNaKMoTXczb0aMy+WymfO+zR81usq6glWtLXfuUA0yHfcYVdbvJOYBLOJDXAsssWdrE5ECQWXMLq9CPerFel8yaQD0VQfoYmT+8QGqfx1/QYxVGhAX2ZPjVAFd82ZXG8DMUxYKhbubPcjATOzO1FiTo43ugfOcrpODyNK05ZuA6SgVPhuKfZwTOZhMRZ/6pSMrx6q29z3f1whtoOp0cztuxIwy8ty2NdbCMGKTZ/4gQ4YOglopmB4Wley0U93u6m0Spt2Q3kX3klQb0MNtCF/1fCEIYDeGY9CTV2zPNoBfU6raRayfhuiKqNUCVpja632vV9jn8tTXd5Pz0ZhlFlqRnJ9/cFZ32l4U2vb4CCMfAoX3j
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 05:09:46AM +0200, Jarkko Sakkinen wrote:
> Setting up an isolated namespace environment from a multithreaded
> manager process currently requires helper processes to call unshare()
> and pass file descriptors back over sockets.
> 
> Add the nsexec_open() system call to allocate an nsexec owning a
> fresh user namespace alongside dedicated empty mount
> (CLONE_EMPTY_MNTNS), PID, UTS, IPC, network, cgroup, and time
> namespaces, and return its anonymous-inode file descriptor. Because a
> nsexec encapsulates process lifecycle and mount delegation rather than
> an nsfs namespace entity, keep it separate from namespace creation APIs.
> Finalize the nsproxy time namespace and pin active references for the
> lifetime of the nsexec.
> 
> Co-developed-by: David Howells <dhowells@redhat.com>
> Signed-off-by: David Howells <dhowells@redhat.com>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> ---
>  include/linux/syscalls.h |   1 +
>  kernel/nsexec.c          | 107 +++++++++++++++++++++++++++++++++++++++
>  kernel/sys_ni.c          |   3 ++
>  3 files changed, 111 insertions(+)
> 
> diff --git a/include/linux/syscalls.h b/include/linux/syscalls.h
> index 72308cc11908..7dc55fb0857e 100644
> --- a/include/linux/syscalls.h
> +++ b/include/linux/syscalls.h
> @@ -1010,6 +1010,7 @@ asmlinkage long sys_lsm_get_self_attr(unsigned int attr, struct lsm_ctx __user *
>  asmlinkage long sys_lsm_set_self_attr(unsigned int attr, struct lsm_ctx __user *ctx,
>  				      u32 size, u32 flags);
>  asmlinkage long sys_lsm_list_modules(u64 __user *ids, u32 __user *size, u32 flags);
> +asmlinkage long sys_nsexec_open(unsigned int flags);
>  
>  /*
>   * Architecture-specific system calls
> diff --git a/kernel/nsexec.c b/kernel/nsexec.c
> index b9fc8fdf9b5c..3277822386f6 100644
> --- a/kernel/nsexec.c
> +++ b/kernel/nsexec.c
> @@ -134,3 +134,110 @@ void nsexec_exit(struct pid_namespace *pid_ns, struct task_struct *tsk)
>  	__wake_up(&c->waitq, TASK_NORMAL, 0, poll_to_key(EPOLLHUP));
>  	nsexec_put(c);
>  }
> +
> +static struct user_namespace *nsexec_create_user_ns(void)
> +{
> +	struct user_namespace *user_ns;
> +	struct cred *new;
> +	int ret;
> +
> +	new = prepare_creds();
> +	if (!new)
> +		return ERR_PTR(-ENOMEM);
> +
> +	ret = create_user_ns(new);
> +	if (ret < 0) {
> +		abort_creds(new);
> +		return ERR_PTR(ret);
> +	}
> +
> +	user_ns = get_user_ns(new->user_ns);
> +	abort_creds(new);
> +	return user_ns;
> +}
> +
> +static struct nsexec *nsexec_create(unsigned int flags)
> +{
> +	u64 clone_flags = CLONE_NEWNS | CLONE_EMPTY_MNTNS | CLONE_NEWPID |
> +			  CLONE_NEWCGROUP | CLONE_NEWUTS | CLONE_NEWIPC |
> +			  CLONE_NEWNET |
> +			  (IS_ENABLED(CONFIG_TIME_NS) ? CLONE_NEWTIME : 0);
> +	struct user_namespace *user_ns;
> +	struct nsproxy *ns;
> +	struct nsexec *c;
> +	int ret;
> +
> +	c = kzalloc_obj(*c, GFP_KERNEL);
> +	if (!c)
> +		return ERR_PTR(-ENOMEM);
> +
> +	init_waitqueue_head(&c->waitq);
> +	spin_lock_init(&c->lock);
> +	refcount_set(&c->usage, 1);
> +	c->flags = flags;
> +
> +	user_ns = nsexec_create_user_ns();
> +	if (IS_ERR(user_ns)) {
> +		ret = PTR_ERR(user_ns);
> +		goto err_put;
> +	}
> +	c->user_ns = user_ns;
> +	ns_ref_active_get(user_ns);
> +
> +	if (!ns_capable(user_ns, CAP_SYS_ADMIN)) {
> +		ret = -EPERM;
> +		goto err_put;
> +	}
> +
> +	ns = create_new_namespaces(clone_flags, current, user_ns, NULL);
> +	if (IS_ERR(ns)) {
> +		ret = PTR_ERR(ns);
> +		goto err_put;
> +	}
> +
> +	if (ns->time_ns != ns->time_ns_for_children) {
> +		get_time_ns(ns->time_ns_for_children);
> +		put_time_ns(ns->time_ns);
> +		ns->time_ns = ns->time_ns_for_children;
> +	}
> +	c->ns = ns;
> +	nsproxy_ns_active_get(ns);
> +
> +	return c;
> +
> +err_put:
> +	nsexec_put(c);
> +	return ERR_PTR(ret);
> +}
> +
> +/**
> + * sys_nsexec_open - Open a new nsexec
> + * @flags: Combination of &enum nsexec_flags values
> + *
> + * Allocate an nsexec owning a fresh child user namespace (with the caller's
> + * effective UID and GID as owner and initially empty ID mappings) and dedicated
> + * empty mount, PID, UTS, IPC, network, cgroup, and time namespaces. Control
> + * operations authorize against capabilities in the nsexec's owning user
> + * namespace.
> + *
> + * Return: Close-on-exec nsexec file descriptor on success, negative error code
> + *         on failure.
> + */
> +SYSCALL_DEFINE1(nsexec_open, unsigned int, flags)

This does not really matter all that much but I was going to rename this
as nsexec() but forgot to do it.

> +{
> +	struct nsexec *c;
> +	int fd;
> +
> +	if (flags & ~NSEXEC_ALL_FLAGS)
> +		return -EINVAL;
> +
> +	c = nsexec_create(flags);
> +	if (IS_ERR(c))
> +		return PTR_ERR(c);

This could be mapped to ioctls if wanted e.g.,

1.  NSEXEC_CREATE with flags parameter, which would be available up
    until clone3().
2.  One-way parameterless NSEXEC_SET_AUTOKILL and NSEXEC_CREATE.

I.e., factor even more like SGX enclave initialization.

For the time being, I don't see anything useful except dropping a single
fallible case from nsexec_open(), which by itself is not gain but in
this sudoku its good to be aware of various sequencing twists (just like
it was in SGX).

> +
> +	fd = anon_inode_getfd("nsexec", &nsexec_fops, c, O_RDWR | O_CLOEXEC);
> +	if (fd < 0)
> +		nsexec_put(c);
> +
> +	return fd;
> +}
> diff --git a/kernel/sys_ni.c b/kernel/sys_ni.c
> index e3202e7cc2a1..760724d57a0d 100644
> --- a/kernel/sys_ni.c
> +++ b/kernel/sys_ni.c
> @@ -399,3 +399,6 @@ COND_SYSCALL(rseq_slice_yield);
>  
>  COND_SYSCALL(uretprobe);
>  COND_SYSCALL(uprobe);
> +
> +/* kernel/nsexec.c */
> +COND_SYSCALL(nsexec_open);
> -- 
> 2.47.3
> 
> 

Br, Jarkko

