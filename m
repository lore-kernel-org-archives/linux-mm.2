Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 386FC606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 12:36:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ccmK4hPQ
Received: by kanga.kvack.org (Postfix)
	id 620576B0635; Wed,  2 Dec 2026 07:36:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D0EE6B0637; Wed,  2 Dec 2026 07:36:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4EC446B0638; Wed,  2 Dec 2026 07:36:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2692F6B0635
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:36:03 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5F82E402E8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:36:02 +0000 (UTC)
X-FDA: 85498990164.30.27381DA
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	by imf08.hostedemail.com (Postfix) with ESMTP id 786A616000A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:36:00 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ccmK4hPQ;
	spf=pass (imf08.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796214960;
	b=Dj0BL6wcBVxB1u93S3oqiVJMj9+0futyBKfuTXkP3sqDc/zysp8q3PDfUVcOBMG1jq5rYT
	0CM8bl56pc9p2Kutya6Cfg0L+Kh+mO3O+h1vXQ0Jo16/jh9Py//wOQhru2ZEUaDfD9md62
	M1+eWRv0jAdh2DeWi3RXfdRQLg99qXQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796214960;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JAAoCnj6KCiCYMUVzdJWn/PsJOwNM2Gu0Bh9e0423/c=;
	b=Dkha96NjZ4ytBZhDAy2k82iaba3Ib/DoNXIwy0vtffxPZCZ9YqH9us3S6C+dy8OAAmzf/X
	NuHFm5X8MuEHMcwmFGIAYRFsjkZtEzsMwlUFo61N3RyEMn7Y7Q59n4bFE4yXYVU3CLWDqS
	IXRocgd6AgsA3StMrSEyDgXHey3MU9k=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ccmK4hPQ;
	spf=pass (imf08.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so104394825e9.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 04:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796214959; x=1796819759; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JAAoCnj6KCiCYMUVzdJWn/PsJOwNM2Gu0Bh9e0423/c=;
        b=ccmK4hPQtsgudUWj6dWethpT3vTysuZfidIg6Mwl5jtt6iq3+t7R6wyVzrTJkIrZS4
         qBb8vNGFqGJ6Lw4kK8yQ9A2YjvG/ctN9cTOeLbWHlVsSgrHkjLGpiWbMdDyADr0rtew3
         H9aHZJfBA3HmCnDRhJ1LEbxUm+zB1cWhZyEpErQieg2+r28mP6fwZhDqOLHUJSKAUidJ
         RSXHXwPD6aphSL8bjPpDCYP09m1f7cgJEwM7O9gdQbWc99V13hB1yhK/NztbC7OXE1jS
         2v4ntLY0TqouTfMmCF+cw7sEFYBx1u+o4mNvE2zz2l6kSoW83yWf5s/zJ8wTH+FKvLUs
         m93Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214959; x=1796819759;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JAAoCnj6KCiCYMUVzdJWn/PsJOwNM2Gu0Bh9e0423/c=;
        b=z3kTFK/jHerGL32fyOVGwUOyWXzjQPGvN+bRPT8b/XHbnlv3u9DaVSakP+wQy4CSSf
         LHK4Xr3YcU8AMogj/ZutDCJBNCAz1442Q3/Sy8rri1azEgivF7idiphtruFopsEIP9jM
         vYG8oUiNA+RgfqqNHinVD/pN0dofgUwCxhhAc746W1VIXdfH/ZNZ2L/ToTFJwQ7I1btl
         e6dvuEwOMAFxgqMVZdgKl/4PvT5BhcHIaXTT3RKvUl9ay8PlqnR6jAhsVFBCyQjkwis4
         FGCIMW1U1BSCLWPnt6b4gnDbvLUGU28U29TbaLpuzP0hW4KMgAl0zfy+/kPbbqR6OCuL
         /VIw==
X-Forwarded-Encrypted: i=1; AL+hErE6iMiOJyVxS5PLGQ9QyEBEGh9U892NGP2fNII3/8/p7rn3lrfnYn+Kp6Fm5wBrWhI7zfeitmOBag==@kvack.org
X-Gm-Message-State: APuU4Z+UNMjopNgO2WjEXIgXUuL8dXzn+V5xgM2y6mpZ2BbiQm9jUu9E
	xqxaXvstOldgvl3ivlD4ISjYKROBuLcbjtRuaNurL4lfdV1/dSEdCZyS
X-Gm-Gg: AZFdTZcfUkhbVOj2Wj96qR6W5Mr2+3+Vq8lIItgYP7Yibf6LH2vOoCSa6bzshXT73Tx
	CPORHCr6JvPLVrZDQAAYBFrnVOIPzJeR3F+VtRHAHxjLOXNwsVqvBWAfe2e9QY+Q110N3udt+SE
	LOf4Mpc5patmBpZvegiKCSsVADWpdqnx/YZuFcPJ+RVy4E8TgSYsBWOt/NH386KUQJvZ0FpfunB
	yjhK87jcxIrSizDNApN0NIGJTEEUkbN7M5KKRmMWDimh8rxjJQpj0u4Rq3jC8iRAZ1O08fs1jyf
	Wcw9x5W+mq2vBzZelMwFNdxQwZQbHEf4hE3sl+ezZuJVoe1UXHsbU6oIC5Ko61ls5x4zs2P7sXD
	QvNCaJhZZ+YCOZiR8NKIes8Eq9nzSRmgs3500VPpE2oA3BWmivWaTlAmcVzAG2TFcrojwB7WIzE
	Ido3yT0pW2bO4iWLEbbOupfMwySCUWNtx/om30moMCWPrvMYt0f7vJFHDpWjhN3y7r5q67dzSdA
	o/8EpR76vL236ltAPKt/4L+ha4tDFz+s5BhlBufg8FnTNthRFFXoYnuXWL4EAVS7PA1wJvCot/X
	ffZrzxYRogkNySPA84gjIsuoFg0+GtSXbE7/1tz45R4S+jdm3b5HLAjxTgi6UD0b
X-Received: by 2002:a05:600d:6512:20b0:4bb:be79:27 with SMTP id 5b1f17b1804b1-4bbbe79013bmr188265085e9.29.1796214958765;
        Wed, 02 Dec 2026 04:35:58 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm1023496995e9.12.2026.12.02.04.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:35:58 -0800 (PST)
Date: Wed, 2 Dec 2026 12:35:52 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, David
 Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo
 Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>, Chris
 Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen
 <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, Matt Bobrowski
 <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user
 accesses without an mm
Message-ID: <20261202123552.32c99eef@pumpkin>
In-Reply-To: <20261202023920.595207-12-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-12-jthoughton@google.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 786A616000A
X-Stat-Signature: ozktwky88iuuifdcpxct4z8xnz4mrrzq
X-Rspam-User:
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796214960-646069
X-HE-Meta: U2FsdGVkX1+WVhIkZLZigL2bw7jqMWgIX/4v1iuXLcMUovpAEE8o/oX60qDj23E/dyroV3cLWqY8Y0oOnj0Vl0nHUYW7yf/QI6l7eMkNZOkbSFi8VfhyUXX++NKaJY20Vmx0Arv8enGvTeMSuCMHDWR3+JtqlsBQgrG5RKv4v6O+1GA1gBwMBc5nc9mg99/kn3zGWkrhuq41uQ+v0pz+KoMsk7WCVkSMGFGj3tHsgPZEERR3xiP5O6yCjJHs/2aaCOUaOk3fe3xoAwTHu+2ZzjTzxiK8GzvaJdRGVi/K82HOaM+4nRaoKlxtB2vGpIO4eL8OYiBRmzW3xZFqf3IVp0ywMy4CBxGnNBgMj8xB2QNFDJdhVS+gbZ2T/oO3pY0MUYBMUvz6PUNb7gBJ5HQmoeN/1+z9TwwlrEYV3r/shmGVh9/fcilHFZqgcv0uku4iEu5EzD0Z9CLQ2KimmRdZu/JXBJdxzhcKxzaVIe+quGbwTXWWTVjm977SKoSqKVHrzldQpdDaI3iCLN/I9CuuWm+tzIVBcRbEZMsexb/piZVTboH1zCcnJTpKX516ZMX2GS9iZ03PqddjkcvP1v3DlXxrkXcEf3Ktf2FHjwGYTf0k9m++iqxCZAuaiFt0gM1K/8NZgNPHC/JyH7sXD3fVeIQ3W51fqLTGWvDlkm4woLjCuFd3ACKzmmzDcWf1ekV7FzhSUL5MaZII+mex/S92sa4XP20icJ/19vefMuxXc9l1jgBDirhSJH4na7KB+A70cTK5jZ0O36TvbVMT5ONXHomlgwZFXeHGFJ3wMFr9FQEgZVlf1XbDAhiIx50HorJqLJwG2IBA3AY0we53bm9FU5+WUQpWfiGkBIgMb7kNuYw1Ou5QsOGvchvHNAXNwP9SXTrz1Pst4WzPjjbRR9/S7VOAkyUtUpuq+ixkT4ZrLGT7nvJpxDXqUj2IDKCMIZhJ2b4ukwhJZPMdsu9vX0Y
 d7hSQw33
 mQb7jnwklUXPCH7vObMFDYsxaN1TQ1gqU2agegniR+3VP5SMZUTNaEehp1XvlMb6TJBW+Lq/vyPjTUGpCjGqSi8wNTbyeKr8Cp11XB12mZHKeqwH0doXM1+WEx1VgAR9QMLINDxZLLGgUGyZDD1uV700/Wz9fnL0Y1QAboOqvT0Yn9Ub3CWYmBw6UeXy47YdpLwGlELYLB6vvUEJY13kmv7IQPS5oE7ibRWpQ46o2RschmR1Yf9BnDjV66yczdVEhUrzUX2oeEPYB2a9DyveCZq7fIOdL/8C6Bzgj2uswtoLHLokXHbHTYn28Ny0vbtjImuJQqeIrZN9tqlWVR9GnZTkqPjz7my9qIbBHGPp+bVDKPzWuxB5TeixJn2C92i7SRFknaQYXoAvvDGIw4pK725vZKThAgpwTOFv7zmuDbQKC2G7VOX6HTTT+pGeLRi5T/CGL1H82MaTcaZxsgILZ1oRpjm8rtLMBKMVcF7VcK456qTrjfi0XwJyUfLEIoGPqPxcS1LIYZ92OfHO9Gdnqa5G0MTvci17tfpIW8v9OALx1ZTRkeW6KRoVsXqRiaNJwRDoDaGdDeF9+jpRdATPZBUf7lidRN44TsM96cJrpCM8BJQQY44HvQ/DemDPCAGQrxI2qX+SR/i/cx6oCXj/QaWvaSJgdG5tiFjkz2i00v4ydjZA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  2 Dec 2026 02:39:18 +0000
James Houghton <jthoughton@google.com> wrote:

> With masked user access (x86-64 and powerpc), mask_user_address() and
> masked_user_*_access_begin() take the place of access_ok(), so the
> NULL current->mm check that the previous patch added to access_ok()
> doesn't cover these paths.

Ugg...
This adds a conditional branch to hot code paths that are pretty much
carefully arranged to not contain one.

The WARN_ON_ONCE() also add inline bloat (more so on some architectures
than others).
(The same is true for the previous patch.)

Adding tests to the unusual call paths is one thing, but not to the
normal paths which always run in the context of a system call for a
normal user process.

David

> 
> Check for a NULL current->mm explicitly in their callers, and fail
> without attempting the access if there is none:
> 
>  - _inline_copy_from_user(), i.e. copy_from_user().
>  - The generic copy_from_user_inatomic_nontemporal().
>  - copy_from_user_iter(), used by the user-backed iov_iters.
>  - strncpy_from_user() and strnlen_user().
>  - __scoped_user_access_begin(), i.e. scoped_user_*_access() and
>    get_user_inline()/put_user_inline().
>  - x86's copy_from_user_inatomic_nontemporal() and
>    copy_user_flushcache().
>  - powerpc's futex operations and copy_from_user_flushcache().
> 
> These are all the callers of the masking helpers. In the generic
> paths, the check is only needed when masking is used, as the other
> branch calls access_ok().
> 
> Signed-off-by: James Houghton <jthoughton@google.com>
> ---
>  arch/powerpc/include/asm/futex.h  |  4 ++++
>  arch/powerpc/lib/pmem.c           |  2 ++
>  arch/x86/include/asm/uaccess_64.h |  2 ++
>  arch/x86/lib/usercopy_64.c        |  2 ++
>  include/linux/uaccess.h           | 16 ++++++++++++----
>  lib/iov_iter.c                    |  3 +++
>  lib/strncpy_from_user.c           |  3 +++
>  lib/strnlen_user.c                |  3 +++
>  8 files changed, 31 insertions(+), 4 deletions(-)
> 
> diff --git a/arch/powerpc/include/asm/futex.h b/arch/powerpc/include/asm/futex.h
> index 8cf3b2e97e17..412e74006328 100644
> --- a/arch/powerpc/include/asm/futex.h
> +++ b/arch/powerpc/include/asm/futex.h
> @@ -33,6 +33,8 @@ static inline int arch_futex_atomic_op_inuser(int op, int oparg, int *oval,
>  {
>  	int oldval = 0, ret;
>  
> +	if (uaccess_without_mm())
> +		return -EFAULT;
>  	uaddr = masked_user_access_begin(uaddr);
>  
>  	switch (op) {
> @@ -68,6 +70,8 @@ futex_atomic_cmpxchg_inatomic(u32 *uval, u32 __user *uaddr,
>  	int ret = 0;
>  	u32 prev;
>  
> +	if (uaccess_without_mm())
> +		return -EFAULT;
>  	uaddr = masked_user_access_begin(uaddr);
>  
>          __asm__ __volatile__ (
> diff --git a/arch/powerpc/lib/pmem.c b/arch/powerpc/lib/pmem.c
> index 0f0f2d851ac6..9a20f12629c0 100644
> --- a/arch/powerpc/lib/pmem.c
> +++ b/arch/powerpc/lib/pmem.c
> @@ -71,6 +71,8 @@ size_t copy_from_user_flushcache(void *dest, const void __user *src,
>  {
>  	unsigned long not_copied, start = (unsigned long) dest;
>  
> +	if (uaccess_without_mm())
> +		return size;
>  	src = mask_user_address(src);
>  	not_copied = __copy_from_user(dest, src, size);
>  	clean_pmem_range(start, start + size);
> diff --git a/arch/x86/include/asm/uaccess_64.h b/arch/x86/include/asm/uaccess_64.h
> index 5ef55e67f112..9be404c080a5 100644
> --- a/arch/x86/include/asm/uaccess_64.h
> +++ b/arch/x86/include/asm/uaccess_64.h
> @@ -158,6 +158,8 @@ copy_from_user_inatomic_nontemporal(void *dst, const void __user *src,
>  {
>  	long ret;
>  	kasan_check_write(dst, size);
> +	if (uaccess_without_mm())
> +		return size;
>  	src = mask_user_address(src);
>  	stac();
>  	ret = copy_to_nontemporal(dst, (__force const void *)src, size);
> diff --git a/arch/x86/lib/usercopy_64.c b/arch/x86/lib/usercopy_64.c
> index c47d8cd0e243..df845d00d774 100644
> --- a/arch/x86/lib/usercopy_64.c
> +++ b/arch/x86/lib/usercopy_64.c
> @@ -48,6 +48,8 @@ size_t copy_user_flushcache(void *dst, const void __user *src, size_t size)
>  	unsigned long flushed, dest = (unsigned long) dst;
>  	unsigned long rc;
>  
> +	if (uaccess_without_mm())
> +		return size;
>  	src = masked_user_access_begin(src);
>  	rc = copy_to_nontemporal(dst, (__force const void *)src, size);
>  	user_access_end();
> diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
> index 6801afaabbc7..ff7132cdda65 100644
> --- a/include/linux/uaccess.h
> +++ b/include/linux/uaccess.h
> @@ -170,9 +170,12 @@ _inline_copy_from_user(void *to, const void __user *from, unsigned long n)
>  	might_fault();
>  	if (should_fail_usercopy())
>  		goto fail;
> -	if (can_do_masked_user_access())
> +	if (can_do_masked_user_access()) {
> +		/* Masking doesn't go through access_ok(), so check here. */
> +		if (uaccess_without_mm())
> +			goto fail;
>  		from = mask_user_address(from);
> -	else {
> +	} else {
>  		if (!access_ok(from, n))
>  			goto fail;
>  		/*
> @@ -331,11 +334,14 @@ static inline __must_check unsigned long
>  copy_from_user_inatomic_nontemporal(void *to, const void __user *from,
>  				  unsigned long n)
>  {
> -	if (can_do_masked_user_access())
> +	if (can_do_masked_user_access()) {
> +		if (uaccess_without_mm())
> +			return n;
>  		from = mask_user_address(from);
> -	else
> +	} else {
>  		if (!access_ok(from, n))
>  			return n;
> +	}
>  	return __copy_from_user_inatomic(to, from, n);
>  }
>  
> @@ -751,6 +757,8 @@ static __always_inline void __scoped_user_rw_access_end(const void *p)
>  	typeof(uptr) __retptr;						\
>  									\
>  	if (can_do_masked_user_access()) {				\
> +		if (uaccess_without_mm())				\
> +			goto elbl;					\
>  		__retptr = masked_user_##mode##_access_begin(uptr);	\
>  	} else {							\
>  		__retptr = uptr;					\
> diff --git a/lib/iov_iter.c b/lib/iov_iter.c
> index af005ef5cb82..0bce317e2961 100644
> --- a/lib/iov_iter.c
> +++ b/lib/iov_iter.c
> @@ -50,6 +50,9 @@ size_t copy_from_user_iter(void __user *iter_from, size_t progress,
>  	if (should_fail_usercopy())
>  		return len;
>  	if (can_do_masked_user_access()) {
> +		/* Masking doesn't go through access_ok(), so check here. */
> +		if (uaccess_without_mm())
> +			return res;
>  		iter_from = mask_user_address(iter_from);
>  	} else {
>  		if (!access_ok(iter_from, len))
> diff --git a/lib/strncpy_from_user.c b/lib/strncpy_from_user.c
> index 5bb752ff7c61..ee8cbd21b3f5 100644
> --- a/lib/strncpy_from_user.c
> +++ b/lib/strncpy_from_user.c
> @@ -126,6 +126,9 @@ long strncpy_from_user(char *dst, const char __user *src, long count)
>  	if (can_do_masked_user_access()) {
>  		long retval;
>  
> +		/* Masking doesn't go through access_ok(), so check here. */
> +		if (uaccess_without_mm())
> +			return -EFAULT;
>  		src = masked_user_read_access_begin(src);
>  		retval = do_strncpy_from_user(dst, src, count, count);
>  		user_read_access_end();
> diff --git a/lib/strnlen_user.c b/lib/strnlen_user.c
> index 4a6574b67f82..7eebac5a4134 100644
> --- a/lib/strnlen_user.c
> +++ b/lib/strnlen_user.c
> @@ -99,6 +99,9 @@ long strnlen_user(const char __user *str, long count)
>  	if (can_do_masked_user_access()) {
>  		long retval;
>  
> +		/* Masking doesn't go through access_ok(), so check here. */
> +		if (uaccess_without_mm())
> +			return 0;
>  		str = masked_user_read_access_begin(str);
>  		retval = do_strnlen_user(str, count, count);
>  		user_read_access_end();


