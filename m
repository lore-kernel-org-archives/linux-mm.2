Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B295B606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbtfANcs
Received: by kanga.kvack.org (Postfix)
	id D388B6B05B3; Mon, 14 Dec 2026 05:03:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE9186B05B7; Mon, 14 Dec 2026 05:03:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB1506B05B8; Mon, 14 Dec 2026 05:03:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4F0796B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:03:27 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DB2B21C3CE4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:03:26 +0000 (UTC)
X-FDA: 85542151212.02.1346858
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 42347180006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:03:25 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NbtfANcs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797242605;
	b=ZDUirJn93MnVks4+swLcATv2x6xN+h5O5TX7821r1H/mGAqNN9YElAFs50A35kOaHiCHa8
	q70S51AKPszzHDTRm4gUSPx7q5nMam5zMaY6Hx09FZkB3xEY9AA45HGnLK8o1zwwB6ucdH
	T2ZgEnWDzm0Kyz6MjqyWN7EyNqrOYEM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797242605;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mOFkMU2iZ0yZZyiLugjCTPzx9xyxeg3kIGJ1It0bGuw=;
	b=ACcN3G6DuW62UpMMek/SM2PUO6OeKw0QSxSTlIYSu8frpYA1G80EizBAuEOFNuFknKVQz4
	26eYHccdQZ/oOGjiNAkwosKB0Dg0xlqKpN5XHpTgX0Hmh7bjvXb0T+bZmKHliJ2NffgFSO
	G0W3A4dR5TYJSfgqevJMMcs3X5OJ/xM=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NbtfANcs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A84AE61F00;
	Mon, 14 Dec 2026 10:03:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67D641F00936;
	Mon, 14 Dec 2026 10:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242604;
	bh=mOFkMU2iZ0yZZyiLugjCTPzx9xyxeg3kIGJ1It0bGuw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NbtfANcs23Fdh1zoZDm3DCLZp3BiPqe6B7v3KtndH0ykqJ+7DGWBS+2+pKc73FYMB
	 Rk1MPDoB1pFDAHIAtkBHa9dCZaxvqgup6t8BcH7vYSA7g4YEBxsO5O2ZXqJtQtByBp
	 VyI2+zAIzEB9nz1+CkBkS6au5eR0QK/9N+WF8hu5so/qSXTG3qdv+cFvmcyzAxNDff
	 TQhpGqkdR77ebCAprZGvFHzdma3NpeRmz/xynqmNHMwA0ce7iM13o9855qjIiRgIb+
	 X5iL8j3S9AaQskd0SPRZEeOyRS2Os0dsekdYDf2BqHZirDBzi9SAPiNz5Lv39sQcX9
	 9/YhU+8hBmzCg==
