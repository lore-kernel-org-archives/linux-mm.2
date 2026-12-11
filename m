Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6FD9F606A330
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 04:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=amiNVFrc
Received: by kanga.kvack.org (Postfix)
	id DB1C76B05B0; Thu, 10 Dec 2026 23:18:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D629B6B05B1; Thu, 10 Dec 2026 23:18:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C2A2E6B05B2; Thu, 10 Dec 2026 23:18:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9D1D96B05B0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:18:13 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1AE7180946
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:18:13 +0000 (UTC)
X-FDA: 85530394866.02.27B8642
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	by imf19.hostedemail.com (Postfix) with ESMTP id F10661A000B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:18:10 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=amiNVFrc;
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf19.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796962691;
	b=lC9kwEf+1Dapf2lm3MzkB5B6sveUr2PE16zolv0VhjzrL0fT7OaMNtRSaO4wrubs3g/z51
	B8HwUuTnnkBUDXfohgXcPHBZ96zYx6UzwMVAeqPVFcXH0c5IwZjUEeOlzWAirynWIL68QX
	KIMCtnQ57UtEri1zpjdy0bVVf7xzuOA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796962691;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=duIPwc5EpkkHpss7Cwzm0fEH3lKsD7Gp31weqOw3X7Q=;
	b=jPyiRlWiFUDrXYGmrfu5Bwa79Mvjr4zHFsE9Q8F1RwiQntnO5CCPRyjJ04o/56/bEckfpV
	0krEbNEp61sjcLOKcONlhJH/x7+H61ED0uPX1SY2DBx3cJvaxhNfXGdi6/wl3AHCeFAFU+
	8m2mkmWIxcgXyB9qlx3Y6/cZ3UtkX8A=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=amiNVFrc;
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf19.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id E877640E0232;
	Fri, 11 Dec 2026 04:18:07 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id jH-p6NjME3n5; Fri, 11 Dec 2026 04:18:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796962684; bh=duIPwc5EpkkHpss7Cwzm0fEH3lKsD7Gp31weqOw3X7Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=amiNVFrcU4vOHNyuKyHDf7CJ4ZlLNYrhSQ56nVdn1JBdIqqNrkMUe2HqfnAGhPtL8
	 OGRq0DEOtmpKPnH5MSnwS2jtbkNxNGKwynuqIw/Bi+gQ0H161yZcUeiHKQwzkytKrU
	 EPS5LAhLglN+2fKhgIu24OdsGE7ezdgLZDYZ02jkXVw0AVCrEHTFN2IbdKjzcAkUga
	 W8kF2TBAQxo5U4WrnQS3AR42+xJV8dl+q/TTj/RUVGIaBUq7zzm5NOQjamuaJKPgCP
	 jcgqBdiS8eCxRbjq58uSLVLK16Ckcb40wW/2jUXn/lZFDhiGOYM6jOPyCcYlle+MwX
	 4hlShW4LTdS9IHWIZpqF7OMzHkE20JFdtZd3A7goI+xiiA20A6Zhdjtrkk4p5ru1gg
	 1qqmbBdLVbJhh0Xzfyke0PZXk+MgIc+U7hPB4QMwxL1o9sLcKMfrQVIMfw985gUL6l
	 FKS7h9HJ95g1JIrCTkrlRm+U+vv3qSKpWJUabquVS+09F03G55beR34FIBgZPnQ30b
	 BOPynvoBcUZVCh0cqnmTTDeo/mOqUaq9qsyt3IJsursbOi/mw50lPkwDYooXrk001v
	 B3lfyC6upxfeE7Sn125EmAkG7rhhKR2u6+WK8iebbuO9RssDxLk4HnJyUuHTSYJB9D
	 cisZDjkqn/4y2YRpsyWzWgSA=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 5BDF640E0219;
	Fri, 11 Dec 2026 04:17:02 +0000 (UTC)
Date: Thu, 10 Dec 2026 20:16:59 -0800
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
Message-ID: <20261211041659.GIaxt5O1ddU36UjoUz@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
 <20261210092313.78d1a4a0@gandalf.local.home>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210092313.78d1a4a0@gandalf.local.home>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: q8h577tcp383x5czohzbhbd1uzatxeki
