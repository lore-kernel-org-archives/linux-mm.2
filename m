Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D8AA606A329
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Jwl4BPB7
Received: by kanga.kvack.org (Postfix)
	id 5AF226B05B0; Fri, 11 Dec 2026 14:07:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 586446B05B1; Fri, 11 Dec 2026 14:07:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 49C306B05B2; Fri, 11 Dec 2026 14:07:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1C4136B05B0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:07:37 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CF104140B03
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:07:33 +0000 (UTC)
X-FDA: 85532635986.08.29724B8
Received: from relay.hostedemail.com (unirelay07 [10.200.18.70])
	by imf04.hostedemail.com (Postfix) with ESMTP id E76CC4000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:07:31 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797016052;
	b=aHmso8j1lEhXcgEEiBLFJb5JRPy91GCFJvsJOEiwrR/zvjBQJVEZyYEK07JKSf1O2nXOw7
	wr3/7jMcAZquzLCafEF8Q+HFIVMX69vwNhPfpC7Tx5oChX/zISRt/tdKmq8gExQFnyj09w
	GmK6iFfugQ4deWilGwiv1Xah8NFhpDE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797016052;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=c0WQAzZA9Bq4G2vjilRnU6wG1Y3riqgfLry96ijZqW8=;
	b=deP6kG0/DSlxJUA+r1f34IPPRho+nI4s37xMiviUnilrJjLfPZToHcU60YMdXLP0OSeioW
	GNmYdhC7QmVgTTFVToucKbYWgMQJ8xU5saeA8Iww4JmL96bHysMWNRuYjunNdSCSIha3vv
	01U5r2RL9t4Oinvw1xMOwgjOYttdqxg=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	none
Received: from omf12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9249A160B40;
	Fri, 11 Dec 2026 19:07:26 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf12.hostedemail.com (Postfix) with ESMTPA id 5D9F718;
	Fri, 11 Dec 2026 19:07:06 +0000 (UTC)
Date: Fri, 11 Dec 2026 14:07:04 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Borislav Petkov <bp@alien8.de>, Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett"
 <liam@infradead.org>, Jeff Xu <jeffxu@google.com>, David Hildenbrand
 <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Jann Horn
 <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, Mike Rapoport
 <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko
 <mhocko@suse.com>, Kees Cook <kees@kernel.org>, Andrey Vagin
 <avagin@gmail.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah
 Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Masami Hiramatsu
 <mhiramat@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Jiri Olsa
 <jolsa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
 <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter
 Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui
 <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt
 <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti
 <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik
 <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Christian
 Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle
 <svens@linux.ibm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, Paul
 Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, "Serge E.
 Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap
 <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <20261211140704.755b7980@gandalf.local.home>
In-Reply-To: <axw2Y8yWLYpODdz-@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
	<20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
	<20261209203133.6942f991@robin>
	<20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
	<20261210092313.78d1a4a0@gandalf.local.home>
	<axq_lF4hftlq50IK@gremlin>
	<20261211114524.5ce24fe2@gandalf.local.home>
	<axw2Y8yWLYpODdz-@gremlin>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+0fGlMXllk5FM2E1NuNzdbQ2Nn2uxi9Ec=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=c0WQAzZA9Bq4G2vjilRnU6wG1Y3riqgfLry96ijZqW8=; b=Jwl4BPB7tey2/9tEPttqPN5yWyiBepJvtdpgwctqaYQ7vSWGvhYgWyoUHKcBM+xh4P0YDWgvUo63IShpH3skMTmkwScGlH5svl2qChjpBWNkyDLkUoZdCkMo3kn0QfKjDOIAhd1628f0MuGmqO/sZyIM/2c52J8toTbpDBwwzZQ=
