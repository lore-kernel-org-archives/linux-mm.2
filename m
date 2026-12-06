Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC5C2606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 22:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HrW4/Pk6
Received: by kanga.kvack.org (Postfix)
	id AD4196B05B2; Sun,  6 Dec 2026 17:59:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A84E36B05B3; Sun,  6 Dec 2026 17:59:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 99B2E6B05B4; Sun,  6 Dec 2026 17:59:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 1EC5F6B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 17:59:53 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 93BB9120856
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:59:52 +0000 (UTC)
X-FDA: 85515077424.30.5FE1906
Received: from mta1.migadu.com (out-153.mta1.migadu.com [95.215.58.153])
	by imf10.hostedemail.com (Postfix) with ESMTP id 80316C000D
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:59:50 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="HrW4/Pk6";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.153 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796597990;
	b=YNR2h+ua7gHRUcWmrHH4+qPTqs0qGpTyT63rpCdPmDa+YAD0SdyPycEmwKvK3B1MS1+pSQ
	MgMF/7hfPt/+uefIqnpE8eWK5qvCzdS8HQ1UL4jh6JqitCoDiRdj/YNseIaBc0ZIqPrrRY
	fc7RPH6VFRzzste5lFtbOG27cF+h/vM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796597990;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qYq5xs3S+GPIbylVY5FKGvm2P4P7vghyQlvvypXiM4g=;
	b=g/mcdwON28A63YSMdEdAdDbINPk+lU9H6613+GBqhqCkIS/SUjYNZ85nzXS3zm7OsRmUAc
	JEzn1TZMj1psXPrbobcbgRUmAXKD9jiDmTQQPLLGalEsv6eYl67S5PnWQyTXcQUXInmp1q
	RpWjqxaEd5TGW+3ApKZwqBehHq32JWM=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="HrW4/Pk6";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.153 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=XclyseP/A5mOtI2FH1ubd5Id0usPN4EVujO6s/UKSfM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796597988; v=1; x=1797202788;
 b=HrW4/Pk6LbXc2eg2pvINLJp9Ho9Q2FKPZ9SxdyqcAy4D44XEyFH8gcdSnOw5IYxJ5XtWRASP
 OVXjhEa220hBghW3kJqfgN3m0C8EA6nf/yvUsftUS2LasKHBtnco63US+T/Q3bQ63Z9S8v5enMi
 gK2LgC54P/uDQBVJbExA0Y4s=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 873dc6a9dc379660;
	Sun, 06 Dec 2026 22:59:48 +0000
X-Mizu-Trace-ID: 873dc6a9dc379660
X-Migadu-Flow: FLOW_OUT
Date: Sun, 6 Dec 2026 14:59:47 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Chris Mason <mason@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dave Chinner <david@fromorbit.com>, Harry Yoo <harry@kernel.org>, 
	Hugh Dickins <hughd@google.com>, Kairui Song <kasong@tencent.com>, 
	Matthew Wilcox <willy@infradead.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Qinyun Tan <qinyuntan@linux.alibaba.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Zi Yan <ziy@nvidia.com>
Subject: Re: [PATCH 2/2] mm: list_lru: charge per-memcg lists and XArray nodes
Message-ID: <axXoylkVVgaJEKER@linux.dev>
References: <20261204173929.2355221-1-hannes@cmpxchg.org>
 <20261204173929.2355221-2-hannes@cmpxchg.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204173929.2355221-2-hannes@cmpxchg.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: xt6siuxixxcj4ko6ensjzdg4sxmqfgn6
