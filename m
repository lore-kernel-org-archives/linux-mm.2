Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3DF2E606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHHrTAgg
Received: by kanga.kvack.org (Postfix)
	id 34FDA6B06A2; Fri, 11 Dec 2026 04:40:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2DA126B06A3; Fri, 11 Dec 2026 04:40:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1A2346B06A4; Fri, 11 Dec 2026 04:40:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E17416B06A2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:40:43 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 817DE809BB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:40:43 +0000 (UTC)
X-FDA: 85531207566.24.BA1B80F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id E495E18000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:40:41 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FHHrTAgg;
	spf=pass (imf16.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796982042;
	b=EgFcrdz4hf6lhZu0RZKGaZQK0e2J6lj9t853im+0YM0jt7EHIsYnBF3x6GGYSfOEHwBmza
	Tg1HDqo0CumhPaiYMYYO7dHfm0FYkRjLErHlaFx/R/jgyz2BoR1BxOe3lhAjtyJ9njSC2O
	YelsXBSbQAUTdM2HcrqTrXFGZhV30X8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796982042;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ox0TB+M3U94OGXVkeGi1K0HxSz5h+728Wz/jdeHP/Ig=;
	b=wQFqG6pNzq9XsfOdSYNfywX7cJezDbN5LkxzRpx8JTeP6dBCl28dGPHNjcc0xVjjc6lRMF
	BovAsUGSI4BkADtjzUl4RkX58V7e00ZKbhA1TTxJQD2G/OmB3mYmb5VOD2TOG4YSm6TuAg
	waC4PCxRhHiYtEj6jHmiLvBtaqXUaM8=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FHHrTAgg;
	spf=pass (imf16.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6563262774;
	Fri, 11 Dec 2026 09:40:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2E621F0093B;
	Fri, 11 Dec 2026 09:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796982041;
	bh=Ox0TB+M3U94OGXVkeGi1K0HxSz5h+728Wz/jdeHP/Ig=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FHHrTAgg3jsWyirf3ufMI3dodKEXBOjrYutAP+/pTTE36DpnTn0pmGXjhIFmR+Cnv
	 aKTUZqe7Ct3EWuTyDuDNmXYwIkggbYFoY/cBPqxnuUzjl5IPBGxhYDugcCO5h3HUBt
	 NlAX5g2Sg+Tzl27W1abMQuBKiTtYn96OhVEGNIGO+FrhE4DxOEc6I9QqZpvUBT0zme
	 Z8kk7MdzcTtjHJSUnfchyph3n6/b9ru8SXT+6S28lRJJw/mG2/1Ay7CR1zEJRm52a8
	 1U5HgWz0yeTojQ98rCKFXpvErm7DZ86Rgoc07g35aIm50fvv5wIxKpm64t42TEbKrK
	 azIN7Ia0mazuQ==
Date: Fri, 11 Dec 2026 09:40:23 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Chris Down <chris@chrisdown.name>, Steven Rostedt <rostedt@goodmis.org>, 
	Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Jeff Xu <jeffxu@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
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
Message-ID: <axu-35HvSjG3AN4u@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <axoVBuk0ugHqkcgv@chrisdown.name>
 <20261210030614.GHaxoXJoH2ETOekCxf@fat_crate.local>
 <a54444b6-e156-4ff4-947e-3eadd78dffe6@kernel.org>
 <axqUSAgGO8BFUKu3@gremlin>
 <20261210180105.GAaxro4WjJ4CpZ7U30@fat_crate.local>
 <axrr8RUUPC7VEBL6@gremlin>
 <20261210201028.GBaxsHNNvTzeM9EWoP@fat_crate.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210201028.GBaxsHNNvTzeM9EWoP@fat_crate.local>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E495E18000F
X-Rspam-User:
X-Stat-Signature: 9oujmqp4jgukza4ag1ft14uz8pgqhfge
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796982041-688210
X-HE-Meta: U2FsdGVkX19DgYqcO9TGFtzB6KG0D+rsgjGoj+8ctDCoxMz42O4KkCRC19bXoAQHgc4EFxzcPGD4I7oFRq07l1dyTATZDu0a2uhXSnwSNJstOsIUTCpsV/p6DYRun6bMR2pOXIelnNU05ZtpO8ikEvWgtG85RoJ0g210ot9pJ+UR9G6C1zP600f16w553HN1pbq4gfOsOGXV7ZtgJ1shf4hZWcM6PvVOT82VIvnpm0IRe296ss6B7bobQyLe/kVXYuCRkj4u2IKyjsAmXheUUlzBNQuGj+S/ebnI+90Ysue7s4aWaP+Xwk0uDVdWCeeY3N9pFY8V/pxtBktf+RwzwDKlRxY46lseC95UiFc/uacXZ8NUFXnijPeEKjy4jkGziKirusNDLtlx3E1sUA1marGYn50/aGYQfeaBUg1efNprSB93zje8gcGxUvj8/TXG04BJTzSo+Dkx2TRrOaAd7Hf51ucmIkZv7bMCe/IdMFvzarnXAG0PvdnTbLIZrh3y/2OqpRHtwspblbs3aBqefU+//WJMcWwW5zpcaByZgTzEYEkx6ifBl3Q5EvhWvpkK8wH3bMOqY/i3zEFMtKEUAq0xQjuLFrwEL6NVtVjHSP/iYI6+kfKfTI0pH5HUeDTw3XO51vCMVH7hGpmUTZniuqJSAqNZHMWjWpRkjuvyAw65tb9NfOMjioI3huvdhTeNExLiyCqZeAZK9Y5MZ+a045hkpRHVz8xnr7A8H8+NlVkpo3+u06fpmUDV4TFT5SZ7QRpVeD8RWR6FQzssQQ7yzS43dKAn9ctIQ5o1VUcGERjd3eqppOXDAhS4tJM90VMA42riGWxKaRXmeRswKe9C+r49tfcZ3nIUB3u9AXQ7M3VuS2vXrz5sI+uvg9nkbAQvb9h+HgKaB13dT5Sv9pNsJ+cUxzuFjKBfgnEYHtQIhXRDI8brC+ixApbVMaw48wpOs/5g+7/PbbNn8EztWqV
 WRpzlsZ8
 kwFrFSzGmuTl68oOrOt+4necLgQxVDQPuB95jttD6RDLxn2DYIRTnsqbGCU/TciFdS9zdoVUmfUxW/+APd3eGybj8TcK97B4Rz7RjklLpOgmIcYbOy+gfMBs+EGL0ZUId2oqZfXlRzlraUiM/cknre8PrpRYBffSiPu8o14L1BNtH6GpYw4d6/wzra421kqsIo6nWS2VPPl0MPo47xfvOIpTwjAc2eLCYG4DgUT4gwfh5y/hQR2tIxAtwu91xMTtLDHiT/RusP1S5b8xbDxFpn89r297kBCplwHNLfaiHKniayDFP6EP3GxfKGIoig08b0aTbUgHy1CdBnwtGw6HtaAbGq7iymx0BYF4/cDr9rVyYjVjjPRD8hh0N5ynVE7tpEYUBqEjypJb4HBFcwDnxwyrnpccupJK5RUDGBDOlQs8uIMYqwmryTejvyTKSl4TUuahcUuaWztzr1wJkWMZhfn4sxtlrhqEPNoF8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 12:10:28PM -0800, Borislav Petkov wrote:
> On Thu, Dec 10, 2026 at 06:15:55PM +0000, Lorenzo Stoakes (ARM) wrote:
> > I agree with you wholeheartedly, as somebody who does
> > disproportionately-more-review-than-most in mm, and who has been burned badly by
> > the AI slop wave, I'd like to see more of a balance.
>
> Agreed 100%.
>
> > But sloppers in general are not going to do that. They're not going to do
> > anything you want. They just need to be ignored, long-term, it's the only
> > solution.
>
> Yap, doing it already. IDGF if someone is pinging. People need to understand
> that this cannot work this way.
>
> > 'Write-only' developers need to step up though, especially now.
>
> Absolutely.
>
> > I already dropped my reviewerships because I simply don't have the bandwidth for
> > this any more,
>
> Yes, otherwise burnout. And no money or fame in the world is worth a burnout.

Yup :) I have stepped over this line too many times... not worth it :)

>
> > I know many people who've stepped back from review who used to it
> > more, it's really a time that people need to step up.
> >
> > The silently relying on the 'usual suspects' to do the work thanklessly is just
> > not working any more.
>
> The networking people are doing something like a scoring system: whoever does
> review, gets her patches reviewed first. I really like that approach. I am
> trying it in a poorman's way, on a piece of paper.

Yeah it's definitely interesting, but I fear such a system could be gamed or
somehow create perverse outcomes/discourage fixes/etc.

But broadly the idea of a balance obviously is something I agree with!

--
Cheers, Lorenzo

