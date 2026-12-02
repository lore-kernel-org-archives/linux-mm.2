Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D624606A684
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 18:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOnyTvg4
Received: by kanga.kvack.org (Postfix)
	id 854AE6B0618; Wed,  2 Dec 2026 13:48:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 82C896B0643; Wed,  2 Dec 2026 13:48:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F4466B0645; Wed,  2 Dec 2026 13:48:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 43D446B0618
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:48:21 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B5FD7C047E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:48:20 +0000 (UTC)
X-FDA: 85499928360.11.2F185F8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id D1C08140003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:48:18 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BOnyTvg4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796237299;
	b=IkGfWjrIcp1dbjyQw/IMAqXxGeH2Dr2mnjSmdkl77ll0Tj6nRjDyU0A749pelKMYs6bMTh
	AXtNcZZRRKrnM8hN51s8Tiv8rMs4jmiVDnV4WAoZb+kDV7MOMC3Xh6oNTd/42ib2nuNpCr
	hGuYWCJ5CW4WyFi4YlkRSV378v2KkgA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796237299;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BvafHnhmH8963AUEGMJZqkT5kpMWzVSY0YjdlGb3pCU=;
	b=VmdSsvcioV2D0A7p1MW4abXMlhf+GZv6k2FDJnmGWmvviuPyr3Imdvc2ZaZhnEq5hz+7f0
	ijeGNwI51STmijS2QW69psxYd+8HdsFcRrrN44pAuZSfF0oX+RBkHKkOQf/TzARXcfaEI3
	rRk1jD5BrfK5OgJczwP0hYNEmGUK3io=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BOnyTvg4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 117D1403B2;
	Wed,  2 Dec 2026 18:48:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FF101F000C1;
	Wed,  2 Dec 2026 18:48:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796237297;
	bh=BvafHnhmH8963AUEGMJZqkT5kpMWzVSY0YjdlGb3pCU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=BOnyTvg4wllYXnG0tzUIVYxlgvZiCvRSsS9vb0ApM8ocxgm0wjSC3WelQP1odLJOy
	 KWEg94ANCFAi60Luq+j/Z4fqpgmfv2S23M5AZhhI2WrdwWjLA4vc+Y59yKaJPPN5d3
	 wK9h7qf3k+wQqm+L9ILYY4aPKk+S+2ioa5Y8fYvuZTIsMdVd7U8etR9xYcw/qpd4cl
	 gJgBinNRTh8f8l89CQBssXoIhj4VJScOv1e/+tf/fFCXx9PPvfEVPknCHdmGSwyqUu
	 8Ah9ekMCYdDNn5oTsPO3R2ANxQDjuqsWRuZA26AzBz78O04aaZvgKN6vjnnyT2ORCg
	 u9ou5jlrsrBMA==
Message-ID: <576f3ba9-cba0-4f5b-8b01-24de4fa356a9@kernel.org>
Date: Wed, 2 Dec 2026 19:47:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 21/21] RFC: mm/hugetlb_cgroup: charge faults to mm->owner
To: Hongfu Li <hongfu.li@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Andrew Morton
 <akpm@linux-foundation.org>, Jinmeng Zhou <jinmengzhou22@gmail.com>,
 Hongfu Li <lihongfu@kylinos.cn>, Andrea Arcangeli <aarcange@redhat.com>,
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
 Chris Mason <mason@kernel.org>
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261125-hugetlb_fixes_2-v1-21-db27fd2f71a8@kernel.org>
 <2557ed4c-6ce6-4ca0-ac4a-14be90cb5288@linux.dev>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <2557ed4c-6ce6-4ca0-ac4a-14be90cb5288@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: i9ywyqhb37a6t4mzdqbtcwmrhaw8e6qq
