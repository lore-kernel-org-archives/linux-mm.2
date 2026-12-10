Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21A7C606A69E
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jC7ckYc0
Received: by kanga.kvack.org (Postfix)
	id E79E06B0889; Thu, 10 Dec 2026 10:30:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E50946B088B; Thu, 10 Dec 2026 10:30:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D8DAB6B088C; Thu, 10 Dec 2026 10:30:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B442A6B0889
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:30:26 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E23E812073A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:30:25 +0000 (UTC)
X-FDA: 85528460010.20.1007C68
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 3B30C8000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:30:24 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jC7ckYc0;
	spf=pass (imf30.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796916624;
	b=RyLssl0y8kyCss/mQKkATH4KB5IOOzxTF+AahsDiN0Tc7n26PXGm/dcZLxcAuMCquuf2iw
	HeqZMai81bDGNBgueTIDxaNTadSLy2RRUaROAaaAjuAGEQUreNGEGFoiZD3NeVl9wdwSba
	l6TLxKJlA7FpfsZShib7Sn3gDRDPD2I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796916624;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q+Mblq6qTivnp7w87CoNNrcexsYauVD5wT42Ozm5EGo=;
	b=Q6dt/d8HRYlCG8s+yfj5KPe1zVhdb4pNt0U568swSgdReXPT0KFcRI+G0C12XJvsfwLQSv
	McYUgSvB293jCUIeAfq4cNYXZbsm201lha+Yfq5AW0lNheQ+fJqp/pQLwhLtEzLRF5ohak
	vD43XikvK7csW7IAJP5blMGh/5mjods=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jC7ckYc0;
	spf=pass (imf30.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9FA6F62E7D;
	Thu, 10 Dec 2026 15:30:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A9381F0092B;
	Thu, 10 Dec 2026 15:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916623;
	bh=q+Mblq6qTivnp7w87CoNNrcexsYauVD5wT42Ozm5EGo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jC7ckYc0+7qm5TqtnDP72V+S+V6J7r1cHLELziKXSTFKT6/Afj3MgbeKq2ncH2bwq
	 4wiG1JFrj+bDxjE1NIfl3WAwZYBv94xd/4atmcpo5Ene+FIzMfI1XDeEvN6rYXVgV8
	 zU8Lm6fh/Pj/9Vdovlgd7qw53yVdNyyff5Hn/JnDgibxpnCrBPQzb3SWbkFCQuX+ZG
	 pJwsoa1Ymahpf4zePQnuJL+O+5sZJ3UzfRZZcQ2iwArNaKdEmCyE00nBBaPCQn5521
	 7n4iZ2KZ+EfdT4xPy0jPB15I6fxnShgHOhPwDQZAJRczQQLEET8CGNwSJSD/co1lOI
	 iW0MK8YJpvIhA==
Date: Thu, 10 Dec 2026 15:30:00 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Borislav Petkov <bp@alien8.de>, Chris Down <chris@chrisdown.name>, 
	Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Jiri Olsa <jolsa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org, 
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, x86@kernel.org, 
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, linux-riscv@lists.infradead.org, 
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <axq_lF4hftlq50IK@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
 <20261210092313.78d1a4a0@gandalf.local.home>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210092313.78d1a4a0@gandalf.local.home>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3B30C8000C
X-Rspam-User:
X-Stat-Signature: ttwrgc7uxc6zsk54mob5ycxyb768wrmk
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796916624-77178
X-HE-Meta: U2FsdGVkX1/Sn9w2x6Saj5oEKHWBUalmpEAYAIMLUwNTzRKCY4mC4z1hCvHNF2TvabJswU606ATwkAphRl4XGb8HGgDvLrLczswQtjxZyAyTZ4Z2CWSnIoYMLLVneG3Dzh5lvpJoLRBJuOYt5Lq4mPbgjHQB3dQxA39GNzHi+HM3KwVTlFVlsqlpvMAeA7gk4lAC9o7mkeYJjn0SUSZKabCglIc5B87J4qrPx5aYYbsY2tm3p8thkKTWVGOVmSfIYDDOFq0YzBA/kfpKlbIQMG2VWirJ/opBy1JrDjx24iH/a0dSZSEDc68OnQIcRogEhiZlr6ArYIUFGkU5kBlWF82ZHXE37JpXlpRYPdi9uWkrNmnRkkF/oJ5kXSr4Hzgl3sbhNMixIeZrVC//RaFiZoe6bbfHjVdb+2cxiVvZ+h1mzpUGeOAlNdwVDEkhz7sJPosvp6G7iPdZnOzjdDx5qHm+wKPaUnlkj+hbSrUJFc+FQkKcI3MlQD95xT2wzAaxrSU4oSOJAd2kgYXD0aHP3biuS/opQvK7nHGOp13My11JWGbsqBrs80IE/XgGIAwiihnjWw4faEHhbXbsGzW27Z6nq18IOWi4RkPk30WbwY8BwmgSl/R6+yqAt0OabbESLS1WHNqNkPyIwzNwIqu7XsD0QGdG93D2rpEWwzPYnJsGE7d1KE3eKfXzl/4PlEimCOl7/wr2GqUmoA9KSYeZdodk8uKwnP9efb7v3iwc5ZEruW0V6Ug5qxbvVh8U7iXnKq1fa7ayvIq4qTplHU+jXFyvnzswGG9/b2lXA6DM/IpG4BjO21OOaFvqim6MCxHIXcZwhtsMcFUKS6AdL+lUEeJ+XV0UKUR1IwiQhdiyur6haV5ablwogV2rJSlCq0dijQfdxh0lPR++XInPajd1qG6w6Cl961oCB+4E6WRcdd2NEbZfNrVeOzivULr8PggHpol8+AGQRMZOnF6j+AH
 Iy5k96eF
 IXpIvs3drQmERtHug7hhbIvFNtvs0I+8Ow4RuOLqquLK/OV6PTeH5wLffWxpAE6V4VPLx4y+NGGXuxiAQAxnr3kNuf2H5RTLj0sEI1pSUPLawryDzl2odjKCjL2eEe3qU1TbxVq3Mxigx8Gtznh6/uqQWsolpKL6d5Ckg8fSclNUwDaD/lTBPsHMJ84jDssjTFIPR+CA/x3Gx8TCgJsdVvXntGY/GcNA7ewjjC05xCkCgi6VKrtR8SnD3fRiulaHRV+gwkXnWmWLtwPSSnlrmHB8wsRMq5Ffoq/e3egLbsh7TAyGWdUgU4FXdjHhNrpBrpEvORlkkTd/GywYX8coa/ZWt94XIB/mxajmMIb8GXZoeLgUhuPw1h8HNaYFt2Y2XPqzISevh58IjzppGCXQRn61FhX253BN2Vals5Uwwwj37X6XzlgOHQZFsR9s1A2s8tPw+WzGS6TItPS8qOp4M9vqlKdOxwqvljox5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TL;DR - (IMO...) Boris is right. Steven is confused.

On Thu, Dec 10, 2026 at 09:23:13AM -0500, Steven Rostedt wrote:
> On Wed, 9 Dec 2026 17:59:21 -0800
> Borislav Petkov <bp@alien8.de> wrote:
>
> > People have gone nuts with that LLM gunk and trust it almost blindly. Yeah,
> > yeah, it does find a lot of sh*t but sometimes it is just way off.
>
> Yep. But it does help in the review workload for me. When I see sashiko
> responses to new patches, I'll read them before reading the patch to make
> sure that sashiko's reviews are not bogus, and let the author know if they
> are. But if sashiko's reviews are fine, I just wait for another version
> before even looking at the patches. I'll read the change log to see if the
> work is useful or not, so the author doesn't do too much work fixing
> sashiko issues when I'll nak it anyway ;-)

Since we're chatting on a series I'm maintainer for, let me be clear - no
to this concept :)

Based on my experience (and I'm getting exasperated trying to talk on AI threads
based on actual experience to what feels like a brick wall) this isn't the case.

People send total crap we don't want. They get a sashiko report. They respin
it. They respin it again. Sashiko gets stuff wrong. They respin it wrong. It
gets stuff right, they respin it using a crap solution.

And that can go on FOREVER by the way. And don't get me started on the 'not this
patch but' stuff.

Now you have 10x the amount of mail to get through/mark read/figure out,
the code has expanded significantly and the whole thing is total nonsense
anyway.

Sashiko is a very useful tool as a BUG CATCHER. It doesn't do REVIEW.

>
> >
> > No matter what, the only thing that holds true is that a human needs to look
> > over. So yeah, it sure does help with review but at the end, one needs to
> > review the review. I am sorry but this is the experience I'm making in recent
> > months.
>
> Agreed, but I've been of the mind set that the human looks at the code
> *after* AI has finished the review. A human should look at the AI comments
> to make sure they are not bogus, but when the AI has comments, that patch
> falls to the bottom of my priority list until those comments are addressed.

I mean I'm glad that works for you, as above absolutely the complete opposite in
my experience.

You end up with MORE to review, MORE volume, and I find the people are more
difficult to deal with because they just respan 7 times (or more likely
their LLM did) for sashiko.

My inbox is already a disaster and I dropped all my reviewerships over this
AI flood (I simply don't have the bandwidth or sanity for that), and yet
there is more and more.

>
> >
> > Because even if it says "all good", it still doesn't have the creative
> > thinking to actually even question a patch and say: why are you even doing
> > this?!? This is a totally stupid thing to do, you should do it this way
> > instead, or, no, don't bother doing this at all, this is not going to happen.
>
> Agreed. But I have stopped having to tell people to fix the stupid things,
> which AI has been good at telling them about. But at the end, it is a human
> that makes the final decision.

Honestly, your recent posts sound like you just woke up yesterday and
noticed the AI slop problem.

I would suggest listening to those of us who've been dealing with this for
months and months and are somewhat at the end of our tether with it.

And again, I'm glad that somehow works for you, but all my experience of
this is the complete, diametric opposite.

Sashiko is good at finding the bugs people don't notice. It serves a
purpose. But that comes AFTER we decide whether or not we want the thing.

We explicitly have an embargo in mm because of this.

>
> >
> > Unless we decide to relinquish control and we all can go shopping and let AI
> > do everything. I pity the humans who would do that...
>
> One thing I've started noticing is the AI code tends to be harder to
> maintain. One specific thing it loves to do is to duplicate code all over
> the place. I guess it could be taught not to do that, but for AI, duplicate
> code is not an issue. But for us humans, if we make a change, we need to
> know where those duplicates are. Having helper functions is much better.

It's so much more than it is duplicative, in general it _can't write kernel
code to save its life_.

Not unless it's _entirely_ mechanical.

BTW I don't know why you write this in a tone like you're trying to save
the LLM's feelings though? 'But for us humans'? What?

Either kernel code is upstreamable or it's not, end of discussion.

>
> That is just one example. I'm sure there's more where AI's code generation
> is great for the current environment, but it may not be best for adapting
> for later changes (unless a human tells it to).

Absolutely ludicrous. Whose feelings are you trying to save here Steven,
it's an algorithm??

'It may not be best for adapting for later changes' IT ISN'T
UPSTREAMABLE. It's crap.

The human pass is critical, a human brain is critical.

	AI + SKEPTICAL expert = force multiplier.
	AI + anything else = complete f-ing disaster.

I deal day-to-day with this crap, banging my head against the wall
wondering why I'm having to put up with it.

Then I try to give input to AI threads where I have to SHOUT to even be
heard while people pontificate about AI this and AI that.

And then I come to a thread on something I maintain here
and... yeah. Really looking forward to some time off quite honestly.

--
Cheers, Lorenzo

