Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D050606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=fgEAvc6K
Received: by kanga.kvack.org (Postfix)
	id 58E546B05E6; Wed,  9 Dec 2026 20:15:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 53F9F6B05E7; Wed,  9 Dec 2026 20:15:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 454E36B05E8; Wed,  9 Dec 2026 20:15:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 22E156B05E6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:15:48 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B1ACEC03AD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:15:47 +0000 (UTC)
X-FDA: 85526306334.23.6918731
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	by imf14.hostedemail.com (Postfix) with ESMTP id 9FDA7100012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:15:45 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=fgEAvc6K;
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf14.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796865346;
	b=dZEewA26Kjp+rfN17DeRWS6giYZYUkvTS3zWKQXlQKi+TjzFSShQXLLQRCdfsZ6tyC4zLJ
	WMveqyWW4pOTsVw/h4nw29gtYfTGx8mvxQU7lnvv15u+uFiIOOw284YLPVfJbMAvoLs2So
	kBfMtu2Y/jd+1kXU3KMJqVI8BGGP5g0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796865346;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rraA9oCv8vJlrBHchA9Y/7rYzrzNqY/mUzY15ohOy18=;
	b=QiOdKTIHT2/i5blnxwrJzReHn3FAPf0KLWeSAvHD8rtz5/88sf4nMUI/4aaV9OXOY2ogbR
	1xa52FOmpmXF98c5/i7gG13Av45cRCV9V8tQ0p8QlFf/L75d24XiBRGJSqqQ1+bE561k92
	uag/9xJ7E99nu55eS5w/cXnVmdwk4q4=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=fgEAvc6K;
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf14.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 3C2AC40E0279;
	Thu, 10 Dec 2026 01:15:43 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id jvSukwNeb4qO; Thu, 10 Dec 2026 01:15:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796865339; bh=rraA9oCv8vJlrBHchA9Y/7rYzrzNqY/mUzY15ohOy18=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=fgEAvc6K3z5DB9uKBYbit4M7IWIyt4SWYvOZU1ItpsNRj6LYvIFJbjjgw4DP5LXED
	 VIdItMwpqenyX1QfE6NHd+Yp/p6HecaEMpbbdAYyQxTSORBfgLDFRWAVJR60RQUGmQ
	 51PlqOZGwbsc+A4mxpUJTMI3W/T0Qbf6m6m1/f6DOJE7hyNBREsUNs1EMkQDAftGn2
	 Yp8uT0dZuGxdG3Pr11XCX97hdDNyjdTNlkZ2WJFnVHHGpexZUCiUb189bhZgK0awaQ
	 ED/kfA8icBTQIWsDCEHi7mAhwcRb001V3zR59vfG0XMecd347vzPTSifYlWADdnj3L
	 jcdDrRNFjkC2cuWtdE2S4sWsIKqNzDLxqROhbSSLT3KvuFn7HGpuh3wHUTzK42+YWH
	 8i4KpMA6YNc35+dv/91xy0m4Dy52MZ3u2oYorAB9xlTLje4YbMyxleTT3BLbgiU2Xq
	 NWkHCKq3TLfzmcnbeurvYh++kg2IdkSH/933qH3aYINiA+xHvTKD6ugQIkk4kx1dHh
	 daJuidm7cU05fPoMH4fPSGwLqjBbZ3dQLe1ipcm17y0F8oCOI098Q4ywVnlJTVe1C3
	 oUBYLo4o/8m0kpP51uF7LLARyz2V7I7xv39hikrr6tKxzq5YeDC/z+AGaHkcrZqW8S
	 70ed0xcOV2mVT6vsU6uYAbWs=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 89FE340E0222;
	Thu, 10 Dec 2026 01:14:38 +0000 (UTC)