X-Rspamd-Queue-Id: 80316C000D
X-HE-Tag: 1796597990-391524
X-HE-Meta: U2FsdGVkX1/fOOnrPmKmmaW/9KpU1rTT+uzZHgllCnZiNT0RhaXu8K1Rxsvrv1dqLyu8AxypTZzFkhxyjl7qeLl7tDR9yuvBsF2HVWPkN6LxyTs3QqvG/q8p5w/YooT+dcVV559VBBMg5DViRKcwC5qAwLIkyAXqxTourYsGjlddWD0j3nZqqbDJxqcS1rsgKKIcG9wb596lBmYGTD1qYFeBCz2rtdVYQDMf1p/aQmVJ7mkC57HT3D7AULC78aViVcZm0nQ2YR4G4ZBOfB/evVy0DMY9O4vsMvtvZ8JFszfEyM2KO9AchVOZztN9I9H9tiexBM9/NsPm+Gq2DHl0O1zMuxuVWBMRENmOV3CCI+g5Td5w16IqFZc5W9GG0O9Qi/dSuwcOMNGqcsL+KvD91jvbIM10a4Dtl+GTNOGNMZYHWkYwYoC88diW3NNzBTGsBKoT1Nk4weSDVfHR966jMSVprQmf7jiXkOYwzlGzQeOe6/FFLzUEfoJowqfFuMIJalwOlh8nvyv2nYfdeyaXjmToMJ/JWVu0xFD38lktcMMdgoRlI29HgBH5BlbTl0wA1iCvOKd9NS/fhpWLT6nA4cXQIG0eXfLz2ZmqqWaYhuPPgEVmt1xKQlY/G8xlM9vrgozsNCbgJasQ38wOogrQLtrQ6k/W5a4iN0wXlmtHaBO+LX2muIbEZzL/HKHdD6Onu435dA5nWn1HdMZp/qt5Aphe7gDMii5azrpof13/JRTAaptdo6UtzKJMXaiTR1ukyiatUlx//i0v2GUijFpDnGuEOHWph3ccLcjGBHBc/1H03dhugYkJK0kHYsAdUTFUCgnqdY98Ajnb37jS8nWMmbG4vOIgcH48LF4OZYVHnOUBxqA1wKTZWLidFCVSMHo96xdoKMUAqnKZ87HAG4FvYt7bk+1ZtOGaQU10NWAIvai07Ehh0VAL5L2heu7siXkUXkFdzvzyHQaChifRK5v
 KnuBeV+x
 GM/b55wYeVly340xacL7bk7KnNkh+Yb+sygI57IRVmusxVeKM4O1QDGZCXeRuXgP2TX9zV+qp3faSA2kZmKHjKC/hVTceVHgvhLY1goGsW3RWDIyw5ILPEaDWeej2TVa8IKHmxuP1F/roQrbLEa14qGcHF+MHalN+0usdp1Qsx0URZnJx+e1FiAQf9tDcgdT37k57NvrCaYi6jlufA1ujx5rt/P2bqAIp8o562zDhDTAhgteLqfAx+7wEvyoA373frKPbqxLNSEUrxjpDsrvmxTPxlznLwM3O+F+72htOR2bE8GVs+/TwbfTfMGHUlfD/+vKAuoZYoQPwjfUdySihXIg5/t1/A4fVHp4JaItvoY28aCZn7sdEmY2n1uWSr4QgGY7AU4BGpO8+T9auV0g1wsAglwVfm5mvdVKKIK0Eg0Apnv9Vkmbah6q8T+mgAlQdFL6trlEnkx8oOX85+hYxiTyHumepKjJjkzMNFbsLDC3IUo6vUrZ4XYLxYbITq2n5F/knKF8RPJr5eKt00KLx02MrgwrdPyy0V1b+n7oavzZS4HxqOg2pVYJlhR3IAI1Aq5P91h+uhPSe96LLtjODgEHxngSZNlaLSZPya1hd21gI4v8ua+kALQGsNJOM7A1d28N4in7G92ujYo2yIMcJOku+89PCwbkJjl0a7aMMe5ZqWFRLwMjoSXoFlsP53iWp7VfX8u8fM6SyZPXaVIwst8bV+0N6zZ2KDgomBKT+v3iBzTZkwDAdvLxz7Mbz2qv/LEZFm2zXWFXxdmG0mvAPYNeMinuGiHrkwsfeA+BGU4jP3tGaX62cBS0HsH0L7ZJUcubS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 12:39:29PM -0500, Johannes Weiner wrote:
> From: Chris Mason <mason@kernel.org>
> 
> If many child cgroups each create files on many filesystems, they can
> consume several times their parent's memory.max in kernel memory that is
> not charged to any memory cgroup.
> 
> A memcg-aware list_lru needs one struct list_lru_memcg per memory
> cgroup, and each superblock has two such list_lrus: its dentry LRU and
> its inode LRU. __memcg_list_lru_alloc() allocates the struct when the
> cgroup first allocates an object for that list_lru, and stores it in the
> XArray lru->xa. The struct stays until the cgroup goes offline or the
> list_lru is destroyed, even if the object is freed right away. So N
> child cgroups that each create a file on each of M filesystems leave
> 2 * N * M structs behind, plus the XArray nodes that hold them.
> 
> None of this memory is charged: __memcg_list_lru_alloc() masks
> __GFP_ACCOUNT out of its gfp mask, and lru->xa lacks XA_FLAGS_ACCOUNT.
> 
> Charge the structs and the XArray nodes to the cgroup they belong to.
> __memcg_list_lru_alloc() makes that cgroup the active memcg for the
> duration and adds __GFP_ACCOUNT to its gfp mask, so the struct and
> the nodes, which the XArray allocates itself, are billed to it rather
> than to whichever task is running. This covers every list_lru,
> whether the object came from kmem_cache_alloc_lru() or the caller
> allocated the lists directly.
> 
> The deferred split lists are allocated right after a large folio was
> charged. They now take the folio's gfp mask instead of GFP_KERNEL, so
> a failed charge fails the way the folio's would, and the fault falls
> back to smaller pages instead of invoking the OOM killer.
> 
> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
> Cc: Dave Chinner <david@fromorbit.com>
> Cc: Harry Yoo <harry@kernel.org>
> Cc: Hugh Dickins <hughd@google.com>
> Cc: Kairui Song <kasong@tencent.com>
> Cc: Matthew Wilcox <willy@infradead.org>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Qi Zheng <qi.zheng@linux.dev>
> Cc: Qinyun Tan <qinyuntan@linux.alibaba.com>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Vlastimil Babka <vbabka@kernel.org>
> Cc: Zi Yan <ziy@nvidia.com>
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> [hannes@cmpxchg.org: charge all callers, pass the folio's gfp for the deferred split lists]
> Signed-off-by: Johannes Weiner <hannes@cmpxchg.org>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

