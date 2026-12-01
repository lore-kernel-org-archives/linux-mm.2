Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68862606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ci7T5sfP
Received: by kanga.kvack.org (Postfix)
	id 8B5006B066A; Tue,  1 Dec 2026 14:43:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 88C786B0682; Tue,  1 Dec 2026 14:43:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A2566B0685; Tue,  1 Dec 2026 14:43:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 53CE26B066A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:43:31 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DB38E1C4B06
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:43:30 +0000 (UTC)
X-FDA: 85496438580.17.129C88E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 4416814000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:43:29 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ci7T5sfP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796154209;
	b=bzauCAhngocPUdGKi82g1rQyXNuKthqrtsCgyVS75T8Uk6tlfc9wnZ4DzJmK5oYGHULRhr
	ibV7Rfndmeni39CF/PbFZ7iBqRpixXF6gAH8xdvQSls/5svT1qfEvJCH4SbPTBT+bvG4pN
	xj0t0cHOw5v4sB8yinf8Od0kjTFfXVw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796154209;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JW68l1/5MVOhPxBDlZ9oEshxbkYxqyrFGPb/psZAvio=;
	b=19PhmxcYtd8cmZADVj9LUgNZzgaTmQOw0vhAjPgm79O25DCq/K+FfEa1VklABcAI0tEqPv
	fHydz0irN/XVRMGXPgtOlx0H6t5MtxS73iWTSETFTbSfG5h2rHZv+6cpka/nG98P9KOgRn
	/sttKq8lke+nxMlTK9In2qgIbmuRPG0=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ci7T5sfP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id B0DA961364;
	Tue,  1 Dec 2026 19:43:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9CE4E1F00893;
	Tue,  1 Dec 2026 19:43:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796154208;
	bh=JW68l1/5MVOhPxBDlZ9oEshxbkYxqyrFGPb/psZAvio=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ci7T5sfPTa6llATWE1224ipHnnJrclApYSznYAkJx/ZTTW63pyOypgTNDRLTvxiHa
	 OONghuVcG4HYI0iM2wIfpJWdVKpKC3bJpCI7JG//bTMMfYZrcimNvEvyEZpXqVGNCD
	 sq9XdZhS0Nh/OY0dWHxztRb+a1tuJ0uTOAs/yxIuSaLRyPKbpcVR/j3QvgnkPX0PcM
	 mrCOe/qKGNrsWDVsQw0Jh9pU833Fj660ku4NYOBYmPq9eLQrpW5AxXAXj1ia+5DA2O
	 wb0v3VI8fplxOgAt2veLOAHQ9WZKHfXPokWv0EOUkaSkMqnn5pzJA+fEgCDBFGZFnC
	 MCjO0YEyxxa1Q==
Date: Tue, 1 Dec 2026 21:43:24 +0200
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
Subject: Re: [RFC PATCH v9 28/29] selftests/nsexec: Add nsexec test suite
Message-ID: <aw8jXJlRe0KG2NAp@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
 <20261201031002.593830-29-jarkko@kernel.org>
 <aw8gLX1GWGqcUI7h@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw8gLX1GWGqcUI7h@kernel.org>
