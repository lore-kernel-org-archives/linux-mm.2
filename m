Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9DB57606A334
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0jO86jY
Received: by kanga.kvack.org (Postfix)
	id 42F266B0606; Tue,  1 Dec 2026 15:24:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3DF296B0612; Tue,  1 Dec 2026 15:24:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A79F6B0678; Tue,  1 Dec 2026 15:24:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 00F646B0606
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:24:34 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 778A6A103A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:24:34 +0000 (UTC)
X-FDA: 85496542068.15.74DB698
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 94D6E4000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:24:32 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M0jO86jY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796156672;
	b=zt1MXpPY/JZUrKIDYBT6jaJ01n7eAqLGazAV3KG6VDsd6zHJjZbP4ElVIxq794zFUTeCYg
	H/MuspuccoNrj0tx0CAbmz81JnaxJKhkuvSVw7BXv887tf6R1mDZBYBFm9JXtO6dtj7Rel
	wKnwBOLbh+KMe8r6KDiOImebfQuoAAo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796156672;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QYKN67UaJt5trXHY+ARby6GpAGRztScZ0xCnJOv17M4=;
	b=J7BtmszsXBmfwFbxgDJ2qthvxQO5YXYdDVCAZcA2WmKDCZQA2oYWSf4MymDsEk72KRTl1w
	KzCNvQOibWEZj970espu0lA2a5dj4yRu5YdPZCqzSCz5JCERcE79nHqv8USCF5+SDTXgHV
	7kn/pMJt1x2HjX2WfSB5rhNDsuYEZbQ=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M0jO86jY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B377C446DD;
	Tue,  1 Dec 2026 20:24:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E719F1F00893;
	Tue,  1 Dec 2026 20:24:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156671;
	bh=QYKN67UaJt5trXHY+ARby6GpAGRztScZ0xCnJOv17M4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=M0jO86jYUSZLH8C0G6yUpmNiSQkUoB53lq3urD60+/KVwy8gciMErq1QXKWoXNabg
	 Q30lAZa2eh2BZ0Nwo6/Nn4qfQIxs4nuR+J2rZBJtV3QwJhvV+ckaA5vtUSu7do8UHy
	 2HcS/RmteyQHhAi5ahl+as6Dtk1qe/PgDrUy4K70hE5cHmv0vLUi4c7Fxesi4pLKIw
	 F2wRsSJP9Z5B2Gqr8alVXokK6oSwcze0MslQ7lr1UH2BWFhjNHcPL0CIouYyVxqnU9
	 Up9kJbSAryY4ECpZrcb+rrrcpcZYK9fBJwiNqqXGl2XIj3LJ3RjulVQK5J+U4a9ltE
	 bawq54EY+Kiow==
Message-ID: <b1ccbb99-b796-45fd-8d42-af4a3e0d4788@kernel.org>
Date: Tue, 1 Dec 2026 21:24:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 19/21] mm/hugetlb: use the VMA lock to stabilize flags for
 PMD sharing
To: Suren Baghdasaryan <surenb@google.com>,
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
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
 <guillaume@morinfr.org>, Wanpeng Li <liwp.linux@gmail.com>,
 linux-mm@kvack.org, Jason Gunthorpe <jgg@ziepe.ca>,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Andrew Morton <akpm@osdl.org>, linux-doc@vger.kernel.org
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261125-hugetlb_fixes_2-v1-19-db27fd2f71a8@kernel.org>
 <aw7zsnRt4sNq3Hqn@gremlin>
 <CAJuCfpFr5_9XSwjbNdovgpPqBgE9C1tcvE38ayZv7iQQHywnYQ@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAJuCfpFr5_9XSwjbNdovgpPqBgE9C1tcvE38ayZv7iQQHywnYQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: zzoxsebdfk4p8qsee1gj9inei4iwrahn