X-Rspamd-Queue-Id: D1C08140003
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796237298-646310
X-HE-Meta: U2FsdGVkX1/hGAJIOHK4CR5JjyZb4rd6IHfhhxgHTZQEDegLyg2U+f4kf0rQNso7iaHCdsYxZaHqiT+ME2Qxz51gIYenCZigj5YgZ+dORojfYLSrbkEA8wbV5fhe4XzaRtZ6uie2wynQA2UzvTH7Yl68UPjT3WX8FA79ZZO6b5pNdlK2T5G91FzaBJgixaKU8wn4E4HSXkgafs2Z/iPsUJn0oc5RRTmfxfXDprc7Nf0P1iCwpFO0gsDVFxH6N8H8SxhkN97UO6BHo+c28JFfzfhtxubWps6liTnTs+IhHVVF9Ytq/hGO0tj63re6zOldVMzAxHykW8C28kmOPfE6XmqLsHUDJ+xEWPzpgOhQHtTaeE5CMsbwuo0QgYgg7AhDd2sIRoOVbQCflknu9QZG+vpPiNMVOR0zcGjWDyFYxmJIqJpkYVfsd2gjl+BNn17FQwSakjvGk1VNNDjSNG8AmEin0nBP7hMUV377xB71CvQO1Ys7INx3QAr6wuOwKSofMFc6sp80aHeVXt3MEkb/lGEeSxZF2NstMa9tyXVtmAceNf0X4c0fNLzKJdsCgaSSJFg4dXaW315POd5ozvXx1cb+Lef4tWk/FN92UjI6os/yHk/RnhEW5qOTqdFMKmqtBgJEIEzS7TqMnWtYEt7jFa9fbb2+HBPR6jMCqsXAGGCV5IqOVFqFRZ/iExlKxXyEmMesY7xKG14k1GEn1imBw7dwpTbxM+z6MMd44OJKhTGvL1iYla76jwrX/UochpjqWdDZvZB204r7Pa/VFk6IAumvbROwt6BlxAMsX4JX9nL+R/C+y4bX/S++MQnPywOsLtTvGPVZkTrmyc2dJaXwnrxdOO8BFIAZTv44+gKm7v9Axcyqs+NLnd5qRthOjRzpgvp2lzXPFXEfi1xUtFcGS6aGYJj8EaW2h1VLOC6gmQ+7WiN2meUfZniuro90TTcRVxz0HTPQw34oflQipi2
 SDv/kGlX
 t2wPb1UyetwozRaJ89lok6H+8LGzBrR8tCh62WzJKBmJakYAZ1f0qQLSG6my8zBvqy1LRFkFyWERttfr23uKXHCAi1V9R1SOE6a03XnDFw6rLWX5b4WOhEnuq4DFehwZ1qU1skZ16zKhQjRWvgtETlUabJCBkYMvSNxldm2WJrKz9CdXZXOKfNo3uybciXNvX1oZq5uX+RSZVQj0DpcHuL92TsahGuQJQwDzIrCSDwDR8aXUcBBESMO436A6PPR5Ps0BJsT5Hq4jVT3uh/UmfWi57sQIFzCcJn/dWzCkkFPTAqKg7/zwqsHdOg2AAHd0vOQ/UdsRr7oPXhEjok8ycAS0WIDfDyqU1OCt1B6LcvMIFwoTnG4O9O8gN4z/9N5K6mfafJFKcld731yiSOAA44CDW5N24YGHDxzC0mIPufParJ2/W541JvkokFzD5XrysfSnOEaY6xlYz391FMG7CA18lgN53H9skKwUijR4nXaNHzWGPhrifJEirLXXi5lbctshE286dk8oUQ50t15duU+wPqLmsRZCT3Lb4DLQayOwzp5/nbS6n9OClJK2BoGbB3DQpwuKavf04/+z/3VnxK3u23ileUn4zuyaVr1vI6bSis0Gk5cEr94wJ/JZJDpBEbnRw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Hi David,>

Hi!

> hugetlb_cgroup_from_mm() falls back to current for mm == NULL, while
> get_mem_cgroup_from_mm() uses current->mm. Should
> hugetlb_cgroup_from_mm() follow memcg and use current->mm->owner when
> current->mm is non-NULL, and fall back to current otherwise? Something
> like this:

That sounds like making it more consistent, which should be the right thing to do.

> 
> --- a/mm/hugetlb_cgroup.c
> +++ b/mm/hugetlb_cgroup.c
> @@ -287,6 +287,8 @@ static struct hugetlb_cgroup 
> *hugetlb_cgroup_from_mm(struct mm_struct *mm)
>   #ifdef CONFIG_MEMCG
>       /* Like memcg, charge the owner of the mm we allocate for. */
> +    if (!mm)
> +        mm = current->mm;
>       if (mm)
>           task = rcu_dereference(mm->owner);
>   #endif
> 

Ack, I'll fold that in.

>> +
>>   static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
>> -					  struct hugetlb_cgroup **ptr,
>> -					  bool rsvd)
>> +		struct mm_struct *mm, struct hugetlb_cgroup **ptr, bool rsvd)
>>   {
>>   	int ret = 0;
>>   	struct page_counter *counter;
>> @@ -293,7 +304,12 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
>>   		goto done;
>>   again:
>>   	rcu_read_lock();
>> -	h_cg = hugetlb_cgroup_from_task(current);
>> +	h_cg = hugetlb_cgroup_from_mm(mm);
> 
> hugetlb_reserve_pages() has a vma but passes NULL, so the reservation
> is charged to current instead of mm->owner. Would it make sense to
> charge it to mm->owner as well? Something like this:

I think with the above applied, that is no longer required. (current->mm ==
vma->vm_mm AFAIKS)

But below is clearer, so I'll fold that in as well, thanks!


-- 
Cheers,

David

