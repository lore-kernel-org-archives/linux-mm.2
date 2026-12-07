Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF70E606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ax9eQGGg
Received: by kanga.kvack.org (Postfix)
	id 1DBF86B05B3; Mon,  7 Dec 2026 04:12:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1B33C6B05B4; Mon,  7 Dec 2026 04:12:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0A25F6B05B5; Mon,  7 Dec 2026 04:12:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DFC046B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:12:21 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 83C051C43AD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:12:21 +0000 (UTC)
X-FDA: 85516620882.04.02B4D6D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id E2D84180005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:12:19 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ax9eQGGg;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796634740;
	b=NsAhZXXnVVTWhLnigbGbzvintbtu2no0Gnwf73apqcoEhzpdqyEYqHEkaN8CW+7PIuB7iW
	aP9enuAi0HZAAknPVuWVHi8UnjSMVOXjvOob2jXGIwRXqIxzUhSoB14Yh5kdsUl4KPtKXU
	MjNmmNqQ+DQlBMEQs0nCXUMacebTBFo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796634740;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0JVddoBKB8lMrx2DSrHvLboYmnuH3wJhUftBCekWEKc=;
	b=EnNgIgZRS5bURTdZLXWIDAxJQHiofAQUo2R0trCNFXN8rVPLBXOHXzYOJoCnktqElub0f7
	acaSJD0DLw107atrFW2q+SK5vyfejsTi93drisLGurOYKCRnJx7BR9unUmRzGLLkUfTTiZ
	LS0vG1nQbqXdbVImV57ELaGj9Vv1cvc=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ax9eQGGg;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 751C060E03;
	Mon,  7 Dec 2026 09:12:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E205C1F00A14;
	Mon,  7 Dec 2026 09:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796634739;
	bh=0JVddoBKB8lMrx2DSrHvLboYmnuH3wJhUftBCekWEKc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ax9eQGGgW+daLjG02xglVmBmEtRmru4YpcmYTP2FJiJb7msOeq6Hhwl2EphGQC0gZ
	 E7ve1M5amX666s7xIvmskd0mxqwIxWuOZd2PeEIYmJ7gbQMLPpTYaYV8kqTORrffap
	 HChkKZUbyuVVXnw3reX4pTBizhj8WCFfzj/Uogwq30fwJFNmV9PS3QfUGFITajzBHQ
	 d+tkRm6Mn5AcdUjeC+EjjCzYsO8qrs72MMCRV+B1v8tHBr5+OMnbddlCqQIix3y3WJ
	 3Y+Ov1lYueKY+btVv+bFBmEHTqR91dQL4yTnHOulFdAh4wJULto3Rgop56PD3wxrgI
	 sEPQLz9vtmV3g==
Message-ID: <sashiko-outbox-253665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 16/29] runfd: Add runfd() system call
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
In-Reply-To: <20261207044042.3902629-17-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-17-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:12:16 +0000
X-Stat-Signature: nmuucr7iqg471ufs35ccgqogm99tiqmf
X-Rspam-User:
X-Rspamd-Queue-Id: E2D84180005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796634739-898243
X-HE-Meta: U2FsdGVkX1/mIbXxucXBPJC+5eQS6bPFsAnj9bHlMo6DEpiuZnSWZUE9jMw9wYp4ZvmqxTnas4hBbZE0qx82aSSX0DT5k8Sl5NpZ9C7ieXE+7Dfm9J0wqruR75P3CCxG170M1mDdJzb/hT368KPvBuiE1qtNTkrnqCMenmdRXQQ6QjJnXn5ZZEP7gP21ElF4TuNYlX9WNl4PMlfh/LkYmgJX8hpM7cLS9xhD/dwTB/WHlAWGObPCZT8iRWa/zaK5AT/tTmLwfDHlu47YaweJ5gA36/B4YdzzqMU9+Mr2emlErnUJKS58id9AfH/oyqnxhGkZ6pkJap+/BCUxXqCRzg1DoLPhoh4uzm2YeYNqbRjxMrBZU/EnmRN0Z5P/7DjPA2yLw/Ygq095wGfcFLUScc0cbtnXQ9/O2gpsk5QnoNWJ7sO5Fuyhjy3FjVVlh8KabjYgbvIM4BYIBHRm9rHgtJPb5aBszMzwPlakXE1qPpV6MQPodZocItwcRvh8mSYLuK9pt14s/xjp0XgxrR49Zmhp4ECdrCnDC2DhGLKgCD2TVLDmP/OixZ12y0Ltpniqw6dgZbXUCkub/64pH2mZVH+4/f8ZLiNuaXly5xunVcDRYBLvXsnavPM2Nj4+ohgG7geBC4UqQeBrOA32Lw85uOeq5pfNOfcTW2DshRHm/KlKLEVtuuLLnVjFvx3DDFa4vbnuv8O01u4mo6fRfvq1ZAHi5PtHyJ4qJsZNyjHhtOLvW5ROnK6sBXhSmU7k5oTI3fKELJyqseMProfCCFLKYJSha3aFuBzAOdv0opidbyr4moIAJ+3mmwk4ex4rz8AZUK/pIQQfbw5yoOupE/ynKYS34TQhzAeum2jKzvaEX5M52a7xutLRk7+Nl2J37YEeQSjmkuxV5m+wOrcGmFA7S4uvO3vrwun+oMOereM4xI2jgb/P3oO4U5BRE9EVUi1RRIF6P0ZUiLaArBnQ5Wo
 Y3Tx3MiY
 tqzXc5bF1KFBZLJYeSAIDuDs0zWNo4WLfvNVrGlYsw/RSXGXPGFQ0lWf39khr/OKPKHOOfZAQv/xBa12b1GyL3desRmOEovZhGKZqVdl2KUzh3IlCOoKsGdgLDeouFb1/FpDzYX0WLUQYKDBKpvLc8DoWjCpiSryASEAoX9PuG9HKK9Is6gXOVZlRi9Jnm9P59Ot1aFdldHpBrggOoMvDdtY3CybsuutmbG/Nd/I7QZVo9iuuE089/o8tUlHwECQzJJ97qn+JPIlqwOPuhv8ICcB9EsITQhCU5MU/ySx0IGB2jDRwmx/ka371ueXcaTg7OpMLZlFybY4DiKKZ3XQDMQhOFHN9x6y/w4qkjvFPd7iJF4jj4WcsDv1qnrIieU7o+KZm3NJAQcgBb6g5IcxCCCzIQd4JGfU7BMnyE9wx4C93HNbIwhc6I2sbUnR/n3Qjf2J2+Vexi3A70YW2aPLHXi6QOrz6CSrFQxbLJSINufc276NzK/8W9yRXjEFe68QUavTZYR1AXK2KTw7ZqVlYxs2Wy3IjBLsDGNzvhrxjL6ijVcTg/haKAkg4yC4AxdFF8tZjnWX/Ona8p+ZReh82LeXlFNTPdI0ddfphIojxmT7RqD8P8W3m9sf9o+rHTdNx+RVLrpsKWSC53NaNDW9U90kG5bTF3svF5sSvciOZ9Pty/PDlEfBh4+XCqCrjsN/ek6tK//1PI+scdx1EN6JyMs8KSex9wzzDZdGbEDIq8xZi3XlCnBgODezc+V+zffF9GwidHHNVe4FDbiysiIM6OdNzmrZ9MHLNN/VI2PD3ZM1wqWnPRogxFzgt1CmJ0JK328/TlNvcO2qQoN0ggcKhnTQWAxQlC0lQ+37XnrQE4ysxZmoiV81TCjmesmrCgj+tI1bh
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
- [Medium] runfd: runfd_create() unconditionally allocates replaceable
  namespaces upfront
