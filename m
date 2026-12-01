Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5842606A327
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HdILwJ6/
Received: by kanga.kvack.org (Postfix)
	id C1D746B0679; Tue,  1 Dec 2026 12:16:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BCD856B067A; Tue,  1 Dec 2026 12:16:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A6F056B067B; Tue,  1 Dec 2026 12:16:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8035E6B0679
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:16:09 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1D53C1C4A84
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:16:09 +0000 (UTC)
X-FDA: 85496067258.28.AD34361
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 7CE814000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:16:06 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="HdILwJ6/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796145366;
	b=7o/AjiLl9g074tw8RfY1EaDRWb+I4T5Bb/Gr1WL4iTKGuNpz1HigbOH8fHgovOku4VJj+1
	Q5xkZmX4JM5BhVPB0G/NuH5GlWDx2GtVCSOXzvQE6ZfJ3UI8TKETZsqXaZ+aX3mvT32lmy
	rZmY31vU2II3ePhlTd6ieP6UVgipOx8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796145366;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KS3aSUESfMPAeTT2QALJ0+m/Yxk6Mn2t+h6Eu/AxSrI=;
	b=yCXwyXqh/CLYrrOqtW14Wkp44T71pQ8eNGHYNHvXv+hnIqUhHQL19gi/P8sh6YfM8JEJ6J
	up6AoxUXeJnsN7DsEf5WULrGeDLIwX5eOBvp6SFzbssrq/hvLpnq6EYk4MCZxrEMH1xDNc
	WEBXCSD4pBkz6ETFBRF+ooRQhTr5aEg=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="HdILwJ6/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DA75F416EB;
	Tue,  1 Dec 2026 17:16:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E548A1F000C1;
	Tue,  1 Dec 2026 17:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145364;
	bh=KS3aSUESfMPAeTT2QALJ0+m/Yxk6Mn2t+h6Eu/AxSrI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=HdILwJ6/mpBKDbzbZMaVKkbIRaTtR9Hxg8q1p6ZH4UbhF1ilHrGjejPaeq0Yi73NA
	 vLIixTx7JUTeDnsCpLQ/ft/2S8NJFi0jOdAAoDjhobG7XFRafC8oIu5uSuR9WeY1bN
	 OCCO7K/LaDi9rWhGeTvc4Zcsgm5HroZeqkObgZZTgTNNNUp67FJjXfWSbW60yrBUYr
	 FB+aOLVfOwB6ZzeTE1vvnew4fYUEJ/g7pOIbU67koM6LHSXG+X72x3sQlaXZDh7neJ
	 jr31oZxRf0K5BLltxj93Ibutc4aaNPwavKXFiSKwPVclosXlXil2N5FMNSA/WTCKyA
	 ok1XyYROd9iOw==
