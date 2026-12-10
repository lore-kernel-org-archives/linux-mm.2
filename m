Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1EF92606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 18:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOv7nX3t
Received: by kanga.kvack.org (Postfix)
	id 3ED736B073D; Thu, 10 Dec 2026 13:40:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 39DF16B092A; Thu, 10 Dec 2026 13:40:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 28CFE6B092B; Thu, 10 Dec 2026 13:40:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9C0656B073D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:40:12 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9EAAA1207E4
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:40:11 +0000 (UTC)
X-FDA: 85528938222.19.B333CF8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id D7E86C0019
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:40:09 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NOv7nX3t;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796928010;
	b=nNM1eHLpKxqFkhRAhrYU1sNJ1pzxvMISIlC98fJeHrcvwIOPNr6OHYQI4cPy1pqYGbPECw
	HbuL8GvA/luf1biZjSb7FgE+P3bjl4goFtJj9Mtl9wWPD7lmocnPwa+EkW96YLMxhz4ozD
	lAJ3x5SkMcrouAuCI8zEZmUhxe5q0XA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796928010;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cVBp+9QY5TydhvyQsDSbPcnZ7QAcNc6Mka1JrFnEykk=;
	b=aO2kTQ1RWfbezm+bz8xTaRgio0EYtmlujMGn4X2qfppv+j2bD8vrleW9MpWmML2ZfdIXcF
	UyB+bgOP1hBPvT9dfMRF3LkewUWn0w2Bo6BIB0Uyiy5ObqEiqbdySjLtOiwncfizQGvagr
	0Nn3eBv1QazUb9oYNH/MK0THmyDHqb8=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NOv7nX3t;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E37EB44450;
	Thu, 10 Dec 2026 18:40:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09E6C1F0092B;
	Thu, 10 Dec 2026 18:39:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928008;
	bh=cVBp+9QY5TydhvyQsDSbPcnZ7QAcNc6Mka1JrFnEykk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NOv7nX3tJhDgzR8BF5jPD0aMKoCRgrkRHRBC08bXtuujEr6xmhU5O3KoWwNhasJwc
	 5JvdHI7DO0DysF0A8ja12ReodzYU6DprsU6PsKdHHyR2QjDxFoKNReTtosGAEMiTOu
	 /+o/GLARgPWCUfH5GnCeWSfcML5340C3+EVmSKdEDPuh7bieEd+tOgNff5iGg1wisH
	 Rkju6s7GL8koEy+25x2AAoPjoMDC7u7A7adojXZHlLTLYIDqz8n5ejUD7qDWDxSQ+j
	 27YLdkH5eqk0/MzEFjhbhJKxAQv6sVsj1F7QU1tYVjch7c6YR9boYUbp376OQnhHN8
	 Ju8j+hRgttR6A==
