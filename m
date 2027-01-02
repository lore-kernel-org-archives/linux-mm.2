Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AAE72606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 11:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfZxBFDD
Received: by kanga.kvack.org (Postfix)
	id 4EE2F6B00EF; Sat,  2 Jan 2027 06:05:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49F526B05B1; Sat,  2 Jan 2027 06:05:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3DFDD6B05B2; Sat,  2 Jan 2027 06:05:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BF9516B00EF
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 06:05:26 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2231240568
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:05:26 +0000 (UTC)
X-FDA: 85611254652.11.2A05A80
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 794FDC0007
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:05:24 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HfZxBFDD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798887924;
	b=ARfVF3MMM4cbFIdn5+ZjSmLcYhNPIuHEZsGs3VsIrf5FNq4muEqvWIPcLeDK8jxK3g/gS2
	a3rUtyuW2nbKZgUDfVceLNnrRiIJCcidJ/ERUgi0z1p3jUxxCHSHJtXtQFohV8zoZus+4a
	GHOSvEydKeDkvQyyW8JkE4/1Iab7uSM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798887924;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IVgxrrY6Sf7X2MweBD/rO6WAPsfkTjMzbEgEr4/Bjv0=;
	b=lV1Z6535IplQ9I+7CVSSTtFdNF9hMN6xuzu0QVVD7bjOS/tB1Cbyd/Q8qYJZG/lCfCbxU4
	c7QmLvi2ypQz20TUr9S+KeiADqPC89axjLGMgh1+1mN9twxOStWphsaeF3+aoK0TwvYJ80
	FlgOl0gXB8JD95lr4poHtcHtJGbXqHk=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HfZxBFDD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B2DD3605E7;
	Sat,  2 Jan 2027 11:05:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 107861F000C4;
	Sat,  2 Jan 2027 11:05:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798887923;
	bh=IVgxrrY6Sf7X2MweBD/rO6WAPsfkTjMzbEgEr4/Bjv0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HfZxBFDDLLfTOSTbJoJOgd23I4xf+mqfRKglUeHrw3rV198yg/mSp6HMcM2cNrJzX
	 2ooZCmZYhXxUpC8wohnMQgsxt74EjImSn7MO1OdJan8YCpVqb7Ibf5EQbqRUDiivBk
	 Rd1vLMvwY/8ubBd0DfMo11WSSQpL7LL6LfwiLlFVkFx49dJJE9WatebC0irzPw1/By
	 +xZpWn5BNiiJi+dCbar23kE0IxWHGxxyTFp4lEimRRJHjfpG6kxBMjdYNDQUENOX9p
	 5SwWyHvIiS3i4VRg+9qeYIm2CNsFXZw+Rer4n7Uj12k71YYuE7qjGlVWtqOoEtdUU1
	 8xULmD3jsTgqg==
Message-ID: <sashiko-outbox-295342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: let stack randomization follow vm.mmap_rnd_bits
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ahmed Mohamed Sabri" <ahmedsabri85@gmail.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>
Cc: "Mark Rutland" <mark.rutland@arm.com>, "Kees Cook" <kees@kernel.org>, "Anshuman
 Khandual" <anshuman.khandual@arm.com>, "David Hildenbrand" <david@kernel.org>, "Liam
 R . Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Daniel Micay" <danielmicay@gmail.com>, linux-mm@kvack.org