Date: Mon, 14 Dec 2026 10:03:08 +0000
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
Message-ID: <ax-7G6j0FSo5NoCF@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
 <20261210092313.78d1a4a0@gandalf.local.home>
 <axq_lF4hftlq50IK@gremlin>
 <20261211114524.5ce24fe2@gandalf.local.home>
 <axw2Y8yWLYpODdz-@gremlin>
 <20261211140704.755b7980@gandalf.local.home>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211140704.755b7980@gandalf.local.home>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: y9th5en36kgmw4tyasu86zpbt4mjc3gn
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 42347180006
X-HE-Tag: 1797242605-262989
X-HE-Meta: U2FsdGVkX1/KcDmZgjgIUT3nSt2seU+u0WoxU841Ot5GhNVc+JFI+JL1WGg142g+a89NPGiEwLuiIPAS9pirb/6VUZf78eGcp3fNLISPBnfgs366stIcqse/4iVq0EMb0HLUOSFVARUhdRuaewStRKp2J3y0cDeO07DfN2qPGpNWPDpLvp7TBWXztQ1mM8qMob+TiJ13g5x5QIMvFxOLMcCz7Xc8yP/K6PCOItyNpn1Wce9kiXsVULamWXkw3D3+wx9sfmUmI/G0MNMWGw6sEmtPrjuN5DZfeOGG/AC2ancNKQZHwrrNH+r0UegNdlLMQv8oBAacPSMMA6rICeJE8XxXRj4rcy2XsVBA/hOwpObqqU0g9gM0YQBziu+DmApEddALz44LUniwSL97dVmszFEgjF1Wgl757hM1Fxs6xv8SZ5k2NidIv8A1J4618bZvsADbX1xHAr2X41ZmlYySpHtD1wqQ0GxdOlBjyY1ptAjo1uugkM67bJdWbDTJOeuDZPUSdPcWaqCUvMvSSky4aCb4X8bDEfe7R6MBVoU8VEIWrCtiXUQb3gsaeNM9QB8uErfEZQ91PSWxFo/k4iJvQNa3fZviV/nAAP9/vtN4FbrTu1aqFW49qLahPV0EyLAlmlUeHWwyUDAH2S/NuoRBq/ZMMtireJViy+rHmiJKBQ0a2A5SLV2Ke37B+z292tJpkkQYJz1wn5kCcqDr+yZ53ACu1wqaBCOIETOq7URhF4KU03mzV0fiaD4XQuMB/6G6a1VZJ/qCgcJHwQnIfwA870bESjGymyLXuSJd2Tvzmf+tGG5HT1E267tK7kSsSY64sW+sWeJjit6T/S6p94IUHuoRLra35oKjUnMI45t5jvxsduW2Fgv55fnygWuYfCYrB6ZWA7EgaeADHjM3V6zCeYj0BqbL5jc8WEveo0spFmsQ8DSVyP3u1fESN2Ob8Axo2thaX3+jy/4aAZb+ToT
 CSsDDCH0
 mcMTPivxZYdEwTZzlm73jlNjFs3KSktiH7Y+myruyo6VaSCxCI0vbXQmEXectKLGBQ5f9nq9nWDyMQV8pXWjTsp8pAPOCmTpcybf9UBfqgCU/OCFWbFIR78Ugp6O+HXaf3WB20P80MEELwg4l7xZA8HF7u2hHprQRCiJ69OANrLwZSbB77jTbgnwohrsEFx9ejJ+4eHixh1qv2HoguoxlKO1KOO8rE7dtlNkCNCn1rji9xzWi5p9vguuf3Dbesz6VmUGVr9Os9ZFcBonp/OocoVP+hO64E+l7tnFnzjfXD1XNR3SvnRAPS097L+gM0sOFTVFbJCebLfHFt5Ni82hkbcqVvxsg53BxBNMqcXJ4bHLG5Hb9iXMutI9YK5+NSe8PTDgonX0lQxygwXuVKegmRk1XyeTDAlLUpdLlrJkzjz1MDWXx2FMaez4fHhDRzMF8K4SuzY/JAxNDO0uoTu8dIrSBgGMXQwUTVo/z+F12ggG+eweGcMphOZybVA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 02:07:04PM -0500, Steven Rostedt wrote:
> On Fri, 11 Dec 2026 18:19:26 +0000
> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:
>
> > > Well, for me, the AI patches I get are mostly bug fixes, so Sashiko has
> > > been a very good reviewer on those. Because what happens is that the bug
> > > fix being sent to me can cause another bug, and Sashiko usually catches
> > > that.
> >
> > Yeah that might explain some of the difference in experience
> > here. Obviously get plenty of those too in mm, but also feature series as
> > well.
>
> mm is also a much bigger subsystem than tracing is so I can imagine you see
> a lot more crap than I do. I've been very lucky as it's basically 3 to 1

Yeah, I think people seem to target mm for some reason for a lot of this stuff
too :)

> signal to noise for me with the AI patches. The bugs they find are
> legitimate bugs. That's probably because there's a lot of rarely used
> tracing features that have a lot of bugs in them when used excessively.
> Specifically the histogram and synthetic events (which really need a full
> rewrite, and I may even use AI to do that! ;-)

Yup we're seeing 'certain' areas of mm we knew were iffy getting actually very
valid fixes, so alongside the slop there's some good being done there.

>
> I usually send Linus fixes in two or maybe three release candidates. Now I'm
> sending a list of fixes *every* rc release! That has never been the case
> before.
>
> It does make my workload higher, but I actually like the fact that bugs are
> being fixed. Even if they are for rarely used features. I'm working on making
> them more known and using them more.

One hopes the fix wave will calm down, time will tell...

But valid AI stuff != slop.

>
>
> > > Please take some time off and relax. You deserve it. It really sounds like
> > > this is taking a toll on you and I do care about how *you* feel.
> >
> > Thanks that's kind of you to say. Sorry if I sound irate here, I mean I am
> > irate, but at the schloppers more than anything/anybody else...
>
> Hey no problem, I fully understand your frustration.

Thanks :) Will buy you a pint at $NEXT_CONF :)

>
> BTW, completely off topic, but I did order your book and received the
> digital copy of it, but when am I supposed to get the hard copy?

Ah well yeah :) Let me say that I am as eager as anybody to get the hardback,
and sorry to everybody who pre-ordered and is still waiting.

So we're currently still in the edit (though making good progress), and hope to
get things sorted early next year.

Hopefully you should have access to the early access PDF which has the full
text, albeit unedited.

Thanks for buying the book :)

--
Cheers, Lorenzo

