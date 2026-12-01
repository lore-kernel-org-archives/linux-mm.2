Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5A50606A327
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 21:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HiGGhy5Q
Received: by kanga.kvack.org (Postfix)
	id 7D9E56B05D7; Tue,  1 Dec 2026 16:37:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B1286B0664; Tue,  1 Dec 2026 16:37:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A0446B0632; Tue,  1 Dec 2026 16:37:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 46A466B0699
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:37:10 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9229716010D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:37:06 +0000 (UTC)
X-FDA: 85496724852.30.D300995
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id DD72E140003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:37:04 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HiGGhy5Q;
	spf=pass (imf23.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796161025;
	b=YQrH+kEBYOo02CVCl6K2+23CGvYHAcdXU/izjflyCBEGb3/+IbJ6rEF5fvQCnx40QfXp3M
	3JvE0vnJiSqExj0lasRfUv/L6H6KuxlGqYthYdM6DtI46YuqOo7jMkAZ+/kAX+Grlzo/fZ
	VE2COC5jyhKMsU+CzqoMXx4BB2Tm7m0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796161025;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KVbtsBvSACJL4UoAuppG8TjGJHKXM2a2m5A0O/6LKn8=;
	b=bWSt3t+ZilIk0VeO4BshfILyM2Rtt6k/1g1zdhn43YJgQFhxzWUlg5QK3vg7095r+Va7Ww
	dED7iP/c0OqjizBiimkgddWiOxZ6U/ngxCPgrQ9aVuEP6XhxOvHcW2Jro7lnz1w0pthRrY
	uFr6dgvAPDAE8VFncHxUKT9vXfCu4W4=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HiGGhy5Q;
	spf=pass (imf23.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id E73A74472C;
	Tue,  1 Dec 2026 21:37:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 08CA51F000C1;
	Tue,  1 Dec 2026 21:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796161023;
	bh=KVbtsBvSACJL4UoAuppG8TjGJHKXM2a2m5A0O/6LKn8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HiGGhy5QT1rlRKcZqmcniEZdm9Bx60iUlyNKZa7WuV5U4+NUFaLL2Hjvjxg0QK39Z
	 Lq93BQc3XpQakyLpOLPOBbbwMoNZHZjT7QMdetIUhQrlqz5O2z43tPO7thztjBj8rb
	 254Gk4T/j/ZUp6LpGSSxsavP0uU1TRnF0ePMUsZ/eTNZUXlqkNzuMlhJJxCEH91Zbi
	 nbs/pfNUSM3KitFqH/tXERxtIUROS7kuEI3y+c8czRTunH0ukrqbfZ2Qn3PsL/+vmY
	 UhcX0DadMuWYOTtMFCuaOdYnOIi7mQiyQQEosk5+q2rG/ER2n7NrzBIzwb3W6UFjAT
	 x7YiVbE+9pUng==
Date: Tue, 1 Dec 2026 23:36:59 +0200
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
Subject: Re: [RFC PATCH v9 29/29] MAINTAINERS: Add entry for NSEXEC
Message-ID: <aw89-6Z7cNQXs_zr@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
 <20261201031002.593830-30-jarkko@kernel.org>
 <aw86AMDZZdPft3m3@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw86AMDZZdPft3m3@kernel.org>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: DD72E140003
X-Stat-Signature: 5rym8ybhpohgiskrz569zh838wkqdz4p
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796161024-688926
X-HE-Meta: U2FsdGVkX191hfeBtXP0bLsWmCVfRN02178rsB0wAbfC7zC/3+WQk535mrfqx3VY2CI+1HuWGzNJwvgZdexMPVcSFLpmLIDbkVMOTP+YjmBJfxqoxWksJeJUlp4TSg8dOOo+E4B69Mx9qT9VX1f7swyzPBoD1kmL656nGPrw2PAB/MW86MrpRf/vt/ANPQA7oac1ujwdEmXUOxLH0Rvh5F+thCtFtTYk3mHu5EapWBiocfK1xZkkRRbSUCcLlscCCi/NhYIlOfZ4Wj+0IiqlJgCkIn6RmDpomNsXnZHIJc5PL6oFxM9By2e1mssIXcApe1Sc+vZ8Odo3lnoMjzCNoWXbyB1GnsVt5GPCiu6OaxChqYpIeMttsORuZTx48OvRPZO5tWNT3f2tDf1UqmxirtHfRm67QzrsyoactRr8AgnY7xHIh8qrRTFYGGlUQfOGRF7/YzcBJ1X28GI2xkSPS+/BDCYJrKXxtZyonrXKz1DS9kGOc/RZ8rXtLG56HIDPsg2WXNVlwK4zWAyY2XGXCoBTe0qE2POgSIrm7ABrV8d8Gzn3hhtN6MsaB+i3rJueBkUpR8EcTPoS4ZrPSVPmedbSrVKgvYUO/O7/aiUeItAw3cb5oKJx/CJG6fbkhPQAY+OoiQhHf4wzg3iKcZAQ/cO6tFKV3N0tRb4FdIo3U0WivmqADKQEBvOof/LukSX75uB/xOBBzg24zeWlKsFrWP95313pSt7M8cndBsmgvRDN2iX3U6FYy59IUzzFRzwpRCZJywJ4cswa8qIRr0tnHFNPbEA78R/CGIFDCHpYgEro1RyrVodgjFAQvdaPgU4CGDaZnnUH11q206euYhBwwKr6eWgtzL4rkBkFg54HpAVDFgpUlKCJuaoUm+GLxsjwqMCx0NLWSEXK3M5XL18W50YRNVODmVnhRpTs9rqrda6XeS2SOghbQV9nAtp/481VJsV53/yZXKUvQMPdHLI
 2Ufom4a9
 OGARgZBsvKCJupN3r0j/aDTGhgRi+ZOwM5ScJ3WbghRcs2Y5JmWmTIeKQ+gdZ4BBc27FWiHbQkAHzBNfzOFQt+BZYkoFjQNflsjvqJdBH5ml5swIrkxNlOd9DN3B4fdx4c8fPuH/uybGpq5bP8NoOQ76nOULgWERrX8UJ587/2Ko/z/s5zrMoB9c0mjQxIxnyLTfhst2dNGhf1VtDe4XrxtjdN06wWerh5lYIXvX3V1KV5E6fWKUd7GGIg6nuY08r82eRA2UnfGqWrjen5go4XnygUVA8xrI/7FWrhC5I9WfStcARKyC4fJtpGsKszpoP0sMyH2Y+ZFHIm6kPW7aB6kzobWRAc9CDjKyqfYm8EMRF+yyoCn95Htoc7KmStK57tDqmj/E/eHof+aQm+k4zQt6Mixc0oBEzC4Qisg/c5QhV09AFfPR1Hm1UIrNxzUe+e7So7Yn0OFrPpNH6X4UXIufAlS6b0E/ihKxPWMvrdoHNhTu0yM42mjnAIYt85mDLSeNuAcyemmvkoTb4TNgVm+XzXokG9BeGP5UfIPr8K1U/vqxstDtHk/F4tQCCAeEfMmZSC3cyBZ68qa9mi3ImvCUFxg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 11:20:04PM +0200, Jarkko Sakkinen wrote:
> On Tue, Dec 01, 2026 at 05:10:01AM +0200, Jarkko Sakkinen wrote:
> > Record maintainership and mailing list routing for nsexecs across
> > their uAPI headers, core implementation, documentation, and selftests.
> > 
> > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> > ---
> >  MAINTAINERS | 11 +++++++++++
> >  1 file changed, 11 insertions(+)
> > 
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index c72a281a8167..9a856e611796 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -19976,6 +19976,17 @@ S:	Maintained
> >  F:	Documentation/core-api/symbol-namespaces.rst
> >  F:	scripts/nsdeps
> >  
> > +NSEXEC
> > +M:	David Howells <dhowells@redhat.com>
> > +M:	Jarkko Sakkinen <jarkko@kernel.org>
> > +L:	linux-fsdevel@vger.kernel.org
> > +S:	Maintained
> > +F:	Documentation/userspace-api/nsexec.rst
> > +F:	include/linux/nsexec.h
> > +F:	include/uapi/linux/nsexec.h
> > +F:	kernel/nsexec.c
> > +F:	tools/testing/selftests/nsexec/
> > +
> >  NTB AMD DRIVER
> >  M:	Basavaraj Natikar <Basavaraj.Natikar@amd.com>
> >  M:	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
> > -- 
> > 2.47.3
> > 
> > 
> 
> This is a technicality; not a goal - as Claude likes to phrase arguments
> at social media.
> 
> I.e., I have no opinion on this at all and any possible outcome is an
> acceptable outcome on this patch. I'm ready to help but I'm also ready
> to give space (N/R/M is I guess the tristate here).

And if the patch set won't fly, I'll discard it without second thought.

I can measure this and if the quantitative facts fight against what I've
been doing, then I can at least fail with a peaceful mind :-) I also
proactively want to prove myself wrong, and there are odds that of that
being a legit outcome. That'd be totally fine by me.

The topic is complex enough that I rather trust in measurement than
arguments (including my own ones).

Br, Jarkko