Date: Wed, 9 Dec 2026 17:14:35 -0800
From: Borislav Petkov <bp@alien8.de>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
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
Message-ID: <20261210011435.GEaxn8-_6tQQ_eWdIa@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <axn7JSK4riZF-vUz@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <axn7JSK4riZF-vUz@chrisdown.name>
X-Stat-Signature: odwud535fbrw3u4rzqqr3byyt4xc1u35
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 9FDA7100012
X-Rspamd-Server: rspam07
X-HE-Tag: 1796865345-55214
X-HE-Meta: U2FsdGVkX1/BXQMh3DvjA5QBT4LTud+lysNQD0ixMXbYq2oCprbHWHiocekn9bP0SUMu2+g93XSjnCea4i/bvkGpXoZMaZOl92r1a3x6Bhjc7AqbiBizjjom5O/voVxVaRXPmroafZNmbSAS9rV04lSwq0lEB89j7KsCNp9tc8lPSaYzLiF9xnf2c5k/TvKvQVZ6GO6IlxgzU77MvaaznyrAdPQhRlSj1ll+OvobP93szP0E2249ZeILWz5M5fSvRLDC9FCP9a4GpBrfmKSZl3T/tLWc/H856AHde739utEL+kiXRw8ICuTLtw8MUp6KGwA063r7oB3bxh3Ahn/xp9Ts1z+j+GitsZ4AzBP+Zw1LnpptdRlk9kFyqcWz8kQDrL5fqF9qZdrtlOJ1LcqemG3XPxOkosb4v35zyTQ/bbLmYZEVERklihoiUrNCJWRfDoFOGQ3AsHfIIZLfSqY/3Uu2jXbjfHxP3AUOwtQJXuTdINM6A/u+WUvYtvztiYCErnkkuXzgk2XPgkX/MM4jmgSwmtJAt4Q4jmrH9Hj8E4Lw+mCG9WjkArJQ7CGkqYNOzIEZpkGa2UZD4GRPxW/FK46p+JGdonNCyJLMNwmlXG5JPBri99qS/rNRr6OOfIjQ2f5VRX9hACX2s4jUUvun3boTax8lv3JBqZRcbEKoKJxwh+6PiXrtUtZTPbiEuE1ejSqysUpNrZwRKnmNHMpyUKLglmlI0QSV02MRMfTOwzG1nY4BUdKholQBmstfHaMWZDH95MG8gOy3f4a7hCxTL8sjMqwG+KKW7vRihjIq6qEXLE8G3f/jItV17Rn0VdzBCyq72pQjVliJ/n2f3msAq63mxWv5GT06jrI+sI0MY6jRatdbVuUWin3GfyNltmk6LVWZr/40xVRvMoCZgeU0mSaK/bDNKO6RSlcaimhV/Pa8PDZjrX7ewOLwouTU1f2pfaLc4mpN/tylkRXDNaS
 +VlnLD7O
 81r5QO22hHHGBu1+SEn5Hy3aGvyNkPJEayC4O6G4r6ElXYOUy6zaOtSLOJCqBORii8RqfW8sCjGi0s9kuVU8TcWTd1E+81momsjjhmlcU5I1rtkhp4TOY9WtGmgCX0Q05ZeHfQGZ5Ly3hVOytWSlysczCpQkfDIa5++VOK7ebWFEZgcpfPqEPODs/nUSeuipHH7A4OohZhcrqTdtU7PdRlu3FP3qbt2cuqdldj/mwN4IrJShKKh88eLj5zZvmM3ihVsTQ+WkMv0FrUuAJyEqjOT2ZFOPqvgPPtlKI0+vo/uYC4/K7OVFjKnk2DSxTIHRiwjD1rtHYgmtmjtgpNIEK/B9S7Mni+C/9aIU3oeBDMjIcLRX2yKuaEcALKRVxnuculdwEVwTxC38/ko0Lg9QU1UJe1ULsSzW7vhuB+6I5XXoN+h+isGGgvSczdYTO6GeRgekF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 08:06:45PM -0500, Chris Down wrote:
> Hi Boris,
> 
> Borislav Petkov writes:
> >Please stop spamming!
> 
> Fair enough, sorry about that. v4 only changed one line in patch 1 after
> Oleg's review, and I should have held it back until v3 had been out for
> a week instead of resending two days later.
> 
> I'll leave v4 alone now and won't send anything else for this series
> until it has had at least a week of review.

Thanks!

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

