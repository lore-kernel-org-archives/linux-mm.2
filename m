Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6724606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Omj/fguL
Received: by kanga.kvack.org (Postfix)
	id C5CD56B060E; Wed,  9 Dec 2026 21:00:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C34C26B060F; Wed,  9 Dec 2026 21:00:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B23026B0610; Wed,  9 Dec 2026 21:00:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 90EC16B060E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:00:34 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 303351C3F19
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:00:34 +0000 (UTC)
X-FDA: 85526419188.16.3C8566B
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	by imf06.hostedemail.com (Postfix) with ESMTP id 100E6180005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:00:31 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b="Omj/fguL";
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf06.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796868032;
	b=TiHgNRSitQUHsExjYUMSdC68nd4vRDTv9lO7y5VoirQihMZ6zULk/M49ldqU1XhCIi1WrY
	bRO2/NnUjQpFvCU+Hz+txTu/UaoiXonHf6BcHhXQfemwQYxwgv2Q/TD0tV2nk2tRyKYBAh
	dLqsyuGYCXw/iarwDA/GhLe4iHw3rhY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796868032;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fzvx4obztd4Mk+pHHLISwhuLNOZ4XxKZAbNWx4dJKA4=;
	b=dL+Y8Us36xGx2dZkEdz+R8mqsDhyf3vnwHzU77Nb4wfI80d/l/fAz596vzrDoXP5Et1W/s
	5AjyEJKHlrq29Y/BdKJ+bDvOwTasLKJ8cTj9Vk5umQ2dQf1kh5Rj62+WF80jFXAc9yHh+h
	/XlXZnCSXIJwKb3pJ7UH7xugmAxnyfM=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b="Omj/fguL";
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf06.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 2B50240E0290;
	Thu, 10 Dec 2026 02:00:29 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id jlzfFwHBYTG5; Thu, 10 Dec 2026 02:00:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796868025; bh=fzvx4obztd4Mk+pHHLISwhuLNOZ4XxKZAbNWx4dJKA4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Omj/fguL4g3HB7rfkEjLZ500yaH9oHhjMY7aEOinLdBFzxVa9wFYs5edWzztVZ37G
	 75z2IbTLzCsw9jly2OZLAnLnah1P5lXGOnD4RnANrXI6Gz44dtRNSC7miijG/J8ZOz
	 FAi4rUGmawIDK+J2SdjTKhAuTx1UKYZwQk7G+AFPKI9qMw/fKdzBw8Z1eLiQkrn/u5
	 +15sH9CaMamP92Jl8AQG+WWJHErH1pSo8BlgzxQRIhkCzWDDSpmO0uyPxUrNBqwRtt
	 r0mDIfi4OBwHxyc39xNWs+hcx9F6+pEyAONsyLggS+4uKUvh6DTwcIWt1UeZvdiicY
	 TTIZWpUX2ANfp7PDtaghpRYEP+tSPGADZD0ifLMVeIJ3XXeL2BDPTIz0UhEF+wrM6a
	 ANFf4chWGI6T4Yk2xD1dYhAe7qDPfjh+JZb+1vhPsIGGQUNwczUT1SBp0tTWmscf7h
	 7TlYtPHy7uIAQiyVj+YEKfATuBUMqlU/O4VZyGN1+NYaksKx/XMHeGb3gS8xH+WF1Q
	 4oGRR8Uvu9x5oQ/0VfPf1RPEGrouCV6iK2IqlAzN8F4i6UpJEiWUlySNSq4y6pwk1o
	 ShzpsTzX66kshJqImIoTqhOowKGr4nwXuUJbXT+cesf4McjlRxS5k2aNnNCgeHtECr
	 MzMRDA8x6OrRXdVqBZgcVlmI=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id AB51B40E026E;
	Thu, 10 Dec 2026 01:59:23 +0000 (UTC)
