Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39533606A6A7
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVnMry//
Received: by kanga.kvack.org (Postfix)
	id 55E836B07B6; Thu, 10 Dec 2026 10:35:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50E176B080C; Thu, 10 Dec 2026 10:35:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3FCFE6B080F; Thu, 10 Dec 2026 10:35:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1CFB66B07B6
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:35:28 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B72451A073E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:35:27 +0000 (UTC)
X-FDA: 85528472694.22.E9FD37E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 1242A80011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:35:25 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="nVnMry//";
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796916926;
	b=gRG/0mPtAhTyLYoKxHJwHgx5l3cTruauJdEevzu67X5tVIgqeOrpyDj1CG6lch9yruwqs9
	Vu0SfM39EgvTnd6MnJHPSk2RVh0QcY5tqS2yE0pOFmQ6me+RzviPyOPGusFu6Id22Z0rrw
	53QcFurAhz+/yZ2w/QWB/uXOi+CfomA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796916926;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cVRBRUesqW7ZiQrLhLTdV06qt2dQZ72ibCBflXfSiko=;
	b=Zg9GBGAvSnwYkl0xnA894Xnm1prPI4qVZzSddZfZ24Mi82eYb+37i7SUT+tyvblB+GHtIB
	++UPcBkw1twYdre+ikhom4rJkQSAjhJSSxlwPJHtuJ9epqxrt5nw6NrKCesXyiO8cx3fT8
	Cbsg6kMnbEzpdeU3I93stc5c7fvmKgU=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="nVnMry//";
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1443043DE1;
	Thu, 10 Dec 2026 15:35:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42A181F00A13;
	Thu, 10 Dec 2026 15:35:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916925;
	bh=cVRBRUesqW7ZiQrLhLTdV06qt2dQZ72ibCBflXfSiko=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nVnMry//36MVBVuhmCMmOJYHghr5qwILPhQKd3stTzOZAibms9d7JOMwmtvgUicWU
	 48yISAhAdkH9I6Hm5dZ0LqYk7iw6eYpeUdLD0nGYm2cWPFHfHqn6L7GARnN6NLEELW
	 UHpDXS/FkctbKL9bLFhAccBVjVd5izZQbpFUlHIpyPCYCNjnzEH7hW1/4BvTMfJO6c
	 QqzjnzVjSsNk9ijbhWV8LNWu+HQyCkpdLLHxn/E2RIilc9LXm6HXikhmmZRR3C+6CZ
	 XnjYDHf9KRTG54z4P3+VKjcODD2IYFp+LFYfj2xYooWQyb4Ub7gUo/kvyDyoH9H8j0
	 +1T+0f2OSltIg==
Date: Thu, 10 Dec 2026 17:35:16 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Cheng-Yang Chou <yphbchou0911@gmail.com>
Cc: sched-ext@lists.linux.dev, Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, "H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org, Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org, chengyang.chou@mediatek.com
Subject: Re: [PATCH v2 mm and sched_ext/for-7.5 1/2] mm/fake-numa: map each
 CPU only to its own node
Message-ID: <axrGtLBTEE21NrEP@kernel.org>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
 <20261201091829.16311-2-yphbchou0911@gmail.com>
 <s4z5aq7jm7j5r4k3tkinfcp2le3yhqtefzdibwmfz6e6fkpyjm@vijelydgggio>
 <axkk5aaTW5ciFR15@kernel.org>
 <20261209223202.G67ae@cchengyang.duckdns.org>
 <axmD238pr7JcIMb9@kernel.org>
 <20261210211534.Gef6a@cchengyang.duckdns.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210211534.Gef6a@cchengyang.duckdns.org>
