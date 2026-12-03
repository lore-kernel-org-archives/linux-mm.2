Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6510B606A334
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 08:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VsgxBJm8
Received: by kanga.kvack.org (Postfix)
	id 814DC6B05B2; Thu,  3 Dec 2026 03:09:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C58A6B05B3; Thu,  3 Dec 2026 03:09:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6661A6B05B4; Thu,  3 Dec 2026 03:09:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2DAC36B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:09:40 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1A5DC1602C2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:09:39 +0000 (UTC)
X-FDA: 85501947678.17.FAF4C69
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 6AA9DA000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:09:37 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VsgxBJm8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796285377;
	b=K3bXAa/OQc/7L0p2J+dKZSDMtplaVFBnOAVFEP9u1ynK79AAwcYUxz/ShvqlU3jvRrjHXZ
	rN20zaQKDauYWgcVW9nL64NkchwagsLEcRkJdiUh8XerlfcUU5LtXPbtMWCaRPYjqdrwK9
	lacTQjBXBKbKdaNlvHnl93O+9qetiHw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796285377;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VClnq00gvnisuwW2xhkczTGC0UA0GzxQdZfyHOmd5kc=;
	b=XgNGY5LcPbj9vxWfixCWnqsKOLGu7D4wsqQ8xUw0HCWlPmc9FTRWXCrNUpJRp4gCHQxhSe
	S8cV1u7gjDRzdI72MJZGU7n4L8t4dU2krYV0sFgyRCq19abL15aiBCV89Eb81+PhBU4mV4
	nSEYz5j4/RQwAyGn5gA+3tmYzFW4KTM=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VsgxBJm8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C557F61941;
	Thu,  3 Dec 2026 08:09:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 924661F000C1;
	Thu,  3 Dec 2026 08:09:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796285376;
	bh=VClnq00gvnisuwW2xhkczTGC0UA0GzxQdZfyHOmd5kc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=VsgxBJm8LSmgGuqofPqJQyXhF/Qo/i5Azu7+e25GLqH02UPNc8FSSuxK3GKt65Dyr
	 yiOYQnU86iEhdUN5emMfDyY9XFRe+dktAcFHVtWlYZSOSry8eULxQz5Z6EUS0BGyP3
	 vkuFnxY3CJsFgbbgyLClLr2NNtmqF2yPNXpqpcVqgsCSslM44VNj7xDU+EWtmZQ9RN
	 6iv5twet38aMqjNsrTZWP/gVrLfs+B5OJ1rabdjtVvtquPcoqnjb+DU1O6rMPCyY2a
	 vGpSJhuSCx5E0z6D9XmitrxePNnA3J9ndDfsgxcQbrX+HtYmqu9CmWxD5zVA9x2bXL
	 cpkaPdctaYxcg==
Message-ID: <37c0d76f-7fc4-4244-9fca-bc55d2b5cc88@kernel.org>
Date: Thu, 3 Dec 2026 09:09:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/21] mm/hugetlb: various fixes (2)
To: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Hongfu Li <lihongfu@kylinos.cn>,
 Andrea Arcangeli <aarcange@redhat.com>,
 Mike Kravetz <mike.kravetz@oracle.com>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>, Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Dave Airlie
 <airlied@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Gerd Hoffmann <kraxel@redhat.com>, Mike Rapoport <rppt@kernel.org>,
 Mel Gorman <mel@csn.ul.ie>, Dave McCracken <dave.mccracken@oracle.com>,
 Andy Whitcroft <apw@shadowen.org>, Adam Litke <agl@us.ibm.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
 Lance Yang <lance.yang@linux.dev>, James Houghton <jthoughton@google.com>,
 Yang Shi <shy828301@gmail.com>, Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Wanpeng Li
 <liwanp@linux.vnet.ibm.com>, Andi Kleen <ak@linux.intel.com>,
 Kenneth W Chen <kenneth.w.chen@intel.com>, Hugh Dickins <hugh@veritas.com>,
 Michal Hocko <mhocko@suse.com>, David Rientjes <rientjes@google.com>,
 Joern Engel <joern@logfs.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Michal Hocko <mhocko@suse.cz>,
 "Aneesh Kumar K.V" <aneesh.kumar@linux.vnet.ibm.com>,
 KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>,
 "Kirill A. Shutemov" <kirill@shutemov.name>,
 Sasha Levin <sasha.levin@oracle.com>, Guillaume Morin
 <guillaume@morinfr.org>, Wanpeng Li <liwp.linux@gmail.com>