In-Reply-To: <20270101110511.2901389-1-ahmedsabri85@gmail.com>
References: <20270101110511.2901389-1-ahmedsabri85@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 11:05:21 +0000
X-Stat-Signature: ssyznbnpjgsdghp1f8g8z14i8381wdja
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 794FDC0007
X-HE-Tag: 1798887924-601337
X-HE-Meta: U2FsdGVkX1+VBSlruuY92FgfnEtr4OvvdCRWOx1EnReATxnd/4pgIvQ7JQWCeLqwOmAjFdHX7vwj+Qla5jHiPma7VXcRCyO1kxN32VTyHmE9LaGZrGDBX0Bkg3e2yxey28kjmpyZz5jfmuEjxgjW1gm/9bh4eucDZcjrSP//uWejY/7RQSfKF4RQgGznqBkcQz0IZHvemuLT6e/nAqA5pHh+0nuQTsAYQ9a+fN+enqqSlHP1FDJ8ZwnEqck9z0oDMSWIDfEi/t/wqYnZYVVdL9jWVisi8TfAxscOxZqQN6xUL/rHe01hUlQ5cjh/t+4tZeU5FfPLZY1F7lvcyRnsuB4nqQ5/SINyMRT0KdWbU5ydYXPKxWPP0PIqkPuO6mhWEEtXN2crYC94m8mrI8Y7/mqN/ao64TMOi5OpTUD8JEe2Pi8OA6oGAuL1fZpSPumpB1SZhJXSeEhmhzSS6SIrCCktnFdAZjMwDx1/50OSJms1z+y8Pi7TxikMBtt4pJuFgDfSyGiTdQv6pXx+yADHaImV9L2DgZ0yCvWg/aJhujjqiNzgxMH4TitlLPBtz3WzZSpdyLH/sLn7O4ww/InkFbKn4BrAfnkvqiN+W7hIsqS92ApErSOWCl19H1l8/DavDnLj7zmtwwsX4fRlKHnp0GXIGlrpXn9D7WiVkAL9KDn6vBwZaN9slH9ZE2KXTjvWGVTIALwB9DNtU/+WHQ5+DbgT0wxeibfSx3tBRThiQpil26aAEQ4PNpb0R+Qu81gaLsn4CnF9o92Ma4ZZHTy1Cg9cD8yWIOrPNIibAZ/zue7WMRL0qCQJtkGYlcT4rfmgPxrCfhNnAHzd4Zbz+vd3vM0cDmJ7sGHtaniAl5TnN+er6QD/2JITriqn+e7FcNdaY+M2zXCD70N8wS+oRhNDJrtRwRsZhAT4yuZhcdBQwfk2ozhtXul8IGg2/ZTG47Px/1bZqqMf2eyWRCibuqg
 raBXyjUc
 gxPTmbrbx++VnSDmyYb4oXAqHBmDEK26cPOSwUQ4Gc0E37kLrHs4iID/jTIOE0aYbPoZflQWfYgDDp64zklTFeV6AFo2FN+2aPx5etVl0/are/NpPjFNxWzHdTr1PBm32vmESayFuagqwJRDgbyzoWyS+oq155Doq2CzNoUOtYXbx0oWH+6TVJ9va1+vM7v70hJtscToV/AWZJRz6GJUdqiBmJ0uAx3HcNSMM0RMyH12+zIo56lGAU9c3ilYPHw5+0bOA8QgGZ2heTNBpVP7yp9McpowdU41Mb9fA3AFQ2daZEKVVGkVJdQJ0dbSVVut6Zp4665sjBB1x2om4OW8DgHqVR+8/wCeI7q9nWbXqP92pmUyhdbL05ZQlbX2nfJJs9IG1M3Iwp3+qtIGK0DaP3jkSFB5ywoYOHZ29noYPoPJcZDoHmwDxg7fQW1ozfVFvzZEbFuoGwETqnV7tyMxiyNsXn/PsvpbehUcdt1Qt8vk9LN2Cx+hCYhkITVpf502bm03iKcIenGs9Yd2hiAaVALf3zHLz1L2Lx37soV/PMIMZmWlKee6i6jbEuCawbH2/+jv0h4DaCJmdKIdCTuujGRInKNpPemlb9OJZAZWE83cpnzTiih6xIAi2SZHC+o6FkC2XMqYhpphIAulM5JE1SJj4/UNtgbpiiViNXefDYFPiE6s0nUPk0/rpQ7o+GaS3St1hTLfYXkJuH6UvZaTyknKmFwtmwRhfUmnLPtsWTBF/OeZVlCHHzAG8vQn5eKWica7ovLWOLyN8XOJiTsZB/rH4xmuA972DKL/ZXfZv39G2+Ir+ws37ZXek/YxwiTwLMmmRWQa4TI4XImbcXADpmps8SoVFtgzByMtqxPW4Rd5hNwk86P5BxR/TfEn1sbw6OgBSaU1PsNsOaIip18DAREfLFxv+EVNnItAWB4Q4jqV/4Dk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: TOCTOU race on mmap_rnd_bits between mmap_base() and
  stack setup
