Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B28DB60A2607
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=bfiQLXib
Received: by kanga.kvack.org (Postfix)
	id EAAC86B05ED; Fri, 11 Dec 2026 11:29:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E5C786B05EF; Fri, 11 Dec 2026 11:29:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D4B8E6B05F0; Fri, 11 Dec 2026 11:29:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A82326B05ED
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:29:19 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3DEF21A0A82
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:29:19 +0000 (UTC)
X-FDA: 85532237238.17.019AB4F
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	by imf13.hostedemail.com (Postfix) with ESMTP id F078F2000D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:29:16 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=bfiQLXib;
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf13.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797006557;
	b=XbeSj9iCKrXbOZP2nAntrOQHLyRJDg+ZI0BBLKlSQmI+6oXWr5UqKy3EKL/AMVcx5YXm0Z
	jjDryH4ijaGXdYhugqvlrgeufCU5sOx8WgI0aRkjcLnhTZ7OiUxZRtQPI7GL8hrX91798L
	v+dDQeVJ2eaLSXnoBHNHii+PdmwCI4Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797006557;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FnZrm1L6WmkDnaouquxtgPCzqe1tKyxREe06QD+w5eU=;
	b=hd2qttraHWgkcjFdNqCx3t3GzJb9pgtSuv939GUpkBlKHUbot3mwkOeCD/tQufQBeJVB6K
	iHeeHs105vNaeh1CfJCCSM7xqOaJ4lmQRnKjz0kNPm1qED2HyEr98AW86HsiHdUaX8fJn0
	X1qIfa2XDhyZjIfKxWDze/7gWvMdeEU=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=bfiQLXib;
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf13.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 2A24040E0277;
	Fri, 11 Dec 2026 16:29:12 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id zfQjOU6mCWLi; Fri, 11 Dec 2026 16:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797006548; bh=FnZrm1L6WmkDnaouquxtgPCzqe1tKyxREe06QD+w5eU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bfiQLXibTCFNr3I1Qsn788ozasltAfNQjo59o6EO7/tSuzJKzaJE+SzJ8m2HIfeed
	 Tl7GIYrJWCtmkcrATjXOK/ql1fRy1A5qXcj+STnYprNZBKYDSMbbD8hWRCP9tBs77a
	 HqsdGzUXroLhDYKoH7w6upyfIIBXTbOzAVTyUelmOFqUulb4rfLq75PZfHP/lgUm5K
	 2y1phH0ins0BnQFo6/JjQ9KJNMHA94WEctsvfeOv2+0SquWFAtEP1UoEFS1B6n1g9S
	 AJAjHhFkp5pyRL6ZYDy/n46l3rK2+jd5WtpmRWeXm7cKYP7NP+ueE8y5Ht/4f/s04D
	 B4iYsIbOqSXXrt6yxqB5vHNBZpJsJOlhXTM10RNb1k27XF+hf6RGo/l6NKK2utdP9p
	 s2OV6BzOz8buIEsiJGM8rWpCmdlDCHPxnvuYLRu57c+9eoiQocowWF30cJJZOqR6gg
	 9Wb5AvvSV0TRjSz2Ia7nfiJ2usHxQujTrtg3d8u16MWl6RbF2qopWmuJ/CBFAiNg9K
	 AAn1Qo3FjwbuN2TbBwuJg1rMsLLXMHRqE2Y3FAdfp2F4nYTCCu6hILRq8G79HDgoOQ
	 1TuKtJCI3YQL+/6R8dcuFSiYVbbow0efbYngfEf9ocJTcHlk5Lr+25qxNJlvKntJsg
	 IGxIy0r3qDwXTs6xZid4O3J4=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id C06E640E0232;
	Fri, 11 Dec 2026 16:28:05 +0000 (UTC)
Date: Fri, 11 Dec 2026 08:28:02 -0800
From: Borislav Petkov <bp@alien8.de>
To: Mark Brown <broonie@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Chris Down <chris@chrisdown.name>,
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
Message-ID: <20261211162802.GAaxwkkrgvRGKa76Ti@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
 <20261210092313.78d1a4a0@gandalf.local.home>
 <20261211041659.GIaxt5O1ddU36UjoUz@fat_crate.local>
 <64fb6b77-54c3-4b2e-a662-8aae28996e31@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <64fb6b77-54c3-4b2e-a662-8aae28996e31@sirena.org.uk>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: F078F2000D
