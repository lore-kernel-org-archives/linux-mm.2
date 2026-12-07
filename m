Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED258606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 23:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBQWOzlQ
Received: by kanga.kvack.org (Postfix)
	id 963D86B05B3; Mon,  7 Dec 2026 18:50:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9147B6B05B4; Mon,  7 Dec 2026 18:50:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 804306B05B5; Mon,  7 Dec 2026 18:50:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id ABED46B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:50:40 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2B284A8925
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:50:40 +0000 (UTC)
X-FDA: 85518834240.26.C51CCC9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 89481180006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:50:38 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YBQWOzlQ;
	spf=pass (imf06.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796687438;
	b=T9HrpJlEAC1aY1IXookm7hk0kJCsvVMrNMn2hMEPJwm6d1P2W7GWr77o6tgTBii3BupQIE
	iAkA+bJoa1QCymjU/HOdb7WRdGLDhHjiZKn4oHiZ8e6IvD2zejck1attFYnFThkAvsSjUp
	ksuKdpINWR5b6uQWsMijc4QQor2n024=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796687438;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mFCa7QeD/3wROWwAcAyE0vsUSVKGyukisqWHLZNwLaQ=;
	b=TbICtYpNwizZqjjyYx54rxaIieKaoEVHlxs8/v4lBjfEyQkINXQ6yqejbXwxQtZ8cGEIMX
	UzDw9fWJWQNC/E4wfrFVxuQFCdzKJtalmhSqu/6q1RZkuK5CQymO4pNHcEtOxQJPCUZpZ8
	T5M3RoDyP9hm5M+6FG9KCIJFF332NDE=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YBQWOzlQ;
	spf=pass (imf06.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id E7523613F2;
	Mon,  7 Dec 2026 23:50:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E286B1F0093B;
	Mon,  7 Dec 2026 23:50:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796687437;
	bh=mFCa7QeD/3wROWwAcAyE0vsUSVKGyukisqWHLZNwLaQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YBQWOzlQ0G9LhWHDYdndx9UlilaEVLAYzZkrFrWFnH7yahnyliRLzSpfZoZpBnZ11
	 w1BbAcoZTuepRWpy13lghCltOVWW26guK9wy2Q3gUfOUlfOxDFvHlQg8PGNGlMTKZn
	 0WsAv1FTxr9FfDhN8H9d1fXvXylQ2d/dWn4ML4YJvGSRLkbsZB792TkFy3IW2z/2OZ
	 KY4J+VzW75mG3iXybcntJwCc6pynh5VW7MKT3xljUZCmDLaGzzkz4KdrhVYs3kG8sJ
	 bkCrpdblvqCxm6za3OrmMjkKbbKqn1znjll8HdrSdcM0jj529vVqjBXneyIvO9n7Xm
	 0jrPrAgUwxQww==
Date: Tue, 8 Dec 2026 01:50:33 +0200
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
Message-ID: <axdGSc8zaKpiUYSB@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-22-jarkko@kernel.org>
 <axcSYFV-Cjia8tPy@kernel.org>
 <axcTRvhNbcwpRFoN@kernel.org>
 <axdC6M8UwEnO5HLN@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axdC6M8UwEnO5HLN@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 89481180006
X-Stat-Signature: d8ohwzipyi6syxrkjqmbydn556hxk3su
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796687438-680730
X-HE-Meta: U2FsdGVkX1/Nql8Tiizpr2yGWff4mf2TyC2JAiSJu2f87+/6nU8HVKZI1EXFRmODhlh2w6YPSS+KtH6SBIcpclifQ+T/iKPCL1aa6Rwyv2h382oo9lj+g7Dq3dt+yR4w5pzTlAy6PrlvxvXB5e6N7rSQW0i4sImqF+b4/fpeV2ISOEZbJIJaASeLVnQdp8DQS8EaPzvkSzCmHIvvqixfyfRVjT67j9iMNtG+zx/BCWeKt2RZobdR+/QSZC4wHt4Txtp55Ni39kyt6mw6YTASDYT7x4MFIegs2plRKZwGoyqTJSIYXrC0wtGCytI5Dka0i+LT1UZeB7bLlTZOQPoslKHrBboCP5NRmAuiooR/RlZXZiEn0xGZyFdh5zxH0+stm19oTzClHw8RHzX4MSL0SfjldjM2a/vB5Y5bElzqRq4nUTqyjHEfjINaEw71lySx2SIfbpMQvkoN9e9Li/huAmYDFt5cR/7QZc/4oonu4ppk2/0ISGYRkRjQyRoM+XdgkGvcBTKuCWJeEGW8Qid3FvKyERX1iBYd8rErudqo71+ezLl7lqOaOZOuMsDX9XeWsTN/oORk6WdWGxwuNthOndkkSFBmc2woSVJitPkubTDeTDiKOZzhooln0UpnXRtva/LfsGXP4Pli+v+9Pt2dDi4pxLQkGafOu9LzFRmFkcWH6OPeL093W4Z95NT7KgW8uECnhGkBGAT39SMUSTSl+jCGsnvsPAk2Llly8iiz+lWLwz15grhbbMOueO21128DjE56h7nq1pOIYWCNF1W3F6O/7uUM/A7GNrkjsLDkAG/ifPm2gq8tHmnmYzP4pV/+7CuRneofa2gbnNtSIh6B7tjeHdDOR4xPpi39jFKd5m/piJBXooUjx7ktNnv7Msad+AE3cjXOISrwrHkqN7RwgdV0BFcGH8/lNSQUn35PsUkBaAGwjWL9MGZ6tZSA1je+KU2gF59COh7wrjPSnWN
 B5TIM+bI
 qFfLB51J1KA4xhGLLmOk+O+xTSCG7bFnYoBnooEv6n8KL1/V7hop3gRrCwXPycQJi402x3NFSuGA3VU+4KMxGcjWMzoORoixwAI7VCU3iqJYMUbseJdC0iVcuZ8Iaa81FDgTztODoIEGN0TVLsGFrhlmV/5LdO5Y+WOc7seK/nZsY1zvuLt4EK+pxdB1XMxRKAffErycycvztR2z055mg1gYKK+gScrlsvj76GcqE2Oiucq4gFfjN5Agf4sJCwGaLW92vbMyJA9U8H4SQ63EyZMNGCAKvySzuhFuG5ThunidfLdmmos4t6oa2A1y8W6eY7kAHQqbmzl/yhdnDN/tVHKPqFPCr0xPoK7lrgmgHd+1y/x2/3N0tdfNbh4ZsZDL7cXdfhTKkjThK0lgzD1RtmavmQ5j7kXbUQKz0h9hOxM14nxa8I7E20VnAjZKVfi5lvEdnXKOwXcIBbWunuAVJIE9/LtRsi7QCxnoBX6aw4vVVHNA4j/OAEp40ZnPmb5Jyzh+3dy03EDZUxfU9zDpC9CMQimY6UqkmImSmRn33NZlIWn7MMm2gp+173uMytn02nEAB/hYuyGQc5aVVHy/fEZw5029Mqq64irFNn2hjOxVTXHU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 01:36:12AM +0200, Jarkko Sakkinen wrote:
> On Mon, Dec 07, 2026 at 10:12:59PM +0200, Jarkko Sakkinen wrote:
> > On Mon, Dec 07, 2026 at 10:09:09PM +0200, Jarkko Sakkinen wrote:
> > > On Mon, Dec 07, 2026 at 06:40:34AM +0200, Jarkko Sakkinen wrote:
> > > > Multithreaded userspace daemons cannot call setns(CLONE_NEWUSER) or
> > > > safely mutate process-wide filesystem state in place before spawning a
> > > > child into a target namespace set.
> > > > 
> > > > Add CLONE_INTO_RUNFD and struct clone_args.runfd
> > > > (CLONE_ARGS_SIZE_VER3) to spawn a child process directly into a run
> > > > whose root mount has been installed. Transition the run from
> > > > RUNFD_NEW through RUNFD_STARTING to RUNFD_RUNNING for the first
> > > > process so it becomes PID 1, serialize concurrent entrants on waitq
> > > > until bootstrap resolves, and admit subsequent callers into the running
> > > > PID namespace until teardown begins.
> > > > 
> > > > Derive child credentials from current, require CAP_SYS_ADMIN and
> > > > CAP_SYS_CHROOT in the target user namespace and an ancestor active PID
> > > > namespace, preserve caller umask, reset dumpability when exec_state
> > > > originates outside the target user namespace, commit time namespace vvar
> > > > mappings after copy_process() succeeds, and look up the live mount
> > > > namespace root. Call security_namespace_use() for each namespace of
> > > > the run that current is not a member of. Restrict companion flags to
> > > > CLONE_VFORK, CLONE_PIDFD, CLONE_PIDFD_AUTOKILL, CLONE_AUTOREAP,
> > > > CLONE_CLEAR_SIGHAND, CLONE_INTO_CGROUP, and CLONE_NNP.
> > > > 
> > > > Keep the post-allocation PIDNS_ADDING check under tasklist_lock: a
> > > > teardown scan between PID allocation and publication can miss the
> > > > child. For forks that cross into a different PID namespace, also
> > > > check the ancestors because the caller may not be visible to the scan.
> > > > For same-namespace forks, rely on fatal_signal_pending() for ancestor
> > > > teardown as before. Reuse the ancestor check in runfd.
> > > > 
> > > > Co-developed-by: David Howells <dhowells@redhat.com>
> > > > Signed-off-by: David Howells <dhowells@redhat.com>
> > > > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> > > 
> > > My current standing with clone3() is that it depends:
> > > 
> > > 1. If a container is a task_struct with extra jingles attached, clone3()
> > >    is actually by force majeure way to go. In the case runfd(), there
> > >    is nothing but task_struct's. Some of them are pinned with runs
> > >    but they are still task_structs.
> > > 2. If a container is an object that is not a transmutation of a
> > >    task_struct i.e. but instead a parallel entity, using clone3()
> > >    is by force majeure forbidden. Then it absolutely makes sense
> > >    to have something PIDNS_EMPTY.
> > > 
> > > What is quite interesting neutral observation about Cells and runfd()
> > > and somehow intriguing is that they are completely disjoint. I.e.  you
> > > can have both features in the same kernel image without them fighting
> > > with each other (tested with few minor tweaks). It's just fascinating
> > > how you can end up from so completely different angles to two different
> > > features aiming the similar goals with no much at all intersection.
> > > 
> > > Considering just how complex both are, I just think what are the odds
> > > of this happening but that's how it is. There goes my lottery...
> > > Anyway, for what it is worth you could have them as independent
> > > defence layers too.
> > > 
> > > That proves at least the claim I originally had i.e., that I'm not
> > > doing the same thing as Cells BUT without weighting over another.
> > > This is actually really favoring property for both patch sets.
> > > 
> > > I.e., just formally speaking, I've not formally stepped over anyone's
> > > toes ;-) I've done zero lines of code of that. Weird.
> > 
> > And for this reason I can also say that I'm eagerly waiting for new
> > Cells series and can help on making it better because these are not
> > formally competing features.
> > 
> > It's benefical to pursue these orthogonal ideas further.
> 
> I think I got one model think of this now.
> 
> runfd() is an isolated layer and after more deeply studying Cells,
> it is a migratable envelope.
> 
> The problems where Cells hits the wall are:
> 
> 1. It's a mixed bag. With a better scope everybody would get it,
>    and then it would makes sense.
> 2. Because Cells tries to solve all container problems in a
>    single feature it is hard to migrate into, and will not fix
>    the threat scenarios associated with coding agents at scale.
> 
> By taking "isolation" and "migration" into disjoint pieces the
> role of Cells becomes quite obvious.
> 
> Here's an imaginary example:
> 
> 	int cellfd = cell_create(-1, 0);
> 	cell_configure(cellfd, CELL_SET_FD, "budget", cg_dfd, 0);
> 
> 	int run_app = runfd(0);
> 	ioctl(userns_fd, NS_SET_IDMAP, &idmap);
> 
> 	int run_sidecar = runfd(0);
> 	ioctl(run_sidecar, RUNFD_SHARE_NSFD, netns_fd);
> 
> 	cell_configure(cellfd, CELL_ADD_RUNFD, "app", run_app, 0);
> 	cell_configure(cellfd, CELL_ADD_RUNFD, "sidecar", run_sidecar, 0);
> 	cell_configure(cellfd, CELL_CMD_SEAL, NULL, 0, 0);
> 
> 	struct clone_args args = {
> 	    .flags  = CLONE_INTO_RUN | CLONE_CLEAR_SIGHAND,
> 	    .run_fd = run_app,
> 	};
> 	pid_t init_pid = clone3(&args, sizeof(args));
> 
> Please don't nitpick, I think it demonstrates the high-level idea
> reasonably well.
> 
> This way we can (A) patch the Internet, and (B) by pratical means
> get everything that everybody wants in much more stable overall
> construction.
> 
> I thought I was insane booting up kernel with with Cells + runfd()
> but this is what that experiment unpurged. I think this is progress.

Correcting myself: I was wrong about "asymmetric advantage" because it
would be formally impossible. I also quantitatively now see why Cells
makes sense, and why it is useful.

I don't know. There's been noise yes but for the overall good getting
so obsessed with this brought more good than harm. Do I regret
embarrasing myself: yes. Would I change the course of event if I
could: absolutely not.

The isolation problem has been on my lips for so long so that I couldn't
help it, and this is the outcome of opening the gates I suppose.
Sometimes crazy is good too...

Br, Jarkko