- [Low] arm64: unmarked read of mmap_rnd_bits in STACK_RND_BITS min()
  macro
--

commit 0c2eece9c297f992952dc90101c5bffed3342bc3
Author: Ahmed Mohamed Sabri <ahmedsabri85@gmail.com>

arm64: let stack randomization follow vm.mmap_rnd_bits

This commit changes arm64 STACK_RND_MASK for native tasks to follow
vm.mmap_rnd_bits, capped two bits below mmap_rnd_bits_max, instead of a
fixed 1GB range, and documents the behavior in vm.rst.

Link: https://github.com/KSPP/linux/issues/279

> diff --git a/arch/arm64/include/asm/elf.h b/arch/arm64/include/asm/elf.h
> index 5a0bd3d38b1a7..fe78c38ed9248 100644
> --- a/arch/arm64/include/asm/elf.h
> +++ b/arch/arm64/include/asm/elf.h

[ ... ]

> @@ -178,13 +179,19 @@ struct linux_binprm;
>  extern int arch_setup_additional_pages(struct linux_binprm *bprm,
>  				       int uses_interp);
> =20
> -/* 1GB of VA */
> +/*
> + * Native tasks follow vm.mmap_rnd_bits, whose minimum gives 1GB of VA. =
Stay two
> + * bits below its maximum, so that mmap_base() remains above the highest=
 PIE
> + * load address (except at the maximum with 16K pages and 52-bit VA).
> + */
> +#define STACK_RND_BITS			min(mmap_rnd_bits, mmap_rnd_bits_max - 2)

[Severity: Low]
Should mmap_rnd_bits be read with READ_ONCE() here?

Writes to /proc/sys/vm/mmap_rnd_bits update mmap_rnd_bits locklessly via
WRITE_ONCE() in proc_int_conv(), so this plain load is a data race that
KCSAN will flag.  Because min() expands via __careful_cmp_once() without
volatile semantics, the compiler may also reload mmap_rnd_bits after the
comparison and bypass the mmap_rnd_bits_max - 2 cap.

> +
>  #ifdef CONFIG_COMPAT
>  #define STACK_RND_MASK			(test_thread_flag(TIF_32BIT) ? \
>  						0x7ff >> (PAGE_SHIFT - 12) : \
> -						0x3ffff >> (PAGE_SHIFT - 12))
> +						(1UL << STACK_RND_BITS) - 1)
>  #else
> -#define STACK_RND_MASK			(0x3ffff >> (PAGE_SHIFT - 12))
> +#define STACK_RND_MASK			((1UL << STACK_RND_BITS) - 1)
>  #endif

[Severity: Medium]
Can a concurrent write to vm.mmap_rnd_bits place the new stack below the
region reserved by mmap_base()?

STACK_RND_MASK was previously a compile-time constant, but now depends on
mmap_rnd_bits and is evaluated twice during execve().  Between those two
reads, setup_new_exec() drops exec_update_lock and cred_guard_mutex and
runs exec_mm_put_old(), which can sleep.

CPU0                                  CPU1
load_elf_binary()
  setup_new_exec()
    arch_pick_mmap_layout()
      mmap_base()
        /* reads STACK_RND_MASK (18) */
    exec_mm_put_old()
                                      proc_dointvec_minmax()
                                        proc_int_conv()
                                          WRITE_ONCE(mmap_rnd_bits, 33)
  randomize_stack_top(STACK_TOP)
    /* reads STACK_RND_MASK (31) */   <-- stack below reserved gap

When randomize_stack_top() observes a larger mask than mmap_base() reserved
for, stack_top can land inside the RLIMIT_STACK + stack_guard_gap margin
(so top-down mmaps block stack growth and trigger premature SIGSEGV) or
below mm->mmap_base.  Snapshotting the stack randomization bound once per
execve() would keep the reservation and stack placement consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101110511.2901=
389-1-ahmedsabri85@gmail.com?part=3D1