Date: Wed, 9 Dec 2026 17:59:21 -0800
From: Borislav Petkov <bp@alien8.de>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209203133.6942f991@robin>
X-Stat-Signature: uo7pq7jrmqbz8btrkrhfzkqa61ybhota
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 100E6180005
X-HE-Tag: 1796868031-802423
X-HE-Meta: U2FsdGVkX1+rPSFwA0JR92vZj6USrJfs7qnx+bM3q4qOl/c8e7cWIs9Pyu1jXxZFujYpSvJh2DSpsabtskyIEJ3FWqhYnQX4dboRFTGOy+1lOZ6yRJAHsS2pMyxNf5v4wB9irsHGb283Te199VDXJApB9O+Dc48gUBEft0cEqKAP+hViaeCUzb+mvLlvTW2o4CuRrjW3YKb4UuPfmKosKJ4TH0KOq8pcUNjC4h5klcVyc8HtB/IKU4dl3xuB4pL5FV1D4vfZvZ3ab4J0eFqZ6la+o118Wz2uxZRR4emtLdw9LF1myhUckIru8G5+eNO5GSbwLyQ8Ck9Y4NTOq2mlHjvR5UVowFFPZiftDgKTjIQ6X4HbPRNPOseXbhP95V7hmH2MHcHL0wTfZXw4TyOqakgF49+cK5WKeqAvdrijlJBS+R5HKym3eSffBWzUtlsa3QgRfPxiFWpo5vS9V7TVmSpE7vmPw+UEDrxZcnpId3SS+MRmjUFBQ29BXFnzKtW1bCew/jJ6TBYRTRlhiPshXIfyZHFKevRH9+Yhzst5/ptph8am3G/AJnOtnxM1vGPDMnvtlkEcy3xR+h7mqy0VtOWpojJEi0M6VUXHY3gzsoRFS6WkG+8d/fAolzPx79acxWahehdjX5J64Wt4qqsiyXP2VdJBPGm7ACUvz1viusG+i/wAdGpf7ykDVcnJRBbWCHiY9cjpJUKcdlG8G3Pvsl6ThMH1C3JPHEcvQlsT0SMUIdRajPKmnB/9qlBmYwPQYJjDBFidVyJ1H+AtBoY3cfxgX3JUKU0KA+5QK4B851UKknMpHdihQrhEO74p8IU0gCDpZpFaowPSPEjKP1yQBEcflNI2MGFsNACtCai3YdAzhRgbqsvt+WqpsCf68gZEeXzChRv0par1QzAHpn9gNe2XVCxJ7OUS7s6sfUx2WwRscV9t/71c8MzaIoFxN1XDX3LPUOh0w1Vwg+kIewT
 sN0v9GR5
 rFYJZ6366EKdkn32kmMsOFSyXl8o9zrhk5XFljE2FPYLe6QsLgBd3xj980LSU5GCgStkB59RPJJwz2JDRXT/w+Qxih15K9g0MBJ7w0Avg0X0q26HVnYNSuuAcIW71mDpKoBfS5+vnQJsl2zP3ikZm3eTo7THHiDzrfB761hM1cklKYqjJe4NN7iLN4lm5nJR7if2EOMCsPA87nAwYCz0BocY+/oHtjeU6kDyq/QS8S7zoEhPbuDZ80lMmELdYnPbCP4QaH9GDaoY59LsVwli7kd1CBPUTFa2DI4MB/nldcAwPnFIfGUO3pQGj7zqmmUy7qDbgVAsrwxSKOXVf3cLRPQifOK7phefadtEL582pq3vHAdE47JzB011+R4D2L91uq/hcOyjrWO8fZkCCdqyurZJxJQm56fC+RkIMpTaVJmiXEhx46WFiV7LzP641h5sJPRxy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 08:31:33PM -0500, Steven Rostedt wrote:
> I swear with the age of AI and Sashiko reviews, the new policy is wait
> for a minimum of one hour before resubmitting. But there's no more
> "pinging reviewers" as you just need to wait a few minutes for the next
> Sashiko review! After it comes in, you just submit the next series to
> get the next update from Sashiko. :-p
> 
> When I was training for nationals in karate competition for doing kata,
> my Sensei would make it a point to only correct 3 things in my
> performance. After I fixed them, he would give me another 3 things to
> fix.

That's because he didn't want to discourage you too much for you to give up
too quickly. Your Sensei sounds like a wise teacher who knows how to work
people just the right amount... not that you would give up, the way I know
you. :-P

> I feel like Sashiko is doing exactly that. It gives you 3 things
> to correct and after you fixed them, it will give you another 3 things
> to correct, even though they could have been corrected from the first
> version!

People have gone nuts with that LLM gunk and trust it almost blindly. Yeah,
yeah, it does find a lot of sh*t but sometimes it is just way off.

No matter what, the only thing that holds true is that a human needs to look
over. So yeah, it sure does help with review but at the end, one needs to
review the review. I am sorry but this is the experience I'm making in recent
months.

Because even if it says "all good", it still doesn't have the creative
thinking to actually even question a patch and say: why are you even doing
this?!? This is a totally stupid thing to do, you should do it this way
instead, or, no, don't bother doing this at all, this is not going to happen.

Unless we decide to relinquish control and we all can go shopping and let AI
do everything. I pity the humans who would do that...

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