Cc: linux-mm@kvack.org, Jason Gunthorpe <jgg@ziepe.ca>,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Andrew Morton <akpm@osdl.org>, linux-doc@vger.kernel.org,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: yn6zxo49sa4psubs4oze8r9omut8716g
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 6AA9DA000B
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796285377-548256
X-HE-Meta: U2FsdGVkX1/PeVKvWsHuhIxWNnu9Pc7Iyds8Y7+jXV1ZF9dIJSnnk7LFYGT6hw6SzJ6diRuGdDDNhRzmpWjgvMBVmgzCa7FcUzUTSr3MAGbzZi+jYCbLm0q6zQ+jf1FHMBDfKZyWknymncUmeGrrM+U+fWJt9TGMgVxxd37XrfTDVhTBT3LshfcKUpfknIVYDkVLg7S1aO6DrB834bIWwlPPR15mUlRGJwMHA+GzfdOe4SCxyRPY+9WTNjolNJ5xcf1YhBlhmduGRkxdUdllWM3PLCFJrZnMarhWu+PXuRe2XJ0TsCVE+VbD5Ji3txl+QRKAjuAip+W3PnyIzKjz/V03n4Ruu8CpmguKYavmc2iHwBgJbq5gaNfvqymFKq/KUan8hKxXdiClFxaxV6BKGwZULDRjMMIt3MYQAlot+tsdpARPYZbC8jPRMvbFlBiD/iUPiNvHU+ICWXSnk+4j23QpJm3IewytXYKpyHbBiMoKmuY3iLLIcjLRcMMWMPp+Hcyyt/AzyX4EnsKQIl31l9AseGbf6CnR3Ry9JNHp7dbx9f1NW3uIsIg3TZ4204QUVpyj4bebjQBD6AGMkEZLqHywodqfW6w34souPxXkmGsljawJlRgtAGFboN3KQoPkSsJa7fLEYUvOUItUMuh6uW7zU2sOj25rSUMDESMxgcH9ZMAm7d3B72seLypnqydK1X4Fgjd0kXgw48DsOr7duBYbE69ky2t1qqWiyofoyywlGuR4rCZynMi2V05/f2625BahLdBAwL2JD22+IJl7utxBphDR8UWNAy8NqC7CJOaVh0XVSX3GPTrVclzLXus9vbONpVp8vH+K3PN96f0+4z682pI9pR8TVWnnidsANXO+qGofs3nt9FmMVFjU///ncXvK/QTG32pEvoLi4WWuwddwiCsu1TzljmkvP/VsxmZwB+cjGDlt3faxqItBG7F8xJn9FevKFGxUFCN/WZZ
 GLW8wxRE
 bcpTBhGpglfZthgJ2Iz27m4GE4sT3JPTm5/RG+DFyzZ1/T4DLJvZTlHD+i9wZYefoC4vMreIT5b8lW2aOjTsszUOtg7GehvRjOj8tkynRLIDZdtWZNtmHyu7ZJgYfdscCNVFh/qt8Gwi+49da7MM/qawBvnjgMNglhNbKS+tH5mFMp9v9qhZe4TnYiR49itvALBJ82A8a+PnFx3V5EhBEFBXvQukaBruqLcSYZs0FvrWNTZdx5P2Xx1snwryzI/c5wNiYlfiA2jfK6pveS6m+AH+UvfFi/XbDJGLI+kbptJQFu9bRWElo9VW6wGigO7+u4bk4GPWOJs4aWmLgFAuUH5wStk1xy2KrZs1pcTfeidCxkhJ9YW00osU2w4Y7g1rWggWoGM16fANEyxT6DPhg13unatZk/QTEwX/15LXQlQ4y9Ti9Cti+WkrNghpvyj5beLRL6QELPXUoAj+zlQB44G9hiItclytYTtTb582AgDwjMsqhFTie3d9mQRR2lRQDLm5GgDLIqwlfd3da9Zh6q/+gmuWfPaFJ+DvIuR9AHPzHJVoD/GujAfmD2Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Chris Mason (8):>       mm/hugetlb: fix truncated copy result in UFFDIO_COPY
>       hugetlbfs: fix deadlock between hole punching and memory failure
>       hugetlbfs: recheck the vma range after the lock wait
>       mm/hugetlb: don't zap non-present entries when unmapping a folio
>       mm/hugetlb: unshare PMDs of a split VMA if allocating its lock fails
>       mm/hugetlb_cgroup: track in-use folios per cgroup
>       hugetlbfs: seal SHM_HUGETLB files against growth
>       mm/hugetlb: resolve protnone faults without a uffd bit
> 
> David Hildenbrand (Arm) (13):
>       mm/hugetlb: charge the copy made at fork to the parent
>       mm/hugetlb: always mark new page cache folios migratable
>       mm/memfd: mark new hugetlb folios migratable
>       mm/hugetlb: free surplus folios of other nodes on free
>       hugetlbfs: don't zero poisoned pages in a hole punch
>       mm/hugetlb: only check PMD table sharing for PMD-sized folios
>       mm/migrate: check hugetlb PMD sharing in move_pages()
>       mm/hugetlb: don't share page tables of a VMA during mprotect()
>       mm/hugetlb: count migration entries at fork and unmap
>       mm/hugetlb: stop accounting HugetlbPages once PMD tables were shared
>       fs/proc/task_mmu: don't clear VM_SOFTDIRTY on hugetlb VMAs
>       mm/hugetlb: use the VMA lock to stabilize flags for PMD sharing
>       RFC: mm/hugetlb_cgroup: charge faults to mm->owner


As I was flushing the sashiko issue queue, I got another 12 fairly small (and
most trivial ... god I had reservation handling though) bugfixes. I don't want
to send these separately, as it will create a mess. So I'll send v2 where I drop
the RFC patch and include the other fixes.

-- 
Cheers,

David

