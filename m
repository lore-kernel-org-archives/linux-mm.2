Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF146606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 04:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQVXoA5j
Received: by kanga.kvack.org (Postfix)
	id 9B9806B00EF; Mon,  7 Dec 2026 23:33:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 96A556B05B0; Mon,  7 Dec 2026 23:33:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80B256B05BA; Mon,  7 Dec 2026 23:33:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EB23F6B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:33:54 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 04EE9160B5F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:33:53 +0000 (UTC)
X-FDA: 85519547988.16.0780EC3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 3331E180006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:33:52 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BQVXoA5j;
	spf=pass (imf06.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796704432;
	b=sMXHqoT9A0cbatn60NZx275Q8iFpZO0C4DM41V6iPBeIKUxVXq2lBW09DkRxGfKbaDGYAf
	GR5GyEFNPYY5qFN9u5IJTorvPeHPj5JgFdlKmQNvhIussXomlfXnk48gnVHX3TFuJXMCfT
	lm8jjRacY0i+65zLOJZGm5zfQBDNvGQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796704432;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FUA98oWrP0oljmgn9qI1Inwb+T/8BqgWtukI4fhrpy4=;
	b=DyrJyLMoAS+9FSlSmlfEm0K7SZ974Bij20HKE1SFjPRjmK9ErD1ZOFAZyxs/7Mwl7AHYIH
	jH96Hn3QYDqX/mCq8sPcdnnz4j+IqTdy6mZEdjGNX+UzNVmNM0YcKZE4uULnemYJsnxH50
	fPhimaG+oeJRgdz/2KYxLY3HDbz2s/g=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BQVXoA5j;
	spf=pass (imf06.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 302E8401CA;
	Tue,  8 Dec 2026 04:33:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 540D41F0092B;
	Tue,  8 Dec 2026 04:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796704431;
	bh=FUA98oWrP0oljmgn9qI1Inwb+T/8BqgWtukI4fhrpy4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BQVXoA5jrEhHFFhwkp3/7qMuLkC1fDU3cEX2DhUdtVd4EUWEx0tqvC/g2oftpj10w
	 RCYQmb7YsJcDVIMF+MJpdJW/Q1yupmAb3yxQo3vBWtEbqvL3qqlmFkRvmUzyE0P6I9
	 /Lj+8YrV1p1VhTKcb5E2pHXokHsY/Vgu+U/WgCDULe2EhKFzfPHzkFAElMiGQlF43k
	 aEpb7AgThhhCC6Pb7dquKFSar60a+qZdNZ9V0OzEPky+iFHzfVu/8pxr00yDiyMqkS
	 J98x+9/sdgrMnAY9kWowLJdyEEN+JRWvTZfsSWNwM4t5skxFMPV1p+qyWBOT/Jfmiq
	 aI8iIjG302soA==
Date: Tue, 8 Dec 2026 06:33:46 +0200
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
Message-ID: <axeIqsTHv6AAanbp@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-22-jarkko@kernel.org>
 <axcSYFV-Cjia8tPy@kernel.org>
 <axcTRvhNbcwpRFoN@kernel.org>
 <axdC6M8UwEnO5HLN@kernel.org>
 <axdGSc8zaKpiUYSB@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axdGSc8zaKpiUYSB@kernel.org>
X-Stat-Signature: 6m8767fbi8b4brcrjio5jw9jrohj45pd
X-Rspam-User:
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3331E180006
X-Rspamd-Server: rspam01
X-HE-Tag: 1796704432-636258
X-HE-Meta: U2FsdGVkX18Occi1p0+G8hS8KkNlvSjyfPqfFxA7nw5i51/gHtM6oMrNdgm9aBojRkt5qYxV8olTsKuPvbP12MuhT4PA48JPQWFmgSLR1vBmYslpJmlWWdx0wHS06Ngt8qCq9wGufZbgsd/o5eA9HKEnUbQ1kRhz+vGhstyQrj1BcdX6h8BFNId26/q0IzG05NTft5h5SGwfswu65H7kqKMKf0+7cYzUJGBuBzMz8UfiY87Q+qdM/Czs34lZug6LX8uxr7R8oHeMgyk/nW1Tx9NTJbcUfrMwudt30JetPYIPdQaMk8yB2K9Vg+J2DSCsByTWzyguRxI5yGBhr0BR01NW7Ikkvu5vdEPPtjrJur5kJWPoyj0rW7mYFOm6iEnkso/+EVRslxKBKRUcfcadn7LxmGio6g+7+lAL0aS6b4FdaClb02UnLnyu6PVUPA2qQ8WWRMUy0E2Rn9CyfJOBCjDra/HHes7BpHQiJ5F7k5OQ/s41+odLnBsislpGgaSamHB9EuzGa1Bk1cuAW07POzpnaCbJVEtnxuLGVQ8+tS+OlWACkbj5CGVtI88MY8qECNhOHatiruTd2OaMA/vAfNi6ltI7fDDvImJr9ULGZ2v/O38u75Bck3KbcgQr0XB8kRF0QH0YQpnZozT1twtYNdOwpZhGfVBRMVdj/BoD8YmdTCEy9qcfGHiHWlGvG/zRcZtGTmZIy7gRv5HpZmIWajPDl5QywN0es0RdQxvcrsrGzZnIMhtOYPqVomlHtvowOj4oOQDCJRK0sOSBEOql4n9btNwgjW4seKw+KLFPDdvvLofWuhBdQ2+VufR/3/vDihHGNUb4JINR2QPEf3yLqt570PANbMfEjD5LW95WY9MbTNC4GxDExL3nQK/RC7GxkUYAomT6zrNGXt8L8EYeoD1NqNwGSap1qbLCWzFjvipMXctYlnc9Kvi7pQ+bFdsb42Jkrg1HtOSOgM5A4cb
 /HfuDdo5
 NnEm2YpOONy0bYDk2e4VZpF/QvNxbeEo0/xIvK1Paxh3nN5GikN5Bx9GYoDAGTR8lsP9lKDfDZEtKdANqLIhlKVh5vf2ypjaiA8gYn9/GAxAMmEIBcTDItGX7JHGMldHAyC0FovngRShtd2ih9bNQMKY3g59v5wcr+D9MO8qJfw5ijAzlSdcnvht1Z+fq16W/LPcdJ5p8pw2N8IfRlzsVaS3UfLbuV17bdX3YXqDeQ6j0+Y12u1nljbUpDSnuv/bW+/M2Oqfop7icD/Vz2rGT0rloQ5YuJ3bz+VOfylxOmk5DpVpxWJIIUjbvLU9dVyfoA+k6CsQwS4Tta34dXtNFnkwyA9THtn3aLcPPnQlHQ9e7Ri+s9w3wseWHtp/YV1Q0S09HX4AMGo7OgFkfEi9d0BSrICsnVrBJQrjvCd0LiWhDGkETmASThMJvWUEy5dWQhL+TBiWEQlmG9t/7bOk+6v+Pa7cD+MAsIw8FUNQUP0aH4t8RwwLKfDAXO7GO7FCpKUZm5tMMuSXk4mHo5lNar2Tzk/jNr+DSuVFpkMONpdbS7V7UX8tadx6k6XlLnCE1fK/P8117ChAA/lszQKHznaMMaUaiRCz5wCdWVsvWA/6+maA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 01:50:38AM +0200, Jarkko Sakkinen wrote:
> On Tue, Dec 08, 2026 at 01:36:12AM +0200, Jarkko Sakkinen wrote:
> > On Mon, Dec 07, 2026 at 10:12:59PM +0200, Jarkko Sakkinen wrote:
> > > On Mon, Dec 07, 2026 at 10:09:09PM +0200, Jarkko Sakkinen wrote:
> > > > On Mon, Dec 07, 2026 at 06:40:34AM +0200, Jarkko Sakkinen wrote:
> > > > > Multithreaded userspace daemons cannot call setns(CLONE_NEWUSER) or
> > > > > safely mutate process-wide filesystem state in place before spawning a
> > > > > child into a target namespace set.
> > > > > 
> > > > > Add CLONE_INTO_RUNFD and struct clone_args.runfd
> > > > > (CLONE_ARGS_SIZE_VER3) to spawn a child process directly into a run
> > > > > whose root mount has been installed. Transition the run from
> > > > > RUNFD_NEW through RUNFD_STARTING to RUNFD_RUNNING for the first
> > > > > process so it becomes PID 1, serialize concurrent entrants on waitq
> > > > > until bootstrap resolves, and admit subsequent callers into the running
> > > > > PID namespace until teardown begins.
> > > > > 
> > > > > Derive child credentials from current, require CAP_SYS_ADMIN and
> > > > > CAP_SYS_CHROOT in the target user namespace and an ancestor active PID
> > > > > namespace, preserve caller umask, reset dumpability when exec_state
> > > > > originates outside the target user namespace, commit time namespace vvar
> > > > > mappings after copy_process() succeeds, and look up the live mount
> > > > > namespace root. Call security_namespace_use() for each namespace of
> > > > > the run that current is not a member of. Restrict companion flags to
> > > > > CLONE_VFORK, CLONE_PIDFD, CLONE_PIDFD_AUTOKILL, CLONE_AUTOREAP,
> > > > > CLONE_CLEAR_SIGHAND, CLONE_INTO_CGROUP, and CLONE_NNP.
> > > > > 
> > > > > Keep the post-allocation PIDNS_ADDING check under tasklist_lock: a
> > > > > teardown scan between PID allocation and publication can miss the
> > > > > child. For forks that cross into a different PID namespace, also
> > > > > check the ancestors because the caller may not be visible to the scan.
> > > > > For same-namespace forks, rely on fatal_signal_pending() for ancestor
> > > > > teardown as before. Reuse the ancestor check in runfd.
> > > > > 
> > > > > Co-developed-by: David Howells <dhowells@redhat.com>
> > > > > Signed-off-by: David Howells <dhowells@redhat.com>
> > > > > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> > > > 
> > > > My current standing with clone3() is that it depends:
> > > > 
> > > > 1. If a container is a task_struct with extra jingles attached, clone3()
> > > >    is actually by force majeure way to go. In the case runfd(), there
> > > >    is nothing but task_struct's. Some of them are pinned with runs
> > > >    but they are still task_structs.
> > > > 2. If a container is an object that is not a transmutation of a
> > > >    task_struct i.e. but instead a parallel entity, using clone3()
> > > >    is by force majeure forbidden. Then it absolutely makes sense
> > > >    to have something PIDNS_EMPTY.
> > > > 
> > > > What is quite interesting neutral observation about Cells and runfd()
> > > > and somehow intriguing is that they are completely disjoint. I.e.  you
> > > > can have both features in the same kernel image without them fighting
> > > > with each other (tested with few minor tweaks). It's just fascinating
> > > > how you can end up from so completely different angles to two different
> > > > features aiming the similar goals with no much at all intersection.
> > > > 
> > > > Considering just how complex both are, I just think what are the odds
> > > > of this happening but that's how it is. There goes my lottery...
> > > > Anyway, for what it is worth you could have them as independent
> > > > defence layers too.
> > > > 
> > > > That proves at least the claim I originally had i.e., that I'm not
> > > > doing the same thing as Cells BUT without weighting over another.
> > > > This is actually really favoring property for both patch sets.
> > > > 
> > > > I.e., just formally speaking, I've not formally stepped over anyone's
> > > > toes ;-) I've done zero lines of code of that. Weird.
> > > 
> > > And for this reason I can also say that I'm eagerly waiting for new
> > > Cells series and can help on making it better because these are not
> > > formally competing features.
> > > 
> > > It's benefical to pursue these orthogonal ideas further.
> > 
> > I think I got one model think of this now.
> > 
> > runfd() is an isolated layer and after more deeply studying Cells,
> > it is a migratable envelope.
> > 
> > The problems where Cells hits the wall are:
> > 
> > 1. It's a mixed bag. With a better scope everybody would get it,
> >    and then it would makes sense.
> > 2. Because Cells tries to solve all container problems in a
> >    single feature it is hard to migrate into, and will not fix
> >    the threat scenarios associated with coding agents at scale.
> > 
> > By taking "isolation" and "migration" into disjoint pieces the
> > role of Cells becomes quite obvious.
> > 
> > Here's an imaginary example:
> > 
> > 	int cellfd = cell_create(-1, 0);
> > 	cell_configure(cellfd, CELL_SET_FD, "budget", cg_dfd, 0);
> > 
> > 	int run_app = runfd(0);
> > 	ioctl(userns_fd, NS_SET_IDMAP, &idmap);
> > 
> > 	int run_sidecar = runfd(0);
> > 	ioctl(run_sidecar, RUNFD_SHARE_NSFD, netns_fd);
> > 
> > 	cell_configure(cellfd, CELL_ADD_RUNFD, "app", run_app, 0);
> > 	cell_configure(cellfd, CELL_ADD_RUNFD, "sidecar", run_sidecar, 0);
> > 	cell_configure(cellfd, CELL_CMD_SEAL, NULL, 0, 0);
> > 
> > 	struct clone_args args = {
> > 	    .flags  = CLONE_INTO_RUN | CLONE_CLEAR_SIGHAND,
> > 	    .run_fd = run_app,
> > 	};
> > 	pid_t init_pid = clone3(&args, sizeof(args));
> > 
> > Please don't nitpick, I think it demonstrates the high-level idea
> > reasonably well.
> > 
> > This way we can (A) patch the Internet, and (B) by pratical means
> > get everything that everybody wants in much more stable overall
> > construction.
> > 
> > I thought I was insane booting up kernel with with Cells + runfd()
> > but this is what that experiment unpurged. I think this is progress.
> 
> Correcting myself: I was wrong about "asymmetric advantage" because it
> would be formally impossible. I also quantitatively now see why Cells
> makes sense, and why it is useful.
> 
> I don't know. There's been noise yes but for the overall good getting
> so obsessed with this brought more good than harm. Do I regret
> embarrasing myself: yes. Would I change the course of event if I
> could: absolutely not.
> 
> The isolation problem has been on my lips for so long so that I couldn't
> help it, and this is the outcome of opening the gates I suppose.
> Sometimes crazy is good too...

I'll write a new Cells storyline to the cover letter based on this.

It is quite cool that Cells can technically do whatever, and I mean
really whatever, given the success of my combined image ad-hoc test.
They are harmonic features in that way.

fdrun() is really a task_struct serving entity and it exactly does a
well-defined PID 1 launch. It is and should be a separate and isolated
focus, and low interaction in both directions. This is also a useful
security property.

Br, Jarkko

