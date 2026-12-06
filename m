Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A898606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 09:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/CiMIp7
Received: by kanga.kvack.org (Postfix)
	id 37F886B05B2; Sun,  6 Dec 2026 04:17:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 309576B05B3; Sun,  6 Dec 2026 04:17:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D2046B05B4; Sun,  6 Dec 2026 04:17:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DA2196B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:17:28 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id F2B461A04CF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:17:26 +0000 (UTC)
X-FDA: 85513004892.14.439B58D
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf24.hostedemail.com (Postfix) with ESMTP id 0AB07180003
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:17:24 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="N/CiMIp7";
	spf=pass (imf24.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796548645;
	b=TefQbOL9s99ABV/w/G3sGr3MuerOOsPyyVgkPSUl8PA5V4ud42mGXfVTlkl97ibHBfPuUM
	1YHtGSFP6UuTJxtoq6iidceFM3BegSy8Z1w3faksigUXk2op5s6CbKtu+G89eL3+OI//J8
	hlPlmsZXM14AicPO6MunzLeF4BF6Akw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796548645;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZYmvYLCNV01rena7p3ibSUyrBZAuwhI9CL1URkUlX28=;
	b=kCkBRiJgy/YAzDG1Lk9+cfLK91vaFRtY8d2a3cm5UJJ+lICPrz5qkZb92SXP1Yz+c9Tnhs
	Ywfi15/peJ6gXo6X0wUpv7WVpKe3Z93xT6jA1qataR9P9cOepGg9MLeG3M6vou2jxFUk9u
	3ilOIxHp/ca16f88Hy+AlAgCuB20m1U=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="N/CiMIp7";
	spf=pass (imf24.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so13823785e9.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 01:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796548643; x=1797153443; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYmvYLCNV01rena7p3ibSUyrBZAuwhI9CL1URkUlX28=;
        b=N/CiMIp76xtshw2sprjvkp8z5ike+/eYzq25m8HmjV2osXB2TA0sCwpddq+1eOSkjE
         av9DsN/ySTxTYf0xNHQczlyInVCvPiH3uxYcYlw9clbo1DsHJI/zSjYbWCZoLr1kjkF/
         fnt1U/nuulwDqTgqezTYZfyqQNVs7dGsp316I6hhM/5tcX0xSFmrG5V5rkLIEaeHUOpy
         NbPLlwe8EEaur6CfC7OS/NgqiLE0qB/JBFbyvST2wAsx0U1V3nRHC3DBbrXNePd2wx1m
         ay/JS4nYbqGcRkM3VOk3zZlksFYnXnAXlmTBO98t6ZMB34ZKq1jMX4qMq7htX/0E2MRy
         Uj8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796548643; x=1797153443;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZYmvYLCNV01rena7p3ibSUyrBZAuwhI9CL1URkUlX28=;
        b=k2r9/3T/ZhK4bPZdiW8MLc1D5Az4JrfVLnR+YwrHB0eTLRfqvGlldive6x2Pdxb0Pj
         4pJl625pp3kVsTRBbnOrdJ8huju2lQVVKJwzlUs+zFXDIJSQBVvFdmlrnf1VqiHMrMtv
         x/tG1btij5gLDkXSieu6lp5Mn3KJ6R4G1ldMZVjdPIUD+j1LDtx+/ORXSu7HCDkbjZgS
         AX4y2ykKg4weUAd51gb2Ri/GN0MllP8Qe3mFc9kKk+o5tc+kwmzIUn6jT9goYO6SK8H0
         26I4t/SVSTlY2H41ioraT22KeM6icvH2f+PxHRwmm4SjDamfE5hwtb9G2V8EWjfuAFto
         5GMw==
X-Forwarded-Encrypted: i=1; AL+hErEQPzzx/bPBBd3nc403lySnXdCWOPCGp1WDtBFWj9hkxhAl2TiUtC4c1VqiGwnOfoT5iChv/8pfoQ==@kvack.org
X-Gm-Message-State: APuU4Z8VeOCDKzYT+9JXqOe1w4vKS9eYjo7ayOOlX7N7U6zz225B+QOH
	aRoIhFauR3hpxf4JbKZJ6ZWxRIK7q39bdYcUQwEoGK2SRfXBs4FcZr7g
X-Gm-Gg: AZFdTZfM2zaAzt8R24O3/FveIibkCrAnW0z4s7S2nffTtTkXE4B1iT+ZVQ03UNpc2+H
	M5O+dARAd4ldR+ZgdWTFPxvUd8PkxzaLYjuvQ0+C2t7A4AtQSdOYpHQiJgmG3AnFCxyJJ8samkJ
	hsUPwJCNlyw4TdcV4eRSTy79eL1WIjY4MKRRoENBnueFqeDQnk/fMYtkvJTh7C2rKk6TfCSv86O
	Ou8z2tOOwYwe1bRjeLTRxhlRu79wFvg4ClXE6dhrECxfGXlVywZwhHjcwpQrh1ec8LkbcsIphGD
	q+VXows8QqmYJX6tEyqazRW5MBsk1yCov8Wt/S134o89646FAjP06U2f2UqTGAVQppqWVW518l5
	/nCC/tVdA5Dt/mVXuFRwaAaynmeERqgYwCCKy2w08+2dE3cgr/DJZDIFh5byssAApAUnskzafSG
	xDsDUsnX0LihH0BYA7i4JXV8CQtcnvWKrNHda+56zpsQSajZ7BrPkf8D/bkBIP/DXCvzP6jo6t+
	NEA270yIG1xb9t4/VxkfPBawJ1eD3ntr7V1Wz1/TDOsacOLpBpvz/spoi0FHGJcRT/ab20Wxryl
	K3/JT2kq1lDPI4LXP5DLNOjhPjkVBCxBzMw5won/rE7RzDV+yDyYLNU=
X-Received: by 2002:a05:600c:3f10:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bbeb60246fmr159139125e9.0.1796548643403;
        Sun, 06 Dec 2026 01:17:23 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm311815395e9.6.2026.12.06.01.17.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 01:17:22 -0800 (PST)
Message-ID: <3b939291-815b-43f7-85f0-606c916eabad@gmail.com>
Date: Sun, 6 Dec 2026 10:17:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/memory-failure: fix races when handling free
 HugeTLB folios
To: Muchun Song <songmuchun@bytedance.com>, Oscar Salvador
 <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>,
 Miaohe Lin <linmiaohe@huawei.com>, Mike Rapoport <rppt@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand
 <david@kernel.org>, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Joao Martins <joao.m.martins@oracle.com>, linux-mm@kvack.org,
 stable@vger.kernel.org
References: <20261205121205.83068-1-songmuchun@bytedance.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261205121205.83068-1-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 1576jz88nsug1ai99e6jhs475f8ache1
X-Rspam-User:
X-Rspamd-Queue-Id: 0AB07180003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796548644-198921
X-HE-Meta: U2FsdGVkX1+YNJmv80qHQVzFJ8m6EPnUp855hbcsPwuZm/XcDxSIHbYXZOtrTTt665Jfm67JLJF2ZdefCLiDiuh7uUU5+jPzwt0I753zqYWZwKibFQk3B/5s6WSDrTJeJ9ZbkKe0bEgGp3INLIbefHc0YJNNauISA4qEbOMt+an9/3cYftWRcHs73PW1qBOh6UYqm/Y77gczQ9u65TXCZxSmCEcDdKK4bbSd/3t41iqBpz0aVwkHjjLHh2sqt123qnwEMI3WVHQQjyBoUzP178rKbbbWoiPW6HRlSbl7Qu7zJR8YpqfkQDOvpT0ST15KQWLAbFsKtD0ciYrzDYAk/nyluBarytGPFFVNxoZKaf9tprQqfd9V4xwl0DwD5bb24NcwvBR0KxyrZh0Q7wr2IUwNhLjMz8Ro7uNe4PS7AhvSrhotbEffIAY94SbGZtA3BLxE6wdfD0qDk+FuKtGkTsrvx4Brou5owqERYxqI7Z7+G4Eva6mjxkS4DekCZB/Of4ThrCIeu91AGHiSDr5ZGfzY0p4SRstvwavszbsQWKVufDV8y9TYSJY//JnihroMnKX4QvkigQtbfFnbzCmsrK1tR1XlXpAPZtZ25q4KBMExyNpwzVthQ4dXOTpfkEcTNF7I1HivKHoBvOPu4UZmFjhjdYYYLN+hMo+vIFBy2+Iro+AuK/DFmAwqo/bQYc/bLoAQ/KFMKfLexz1ZRsZpXp7XR2O3/QfnlwmnWPsLwOel1ZCmfk0RSvp4MMwv7Gb03BeP79BImVH/MU7fzJlIfgCNgQI6ofDw+0FsTLZL4V9wZmlPVYQ9OT2qGv6wGsJ5I0soiyCkiPyxhdS/jkd4KQQhqGnoU+Mh5uaT70L+BKVb3aiGS++7dEj3i7vYz45jqWOy+y05Jzr/ZqH8nZoOetZX0KYfCZ0Y6uS8ASB+unxFVo+VUujNSMemSAX8vJbxgH3EsdIIpG8ZY7nocsJ
 96kqji25
 XqHH8XA6dqUqPcVkQ3KaaRvORNp1+xAGAwbeK+csMsLA542LKX4+6B8emyrEGNisJiAHk6jGpI2RlbYRoSYzG1j45je53397I6I12pbb5aIN059JWU3jI4uPu5N5mTaYO+R7t8hnEQi4DHpiFDj25Mk0lFSl4Lfvoxtop171Ks8XSvdkJrvuv0tmg/8bMOK44DgqlRrVO7jMwS3JgFAq7cZ1oXxLaS/ugxbND5nVKGAevhxYqsCTIyXROvaYa5juZLupKuT1TYW7XFJuuLrEouKwcr+De4FsF95p2lNLYvLNU5xQ/bvXWR5tBfaGw4BEWrYor2jYnFZkSewyAdYtlpmVIC6Rkd0Opo5km0kkD3jElri/jcMkgCTcDA1miBWz7Vc2a96Qbv24jahugbXVNgOGo9dr4FP9is57FoFNUXh53CEl8ZTzeVIDFrqnE3I9sUZ4AC+MuTTxIT355Sw7haQ2MP7WmXA+9Et0PgPmC3zWgyrf+GNID7HsmraenhlGx0qXenXgS3Ak/FylYmkOtuQsTuCIFEDOQcf+P1LaRTRIHrtb62Vz0noiznSKz2z2KZGc+MTr6xDSRT4HjBflvuaBSA3+ybmzOzcqnAa3TbmTTF1fEnTyZ0Pz/ZwTUz5096f3iMjl+Tz2qGirsRPw9PZX19f2XOMUg1uwLdGR/0mCkm4StbwbA+NtYqIom9sgi24kSTH3dOezC5V/2frIJ4RbnY25MbyS3gvvXPG4HQsKPdnVVMQtfvKcX/+06kNjqaSzJY4Nu+AdA1Dr44/ruLvdgeG4Y6JS7VDMae5LRvoArAUs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 1:12 PM, Muchun Song wrote:
> try_memory_failure_hugetlb() does not hold a folio reference when
> get_huge_page_for_hwpoison() returns MF_HUGETLB_FREED, but it still
> locks the folio and may clear its HugeTLB HWPoison state after dropping
> hugetlb_lock.
> 
> A concurrent pool shrink can dissolve and free the folio during this
> window. Locking it can race with the page allocator's free checks and
> cause a bad-page report and a leak, or modify a page that has already
> been freed or reused.
> 
> CPU 0                           CPU 1
> try_memory_failure_hugetlb()
>   get_huge_page_for_hwpoison()
>     spin_unlock_irq(&hugetlb_lock)
>     return MF_HUGETLB_FREED
>   folio = page_folio(p)
>                                 remove_hugetlb_folio()
>                                 __update_and_free_hugetlb_folio()
>                                   folio_clear_hugetlb_hwpoison()
>   folio_lock(folio)
>                                   free_frozen_pages()
>                                     __free_pages_prepare()
>                                       free_page_is_bad()
>                                         /* PG_locked is set. */
>                                         bad_page()
> 
> Cleanup can also interpret reused tail-page metadata as raw_hwp_page
> entries. Resolving page_folio() again does not ensure that it identifies
> the folio originally marked HWPoison.
> 
> CPU 0                           CPU 1
> try_memory_failure_hugetlb()
>   get_huge_page_for_hwpoison()
>     spin_unlock_irq(&hugetlb_lock)
>     return MF_HUGETLB_FREED
>   folio = page_folio(p)
>                                 remove_hugetlb_folio()
>                                 __update_and_free_hugetlb_folio()
>                                   hugetlb_vmemmap_restore_folio()
>                                   __folio_clear_hugetlb()
>                                   folio_clear_hugetlb_hwpoison()
>                                   free_frozen_pages()
>                                 /* Tail private is reused. */
>   folio_lock(folio)
>   if (hwpoison_filter(p))
>     folio_clear_hugetlb_hwpoison()
>       folio_free_raw_hwp(..., true)
>         __folio_free_raw_hwp()
>           /* Reads and clears reused private. */
>           llist_del_all(raw_hwp_list_head(folio))
> 
> Batched vmemmap restoration exposes another race in the same window:
> HPG_vmemmap_optimized is cleared before the final TLB flush. Cleanup can
> then write HWPoison to a raw tail page through a stale shared mapping,
> corrupting metadata shared by other HugeTLB folios.
> 
> CPU 0                           CPU 1
> try_memory_failure_hugetlb()
>   get_huge_page_for_hwpoison()
>     hugetlb_update_hwpoison()
>     spin_unlock_irq(&hugetlb_lock)
>     return MF_HUGETLB_FREED
>   folio = page_folio(p)
>                                 remove_hugetlb_folio()
>                                 hugetlb_vmemmap_restore_folios()
>                                   __hugetlb_vmemmap_restore_folio()
>                                     /* Restore without a TLB flush. */
>                                     folio_clear_hugetlb_vmemmap_optimized()
>   folio_lock(folio)
>   if (hwpoison_filter(p))
>     folio_clear_hugetlb_hwpoison()
>       folio_test_hugetlb_vmemmap_optimized() -> false
>       folio_free_raw_hwp(..., true)
>         __folio_free_raw_hwp()
>           /* May use a stale shared TLB mapping. */
>           SetPageHWPoison(raw tail)
>                                   flush_tlb_all()
> 
> Perform free-folio filtering and HWPoison cleanup in the same
> hugetlb_lock critical section that identifies and marks the folio.
> This prevents concurrent dissolution and vmemmap restoration during
> cleanup.
> 
> Only lock in-use folios, whose lifetime is pinned by a reference.
> 
> Fixes: 8c6c2ecb4466 ("HWPOSION, hugetlb: recover from free hugepage error when !MF_COUNT_INCREASED")
> Fixes: 161df60e9e89 ("mm, hwpoison, hugetlb: support saving mechanism of raw error pages")
> Fixes: c24f188b2289 ("hugetlb: batch TLB flushes when restoring vmemmap")
> Cc: stable@vger.kernel.org
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