X-Stat-Signature: hoaup47ozrjdm38ecyr5fyzxcuad8fcc
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797006556-36037
X-HE-Meta: U2FsdGVkX1+s0sn6gDORJAJBRVj4vDMKaFbcFsaSi4qSmxmmeyayheRWH6+yWOZ3/fWy1ojr80jShJlgm+mzEtUcMdfD/wBJiWwOIYtlDkbPnI4W64wrnwTiFQ8cj+cMaqRZy1UZZH3ldG20BS4+JJh6Ac1PgKxSKyUeVlbrRAuTJTSQkRwG+Eb0C+lMOjpjkwHlJ7urEGO2OOxu48/Q/1kiWVUfaszmQZ5wo3uq5CdVkqF7PnMs0mPw9elhWBT52QQi2iTqNXeWPjjjXuJejvwbDz6KgeS8a6NdqZTDllsD08LI5Fg33XJi7Oky0AmJe7N7JVcIzDNbEJ6TvI4OlU926TVBCwC1/I3/JAPhEx9QsE4XE4a9Y1ozRapwh2D4ezIGN0gPuRHpv5c4yldvoSoa86wbLgWVDHXko8VMkdGZIBqdMrKd40D/6xcTN7YKFgqwR27TKpjnLStpJg25y+WG1oSUm/F5lN8fo9fgDFgtfMihjoaqi997Z3OLAIBxYa+4jYTdUBbBpWAnKKAvPa7aF92g78GlDzRj6VxAk2vJZVB2lHE3U12LqQZLP2rcNxJz0PAOJqFm0rNQ2s3mEvyB1Y+UJ4piDkyR6DjTt/HN8juFmew1dqb9mbthtEQcXpT0NPif/eNycWCL99ZyE6A7cefufXTookrCdg//a13CE1Hbjzn9OEFphgLj9DKU6E3cluG1kBYDGJ3CC3uN5O3S56TPd2G6/q2aCFdCVbPEW3lAjaBTQeLf3NKUCQzKNQ0V/Mv1EiLPSXVnHVtxOHriO9mAlZRRPWHYDCefr6RMEXeAB18w4xi9SoOdykCknU9AAaSJeaaD0B7wDxFjOK+gcOccx9RG+osQnqDHOsG1qbB8xC53oW7QIbK8QkqCTD7P4qTjM7mi6degse/ZPyynUQC5LZx0BObFf3tbZY3ZnImCfW5z2H7TBVNA+nH0Yj3qzDDz72+FbBYuGzm
 B0Rlwhou
 spkXIKn9VrEFUEOOm4TN+M59ZLB99q4giZ3nN7g7L5cg9v9Z07gRXcdhIFm6AQDdyQwWeA6UveKJzg+9gk6KGEMXJysjEDKFKzd+lzcOB1+imF7oxpbQFvt0iyl8LCemvgHhgOSpnh3mKWdYfNRZdR8Uqkjpj7hvQoq4Jury9ovi13H16kCPpA2HQZGqJEHL1NRicelEaWYK3VLdvJPGMVVIuJ2/c9/F+338rgfC+nwTLAWAXdkiD35H4aCBX5LwcHTHMVoCcrcy/9TUfYkDvBecZia2sxpr3H2pA5OoEGzbQycx9om/f+iphmxjpwdA060Xe57KjXS8Hs1GSdIB3yYUSAmMWSul5IoQs+OW35eHJB0nX8zkOOW/fTcKBJwWYDLQEyRzES1bpBST4YSMCiQ0JuTmG7+Z4dVlOec5xkyEPruvspBWx1z9siFbt50xzA4+h
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 02:12:12PM +0000, Mark Brown wrote:
> This probably varies with the typical contributor profile for each
> subsystem but I do find we often need a design gate early on in the
> process.  You see submitters wasting huge amounts of time polishing
> something that's going in completely the wrong direction which is
> frustrating for all concerned once there is actually human review.  
> 
> I do also see issues with people spending time addressing bogus Sashiko
> stuff, usually understandably so due to lack of familiarity with the
> area in one way or another.  Sometimes it's issues in the "valid but
> nobody cares" bucket (one case was polishing the UI on a debug tool like
> it was and end user tool) and people get reasosnably frustrated.

Yap, I see both issues.

If only we had some time to take a look at patches early and be able to
comment on the design decision and check the sanity of Sashiko's feedback...
oh wait, we're swamped with crap.

:-(

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

