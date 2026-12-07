Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE746606A330
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T/jm0uHS
Received: by kanga.kvack.org (Postfix)
	id 97F7F6B05BA; Mon,  7 Dec 2026 15:09:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 930096B05BB; Mon,  7 Dec 2026 15:09:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D2526B05BC; Mon,  7 Dec 2026 15:09:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 439A76B05BA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:09:12 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AD6E5120AB6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:09:11 +0000 (UTC)
X-FDA: 85518276102.16.B25D87B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 07A9D4000D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:09:09 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="T/jm0uHS";
	spf=pass (imf01.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796674150;
	b=m3mRG3cZLemJKvverEdt277e3qPLasC1//G+EeQS1DbIZQ3aIvXrvU4iCDa1kt6pK0JOhG
	9JcYdYO/JWQELynjjXQ4AUcNNzNJp8m9E1/eT4YarCe+dI90oLqD2saf9iKaXSzcA2UaP/
	qSvFuFrWCnPhVGALxk4BElMsehuBePM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796674150;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/JBKb+KTlxpMIiEM2QpHeTMmQZzOYRdGvv17FciAkLI=;
	b=L4pMuVoEa9zYjFH0lc4gM6xB+GyAjcha7pDd0YxuUeYrQOlvXJIN9NFDiYybsZjdWbYRM/
	Elhh9jOiCTJdCo3ktlyauoZBGhNRc1MYWkvGSEUc8CAfNCFJjQ90R/Xu/P6fQ0aQfVugfg
	pFZIKKsN7l97VLBXOiqWN6sd/Y3whyQ=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="T/jm0uHS";
	spf=pass (imf01.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 1CB64456EF;
	Mon,  7 Dec 2026 20:09:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 417C51F0093B;
	Mon,  7 Dec 2026 20:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674149;
	bh=/JBKb+KTlxpMIiEM2QpHeTMmQZzOYRdGvv17FciAkLI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T/jm0uHSyWFRmgDOu8fHY7d6S6i334c2vXwesvKQegQXzd/5+dSw1jD13XBx9RiL0
	 qZS3q+pMQmQ0qxjPPUaZ117DFY/q08TPFp2OIcmmYPbqDb83ZTrdpyTTLPCjWeSLbk
	 fNsKDY425enwOMrpG89XPb5Vn3dRpU5qNMhyTeBtsLMZFQ0ELGMgHGDmbM5qZ/Bh2I
	 bI2sTNb/lbzTvhuwElpoBWLgQKsj2zn/UIy4H6CK6jRGJUZZsau3IBhcRxkR6DPZD4
	 a8bqDYiqn3OyVTUyC1FKnb/vphT0EL7Pk8SpctzGTNcAclyv3DhxZfUcUAKatBX4Bz
	 YYprS3NOeL9Zg==
Date: Mon, 7 Dec 2026 22:09:04 +0200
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
Subject: Re: [RFC PATCH v11 21/29] fork: Support CLONE_INTO_RUNFD in clone3()
Message-ID: <axcSYFV-Cjia8tPy@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-22-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207044042.3902629-22-jarkko@kernel.org>
X-Stat-Signature: oztyrm16zsa5c1iomc6w69eropf36w5w
X-Rspam-User:
X-Rspamd-Queue-Id: 07A9D4000D
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796674149-379341
X-HE-Meta: U2FsdGVkX1/VD8FNRxT5pxGuKBUJE+x/n1P29dc/4nFqxwvhCJfCpRJ6P75eLGkaLhQayFm9Nn+sDs8LWZguJhcqAHaeEiGbZDBhUf0Y7ENhKqNKH5B6Aah1o0ODgaseaz4dl0TsFFExsCi2zL7n/90bYVKnNBQO/yej0wrUi0OOJoQcSlMLmOYFQm7QlvIpcozAD85iFxxfswi+ZDfQajdMUuMR5DIK0vP8bVA097T9v77kPk6/cklylJnmN7bWmGtPPrW1f8LugzbafYIR2vB2hrvQCxCa2vz+djFuOZr+VNDdN7IvHfWYMxuo1EWOnlvYwfbN/fE/2tm4nUgrzPwGn9Wc0VQltQKBWH1/yFIxFHJ6qaqoSb9bbCvoR+Jpxh2fURTTsA9lePIBbncs1orACzCuzXxHESYvds2QnKh7cyF1CTX3D8GrLxEiPDp6PW04aaT/ZnoExzJxRK+oQMX9tEbA/SBSXZ78kEucsu+z+6GQZnfAGinWcd7XcAeX38x5+P09qc2UdFY34xbKILk6yp/9YrJL6VJt0xcaRWaDAUT9ZpO0zDVSI+mx8l9gXhJxZMkzFEYfEO9NXLVMCfND0K5zszJ5PKUoGFN9yXKG7gTkSUj3XjKNBYnkVbswcjfqhiBfiix/PrIGymcsYS8wrYhPk6jlzquBvqiv0W4MCDq8OKPnU4Zh1YjFqpaC0mCY1EG6LK54nFAwnCn4OWpnWSWhrDHJpL1aS1dgtbx9EaRZivPOBZ9JriAPnrlsfKci56Dt7Zqq3hXzIWFMEWl2xfLDNeOzFswhchfGbgtliimKEFPVN0M8bzrWxw51p0Jjb8U6KsuO2k1OwKWKV47XFzU2YA92bUMLEWNFTWJyxSomrY/n16V6+BVomkZErwMBYqHgB/VtwJLr8pSos9C2g2rpHI1W1GqYE7kOJMUr4Lrtwujn/3xaBPzcofzbh2coxonFDxcvAK+yjAy
 MFttTxTf
 dddsUyMtcRLSF36zS/oq+ato4NFczEQNPvHPbWxyhXIZZzQz6e4pCFFWHD9MPxHkmkVjvWNISKu2ChBZnbjzPjPsg02Sd7hRXX73Og8XUrlNz5FRwhQL4ihIjwT6QXzaOeGvy+kBHXKo/LG9+pMArgVtQgAB+gQxMUwRm5pAlu+LjYTh3TktW7B3jByOSab3vJRUFJ32WxwYpuwFBWdeVzOXl4SCiPsPFgAa65iIAZFFxsOp7EqBzBd113V3aAeql098VMkarM/dL1lsNSr+m2VQO2PdLKIDCzfNsdUql3t62x883WpCYfAWK4aBoPdH7FkREhlAmR9vFaRnsX5KFHKLtpJTALQ6YPqL7y65V3RryPLHUHCHjjHMFHFJqrbZN7oJ1FHasjcXVkkQQFWEleIubpDQFNOBcrU3MAJvUnvjKoK2PMVoIpyhcJqqsj2HrF2dg/OJX12hap5vj0DiF0QXRh1RrK9gScdSpZp5hZ7Zl9ulxDGUYa2O3Uh6IlvtDRKNXQaNfbJWTkaBdTB8ZKX/mgv2HPBNboVsM9c+J+ObDFtkuae/KzR9XR8ZMqX3xzyYPfGYRl6nJyJNNrLgMVeHR3+ifgL9G510VmSYWtgtv14w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 06:40:34AM +0200, Jarkko Sakkinen wrote:
> Multithreaded userspace daemons cannot call setns(CLONE_NEWUSER) or
> safely mutate process-wide filesystem state in place before spawning a
> child into a target namespace set.
> 
> Add CLONE_INTO_RUNFD and struct clone_args.runfd
> (CLONE_ARGS_SIZE_VER3) to spawn a child process directly into a run
> whose root mount has been installed. Transition the run from
> RUNFD_NEW through RUNFD_STARTING to RUNFD_RUNNING for the first
> process so it becomes PID 1, serialize concurrent entrants on waitq
> until bootstrap resolves, and admit subsequent callers into the running
> PID namespace until teardown begins.
> 
> Derive child credentials from current, require CAP_SYS_ADMIN and
> CAP_SYS_CHROOT in the target user namespace and an ancestor active PID
> namespace, preserve caller umask, reset dumpability when exec_state
> originates outside the target user namespace, commit time namespace vvar
> mappings after copy_process() succeeds, and look up the live mount
> namespace root. Call security_namespace_use() for each namespace of
> the run that current is not a member of. Restrict companion flags to
> CLONE_VFORK, CLONE_PIDFD, CLONE_PIDFD_AUTOKILL, CLONE_AUTOREAP,
> CLONE_CLEAR_SIGHAND, CLONE_INTO_CGROUP, and CLONE_NNP.
> 
> Keep the post-allocation PIDNS_ADDING check under tasklist_lock: a
> teardown scan between PID allocation and publication can miss the
> child. For forks that cross into a different PID namespace, also
> check the ancestors because the caller may not be visible to the scan.
> For same-namespace forks, rely on fatal_signal_pending() for ancestor
> teardown as before. Reuse the ancestor check in runfd.
> 
> Co-developed-by: David Howells <dhowells@redhat.com>
> Signed-off-by: David Howells <dhowells@redhat.com>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

My current standing with clone3() is that it depends:

1. If a container is a task_struct with extra jingles attached, clone3()
   is actually by force majeure way to go. In the case runfd(), there
   is nothing but task_struct's. Some of them are pinned with runs
   but they are still task_structs.
2. If a container is an object that is not a transmutation of a
   task_struct i.e. but instead a parallel entity, using clone3()
   is by force majeure forbidden. Then it absolutely makes sense
   to have something PIDNS_EMPTY.

What is quite interesting neutral observation about Cells and runfd()
and somehow intriguing is that they are completely disjoint. I.e.  you
can have both features in the same kernel image without them fighting
with each other (tested with few minor tweaks). It's just fascinating
how you can end up from so completely different angles to two different
features aiming the similar goals with no much at all intersection.

Considering just how complex both are, I just think what are the odds
of this happening but that's how it is. There goes my lottery...
Anyway, for what it is worth you could have them as independent
defence layers too.

That proves at least the claim I originally had i.e., that I'm not
doing the same thing as Cells BUT without weighting over another.
This is actually really favoring property for both patch sets.

I.e., just formally speaking, I've not formally stepped over anyone's
toes ;-) I've done zero lines of code of that. Weird.

Br, Jarkko
   

