Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A0E4606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+ixbNIy
Received: by kanga.kvack.org (Postfix)
	id 6B8166B05C3; Thu,  3 Dec 2026 07:32:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 669C36B05C4; Thu,  3 Dec 2026 07:32:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 530ED6B05C5; Thu,  3 Dec 2026 07:32:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2C6656B05C3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:32:33 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B9927A80A9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:32:32 +0000 (UTC)
X-FDA: 85502610144.09.13EAB4D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 0C77D1C0012
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:32:30 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H+ixbNIy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796301151;
	b=Z1iNXkN5MKBvfbOZvvdCGINQH/LWDz9JxrTr5OWcdLL3w5/5D8nhi/fnUGNa2bNmahYTXS
	E2d/HX5jd2p5X/1ia723err0ri3/9tzKQju+iLK5u6ErMYCgx2aNRMh4V0pcOPCOZZpPns
	gzstxuBDFCukIBKzQTH5xNtd+2eBo1o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796301151;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3e3wfl3YxAKGp2oj24w7qE8T0iWDFeCzerFSvefYYec=;
	b=c5IYI0r2QMoDkahlXwcy9PYT0LbhMkzbNhMVLXGHyS/91OOxAnPAz6Ua6aHV/9mUvW/NRG
	gAxhydHscq8r/u7JsMj03QEBkiQ0vNqc6j6m5tf/E35J56J920qpXRB3Uwu/p7ZbiuKhqc
	hkKVGX6R8nryjb5nP9RXHGdNFJ463AY=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H+ixbNIy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7F4BE612FE;
	Thu,  3 Dec 2026 12:32:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B00A01F000C1;
	Thu,  3 Dec 2026 12:32:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796301150;
	bh=3e3wfl3YxAKGp2oj24w7qE8T0iWDFeCzerFSvefYYec=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=H+ixbNIy0d8plHNNuomAAKzEYLUH1cGDQ+Nf617Kb5Xam0aK8J8VX/SagOf4zvq9+
	 g5QSOddX8XJbNPbi59zR6rdUWwZYJYRCWW4iFeolbDd5e6AeM4M0MhE6ipsxQDkpOk
	 NBEI/hrKOiKvP0yVHngz7s2jkitfMiY9kkYvLCuW/lacd/LjMbGZ8L3vT6GzS7ZjuF
	 k7FFSyJ0t6Lspz2evL3msERH7jf1IIpQcKeMJmxBi+RSrOutcedLsHInYcBv8bMtP0
	 VTOzvcT/s5QSqDWKxK2qb4W2Rtgn/7yIZ+r5II7t2TodtmtL8cYZkT9jOd6ZppEYCq
	 T5EnDmJq+T8fQ==