X-Stat-Signature: nz3xhns1pzfkzpq4ski55ztbs7445ph6
X-Rspam-User:
X-Rspamd-Queue-Id: 4416814000D
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796154209-980254
X-HE-Meta: U2FsdGVkX19Ds02q2yy/dq9g38u9UPRFydwrKnvyTNXgR9z01lpVVuvOIOoznxjJFiEpV9vHJMH+4OEQLrj63cIvuJFTYqr/pk1WhMOaySYV9Tjz0cLpUXL6avorAi4r/w2234dy27wzaMTm0hsjyWDk6JzhlioJLFCd4nPHER5AQXlbTq0Ciep4DOQ1iqwKK1jlkUBKgDsC9VyJAR6QnfdpJ7HVS/iue3I6Wc2icRjgnryr65PsHWr3PpnAzNmb6vl2tXIsNXD66jPbuuOkczdGpt8oqomjpbEZ4VHXH6geCBkK7u3qhRNQ5PAGRLd7B2NZ2eAJz/sYZ0qwJrJ4j0QSsp3/J1ULViFOesjwNOudrVOmYNTG8rrqLxNv70DAWOzrmjajMzWlRkDBbNHXCGfK4eewphMcSFZgE7QLjyl5+C6MrMAaIu9mNrA7aNIEzfcZXwFR9b92hvJNNKAg/YQhnZrupB/3wz7mY28uK7AuYFgQI8k1dEmGJMStB9aI2Mk53na6tA36vJMSruzWGOGPtzGMS0inSns3vW4+ZGn691C8Fl7K8SWJg1F2apK1TD/wqmyB6u84zO+IriD4TC2GiyRzh9vJdb5A87oDC7BDRGI4OkGe0aKy7D+sWszUT+g0Jo5E1o09ttUOD6x5+oB9wzQzftO4vcrDgd/b2B67972xMZ71ZmdvWaJg6haita2U0eLve/AAHa4lFyLHuaz88rmMvrrG1dUkhaOaw9iv5mDj0nq9pWfzggY9pMNGEw9+/l/c6HhwAI2QqksuEZ0aHRnpv7SwsaG6LotQpuQgec40kwnT76Ej9cU6FuDCx0XtAvMQJvT+50Qy5AHc7ST1v/2vFwjAcfehj1ujteiExkLGNBwdPQ88kzPfRhmE41/8dYwuITiUCh77RABGLJLfsYJDApVorFshF4Gb78f3vDaud2Pur9kgIkW2X2t0frx/Ku2mXwIkXg3NUP0
 lr/fbtum
 SqsoADsUm3YkkUJgrbcxf4TBJfPTV/U/o8uQ5lGyP7UuLE/lY47g2OGEjAcNwrBf5dYmVOhhRWAPi7PopOeCxqUVwa5Ibi0uDdbkcLeFqv+KLRKKC0aejpp+Rqi7CtYwAyaBcGtv6O4ONQpe2bja2HsQj+ckY63B2tUPm2PMu87DatctiGPcTWCJBWHrL8n9LT1hgX0p93m8xuKQUzYaVinFmmT+5/N4RLYftg/nq3/gzJBp1tvFINvFyiuGk6SkNjlbX7TjHxzU5S5LTtAM0FPatyxAP1DOkZmyLgsrfV05rsXTCGkTHsy8Xv2rfM0sSETMG1DaX6ziArs8GJflTAfoqqXgzXUVvRbjXIKiSigXejs5c4Rk0FV33QTJvCe1ThjXkDa9TSJRhp3WUuY60yJI7ZqYJy106lQPuhm0ynJz1bkMNqp7Z/EZb7Xtov3a2lUdIbPmf5U8b2jDHHQrFCPL0wab9oogDhgbtpqJivYH6fPg7X7mk8L6/SzTxrx/rvFoR7XzreflZXsKjSdiU5MAip4j3ihujG2Q0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 09:29:53PM +0200, Jarkko Sakkinen wrote:
> On Tue, Dec 01, 2026 at 05:10:00AM +0200, Jarkko Sakkinen wrote:
> > Add a model-based stochastic kselftest suite for nsexec_open(),
> > NSEXEC_GET_NSFD, NSEXEC_SHARE_NSFD, waitid(P_NSEXEC),
> > pidfd_send_signal(), userns_set_idmap(), FSCONFIG_SET_NSEXEC,
> > MOVE_MOUNT_T_MNTNS, CLONE_INTO_NSEXEC, and Landlock namespace
> > mediation.
> > 
> > Drive lifecycle, ID-mapping, mount-tree, multi-cell supervisor, and
> > Landlock scenarios from a seeded choice stream against a reference uAPI
> > oracle. Each case is a pure function of the seed, scenario, and case
> > index, and shrinking is bounded by attempt count, so NSEXEC_SEED and
> > NSEXEC_CASE replay both a failure and its minimal trace.
> > 
> > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> 
> I'm dropping this if there ever will be a new patch version (no need
> for new for the time being, it's as good as it gets for PoC).
> 
> What I'm doing now instead is a separate project called ucellsd. It's a
> daemon with libucells + seccomp_unotify runner. ucellsd traps directly
> Cells kernel uAPI and offloads the syscalls to the daemon.
> 
> The daemon provides both stock kernel and nsexec code paths for the
> sake of enabling tri-comparative testing.
> 
> This way can leave this patch set as it is while at the same time having
> tools for testing issues reported for Cells patch set against my
> implementation.
> 
> The other option is to let this just rot, which would be viable if I had
> to take extra length maintaining this but with the new daemon I can
> gradually improve with a low effort.
> 
> For the sake of full transparency I'll also write down the lore links of
> addressed issues and add them to the next version of this patch set;
> just in case if there would be a next version.
> 
> It's an asymmetric advantage but on fair grounds as it inherits from the
> author-chosen complexity and fluidity properties.

I'll also add Cells in-kernel backend. Then it can six-comparative
testing, which useful even in the case that Cells for whatever reasons
is the way to go.

I.e, you can compare Cells against Cells.

Br, Jarkko