Date: Thu, 10 Dec 2026 18:39:47 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>, 
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Jiri Olsa <jolsa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, 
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
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <axrwVvcMM0ROzTFG@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 1espwo46bnnux3byxym5eky8hmukxzo8
X-Rspamd-Queue-Id: D7E86C0019
X-HE-Tag: 1796928009-457088
X-HE-Meta: U2FsdGVkX1+sSuPDfvC/N2u81BsTXqCuxx+8aBTm+WG2gGde/dOtAtV0Gvg6sEFXqQLY6T07KnKa/Q1fRsRrE5YUlBMSaz6WLpXpM4nwzMQspappZrA4RLpOK7pw+nT85G+nvzM20Nmu0JNI0NoGmqoo2dmgZMHx4XcyRgjtFkjCf8o+IwAzmAEOcr/Oj+6qMQafDviLpNm2x2iufns/t+GMlnii4nc/0+isCJQH8zhedE9TA+2BfrUDSifwNxwlmJ1ekC3HeY3vvK+yYaFwzSxm5a7O4fDNO/lqUmYdBx4GWYnbDgZAjKaN2XlSLFocmvX443Kx+xDeKyVCn5u8Jb76m+87XDhTKDL+inxL7s4bsYgUIcOdhmufgSoJlwy9w0/xYuOhFdKNGkOXwB/A56VbjITOgxgTArABg2EfucIWOWqliRgeaDKLOCGTcM/S4NHHdBOEUSMRuy0HkelcuEfxQsrhRGkspdi8aj0qMPHZMjGJTQxLA6UZYRjTvZKTxSr/BPDV/lkN8yugtyGczU+tDw3WjAF/lqmY+XynP4XaVPEikTGcRN/BOl5dlFIZT3LnlORn5Wmms5kgdqUMGxog1lzHLNRbORtSgfpSUu8oWXTj5RyOHx3QjxeGrBd38EHvKe4UoZ6TSstWAB9RlBMZ0nAb8mZVyCg4o3EJqZBgkw72F2aHbF+0UIsmmDDdygRe7pAZpEmYoecr9n4WERkgdVIWI4eVar/R1LIlVMrVbrfN0orEurVaTvdU9MdTbx72AIQwvr/DOGWS8qHQxyy7zGw+fKwdAKZ42SOpdRZCPdJW1PXULGEUqEtQHANkXVjlJzU+Duy7LoDxMTBwYUuLXOkFBbc41iK0533HBVnkR/3bo9+m3ONjfk3T9sxABE3J9ugi/nKdabOzQXSdiYQIl+hS8kYRv6hmUcn8GWVuF2xrQcJhvgFDEjjnyF/JhI1tx33j8wXqQ1sPmSL
 /3mycvkd
 sNlloRo2OHs9lJ1BE5eC9PUf5JT7cz6aO/GGo48plVbfrfcD8T8XXkkCoEMK2Z7+UfzzjQMWuPRPyJQamvTvu6BzypdL98KNZU7IHgdRq8hNKar9yq7Q6fRVqqScZ2lEL6Q9ehzXMyItX/tx9v6JVFyeonq8hoGwVqUzBNPKn7m8ZGrgq5cNqV/y23dImA7X/me/mn44+HtEzoHizJbZQBWzBM/X/u9j/xzQqjDYSIlclHnZbPcMJCDAPFse1Dxgn0+V1Jtb1563G4WRANY/MmYsYGaY/SFz5bL8VKU+za0kDuNROEtJ9uQgqHTMy3rbkzw5hXcp0+zrhGpv3TApDOnv0vdxGNv81koMzcTta3sxn90BaWIaTA8TeLQz/Xjv55pxrjz+tBQ+7FNqqVUs+5g8rtigPBAUYPzk5htrPeH4v+KlQLnUVdlp5Ap4kc5jqhYjOzq6HrmTzFaZaKgwfoA+H41q9jrcKHEGuIUMMd8G2Tt/t7ZGoDWxxAw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:32:54PM -0500, Chris Down wrote:
> If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> trampoline it has just created. The next patch seals all special
> mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> uprobe trampolines, and then this do_munmap() would fail with -EPERM
> and warn a second time.
>
> Nothing is really leaked if the trampoline stays mapped, since

Really? The commit that established the WARN_ON_ONCE() is commit 07c308eb2bcf
("uprobes/x86: Do not leak trampoline vma mapping on optimization failure")
whose whole raison d'etre was to eliminate a leak.

And this seems contradictory to the documented requirement of mseal sysmap (even
though it's already incorrect in practice) that you're not allowed to remap or
unmap special mappings over their lifetime, but here you now are in fact doing
that and just hiding the error?

That seems broken?

> get_uprobe_trampoline() reuses any existing trampoline which is in
> reach of the probe. The failed optimisation has already warned as
> well, so let's just drop the warning on do_munmap().

But the warning is now a direct product of this not being sealed?

This feels like a lazy fix - honestly I think the series must actually establish
the invariant that mseal sysmaps was supposed to have, i.e. figure out a way not
to unmap if you really want something sealed, or if it's sensible to unmap, then
don't seal.

>
> Reviewed-by: Jeff Xu <jeffxu@google.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  arch/x86/kernel/uprobes.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
> index fc07bcd0f462..f3e99ec2c635 100644
> --- a/arch/x86/kernel/uprobes.c
> +++ b/arch/x86/kernel/uprobes.c
> @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
>  		return PTR_ERR(tramp);
>  	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
>  	if (WARN_ON_ONCE(ret) && new_mapping)
> -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
>  	return ret;
>  }
>
> --
> 2.56.1
>

--
Cheers, Lorenzo