Message-ID: <12bfa898-77e4-445a-a2e6-c5d191105fe7@kernel.org>
Date: Thu, 3 Dec 2026 13:32:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP
 MADV_DONTNEED
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton
 <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261202102818.1317130-1-alex@ghiti.fr>
 <d613d0af-f924-4da8-803d-3c955870214e@kernel.org>
 <CAEmasaXHshPc4tOap+QfJHje8nSaLLyydabeXpML37LOTsSdog@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAEmasaXHshPc4tOap+QfJHje8nSaLLyydabeXpML37LOTsSdog@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 0C77D1C0012
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: t84dzz8nhfiuuk9fgqadm81z5qk5zoqp
X-Rspam-User:
X-HE-Tag: 1796301150-775105
X-HE-Meta: U2FsdGVkX1/MyNCLlKgBfDhaKRk0jRSkXHsalo9Y8Hi3RR/kO1tvzuHVtqB2dyPEuBT5RuYKWc1q5OZ9AN5852r3JHMWGoYsWkm0jEO+k7xk1i2bKoF9s/9/F4DGEhNV6P+lquNJeGd5C2AgvQPCdYEA7pRj0+Tc88HhBX1O5gOazUTzAWwsaYgjyeP6ZbBDopySh6ZImZJcDWIOU5vaqpuiVYRw7GGR7NRbcww8mVWXKYyQnDdyDm+tKVyNLWFz/7vsAs+rI8rK1kuLChPzfSYZDcxBGewwAWSRxaJJa5mA/xJFz2gJRohqoTCH5T8lqqYqwr22Jpjzv74BRQU6WLk//USOaK0+LAQX5xycidBpU8V0eOY8PuhB2eyjNRJy1mN9/OgDFEu0Nix1xivqfm4bkFrqGMvVWJv/g1BDIs/n+Ug40Hu3/lV6jnJ4akyzexIVbeBCclXnmJbGRsh1FRXkvMjCGBluv5/QFCDOZcP4Rsim5xK90OxeyDigf1C6m+tNOfHaP5fBhtaNhdtq40Dnq2iTS2pjSa94nX0C478VuRAqgjX37Sjyh9s9YwYvW0G5x9NUJeC9A/NxTjRJZim6txDlXztOLNsIQ97a0ZNLacN8MziSaAc+km5tSku+Uow5vbyKOvn8Kvld9z50q9OOzXP+zOBVRkS4wapO/dsaO9Zdd2AkvPStpH5P1AwCeBIoY0oRAevYAk43PobRXHAkFHJ+tNO1ko3r9zkTnREwQ4lh+0cluL/bSvi/oqXMqL26nNlbEIGW8f4MKjIwuzLnalUsbf2BuqU0fg7ncBQL9gCR6b8/WZV5sOIGvHlmgPygNmfZ0E3kdjCCZTrcG0Mdx+ETtt0gsgfoAb0jhAkcQB9+QAMkBKy0psZXpmPlWTRrlHU8JugiP+zQsW053p+i1mC84hLEh8MDJSPa/FxUpHWVSsEMwOvgwmR/5+SpA5Ib8nD4EFUfJV/RWbt
 Z1JMBXNT
 4n21MiDw9Hwb3FvoxD6Gvavy8pHX7Q3L0tGLqhlK0URog4LlSWHPImIBGYhlx6091LMrGA29w7nrqPYAfk+5Q4yzp6XrqxY5Gmn+m5+Y03jUSuTeg/Cx7xcWSO8fd8l61KBnqbQOVjjXPE+HCoGHERoCLFHvyIjmDJVRmGRJU6F09ud6wTwoFiwpAo/moC3ygjbeMApibb1P2g/YGHz0wY3EfX102NuANmm49WWOmeLNZLzunfvQ0NqtmK2YKNSsFjDUuP4nKHjiT/hWViSZodAVAjUZVttvnrebu6Q9tH5LFGS97HUGAQx97MnwPsRukZwDh3/Us6zkX/46+d6NN1wdXvy4rIYzNf2ZVKdRSXUP3L4v7Bwqcu9Rf7ic8BdaBDVc74OMwMmDag9zh/i9AofYpagdiEBOH14iZy8Y31NQdpwBieHOHRCJh4xi0y4e1lgrIMbe9dmb+tbUNvqffnAKi+btQZFMLyNcBkRVLPOX9xFHeyAeejvmWOZyjf33uQgxEULNa6xjgYQLwViWv0e/MtuBe9JKUbr7EkY4dqBror2t42NZWyFLTXUson6sW08HsLgyz3w6YfVs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 15:26, Alexandre Ghiti wrote:
> Hi David,
> 
> On Wed, Dec 2, 2026 at 12:22 PM David Hildenbrand (Arm)
> <david@kernel.org> wrote:
>>
>>>
>> On 12/2/26 11:28, Alexandre Ghiti wrote:
>>
>> Hi,
>>
>>> MADV_DONTNEED on a range that covers only part of a PMD-mapped THP splits
>>> the PMD and zaps the PTEs of the range. The THP itself is not freed: it
>>> stays allocated and charged as a whole, now partially mapped, until the
>>> deferred split shrinker splits it under memory pressure. Until then the
>>> process has lost the PMD mapping, and the TLB reach that comes with it, for
>>> no memory benefit.
>>
>> Right. User space should avoid doing stupid things.
> 
> I think it's hard for userspace when a hugepage becomes partly used,
> it can either keep it whole and waste its free memory, or give the
> free pages back with MADV_DONTNEED and lose the PMD. I see
> MADV_DONTNEED as an honest hint from userspace: "I have used this THP
> for a while, but I'm not sure I'll need all of it in the near future,
> but I'd like to keep the TLB benefits as long as possible. But under
> memory pressure, the kernel can take it."

MADV_DONTNEED means "zap". We'd have to introduce something new with different
semantics. Which I am not a fan of.

If you care about THP benefits, don't shatter THPs with MADV_DONTNEED.

> 
>>
>>>
>>> Besides, a THP is checked for being underused only once: it is queued on
>>> the deferred split list when it is created, and the shrinker drops it from
>>> the list for good once it has found it not underused. A long-lived THP
>>> whose pages are freed later is never looked at again, so its unused memory
>>> can't be reclaimed.
>>
>> The job of the underused shrinking is to detect over-allocation. Not "user space
>> used it and then partially freed it".
> 
> I thought the goal of the underused shrinker was broader than just
> over-allocation, which raises these questions:

No. It's all about over-allocation right now. That's why we scan exactly once.

-- 
Cheers,

David

