Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C6AF606A33F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=fLI0k7RJ
Received: by kanga.kvack.org (Postfix)
	id A5C586B06B1; Thu, 10 Dec 2026 09:23:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A33CD6B0855; Thu, 10 Dec 2026 09:23:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 94A3A6B0856; Thu, 10 Dec 2026 09:23:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 519276B06B1
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:23:43 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id CE0ECA813D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:23:42 +0000 (UTC)
X-FDA: 85528291884.05.3BAF52F
Received: from relay.hostedemail.com (unirelay02 [10.200.18.65])
	by imf13.hostedemail.com (Postfix) with ESMTP id EC3312000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:23:40 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796912621;
	b=RqLe65dXOD0A1k2FNgz8m6bi6kYxJ2Ym57JpJtQTMvozBedaY1b4TERRvCKHURlMXrg+fQ
	g2pWeIUnccioqEJ+rxDf1hLL+qSflPRk5C1ATtRW6domOOrSN9UlM/3BBvgMJyaFdXwALW
	akEF0kjkmC7mM1rq8dd5hq3BCmGY1lg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796912621;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/fj/iu+jELi/xzuJ8E+37o7ArpZCwWGRvm9D0N4Deqk=;
	b=P5OU0O2sDOct1r/UF/pmpoVBS+vQkixTO+8uX8BkUUpaB5TWKeu6uMHUeiV8yxIOYU271Q
	gmaPrT2wLnsk+cjY4YnyKYvf8lsT8qLHK++w5KRbVjBlyTfbGev/GBnKmvjCtotlUsB/T8
	cAiraOL1Fy5PG/2/Ew8ckeims4IzFPg=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	none
Received: from omf20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CB712120703;
	Thu, 10 Dec 2026 14:23:34 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf20.hostedemail.com (Postfix) with ESMTPA id 08F8820026;
	Thu, 10 Dec 2026 14:23:14 +0000 (UTC)
Date: Thu, 10 Dec 2026 09:23:13 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Chris Down <chris@chrisdown.name>, Andrew Morton
 <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>, David
 Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Jann
 Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, Mike Rapoport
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
Message-ID: <20261210092313.78d1a4a0@gandalf.local.home>
In-Reply-To: <20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
	<20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
	<20261209203133.6942f991@robin>
	<20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19LjxoRi/kQwDFzjFi3fhR/xd4Anlxik7w=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=/fj/iu+jELi/xzuJ8E+37o7ArpZCwWGRvm9D0N4Deqk=; b=fLI0k7RJAcDueK5/d24Ybf9vp+dZGdyay5zoRa6cs0/bHchWTCXKHQoHdkb8vr2DbulkPkpmVOjUSTPc9Z64oxJ9KFV2T5l8ZRFgu9yK41/fxUP8/I4ifOejLaVGhHuepI9641L+tHSKiUUh0+lPKDmd7Ic2HkZJ1/o4Ax4zDnY=
