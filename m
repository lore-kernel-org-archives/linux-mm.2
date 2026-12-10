Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93ADB606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=fOcV+svE
Received: by kanga.kvack.org (Postfix)
	id 91F6A6B05C2; Wed,  9 Dec 2026 22:07:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F6C76B05C3; Wed,  9 Dec 2026 22:07:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80C996B05C4; Wed,  9 Dec 2026 22:07:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5F4B66B05C2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:07:28 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D60BE120621
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:07:27 +0000 (UTC)
X-FDA: 85526587734.01.09D49EF
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	by imf22.hostedemail.com (Postfix) with ESMTP id E3B50C0009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:07:25 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=fOcV+svE;
	spf=pass (imf22.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de;
	dmarc=pass (policy=none) header.from=alien8.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872046;
	b=BpfQmSTCr1+I5/ZPRLf4o1XIKTiC7tLsBVN9O6hk/f2jHy+wtmjEIfprRg0B1JEp60ic+q
	Z8K0aFVc19egTyNX6bUkzJMsE6cVoaQLxGwjosJpzsi9/yEfqCunx6Tt1FNrJqMROMNauw
	ozV7dX/Pi+D9O+TKQUteuSkd5Aqd3Q0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872046;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jmW8QclylOHNzPMe5j8igmxWcnorXxjGoC9uEoxgWxs=;
	b=SMQaUC47wok0uf9nMaWzPDZCKZ4j42kP6mjjEsNg0L9eTZB9gsxvpUyYWOVshQp0Huu+G0
	3DPahikAZ1eAZM0Z7fhSunzNmPWHcO6Yo0MTFIfwFJNd0D55CPzRCkYz1XOvgCO9es8mIR
	dXBx1jCEs9Gb221yAyzK3JTpAmproto=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=fOcV+svE;
	spf=pass (imf22.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de;
	dmarc=pass (policy=none) header.from=alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 5319940E0284;
	Thu, 10 Dec 2026 03:07:23 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id Xt1QMlhyzgai; Thu, 10 Dec 2026 03:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796872039; bh=jmW8QclylOHNzPMe5j8igmxWcnorXxjGoC9uEoxgWxs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=fOcV+svE00JBF54my4t+jNSrl01Syb5nSUtdvdOW7mhWE+v2sPtGPRn+Hlb9N36ap
	 uJit21QNZJWLxDfQI2GNAH09rZnXV2hvbMIyGZQUvGOdndyHaJA6Z9lbOX5vkgcL/4
	 2oPyDuqu6SPhuYezm/+0Q2a737HgAfiOqzQe4AUrYFmdPFRz+G3wtIW4YG9uadAXUe
	 kml+fQ5lffgChIpLL+rGM0Qr7EAPsojwZIudv5lzrNmFRaBRUiod7n4ageqdPkeHXq
	 JEefoWGxKalmw7HpQD+0pexBGW4qo7LipxbliQZl3GXGuCTm+ZK/kDgO5VeUpTPZLU
	 F3eJCjWNUVeN5vqxm3LAFdJXQKxR5CJIAyibdy4Skp9xuABoJf11BL9aw7cp6CY4kY
	 BXqnUqL3cMmabr3RK/ZNvgNXnflqqbs/E/aMMg4vM99rTs+BwuAHqL0XGwu9ugfO/h
	 hinWFXnFdY9S3rNoFChbgIAf/mrtQEG5TTbvJszAQ1mhgq4eTjoUb1xui2whX8ClEu
	 sXQ0uoxMlvN+6itjyAemmw4Q3QZWNEU6mPPMVt6eZtKnpDHZFudeKpQ81AwpWJ+VnL
	 fSJSimF+dHTPsRfNFyVNDnflgCrfkPEbkbTOf8tYbZgYcMkXrcLwBWbwzLCuTyT6qN
	 BJ7Wge07TYxXNEeR5PA3nqPw=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id A9BE140E0222;
	Thu, 10 Dec 2026 03:06:17 +0000 (UTC)
Date: Wed, 9 Dec 2026 19:06:14 -0800
From: Borislav Petkov <bp@alien8.de>
To: Chris Down <chris@chrisdown.name>
Cc: Steven Rostedt <rostedt@goodmis.org>,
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
Message-ID: <20261210030614.GHaxoXJoH2ETOekCxf@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <axoVBuk0ugHqkcgv@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <axoVBuk0ugHqkcgv@chrisdown.name>
X-Rspam-User:
X-Rspamd-Queue-Id: E3B50C0009
X-Rspamd-Server: rspam03
X-Stat-Signature: da75bretm6p8sm8ju4uw3nhphnt719rr
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796872045-28966
X-HE-Meta: U2FsdGVkX1+9Ij1DG0OIGPNJavhN79XPMwvopQ4nfnnbNQJU7D5lPKUbHxQvpxspWtLsnjk+HAxYlrbK5YstuQy7E4TLPbiJLRGS9NQF/UMb+mQ3uMeld9rrmd4WjyjCYKDcCbPMfaBPDX/rpz8ddFZoj5J9jrqXu0WBCfYQAmlJoxD2/EjMm7eGJ1lkn4+6ODEKRqOse9M/cR0V2EZW3f/PyBiM02WVCMuujV3QFRxnMUFPfaxaf01iEh2vULiPDVw+g50ysbyqCZlY0VY3KVgg+JFlJLcqle5KZuQNpGfZab8IviatoLes778+Npp+cs8PCpy1zFKg3neI9BYWdBHoGZe7TkE1Zb9i4K6QxEAUBQcpP2XLDDzKTZAgSA376EJtL7rfbVSYp3UcxCQxD55bwMTSv1vJuENQuH6tEgra61kFsN3uVhrwbyOEG/9PSTzmjZr9P4+qFmTt9vEhfhssxOQ1cb9MM/a0m1lxrQFy7RQqt1+uIGG9jbfTxrX5bZCY4xYRz2udB30L4CfXPFCNdSEvlMZL3I9NEwT+J8UHmv0x4Aw/nP0/03Q+FeNUEvYOcWECnAy0MMR3k7w6j6+zbLlTBG7MH0JJuCOSPc9Dfq1nFiS/0zEiDTuzhqKGnxITGldPYncCo8jf5xoKfKGYg2/smL9dW6l3TKuSNDh6dAgXzggzCbpoJzdMcnWOlOdWSFGt/ZVQAA3YAgdtRnEa9FlWcp2vqSaitDQprxzDZSUVmahFdIXl+lE3SJ17sJDyxiUBye+38cWn58tkZlW2JA7OSQYXCMYN79N7rw3fuDEki8/g2D/NbJsS+mEUDApNHgsGU3N78l0mGpsANgvDSr3cG+iFLAq6RT9A6ly9AKeh5vQXgX8gR4uycS11jhVHYp8ZqjrH9f1tjt16DjjCJfRNiVjA3qlDrhwKoimgzLq3rJSdhEhVKgZ0jqKie5YSPDn2B3tiNgfFswW
 4sTkBRNr
 hpw937mkazDtcmB54vfKn7TFA0DXJGOwBScnPGxoJ1skGxQYajk0QSI3dfs6pmhdmbzRArLGotzYVdXxYktm9v5Ct4kp0GPmsjsNNbq2tIvXCSBH7BUq1wg3J9lsgeQTTzy2wzszDV/Vmbtw92dwz+SB6QmXGuTs8+aZpFu2NFJ4HL/n9DpxqvbdKLK/gHNMLYhXj2IfU/AW54cjFHVnwkpx9HRigEh0nOaf+VvFm/DaCIFrqSRjqzC2185rEQqXxW1i6hrz82bzPF1q1+uPuSka/So8YyZcQYjd6kYZb5RhUPD1NvDZXGTUmlailDmrTjp5Xd5pjNzOHyfbvspxlMLLLuk1OYV/mBbtI1UuFpbbr4WTO3wVuIzXUJuZWLGd++PMGAd8d/QVavJ91GXdTu/ec5KJjuhxWj2VhpZb85cbl2tjahZ1zyN4f6LUr2poqK4aM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 09:57:10PM -0500, Chris Down wrote:
> Anyway I think I've found my first kata, and it mostly involves sitting on
> my hands for a week and staying away from the send button :-P

Oh, look, someone is sitting on his hands. How about you do some code review?

Just find a patchset on lkml - there's no shortage of them.

Good code review is the rarest thing to get in the community, the most valued
one by maintainers who are drowning in patches and the most unthankful and
most important work at the same time.

But maintainers appreciate it a lot and reviewers learn a lot while doing so.

I wonder why no one wants to do it but they all send patches and constantly
ping when the handful of drowning maintainers will review theirs.

Now imagine if all submitters would review too...

One can dream...

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