Message-ID: <2c202587-3c85-4863-8d3a-5a10a007cb66@kernel.org>
Date: Tue, 1 Dec 2026 18:15:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 19/21] mm/hugetlb: use the VMA lock to stabilize flags for
 PMD sharing
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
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
 Rik van Riel <riel@surriel.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>,
 James Houghton <jthoughton@google.com>, Yang Shi <shy828301@gmail.com>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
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
 <guillaume@morinfr.org>, Wanpeng Li <liwp.linux@gmail.com>,
 linux-mm@kvack.org, Jason Gunthorpe <jgg@ziepe.ca>,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Andrew Morton <akpm@osdl.org>, linux-doc@vger.kernel.org
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261125-hugetlb_fixes_2-v1-19-db27fd2f71a8@kernel.org>
 <aw7zsnRt4sNq3Hqn@gremlin>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <aw7zsnRt4sNq3Hqn@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ersgxkn6uz475gff7oo8iwgzq3yz967w
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7CE814000D
X-HE-Tag: 1796145366-130824
X-HE-Meta: U2FsdGVkX184xPzpUHWsSq4nphoxvgna9h+Xgnz+BVnUImrFguxlIX+a3kr918bAn291LYbRnB/PaZtporvvAgV2kGA68FlWjVNcH+1zygZZTX12UaBWxJE+7tgCoDppLx8X2YOToCgI+Se7JatwHrF7hBYrSGj3OJRpgfOhprSGcisa2gg04GjJKGNMt43Ionbs/I3Vd2XC6OohWI2PNQFBiPqfxomzrnhtrr8iuMOO6tRVoNwCpLdS1+X3tci7OAc1MZv08rwJQbZI0MA99LvUPoZoB42+WSsN6UqEj0NTOQ/1uzoyjVXv4/RK4Uk3ElR96j9yxAUiSDpYQA57EhB5d6QuaKmFVjfq80XvC7b4HlQuHEJqm11ClTVtSW63BAUUrsDAzpJZ4tfU222AVTWBhZ76TvH2AKccTQSNrj41mE5GTrbdoSOanWynZo4jfGMX4YJVZfVhjNpDH3+6M6PbZ+PlcsLumkWLEdW7nJJBQaqSR7pC0pq5a14kByIuGPdWDIB+4O9AVYaWWZLN5LkQPvPdGkkkheJ1JKs6nLZ1c8VdGtetApiC22/wPFeBE/uvsivy9uavTyc/8OKbSj72RNlrZlD/PpM5DPfFLJ9+4mAd2aGHegqtxHxASoIQCUXOTSGoAJCw1lzFaT6z28ftU91VZYwi2Xt/drJHAIeeP/20YZ7WCTvmSb7AqS1piP/qjM6pqHF7s8QFos++UVgDy8YMw7YNyrhP5sBJ3fvC0FoI1DdNX0gv0PBSp9STrUuoPXvU3d/2GB4Q6WAoumIoAnNLq9hs7MjQ8xNPIHezwnDtKgdOXphsvSFgKpyWmuJBxgWp43Hq9yXDxUpv4S5svwKRb3TEXkZgpHdDsSLPm89uo2jgQLiG5EgnER+eH1/SHm6otnt8SouFoBJU1ckQlcnl2/N51PWPGtwS0Gw1hcab4CaDOAVPYUHSs0NyAmbJtCT8L84l2E52f2z
 GYmjxxyF
 yGHkV5nh8thTCshJX7lNMlKfolz1KS/5h5WsSw0XuNf0GGmTpm+lfpdzM6WQr0Q177gIKz11STHPhjDHa19UrUVWkh73NpI4TqfRnORDuBKvHePOO2VEhiG3i8OTbVTbDkJhanA8WDxHpiE5KJi7jSS64y46T394j7ESo1nfEahsQOcmFRCPpww/+sC+4qLd8J8WAzLRICxF8P0zF4kylw8NO9fUxXHUepWvrwLXEDz0CsW81IWeQYJzRE0/WL3Mz50Qoe2Hn4LLSDeVvuP5g2m6NhEndRwOD4C2xqIq+4s/s0c+U1fo+L+raP1NtNLp+5FFLfyOjs+EmjzLSh05HrnWbC3dVbHSY5ZH5LZx7gbRnyFE0IjAAleJ9D2k8nyJcvxHjB6EZl/vDOEVMvQ1F+8LGfv8Qqv4TJF+nUEGCHfX9ouUg4oiX9duQMK+4PX3wTXaLgSL4bfejo4ABksoix+ev8Qrbb3nWaS6i5lPaTkBEv1Wh1W/E9eFfpN1/fdJR8Oa6+wd+CEEWBRySVqDy+Whn1RiY2DwSc35x4wieK3IN65cN+GEBJpjJaQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 17:50, Lorenzo Stoakes (ARM) wrote:
> On Wed, Nov 25, 2026 at 11:33:17PM +0100, David Hildenbrand (Arm) wrote:
>> huge_pmd_share() currently only shares the page tables of another VMA if
>> it can read-lock the mmap lock of the corresponding mm. That refuses
>> sharing whenever that mm is write-locked or if the mmap lock is
>> contended.
> 
> Is this much of a problem really? I'm not sure this change is really worth
> it?

We'll now no longer share PMD tables if the mmap lock of the target is write
locked or contented.

I'm not sure how much of a problem that will be in practice. I guess in the
worst case you end up with a couple of sets of PMD tables. So some more memory
consumption but likely still a clear benefit.

> 
>>
>> mprotect() holds the VMA write lock while changing the flags and the
>> page table entries, so let's read-lock only that VMA instead. As we hold
>> i_mmap_rwsem, that VMA remains part of its mm and cannot go away.
> 
> Ugh lord :)

Tell me about it ... :)

> 
>>
>> Add vma_trylock_read(), a variant of vma_start_read(), that does not
>> require being called with the RCU read lock held, and will also not drop
>> it itself.
> 
> (As discussed off-list)
> 
> Hmm you're not adding a variant on vma_start_read(), you're creating a
> completely distinct API for obtaining a VMA read lock, without a fallback.

Right, no fallback needed, because we just skup in the caller as if trylocking
the mmap_lock would fail.

> 
> And one that relies upon the caller getting things right re: dependent
> locks.
> 
> And given what we've seen in BPF recently, it turns out people already find
> ways to open-code things to be broken so I fear what they might do with
> this.
> 
> Also note that all VMA read locks are trylocks (yes I know a lot of the API
> stuff here is a mess :)
> 
> Right now lock_vma_under_rcu() is the way (TM) to get a VMA lock without an
> mmap lock already held. For now I'd like to maintain it as that.
> 
> So overall can we drop this patch? It doesn't seem critical and hugetlb
> screwing itself over by being built as a series of hacks-on-hacks seems
> like a hugetlb problem :)

I'm happy to drop it and to see if anybody complains. Using the vma lock when we
had one felt like the right thing to do, but if this exposes an API that is easy
to abuse by others, then we can just defer it until it is an actual problem.

Thanks!

-- 
Cheers,

David