X-HE-Meta: U2FsdGVkX1/kvnAFk0ZbgnaJkZFHDaMQ+ajfMq+1K6joi4ryR28OJk17mlPm7k5PIzssBgDW67wU/V8bPaMnySMdeLJArtHcBqec70oHARggCrwyxVPhS27MM7H0cFxa4nk09ShHQ6yz7HdyX/XhkNa/xPa18bOES5W9S8nrn3SNFu2f7jACBMpvgqdYeODzHBRVwjHgRjRobvPfEXMItkT02bt0Gz33e0GicRFZmoNozhmtA9ck1MPPTGg82uXrZ5MND7z16cJ2xwQsXt1ddE6T4erjqmYgbQSw1MUavWnVgjFVbNMSEsGD5vBBVoBX
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: EC3312000D
X-Rspam-User:
X-Stat-Signature: heri5rax18de4b39hfjm3antmbuaxfo8
X-HE-Tag-Orig: 1796912594-31325
X-HE-Tag: 1796912620-488886
X-HE-Meta: U2FsdGVkX1/6UKXBgGQcdY0JiddgGsKHRoQckNGrLw6D4VS0pNgNpj5hDcCt7sebV+NETFZXd72S9AOKrTgbDZW7wvxxy+MPWrwY2UozCg4YNHkZkclVpwT42pTykSpu/t4hAuGNfq4APQpSWnah4DyibmDydLEk4ChJwS9+gMscmknbVn87c11uegzOSUxD+14asf65SMyZcYWzIOZwINOF40DKvwIYPGX2kHa/83cOobEWnCh5dnm7fukptJG6Ab/5R7pr3nIr/wz4nw82zBcYtJRcb3YmSsIgdmvqzukGP1RLMvZlGo2SBfbRUPDESz8EQ6TIaQczVjx4W0bPcRj9wHhsB/SXS/CdaTb7lGh4rJfULXxRaINdwrqSLtlUBzxVfwunRMMEri1Z9PG0qsXXMH05Nzi76rL3Y2vfHKHKiCDLwzEq60SWbUJVw6BftWpRmsgYjdhJEJ0egDnCRODmvFkJjsHm5WNCH3yfHzakf6fxUfMDJYRwVGEoLrIX0jVzo0WOUv16dBc46Q8KaCG8ijfieqo21KGK2YbTh03H13EH61+EmKWUwoEXdshReLNrs20yY1kDUPeUZ7FbZxExl6jSuIgaoVr3doZ2w2MCMk737pE+bBcA3gl3v4Wy8U98CDkEoRqXQbKQgbi17hCSEiHDovX+4W0OvRUqtZj6/PPmMHwCObXMbfOGBikCv9i0xNnMcnC+f+BsAEkFqaYjaKxijeKJMakR1aDFMlKRTTYsO6tlkSQHORgKBTWKdAOdNR2fraUrLB04Ojmc3WSZX30wWleeEtvpeKm6QQKgiexzfyY9buLmlNmBj+Utf2Km29oqWx1B9YYVrD/33McWEIrTuXm1AqYNR4d8+ZIkdcWvz54JTSUNLgij+BcSrt9Ks88H/uJOjlDUvsRj6Pf/l7MuR88QfyKigx4qaTdRySr7k0btgjNi3bBKSa2VqUgggBJ2HFg9RZp7hy6
 ylTXJon0
 LznopSyZKeEGfjkeC81klXMWfiVezs980NfHWMo7bCubk3mfdwAGMQvChVe4a4hFZPFlZn+wDWXLvWes=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 9 Dec 2026 17:59:21 -0800
Borislav Petkov <bp@alien8.de> wrote:

> People have gone nuts with that LLM gunk and trust it almost blindly. Yeah,
> yeah, it does find a lot of sh*t but sometimes it is just way off.

Yep. But it does help in the review workload for me. When I see sashiko
responses to new patches, I'll read them before reading the patch to make
sure that sashiko's reviews are not bogus, and let the author know if they
are. But if sashiko's reviews are fine, I just wait for another version
before even looking at the patches. I'll read the change log to see if the
work is useful or not, so the author doesn't do too much work fixing
sashiko issues when I'll nak it anyway ;-)

> 
> No matter what, the only thing that holds true is that a human needs to look
> over. So yeah, it sure does help with review but at the end, one needs to
> review the review. I am sorry but this is the experience I'm making in recent
> months.

Agreed, but I've been of the mind set that the human looks at the code
*after* AI has finished the review. A human should look at the AI comments
to make sure they are not bogus, but when the AI has comments, that patch
falls to the bottom of my priority list until those comments are addressed.

> 
> Because even if it says "all good", it still doesn't have the creative
> thinking to actually even question a patch and say: why are you even doing
> this?!? This is a totally stupid thing to do, you should do it this way
> instead, or, no, don't bother doing this at all, this is not going to happen.

Agreed. But I have stopped having to tell people to fix the stupid things,
which AI has been good at telling them about. But at the end, it is a human
that makes the final decision.

> 
> Unless we decide to relinquish control and we all can go shopping and let AI
> do everything. I pity the humans who would do that...

One thing I've started noticing is the AI code tends to be harder to
maintain. One specific thing it loves to do is to duplicate code all over
the place. I guess it could be taught not to do that, but for AI, duplicate
code is not an issue. But for us humans, if we make a change, we need to
know where those duplicates are. Having helper functions is much better.

That is just one example. I'm sure there's more where AI's code generation
is great for the current environment, but it may not be best for adapting
for later changes (unless a human tells it to).

-- Steve