X-HE-Meta: U2FsdGVkX19gg7caFpWiDwEH1V8yn1RU7vHh6umHvunRRRVh5tQJC+r0BKBlhge6rq4kxErsg3aaI8uKnPzC6Cug2H92m57J0C9aa91j8rDjGoG0I0Gua8VDI423yDPfdV/gZ/nuxaRQ2izLpfjvblharhJ5/Agh1oT2E4EtVe1ilM7sfQ1E4rbRBdIukhdxSNR++V/KBZfkH6FzF/Xd3ocsmfFqrgbX0NoAI7a1ulSXmFEbjcNyZ3nHklUGLdH+GLoVXAHLxdTuJxJ5e5ULQW9nMEyH3y/acsHLl5GV9zd+zo619h7BcFAOa/VxCEU0qN0ESzRy7eqNI5hDQnL+TetR2QGm8qYd
X-Stat-Signature: dhr81kthuk74fk3cntsuknjttbz7wsjb
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E76CC4000E
X-Rspamd-Server: rspam10
X-HE-Tag-Orig: 1797016026-25317
X-Rspam-User:
X-HE-Tag: 1797016051-673428
X-HE-Meta: U2FsdGVkX19yLlHKIZYcZjoVOQhnzaR3LbwSIyaqdIbupQjDyQNEO21U68RcqOWWZW5uXRDCvKcGxeOU+ynHsls6NynIFZ15MCEthogTEKqhev6JaVJAswookx9q5gRUHCLZNiUB4u4L3z2a+XbdlX2X7K+m8AZX+E+AXWvVBoQbCPogKOkuKfGM4sF0jcaDKPR0dAoJ9BqvdtWolbkeZEd6LPPqqsZt3BBt/rk1xZBejZGayz8WIysJS2lYpj8GIrbzmSUd1eQUfUtrLOqZzg6Xufo2DnOHveDBvu+aGZDk8/6asbFSKAnCLBSrn7qpQgOrqPXZB530Hgb5fV3kbNjllEC5aAruf2lfP+DHyNZu+6ZqPiXRfRpln2twJ4DQaCDNP9EBD8kwaIGhBMu5X+Y5vR9j0dWs7U2+yRpIZ7VRNfbXu1NO09nckOPBwu0X0zE852rvzlAX5wLnM6PFHD+LS0cZDiPFZUD+wQMI/28Wx/WYK1SSrDx0HrAvMCTJ2n6sXKWPBLeItnJKI42DptoIikhOhSNLC07ONZ6KP0WFseiS9X4UppTDK0hnoMJv3pjbYivThBhgLaK7GFlBj0ScsG10HkAI//3JjjoRaGlBwvMQSFYlieqyyuujTeAiJykX9ZwFFKdiVCpqMVZjOTGP60hzGcbZTmbDh0Kbpgv42z896G/FEETdIWwXRsAv5eC6lFlVLT9TUPGL01KF0iLJDjusZasvmNxf3m1Z1jpqdfcdFojsdK2Pz7ZBEKwwiO3WVAJD3p43a7cWOUsdqlhxN/WLruQ4eJiN/CJ3lSm3dzAI/q8pjRGErlSkC/WAuos2mCO9a3wH6Chq7rExZTqLcmTlSHQGGqROHD+S8JCWfjJG67EZx9oRm+1H8ykj3/zOSv7mf4NvbVfwVGmGzFHVEqiBKkPiag9vvN7peUJU7igl0mvRMaXuOeeb5P6ZVvujoTVQ30VZAkBorUP
 bdVvFkn4
 C+wQxOaqjIQZXc5JnccykdhuRtlRC5O+70ba9WKu5XUMTP4zxXe8zegUFTJ0zDeX7/UxItM0kdBgxnqjzjx99BR272jZst8c9r7SBU36xMuolGeM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 18:19:26 +0000
"Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:

> > Well, for me, the AI patches I get are mostly bug fixes, so Sashiko has
> > been a very good reviewer on those. Because what happens is that the bug
> > fix being sent to me can cause another bug, and Sashiko usually catches
> > that.  
> 
> Yeah that might explain some of the difference in experience
> here. Obviously get plenty of those too in mm, but also feature series as
> well.

mm is also a much bigger subsystem than tracing is so I can imagine you see
a lot more crap than I do. I've been very lucky as it's basically 3 to 1
signal to noise for me with the AI patches. The bugs they find are
legitimate bugs. That's probably because there's a lot of rarely used
tracing features that have a lot of bugs in them when used excessively.
Specifically the histogram and synthetic events (which really need a full
rewrite, and I may even use AI to do that! ;-)

I usually send Linus fixes in two or maybe three release candidates. Now I'm
sending a list of fixes *every* rc release! That has never been the case
before.

It does make my workload higher, but I actually like the fact that bugs are
being fixed. Even if they are for rarely used features. I'm working on making
them more known and using them more.


> > Please take some time off and relax. You deserve it. It really sounds like
> > this is taking a toll on you and I do care about how *you* feel.  
> 
> Thanks that's kind of you to say. Sorry if I sound irate here, I mean I am
> irate, but at the schloppers more than anything/anybody else...

Hey no problem, I fully understand your frustration.

BTW, completely off topic, but I did order your book and received the
digital copy of it, but when am I supposed to get the hard copy?

-- Steve

