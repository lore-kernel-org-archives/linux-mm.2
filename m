Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D511606A68E
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 22:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRRkwtPZ
Received: by kanga.kvack.org (Postfix)
	id 19B1A6B00EF; Mon,  7 Dec 2026 17:56:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 172186B05B0; Mon,  7 Dec 2026 17:56:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 089536B05B1; Mon,  7 Dec 2026 17:56:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CF1916B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:56:51 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CCBDA14079B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:56:49 +0000 (UTC)
X-FDA: 85518698538.30.AAC11D1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 27295160012
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:56:47 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aRRkwtPZ;
	spf=pass (imf08.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796684208;
	b=7UsEnbiXFB8Y0rylnVs2TmPBgZHg8XvFOLO51qJ49DPrwqVsv3wM7C8aFp7MCA+l1bevGh
	W1vQ6NbfYvqBSw2gARhFTCbTIKXfYxeD/RP0EQ7xKhc5KbuWnmTkMIWF3RJJJiVpPRpd6b
	7vRoDujBMeiQcnOxymIt+DAALabgmDE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796684208;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qTHXdUeISM1Zj9Xuz6pDw8JZ8ffflBKhJdfdU1teVyA=;
	b=1U2nB541WJAAGArFXvFsUAbJvBiMmQSc699aVZWR1VX8Sd/TmIfuQRuHkOoddE5KuS+2An
	kaUm2wEsGSlA2lN1ihzp6AiDBJ1JkoPAOEv8X4Nl3ZZQPKWL36VVM2yCdweliV8SDoNhGK
	t97UmGBFLg4zjMt/g4+TnC3wp/dA8pc=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aRRkwtPZ;
	spf=pass (imf08.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 3CE1942B97;
	Mon,  7 Dec 2026 22:56:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 67CA91F00936;
	Mon,  7 Dec 2026 22:56:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684207;
	bh=qTHXdUeISM1Zj9Xuz6pDw8JZ8ffflBKhJdfdU1teVyA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aRRkwtPZnEf7psmpQkoBkbCH5OSPEDEVn+kmwPQzDa+vwxZBB7fJSx2KeYtIU+fPA
	 qti5fsJT8+0GNf+Rdj1CM41fA8Xlepp9mI5OC4fGMOAvEkHr/0WKK4z4ImNUHmvTnG
	 tjOg7km6lUkJJxqSy5Fg/CYsmxR2zpAF2uOKdAXTphAK5jd0eIBJmCm6tn7qW4uGch
	 5Xn5t50XJEU0TUCSjup2GnBZR51NsBLsGx8uXGsjx7/9G56LU9rVfpJ/jGFufgyD0E
	 qSkdf1pgb0vEi4hcA4qv8isXDIGgXkw0gkDAEwj6/ZYqsi1VvnNZFLfrW8L8YtFT9e
	 vU+zib7fSR11A==
Date: Tue, 8 Dec 2026 00:56:43 +0200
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
Subject: Re: [RFC PATCH v11 28/29] docs: Include runfd kernel-doc in the
 userspace API manual
Message-ID: <axc5q52-q8FOfBJG@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-29-jarkko@kernel.org>
 <axcOa43CJu14IM6S@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axcOa43CJu14IM6S@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 27295160012
X-Rspam-User:
X-Stat-Signature: 7aq3f9ab1n848bufo1zf93qrmxaih3xn
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796684207-980088
X-HE-Meta: U2FsdGVkX18yJ7ECg9TBkgGKXlCz/HR1C2aALVhUxLJyuo6kH60SCwEzhYFSNLrTGohlY+u/UZYfoQWGNhVnBSBzxsA2xuNUHTOn+QxqmGiA/2grffVz1vusfXe3TxN6guObyD+jIX4K+BuDJsv/9Cp9I2/rmrtZl33WMBx30jGktg/wnPfR+4SjF5V+5umAZJy9+4sncmzUSY4F+32TOekttL9opWn81QdajE7wRYCN2nc4tOlDd7N8EEUno51+L6lhg32PGrDKHkmWdcAK7fQyvhEKH+GFioywLJ/eDkRY2XRxvsvwCFTqWTt0SRl/F/8rpPPOyO24nIb150FbZQKjyNcivl/Vfdtdve3HlbO1JYEKGbMcw8Wny5TGc/JS/ziOuOjzF7Y7g7hOuEVcEd8ELVqPQoCsePrl2L0U2UScgo8AWPDrkNBqLw3r6/J3Wm0W5QOtMbIlf/gPiuHY0RFc5mvkf/YBiIEJ12+hS5GPzKyRrZYbGbm0rNhZBVssqaEzhgWUn5ro+CQp3sXUiERmvAK+ttigFNpK8UXe5GUCg6OIfkrpHRqrgLLPPkiGsCBp1tRcUp7z6x1PcG2wi9yYOcsjDfqMDfYHrPZ6lALdKeGDGZIdoYZ+QGjvtFxPkuE0xESX2u4oZveOAMpcpGEDJsrCF3xjt4bdtHg8kbaJNQfYGeWn1ZfKuzvtwlY7NK82FHVNiRHvRH5zVo3rUjugIfxs4M9El3waUBqDPnaLbTkgT43cS0q7EKL0GJGL0CXHPdGRx2TzFwEl4QdMFtAZLrhuiqJsI/H8/ZiES+3QIoK7SGWMRldccHVz7FdHqDaSa/tPI33wM2NMynRU4MhbeD4PaGGY5wtfK9A5+8DKsGLgQNDxkhasAvZ0his46cG/FsCdySdRhv2MU2EQDuHm/mH9jNlQXc2D4q/HqvpwzRttZ664SORi59E1b0wSzfn2M266Zd04itoG01M
 aQb6lrKj
 yS2MwZp8JvJgo3i+iONoSNDo+ngf6S0VYHqRZcc2rUTxn1Ia+Hfn+SrnFUU8IYOVSXRTmKn8QwjlsHRWQ71gkU0a01NeLBoIX5ZoDnRT6RAYniCszjav7H8n1Z5dsYJGZgT7iMFul8uFCoGE4WlBpolrI+Pi1fr0mMrRQLB8bN2nfwUJjSqk7tP1cDPIZELzxznms1/ejO6DGCnlBbPIKNvPQ599qO21g6WfcFLA+TXXizS2tVJxdUFeLEwYrHdt/s2XrOHahO6Qx7BJLNB7l8i6ZUUgQ2iU2Vu2AHwrzEMovyGClCTi58ibj+ENJ7AO1Ppoil09j+KSY5kNY5pFhrZjvxf0c+7UGzoAZ7QvtGGbAT+PwwORTVd8zOhTaoFG98fdcWfte2rtzoIVm8AohMHr7x+3EobFnXoKbfVb+vPxWXd1b5H37idvh46djH0IWG9S7vpW1GqOWYwyeUHaCEQKC7JqkNSqdp7R+LP23zd/+6MccWu1z0kHEMlLdF/ztJ59fQwwAZukosC2BbmZLB2Z5BS4x5wcNGVuW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 09:52:15PM +0200, Jarkko Sakkinen wrote:
> On Mon, Dec 07, 2026 at 06:40:41AM +0200, Jarkko Sakkinen wrote:
> > Add a page that pulls in the existing runfd kernel-doc, describes how
> > NS_SET_IDMAP, FSCONFIG_SET_RUNFD and MOVE_MOUNT_T_MNTNS are used to set
> > up a run, and link it from the userspace API index.
> > 
> > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> 
> As the next step I will reintroduce kselftest because only now it is
> has an anchor, and I know how it should be in order to make any sense.
> 
> It'll be a model-based test with randomized runs and printed seed for
> replayability. I'll figure out a common sense model that intersects
> with the majority of the runfd.rst constraints.
> 
> Then, idea of runfd() will have implementations:
> 
> 1. The kernel source code.
> 2. The specification.
> 3. The kselftest model.
> 
> The invariant is that they must be always in-sync while still being
> fully decoupled. Redundancy is good if it has a different viewpoint.
> They essentially give the rails for a long-term feature life-cycle.

This is around the ballpark what I'm talking about:

	https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git/tree/tools/testing/selftests/runfd/runfd_test.c?h=runfd

It's not yet cross-checked with the spec but I think it will stretch to
that.

I think the kselftest is pretty good:

1. It's written in C, which is a better choice than Python, given that
   this is CPU-only race-sensitive feature. I did not know what I was
   after with kselftest, which made it a moving target. Now I do.
2. It has an object-oriented clean design to support better test model
   building, and clean rollbacks. I.e., it is a test suite that is
   implemented as it was real program. Each failing case tests also
   recovers from the failure and provides more depth than a
   traditional unit test in this sense. If the current snapshot
   does not, it is due to be fixed. And overall recovery is a
   constant target for improvement.

   I.e., kselftest is not filled with "do_foobar()" type of procedural
   rot and collapses to asserts as error recovery. I consider unit
   tests harmful for the workload in question at least (actually
   would want to say overall).

   To summarize, the kselftest is doing best effort on "how it would
   really work". It does not substitute real workloads but is still
   pretty great; and extendable.
3. Still, only 637 lines of C. As a design decision I avoided comments.
   I.e., if it turns out like a mess, I rather want to refine the
   harness architecture than add yellow notes.

Br, Jarkko