- [Low] runfd: missing GFP_KERNEL_ACCOUNT for struct run in
  runfd_create()
--

commit 6a341150e27f5a6dfc5325543f722d636326559f
Author: Jarkko Sakkinen <jarkko@kernel.org>

runfd: Add runfd() system call

This commit adds the runfd() system call, which allocates a struct run
with a fresh user namespace and new mount, PID, UTS, IPC, network,
cgroup, and time namespaces, and returns an anonymous-inode file
descriptor.

> diff --git a/kernel/runfd.c b/kernel/runfd.c
> index 395af2a117e16..c74b7e8e270c3 100644
> --- a/kernel/runfd.c
> +++ b/kernel/runfd.c
> @@ -190,3 +190,111 @@ void runfd_exit(struct pid_namespace *pid_ns, struc=
t task_struct *tsk)

[ ... ]

> +static struct run *runfd_create(unsigned int flags)
> +{
> +	u64 clone_flags =3D CLONE_NEWNS | CLONE_EMPTY_MNTNS | CLONE_NEWPID |
> +			  CLONE_NEWCGROUP | CLONE_NEWUTS | CLONE_NEWIPC |
> +			  CLONE_NEWNET |
> +			  (IS_ENABLED(CONFIG_TIME_NS) ? CLONE_NEWTIME : 0);

[Severity: Medium]
Should runfd() allow callers to opt out of allocating replaceable
namespaces (cgroup, UTS, IPC, network, time) upfront?

Unconditionally setting all five flags in clone_flags charges each
ucount quota before RUNFD_SHARE_NSFD (from commit "runfd: Add
RUNFD_SHARE_NSFD ioctl") can replace them.  If user.max_net_namespaces is
0, copy_net_ns() fails with -ENOSPC even for a host-networked run.

Similarly, a Landlock domain that denies creating any one of these
namespace types rejects runfd() with -EPERM in hook_namespace_init(),
even when the caller intends to stay in its current namespace.

Even when permitted, shared-namespace runs allocate throwaway net and IPC
namespaces only to drop them into cleanup_net() and free_ipc, where
rcu_barrier() delays dec_net_namespaces() so bursts can spuriously hit
-ENOSPC.  Opt-in flags to inherit them would keep flags =3D=3D 0 isolated.

> +	struct user_namespace *user_ns;
> +	struct nsproxy *ns;
> +	struct run *c;
> +	int ret;
> +
> +	c =3D kzalloc_obj(*c, GFP_KERNEL);

[Severity: Low]
Should struct run be allocated with GFP_KERNEL_ACCOUNT?  The companion
namespace objects allocated immediately below (nsproxy, user_namespace,
and the new namespaces) are all accounted to the caller's memcg, leaving
struct run unaccounted per open runfd.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D16

