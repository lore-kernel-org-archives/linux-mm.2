Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18B08606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HW0OaQKi
Received: by kanga.kvack.org (Postfix)
	id CA7D36B0617; Wed,  2 Dec 2026 11:54:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C58DC6B061B; Wed,  2 Dec 2026 11:54:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B202E6B0629; Wed,  2 Dec 2026 11:54:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 857F66B0617
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:54:10 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DB906C040B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:54:09 +0000 (UTC)
X-FDA: 85499640618.14.4F37033
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 0DA152000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:54:07 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HW0OaQKi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796230448;
	b=Zp7xyJl1J08M0bcHhraEar8LK1tdgLy4AmvtXJgOhBtppdaBPbeEFTzkVQIW8FZNM/T9lo
	yc32ok3yCAtQIB7GZ1g9YQm7uJVghOxhA43AG56AGfABzN3te7WqIg1GidQKdA9y7c2CiW
	cd9XAJma4iA7w4G7xFGKwByFcsO9BZk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796230448;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KEXEMMrvVBQV3Lvww542s7IflXOHJo9wD7i6Cx0aPeA=;
	b=T4cqfuJsVLTqMwMTkrmH4yF9cIwBdJ8DsIpxIM/zHWIL1opfIS2KdcB5K5RcI+DqMbUg71
	EtIRrcSHJSKzyr48gkp2Qawe/ZFjGXVSbnZamT0LsVZ7fmgXRxdPbIYZZKLY1UapfYVOMX
	NMnOi5fY0AUZ4hhMpR0WVbav/rxzmA8=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HW0OaQKi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5C87B400EC;
	Wed,  2 Dec 2026 16:54:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 954DD1F00897;
	Wed,  2 Dec 2026 16:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230446;
	bh=KEXEMMrvVBQV3Lvww542s7IflXOHJo9wD7i6Cx0aPeA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=HW0OaQKiSrjm1xaB5/sDbweMiFn03S3EAXk4vEYQnxwUjp4xc1nSjFEWmQPw4itVC
	 vwPF8Gq8/JF7HN2yePtWjJkc9HbeiQNI9sjHyNzCo+GsWF2lZty2Jmxh28YNz/8eDB
	 O7cz9LSCC9fOKJZi2EXZamq6tBmrvQHdg9BZBP9LqvYCl+/mRoW9N0sWcZO23jceES
	 GnFYnKBUb5tcwI9qZDFmvDagIxbZrf6Lf5xzj/hhFZvsydoaf5qau+9kY7IDa8Ffxf
	 6ZLFP3N9uIRsXBnAeWN3S58EgFoqyHI/qcb+WQkh5c9hZxPxeqDIEdl78AN4Xs3iR9
	 Wxbgad0zk20vw==
Message-ID: <b6e83318-7964-45a5-8fca-5ff9c755d5a3@kernel.org>
Date: Wed, 2 Dec 2026 17:53:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 2/3] mm/page_alloc: only free healthy pages in
 high-order folio
To: Jiaqi Yan <jiaqiyan@google.com>, linmiaohe@huawei.com, vbabka@kernel.org
Cc: osalvador@kernel.org, ljs@kernel.org, ziy@nvidia.com,
 harry.yoo@oracle.com, willy@infradead.org, osalvador@suse.de,
 jackmanb@google.com, hannes@cmpxchg.org, nao.horiguchi@gmail.com,
 william.roche@oracle.com, tony.luck@intel.com, wangkefeng.wang@huawei.com,
 jane.chu@oracle.com, akpm@linux-foundation.org, muchun.song@linux.dev,
 liam@infradead.org, rientjes@google.com, duenwen@google.com,
 jthoughton@google.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 vbabka@suse.cz, rppt@kernel.org, shuah@kernel.org, surenb@google.com,
 mhocko@suse.com, boudewijn@delta-utec.com