X-Rspamd-Queue-Id: 94D6E4000A
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796156672-302096
X-HE-Meta: U2FsdGVkX1+FlZX/D5kTcM4D/B0uPsaRc9UDLuQkT0uccafYhJ8aXX0TkZGgTTWkz/lm1CjAbEen0DsfTUFpa3sgqPBbAbE4b9/C520oXv83RHXx9rETbedywiLtcUiXSAT/Y16sNFwnfvov8ttOv4GGoQlrz6ogHO7R5BN+0XzafkQt8OPU1Fnz79iwetXSY4VLsPbBz1bnALKJHmPQTXoQPECBuzXKVj40vrEhq4oNvh1b99gl9kKCKl0RbJQVfPJeEq/XX8YKaMo0C73ibwtegNXwSDgT53EW4nx/BX9ODRUn29ws5SpV8ptOc8HnZSuq8q8rVQ8vgBkLLuXY6hWOBDkZBwYo+mPpyWZ3dW+2CF3DYoF1Qb2ZkuHy6AVpecBjFSLoXFnSPj1Pvnh+eYou5ilM+/vOJIiSgH9QW81aP5/vOlYYGHFssmUQEVWn4rl8pArjvbQb6F6nHN28Shqxe2gUXz6Ank16gY9Eco7RRUxTOk8oXikZtDmeB1L5IoQcvtTr4mMqH5UrveFawotcvGcrulZyqTwRF5oMMz2XNsUgtucvnTP4B6ahgAeFRWdzrJAJz8Rc/kEJQQ08pWatrL8wcG8mZmu4CL0eUBqJztZWHMQuusufmCZW/Fbf7AijtBRiCCt6m9PkLpoqcufg6b4Onx1N+yip5RFGjEQ2Ofd/h4N3D3pGl4NAKzl9NQYWbB+jO8wUx/RnhrX8IRX0vWpIJaORyRw7p0jagJRUVVCt72a7rms0xS72zJ1UVIQfXA132dpvEhPpIxYjHGwEAKoVKU6YYq3tXuPIxlRM2VwYh14PA6MaPL3+0PazsBwAaveQsGFaQnkFpuU4J2sft7QvQ/Sd/kOUDIcuEjtdU38UIGBZv2e74RJurqk3PD0SH0Ym+cWGEXXtgdFWLMaAPvmkez6oUvmrerC2xV3Hl1FgymtIrJDkLFvGeTOBzDZ8VIVHslLR6GNSkl9
 jszSzVnM
 Qh0Z6tcKcJ/Rn/qeLlfSaUqRIc1dbsZmUZOUeqLLfgi1inKns+AnEzNinfkUEA5kXloqThGgoUIB5aCkTS2dPY1Td7PePT7Y31w9ZRMAFKHa9H6upe8FKjhUVz+9xuIEl6pw9QIg5fs40Etkoo8lrJtXFYiHEEjxp+NC4Tslbzc7tCXZMzk/addIeJMQpQFfH34mNXg+ubH5dXl9nPfJjU1cnBMHtK5DZ03y0eX8cSGTxLyuXkTo5fmMUesMkAQ9B1cs308jnNvCzQ40El3y3IjBSvUdcK8GIlcCD/2uDa++jzmeX79toHD5XJpK/2GjlYopSw5hhNH4rjPZ1gYpQnUMfLiV9CBb8mk62PBONj+NIQWHYRQbGxSAP8vR0VgGGeCE+cuX9Wp5O7Tt0RYDDKgPie9xv9e6A4vjuMCDGR/uEujMhRp95HYQaYxv9RnL0bVh1E3tySjc5uDAgrU5Fvhk6Qbl9BuMVwHv/eUZ1xJ6tXvSKkH3x8eQ6FB9SK4g1vPkmo7m6PtYeR+4ULP4cCWl8MSnDGtFRn8mA7S+ATK/M2tBi9ITY20yPJw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

thanks for the review!

> 
> Right, it does not block on contention, it is designed to be used in a
> fastpath with a fallback that would block.

Right ... which is similar to what the hugetlb scenario wants. trylock, if it
fails give up.

Just like giving up when trylocking the mmap lock fails.

> 
>>
>> Right now lock_vma_under_rcu() is the way (TM) to get a VMA lock without an
>> mmap lock already held. For now I'd like to maintain it as that.
> 
> Completely agree.
> This patch does not introduce a new trylock functionality. It just
> exposes an internal function, namely vma_start_read() to the outside
> world.

I disagree. It exposes a reasonable function for a reasonable use case: try
grabbing the VMA lock while it is guaranteed to not go away (munmap etc
impossible). Just like trylocking the mmap lock.

BUT I agree that making this available to other users that might just abuse it
is not good, and the use case is likely not important enough to optimize for
this at this point.

I'm sure we'll hear about this again if it affects real workloads and I'll let
all of you figure out a better solution then :P

Thanks!

-- 
Cheers,

David