X-Stat-Signature: x9mswqypkxdegnbrdhfgki8jzz9mha16
X-Rspam-User:
X-Rspamd-Queue-Id: 1242A80011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796916925-798523
X-HE-Meta: U2FsdGVkX1/7x2Xr5q7CJGxQhXVXysnQuyokclvQ03HyGwgk5Ca+xxV2dFX4bcU0wV51FasMcbltMhMaZsTVwbs/21HCkzZIHxng6MEg965ytM63kCP+FViww0obsPL7cAeCeyLkJ81TnQRRBljRoQKgectz/CbrsrCxO3P1ustPYSNDx5/jiK41Ii9oyeRxVlIXjy7Ftup6mTWdVtyNka2Pwo6GRdGaRwpyO9Vnxue6r1IG0vaG1UDxOzsWLzrDShzHsJSqxt+WEC8eIDyNRBKuBQ8h5Zazr6Q6r2A0Cw2+jkUiQnGrdCZqcpSADrYfN0twOmSgh/OCsGQjOtn6YWVQ5Bmqs6glhAivAOGGUelRfdC6nwkHPZqYzlYnXuJYwHRHPq6y8LA68tc0a2vcBwhTXAU4mZ3zAxUxzHsnfMmrBiJWD39BinKEHHhA1q+pG/ozBhlxNup6b+vGujnZvZ2ylub6C+XhsvDIWs/ONhA+shuGkSYog7sL/bpjSk4GC4wRlNG1h8qHBzibjoA9NqobwV7Tev8d7cXVh+Y307OcYhUQRf5klwPEWbXOeL5obB/+iIG6jFWN1A5nQYq60HsFjC4gwJKMn5KhM4gSPYUaRe9BTgkdPv7nByoYzzgX0c6cmBvIjRjw4fEtyv9XM95wlgjwQXV+wq0tEXU5Db93lyd2BC4SrlIJ7uK77uFRy1aqd9nN8ypz91iVH6GNU/n4VOY/HmYhYPZOt7X0rMZi86Rs7Gxil1Qc89uXPy1sn5gPP0HbB5KMFppIN8gC5sEwCqsmg8LNTUzXscOWqwfBIP7aY3UF6I5gV9hPbcNrY1Xh5oVuqD+8NG9Fwtj25pgsxrlFLsUKYoI6msaW34MP/JkmoUedXvz/U7gohih/5uMdHrtdjfEf6zyDdfkBroa8S4kQaIUHoRgTN2rZe+caQoAjwpNl90034rEJA2OEn2Kb6w6DxqHMJCqV60c
 EAjq8KK2
 jCz5w7mQxZi45Ojkals7tUZ+79SOXeq1OTTW1C370HujUbmjHk6EI90nu1dZQk985Lxmhj+gbSb5vQbbKYw83o7bJcVpU03yL3LApgYkoAAuHYVn2aIKf8/axaU/V1qwGoz2Ca3+24AilZj4NandXcRsfuGvvoxfMmFVXcWt1qleXMgd9rL8x343Jpz0NQKqxHI4TfLUVxlxc1Q+UW5miflE16/T3DIHcWWut3zRkSug1UnfWy0nicevuG1vZEkjpIkOsnaoyy100u7fCLSiE3eIeqJ+TtyaVzFtitJ2T59pTrrlo9cWTJs0chMwjfMsZKF6ouR8+0SjWNt5aWsEps5iQeX9wS1eMMetr78y2LieNFGt2U/DwJU3XjVb/MMm7eDFLXP8D4omHXvD8TjfUOPIhCDDvfB7TrYx2gQojpJ/rF3b05NVtfhEHt0sShIW2MJZwdhGkAyFLc6LQ1dqkWGCZ65phrOERD/1cMyyF213Mq6OVzlKyk24Kn5V40o+7aowhgkwh++wk1QONcxTEhkZnsxozH+SiGI0SoODUv8gYpJJgWu+gc7976IrLcC5rM7aqR8JkYoYtD+S+jWsELaFksdFm3NsvegoD75okQQ89e0RZo6fEcQjm0oZ3ln0PZU5i
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cheng-Yang,

On Thu, Dec 10, 2026 at 09:22:22PM +0800, Cheng-Yang Chou wrote:
> Hi Mike,
> 
> On Wed, Dec 09, 2026 at 06:37:47PM +0200, Mike Rapoport wrote:
> [...]
> > > > > > On that rpi5, node 0 now lists CPUs 0-3, nodes 1-7 list none and has_cpu
> > > > > > is 0, while the interleave policy the rpi5 kernel sets still spreads
> > > > > > memory over all eight nodes.
> > > > > > 
> > > > > > Suggested-by: Tejun Heo <tj@kernel.org>
> > > > > > Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
> > > > > 
> > > > > Hi Andrea and Mike, any thoughs on this patch?
> > > > > I do think it's a real problem and can easily reproduce it on an RPi 5.
> > > > 
> > > > fake-numa is a debug feature. Could be that the real problem is actually
> > > > Raspberry Pi 5 firmware adding numa=fake=8 to the kernel command line? ;-)
> > > >
> > > 
> > > I found this patch [0], which explains it right at the beginning:
> > > 
> > >   "Obvious question is why? Short answer - it can bring a significant
> > >   performance uplift on Raspberry Pi 5."
> > > 
> > > So numa=fake=8 alone isn't enough, it also needs numa_policy=interleave,
> > > which the firmware passes as well.
> > > 
> > > [0] https://lore.kernel.org/all/20240625125803.38038-1-tursulin@igalia.com/
> > 
> > Greg's question for that remained unanswered:
> > 
> >   Why not just properly describe the numa topology in your bootloader or
> >   device tree and not need any such "fake" stuff at all?
> > 
> > [1] https://lore.kernel.org/all/2024062627-curler-unlucky-51e0@gregkh/
> >  
> 
> Well, idk either :(. From that thread, it looks like Tvrtko's series [0]
> was replaced by your numa_memblks series, which added fake NUMA to arm64,
> and nobody really answered Greg's question. Is that right?

I never seen an answer to Greg's question.

My series superseded Tvrtko patches indeed, but the intention was to make
NUMA initialization to look alike on more architectures. And fake numa on
arm64 and riscv was a side effect :)
 
-- 
Sincerely yours,
Mike.