References: <20261110053331.2708996-1-jiaqiyan@google.com>
 <20261110053331.2708996-3-jiaqiyan@google.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261110053331.2708996-3-jiaqiyan@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 0DA152000E
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 6qjgyg8gsy9rgoq35g6nb5nmwrcqyjq5
X-HE-Tag: 1796230447-249340
X-HE-Meta: U2FsdGVkX18USVP3wv0uFUU2TW8R6NJ7X42895g8F7T8g22Ies0e5i3mV0a/WJHLf1P1eDJWyK5zcNbjAWzcU7UCtvGbd6rmz/JGMep7Bd2/Rjqc834iyNdW5axKZ43jwvaX6afTJG16DwJhUjHKg/iNtfmnBvVOgmaPnwxxGE4YDpqkxKmfzaOjhjdSZ19HTjY4oNYpIy2z96GW3PrWiLFZrQv5d/Rc9JcNKW9rzk8vIhU4lLvA8gS5dNYfmjh/qTetjzhKjelWfV4JOyH962bB5HuSLr+/PoVCaUQ+Z4Z1vbcWTKNdK2ZHECdyA6DPZewDn93kVeVwUpXkCFV78jxu773hFjzYgDKJogfN9OTcSUzTd3HL0fAyADiM0U8OvnAjqcptX+7RwuYE/W/w9/MgzQd0ec+VdNLA7dXzGoopqu5LpnlvZ7uxRGRvSx2UmLJRZoSxWIg0qvnXuvmTx2FBevSakwnF4zM2368oKjSscmQjltnRY57aVNsEGDEqz14TzdgQ4vuTqjMfZWUn4rOEh8ptdW+WjdRmUgl3DoLqWWO962tMxIrgfCj1Z9XeLXUV50madSD3i6qGROnxWHjvgj3ajXDNtf51NbJq2dyv09romF4X6I74bvEpPnKT8/be/5Eqt3axcLguVvlcaU8oy65MjqPdqtua0IYZp1Q6dcXRFHAM/JrLm+Gb34M+Vv80M4u3SxS0/zjvUjsC6gPANadAC3C79O7P6xNQFT8gAcGX3CjyYs2MfyLdgcQ+4SX6ayrquRDjHorcf9Pa0fbaPpFmuKAJwua3nbMLo7kRO62V9ohd2/YtKMt+G6ftHyvXgtNC/3o1z/oqANRlJxIiQ7m872lfXxSyJuyBidfsb1TlM9oTKS+DP3eSnktduJhkf9PFgs3sZBt4cizQytIvDmeHd2YmB+HUKLEISDMcaqEPVJX/7y2kVNqA3Z5ga1tD76TNVK6KHZnIk3Z
 RjgSziOA
 v1hOBpoNZ1K2DaQo0JrTB4g4UZfze7eXtmtyhGHSaB6zH5VPGwpV+pNEABidM5ZxnNiasz426iMDT1LygyrDx1r5zzQll3a99kRrBbiXRJ+AwltSjOLDDbgxZRZPoH+rttKcHexSIVyxi0U/nUz8e0Bufzb5HE5ckEKvSEf9Tmu1jl8rKMKNCLgmdNDNyz6v/1gb2VAz3aIQHJrCgQL/tK0vAOMVlNw0CnSm+OE1UUUqDT13Mj61Jiw5SLZJyTKpoQEdb0jl5uBzl27xg7C1veL64dXuOnUFBI7iG17omaLhwXtqsrl2dLw2aD8yXyChtjXOWYaOEZU6UGmQgKTK6uEggxEwC4hJ8gOxoHmPffjLihRVQ6mcYysCReO2dK3ZyWnE0FYn1HJgrgOLS9OnN+4z3H1eD2pfBB7m4S3E3yHy+HeKRdfBMl7Nwzu8EVZLQzPZ8QDMH4vnAkjmEVnqZpEcmgabryxgUBWO4P4rRdYCcNNJOck30vMKpTHHk2osDT8WA9eghGEFL8dQXBp49/bevTN7h+ANrXlSM4tIatuih5YpCGOnuUB/dRTk9HgkH1TApFNZGQzAeXRGmUNI7uDaH2etCITu5iXlcuCCGnvP26XyXl6+aFPhTZWXCajugWkinEmwmxL+90a392dblujVODTiKhdaXzjwMgKUD/FZLMbY+itojKM5/W4fO9UYIilA4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/10/26 06:33, Jiaqi Yan wrote:
> At the end of dissolve_free_hugetlb_folio(), a free HugeTLB folio
> becomes non-HugeTLB, and it is released to buddy allocator as a
> high-order folio, e.g. a folio that contains 262144 pages if the
> folio was a 1G HugeTLB hugepage.
> 
> This is problematic if the HugeTLB hugepage contained HWPoison
> subpages. In that case, since buddy allocator does not check
> HWPoison for non-zero-order folio, the raw HWPoison page can be
> given out with its buddy page and be re-used by either kernel or
> userspace.
> 
> Memory failure recovery (MFR) in kernel does attempt to take raw
> HWPoison page off buddy allocator after
> dissolve_free_hugetlb_folio(). However, there is always a time
> window between dissolve_free_hugetlb_folio() frees a HWPoison
> high-order folio to buddy allocator and MFR takes HWPoison raw page
> off buddy allocator. Worse, a free HWPoison HugeTLB folio can also
> be dissolved outside of MFR, e.g. when shrinking the HugeTLB pool,
> and then nobody takes its HWPoison pages off buddy allocator.
> 
> Another similar situation is when a transparent huge page (THP)
> runs into memory failure but splitting failed. Such THP will
> eventually be released to buddy allocator when owning userspace
> processes are gone, but with certain subpages having HWPoison.
> 
> One obvious way to avoid these problems is to always check
> PageHWPoison() when allocating pages, which check_new_pages() only
> does if page sanity checks are enabled. However, it is against the
> past efforts to reduce sanity check overhead [1,2,3].
> 
> Instead, keep HWPoison pages out of buddy allocator when freeing a
> high-order folio. __free_pages_prepare() already walks through all
> tail pages of a high-order folio to check and clear their flags, so
> counting PageHWPoison() pages in that loop is cheap, as pointed out
> by David Hildenbrand [4]. Unlike PG_has_hwpoisoned, which is only
> maintained for THP, this catches HWPoison pages in any high-order
> folio, including dissolved HugeTLB folios.

So thinking about this again (and hating the diffstat with passion) I think a
better temporary approach (until we sort this all out properly, eventually, ...
:) ) would be to set PG_has_hwpoisoned also for hugetlb.

I think your previous patches did that for dissolved hugetlb folios ...

Didn't Willy have some patches to do it properly for hugetlb? Yes indeed:

https://lore.kernel.org/all/20260805210557.1118966-9-willy@infradead.org/

Likely we could do it more minimally for the purpose of this stuff here by just
setting the flag?

Then, as a quick, less intrusive fix, exclude the entire thing from the buddy.
Don't free individual pages. Just stop that memory from reuse for now.

Of course, we might also be able to do that with PageHWPoison, but
PG_has_hwpoisoned would be a lot cleaner.

I don't think we want all that complicated "free parts of a broken folio" in a
commit that actually fixes something real (using hugetlb folios and handing them
back out again).

-- 
Cheers,

David