X-Rspamd-Queue-Id: F10661A000B
X-HE-Tag: 1796962690-121378
X-HE-Meta: U2FsdGVkX1/qdDKv4wtrsY9PQe8lll3TVFlETGl8VUjjXNR1HFCatCra2ju8yTEozTexV3Bo0yc+HEpCRcaZbwqLYNBlOSx4EdmIKT75Uz34lE5tnMBiqfSJaDUbe8cGakHU00YQwwWxgcnkDEYkZm6093eZ8VmTnEAsM6RKVcLPhgGMCq1x2R+VhyPJEDGEHe+bWeJlkeGQMaJ+NNPaTSv2ZdKggkUmuHjWCDRLJWxSWn/9DwuXtibNmsIPH0DlzaTXIaPCe6km6LPPkUGw6uWq+EJGtUXJT4FlvCc9CHt309FzSkvsSXHnf0rOWZY4y5+2B09oscRLHn5o3kAu3HyAGP1xwaMV7ZZhlRjxVpAMIW2/UY8Z5l8gqHRMw77rD6p4bWc72fdKAltxp6mlTB18ugZ6vfBaZBKtoLvRjMr4SgR588wPNjtxPp2vrEaumxkLJIKlBHRzKNIFODVaafK+bNqp1GHG2yj01jKVUzW06Hbdbozum8+ZBd4kem0xg05u0cUF/2Lon42gY2zOSHSxteEPqBYdEE1aBdhq3GOW1ap1VDaRcu5fCO3XhQ2F5jkb9Jp78ViRXjSLK1em1wQSbE5b8sozeRoyGkZGHjDKzxEWFdVRrxujQJrWJHWzYiC0GS0MoOC6hrAgU5G5jIRJ3t502HKLGoaZPM+BtkqM5vVG1wYXgF6yqG2nlBLQIM/csxZ4SMBNT3D/WeR070GIBfeEReAxfTCHslkKXPE6mTQEP3fBivRyUrmq+LxHuG2Zqt0iiO4L9/j2jzs48WgoHNYaVZO2zoKp6UhFivIM+hOPAevFlOxTypUswjJGyKJ12W/XSzKSOma0KsxkD+y4aXZWoIC2T1gda+GX7wVoO19bfGHVbpRpWSMf5R5hTMbqPRSM4rMP4L7srpVfKVkIly97tj4NQAQHfZPKDwiOePS83l0AOb0Zw/3yhfV9omj75wUwDTpXHAcwxpe
 bmZBGiOQ
 6pN3HkSJqZsIgopvK45H59kIm1xuLXsCws1hvkwYgECAUWWhup9aJNlp9ydgwUMgi28mGa25843JSBxRuOjA0kSEjtx2DVMecetY/0bJCkahds+uuInSmXBCEd90qp/WDb3y2bV8V8CQKfIeYKZW6kDJ5zPPgn5LvpDM/HU6Gc0OYlZD07qW41pwmfqKryF3eTxgMjROmOzfJbYBRTbnCt69MMnPRWMZ4/fIp63ABAnlUvnfUl1uOcXk+LS5TnzSd7aPIX/5k4b1czJ2+5/ja0dJysyRzUv7NjibK+TwbqoZkrLcqg+9oeT9nqLQtafZnkIBQuLQVPjvrxqVmSCh1JCY+XRf2Xs4zvetP9aWiHCSP6QYRZFMSlxNOvC5RwVZCw6XNJIOO4lSbMbL/d4gU6D6UevElm5rZ7QHOm4fxtHh4KA49JqpOkuDYgpcE2+PvT9qt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 09:23:13AM -0500, Steven Rostedt wrote:
> Yep. But it does help in the review workload for me. When I see sashiko
> responses to new patches, I'll read them before reading the patch to make
> sure that sashiko's reviews are not bogus, and let the author know if they
> are. But if sashiko's reviews are fine, I just wait for another version
> before even looking at the patches. I'll read the change log to see if the
> work is useful or not, so the author doesn't do too much work fixing
> sashiko issues when I'll nak it anyway ;-)

Yap, same here. I do like Sashiko's reviews, even if they're wrong. Because
people need to explain why they're wrong. Either way, it asks good questions
which hopefully makes the author reflect on their code.

We have an internal Sashiko instance which lets people talk to it and do
a back'n'forth with it until the patches are ready for human review. I'd like
to have that for LKML too so that we don't need to pay attention to early
submissions, where the silly stuff still needs cleaning up.

> Agreed, but I've been of the mind set that the human looks at the code
> *after* AI has finished the review. A human should look at the AI comments
> to make sure they are not bogus, but when the AI has comments, that patch
> falls to the bottom of my priority list until those comments are addressed.

Agreed. That's what I try to do too. I ask people to address the comments by
either working them in if they agree or saying why they don't agree. And if
you do that, you've pretty much taken care of review feedback.

> Agreed. But I have stopped having to tell people to fix the stupid things,
> which AI has been good at telling them about. But at the end, it is a human
> that makes the final decision.

Yap.

> One thing I've started noticing is the AI code tends to be harder to
> maintain. One specific thing it loves to do is to duplicate code all over
> the place.

Yah, that's the taste aspect lacking, I think.

> I guess it could be taught not to do that, but for AI, duplicate code is not
> an issue. But for us humans, if we make a change, we need to know where
> those duplicates are. Having helper functions is much better.

It probably will learn over time. And if you have your own AI session where
you keep telling it what exactly needs to do, it'll learn some design
approaches over time when you keep asking it to do it this way or that way.

> That is just one example. I'm sure there's more where AI's code generation
> is great for the current environment, but it may not be best for adapting
> for later changes (unless a human tells it to).

Yeah, same experience here.

That's why I always say "pfff" to all those "coding is solved" chest-beaters.
You do you if you think that, I will check everything AI does.

In any case, AI does help in some cases but in others, it actually adds to the
workload. And I certainly can't stomach all those submitters sending AI
patches with a wall of bullsh*t text commit message which, after wading
through, is fixing some stupid error handling corner case.

Yeah, no.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

