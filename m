Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB0F6606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 13:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4z0+qOh
Received: by kanga.kvack.org (Postfix)
	id E4E046B05BA; Fri,  4 Dec 2026 08:21:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E25D16B05BB; Fri,  4 Dec 2026 08:21:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D16B16B05BD; Fri,  4 Dec 2026 08:21:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9CB056B05BA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:21:41 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E0EBB803D9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:21:40 +0000 (UTC)
X-FDA: 85506362760.06.98122C6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id E9D764000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:21:37 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n4z0+qOh;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796390498;
	b=typ0mKVsH5THZbJcIEdNxpA3Ky3VJ6WVW92uBVtJo/uc7kftUSzZcXYhejKempWG7M6q/J
	XzaIR7Q5sY868Qhr3d8cEimD7FIekDu9c8GME6xmPnqz26jGeutq89zzb1Z8tohjaWe5xg
	LV3+yDheaAmFpl2YPuHXMdI4f2hwttg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796390498;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ToATUWu7W8RIkU/N8GZ81Emod5N3ph56hPT7qPGavvk=;
	b=WVcTbFTPb+lBo6HUuX1GkmZT/8/yXK2UFFAwA+3XKkB+3+MCiNArggz4hwpVwRRmE8H9g8
	N9T+PlEHH3yW1ZDxHxRjb4TWHRxhVyQ6qT1mbUH7UHIavkXm5hdTRP3eEU2CWihOeV3P79
	E0cpWexIz51PBQdXpv9Guggw/YZa+PU=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n4z0+qOh;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 199B541B08;
	Fri,  4 Dec 2026 13:21:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DCB01F00897;
	Fri,  4 Dec 2026 13:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390496;
	bh=ToATUWu7W8RIkU/N8GZ81Emod5N3ph56hPT7qPGavvk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=n4z0+qOhbCz/TwkLYVONUegvldpB2HNY80NTDN0CV6h+Ie5iTGaEPaEbnDm2AoOor
	 +v72mSfEYJCQMxOfhVjtCaNaTtZntIjESa1N4/1Po/5WORR2N5CoJ5GItaAlv5kcTE
	 Lc/61C/wCnU/WQfQmcxoUlBoCCw1JQwM/d6STTkRgORK42z0h29bxS9uc+ceOfkag6
	 UfaeN/4eQvalAnYwke8VYSu7tOFBesPhMpd/VkIT27RbX0zRt2EwMXOyGilNN7IH0f
	 sfsvmY8LOClqD3EqueZm1onJJwjpy8rqfuYoB2FIkXDr0cDa3GstXuwVgzPdBvKzAT
	 Dfy06kiAVrMZw==
Message-ID: <77806d54-d9ff-49bf-a3a9-70ade6687d2b@kernel.org>
Date: Fri, 4 Dec 2026 14:21:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.1.y] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER
 range_init stubs to inline
To: "A. Sverdlin" <alexander.sverdlin@siemens.com>, stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sasha Levin <sashal@kernel.org>, Li Zhe <lizhe.67@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
References: <20261204131908.1140787-1-alexander.sverdlin@siemens.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261204131908.1140787-1-alexander.sverdlin@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E9D764000B
X-Stat-Signature: hjjnjizfu76h18qddg4yexmkm5wfm13n
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796390497-205382
X-HE-Meta: U2FsdGVkX18IkFxbQLIe3SeZrMZTzCUt42Q+47/WPnxa1J+p9XR8H1XuKLtgmIc5vrnxWXE6NjtekcfV00Q+pIQtJNqx13xWZjsvZje5cMZrbvzo5UPxIv/tSx8PRLYY7UTenai9FOfSMaeKWBzNs/e3phbdHtfqq/wIwF9v5P1X6afqBaouCtz0tXVjOJJ/DecDupxrbYJ8V8yQsDhkRlFzalYTZeb1Mx04QCXPcDox8A8cEdkf8b+REw+ISFoOIUvCZLtS8R1SRDZF7D4hpEQqEAyFZmztKzrHmp7iioK+seMp3+PGZKY9LRiCh5kvDNykwPTeV8vN/mvgtwoKigNuupnwON8QG+Fe+n3BrBYoOFEn9j5k0IZqDwnq5ufEByg6/nWwhR0vqZv8tzdw5VpWpq3dx2Xg/KT5N45F7VS5mQnELgp0hQbmycXjeBS9BJ7QkL8nMvA3e4hjBoh7d1Jn+8gjHISy6jjcNgfZvOqNDo9gjamKH3I/OtM4iQ7raU6vcoc36mLvk2Li5Mn7Clr6LiZX/BqpnxKVTLLJmkTNoSmfFSdPw5g+3mGSgrc/MXw4EdJ2jmHuFPYQHg23MyXrh26+twu1YraW3ML783CC1N/QuMlFk36Kxz0B6LNruubJ/ru1cSqMAi6MBFtSf/wK2CiOKfSjjgwHaHylbwu5OsucTgq58CqzqPWfHCACjyeYrIgWMU3+MRDJVXkpoRWTCgbliE5Inn8LPGwa3BKEFPyl7ML4WXfWE7sVzJa8atw7MpP8ZvJ71AFUDwhNAHdX5izBJHoHADaFrZf3PHgP7GAY565CsDqOMpK+bcwwzF/0BZm2AtwhsW5C1weXI5TGAoTtVsNRDHk2Uyn4XSnSlJJEHXq+fo/d07yyATLbzvdaBgVoOvWqtkB26wsXuh4A36jympz8UsxB28y4q3NJGYGrpaZrtRY5M103mpB9hlSXvyJFh9efLJTCIuO
 pfCKZg2a
 Klz8qHVrBk3o1sSC1OnDTnLs42NN9edlyEiRo3kJIxbvEeUnHqhHxoMg1jUGJagGnbPK0qCOsQ9itxV0/oyZ9DRatS9Ngq3H7Ewlc+BGN81lNn3UMJ7FzHtPGK1LAPgpja79TGdeH7L2aZaNNBvs3h51rmzBSGIG0NhofGQC5o+vK5aPpYkjD6IHxWQcNpXriW4NKtPDetMkHRtCGl2hd4oEJdsdKagGEfaZsKBrwVA1qzQRJ9BKCD58B3GYI50hoKQYr5fTUBc7ltj4dDIzzmGrPnNbtx3eI9OSDqXtDBwz8sWCw5wbdAU8mMWgFa7tRNvXkz7sQnMYEGLLk8eRCvubR1SvGP9/rE5jCrr2lWax327jFpcbOacWiahiYTsfHhcs7BB7TOkQHGkw4gMWjjdJX8i3uk9mDBjPS9qbVHqmwnLl19Tv7ylAdpT2BHOkqpCHk9sIZosDh1w1CdlXyLctVBJGJUapZaH6KaC7RMfH6BABP6rjYo4sczZr5k4xnkxXZvyNw07ItsUfdEdFW335D+T3oSzXPbzbpnEqnGX9k5hsT73n/kLm/STdPmPOtiWKp6mPH6heEGpnNsRSMr+tN5PZXsEyYBYCR3HL8RLwUsYZkMJFv+vYdBQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 14:19, A. Sverdlin wrote:
> From: Alexander Sverdlin <alexander.sverdlin@siemens.com>
> 
> This is a stable-only fix for a 6.1.y build failure, mainline is not
> affected.
> 
> When backporting upstream commit 92daa8652f88 ("mm/hugetlb: fix mremap
> deadlock when PMD sharing is possible") to 6.1.y as 02e932981359, the
> MMU notifier calls were moved into the __unmap_hugepage_range() wrapper.
> The wrapper's local 'mm' is only passed to mmu_notifier_range_init(),
> which without CONFIG_MMU_NOTIFIER is a macro discarding all arguments
> except range, start and end. This breaks -Werror builds:
> 
>   mm/hugetlb.c: In function '__unmap_hugepage_range':
>   mm/hugetlb.c:5509:27: error: unused variable 'mm' [-Werror=unused-variable]
>          struct mm_struct *mm = vma->vm_mm;
>                            ^~
> 
> Turn the !CONFIG_MMU_NOTIFIER mmu_notifier_range_init() and
> mmu_notifier_range_init_owner() into static inline functions with the
> same prototypes as in the CONFIG_MMU_NOTIFIER=y case, so that all
> arguments are consumed and type-checked. No change in generated code.
> 
> Fixes: 02e932981359 ("mm/hugetlb: fix mremap deadlock when PMD sharing is possible")
> Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
> ---
> 
> Upstream 92daa8652f88 has no such variable, so there is nothing to
> backport; the same conversion has been proposed for mainline as a
> cleanup [1]. As mainline builds are not affected, it will carry neither
> Fixes: nor Cc: stable there [2], and it would not apply to 6.1.y anyway,
> because 6.1.y still has the vma argument removed upstream by commit
> 7d4a8be0c4b2 ("mm/mmu_notifier: remove unused
> mmu_notifier_range_update_to_read_only export").
> 
> Build-tested on top of v6.1.193 with x86_64 defconfig,
> CONFIG_MMU_NOTIFIER=n and -Werror, compiling all callers of
> mmu_notifier_range_init{,_owner}(); the disassembly of these objects is
> identical to v6.1.193. Build-tested for aarch64 as well.
> 
> [1] https://lore.kernel.org/all/20261203154538.1660381-1-alexander.sverdlin@siemens.com/
> [2] https://lore.kernel.org/all/e088d36a-c052-4c8b-8070-8e7d938c3e79@kernel.org/
> 
>  include/linux/mmu_notifier.h | 20 +++++++++++++++-----
>  1 file changed, 15 insertions(+), 5 deletions(-)
> 
> diff --git a/include/linux/mmu_notifier.h b/include/linux/mmu_notifier.h
> index e4ca5dd63bdd0..5e939b293b359 100644
> --- a/include/linux/mmu_notifier.h
> +++ b/include/linux/mmu_notifier.h
> @@ -667,11 +667,21 @@ static inline void _mmu_notifier_range_init(struct mmu_notifier_range *range,
>  	range->end = end;
>  }
>  
> -#define mmu_notifier_range_init(range,event,flags,vma,mm,start,end)  \
> -	_mmu_notifier_range_init(range, start, end)
> -#define mmu_notifier_range_init_owner(range, event, flags, vma, mm, start, \
> -					end, owner) \
> -	_mmu_notifier_range_init(range, start, end)
> +static inline void mmu_notifier_range_init(struct mmu_notifier_range *range,
> +		enum mmu_notifier_event event, unsigned int flags,
> +		struct vm_area_struct *vma, struct mm_struct *mm,
> +		unsigned long start, unsigned long end)
> +{
> +	_mmu_notifier_range_init(range, start, end);
> +}
> +
> +static inline void mmu_notifier_range_init_owner(struct mmu_notifier_range *range,
> +		enum mmu_notifier_event event, unsigned int flags,
> +		struct vm_area_struct *vma, struct mm_struct *mm,
> +		unsigned long start, unsigned long end, void *owner)
> +{
> +	_mmu_notifier_range_init(range, start, end);
> +}
>  
>  static inline bool
>  mmu_notifier_range_blockable(const struct mmu_notifier_range *range)

Acked-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

