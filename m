Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A85A606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 06:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=LoOF4QUR
Received: by kanga.kvack.org (Postfix)
	id 543B06B0709; Thu, 10 Dec 2026 01:10:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 51C096B070B; Thu, 10 Dec 2026 01:10:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 458C56B070C; Thu, 10 Dec 2026 01:10:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 228BC6B0709
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:10:42 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A05BFA81F6
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:10:41 +0000 (UTC)
X-FDA: 85527049482.09.44BADB5
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	by imf15.hostedemail.com (Postfix) with ESMTP id 98C6EA000B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:10:36 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=LoOF4QUR;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf15.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.130 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796883039;
	b=ESMKqdpJFJJTTA16KC22J3/Quksh/rbZTpR/hQAjlLul07ABK1NZrjaY5BfUq0FXlqFSi1
	Yf6bJD+VJiyAGTJR8O/rFqzps5qmeXHjWzdhNWiwYyotmKFkJQ/b8JM5eQ9/dpLPSJF4Hg
	WycHZjusXrXRrtxhZnn+OFf8gyaN+LI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796883039;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PUWmv4ZJNUWhWfjm8PdmXMmOqWrJNlEK6xZRLtzpXb4=;
	b=0MCzV5ZRKl6h7sGm9+gcfB1b+AeCpnvdJM0AjDMSWa7m/Uy6tN3SVDx7AMx9Vj/ZEcVMhQ
	1SfVkdWolTt4I39GPsTriYmWNTUMtQI9HW4li1Vt+260eLFqFZSh+pDOMPfe3bRLAcRqjc
	DgW0AyU5bEdVPKHcX/TW7UHX8xDY2Sc=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=LoOF4QUR;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf15.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.130 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796883034; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=PUWmv4ZJNUWhWfjm8PdmXMmOqWrJNlEK6xZRLtzpXb4=;
	b=LoOF4QURVH/jIrIgN29I4hCKFtfyB8/LN8mY/98qV1lyBx1+QvtwjKj7ISVSF6VYH7vnMRI9eR+95LomNXd/Gy0Tqkk/+hKq5XIBQYJlkiHf+lW0EXVLVKI8scBGtpnXD5Q0W2/P7Qf/d5fJPtr+bw761X5GIncekCGl8pWCVMw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R901e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=23;SR=0;TI=SMTPD_---0XGvlE3-_1796883030;
Received: from 30.246.177.88(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGvlE3-_1796883030 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 14:10:31 +0800
Message-ID: <9d052161-9f13-48e9-8075-e49ee96d6c86@linux.alibaba.com>
Date: Thu, 10 Dec 2026 14:10:29 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH mm-hotfixes v3] mm: memcg: always move nr_pages on
 reparenting for all zones
To: "Harry Yoo (Meta)" <harry@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 David Hildenbrand <david@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Muchun Song <muchun.song@linux.dev>
Cc: kernel-team@meta.com, linux-mm@kvack.org, cgroups@vger.kernel.org,
 Chris Down <chris@chrisdown.name>, stable@vger.kernel.org
References: <20261208-mglru-reparent-fix-v3-1-d0de7818ba38@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261208-mglru-reparent-fix-v3-1-d0de7818ba38@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 98C6EA000B
X-Stat-Signature: zkiey9dgnhkui6jzxu5pf53uet5zmm8w
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796883036-896626
X-HE-Meta: U2FsdGVkX18Vm/ywWVD8caHaIodYuBLA15ZOj3FfH8imHXg3A9uBQgVROO6f0R9A4GVJQTzUztjIDJYoz0dP0Aptj6yuzFJxIrOhDfqulA8WnQ0Wh+ESWeHehnpGiNQsaz5jH5T8T9aqYNEhCW+2FJ2LyHOFqSBCfW3Nm6j+hmqKZCr/uMlmOT94sUZ6xpn+E6lIclwEanyWjkSD0pqVEq7vmE8PEYAJl1oHAcXsjKUvyAbKYeot+kYgCeN9ns0awl66zb25/ZRT592hkddOO4GPD1LozuyCKVKwc1crQSKAbVS7c0/b5k2WwXmjx08cWt8AErempKAQCx+V9FIojbq5EGTrkYCmq8FNLsedDOob1p9RfvoKNXflQ98gjWBSLv6IqYx996W0+GHbiMRi5DE714xVVxClOb7beP4YoNh93YDS2sskA6UvTjmTDqjWj/xK5nRliQRG7J3QTwgHr1+wh3PcYMYcrMM1fIhXWMyNqdg09j8C2TV1XngVOR9lXj7LQz1t3b49Wu+A1MWzriQFk+anNwmTUYRy/5dvoyLEyHuyrU6zdw+TtrLkzYhuOiOZ6WuabNP2mpTU+rkSveEITb3lNiainyXxYE0i5B42WANbQjRXb++x1UWjpCdZEZt4X4KLKN5oUgt+7mxVIwWme/tpZzmR1rrrlQLZlgr41HQztQaBPJxTazRQwzJl8RFlhTmZ0FH5mkJUFKrJC6C+XHkWFMAQFtVW4etOGNWvDgiTlMOx96piPtrM1s0Bc5v1ejEmrVD4xwdvYTt8/N8Qy9MLWnsQlkvGfjAcsCMadKXIEbVTJh4mbENgqOHzT4FrBbYW4MT7yvb7C7E3498PwvZVTc5ao6E2JrWcFiujtMo6rp8RLfZwYd/otgW9xFELCiKs1oqQhf5cG1sOBz7ziXkYX0pPobCfUohIxnnBCEy2jkPriSx6VV99Wt/beOHAs/uGHTLcNMIlbgp
 x3K3oYSG
 qSfu2nJf7LDUbK3JBaJsoGZBAx/PgC0kj1Oul1dOF36CbYjP9HQZrrMDpK9xaD/Sw44yeXFRYZoj6uHfPJXg49597dirbIYf6Otl3jiaAyYSBBnarr776Wkfj3OWrCUH9T6oCXSUKkxFvxz/pcSDY4k5wtMemWp27RV+1A+1yXpLWtdprvKJowTZ3iPldlwlnaBZ00rz9CUkfPbu7oRGVoRf8ose7UDWZj0Ad16fRGP5wTYZPB0VctaQauv5BwwjD+ciKMk7Jg72GmeAKVqe5Hm/NMEDCTUCh9TLqfXJ5JLEQX11eVjZqjzfCyMz/LXnEJmRTytzx76GzRytPQLbn9QsFFsLzpjHkEofSbLpw3tbW5uG+rRTh3kbBU9MKeKXuYTZMCT0s+TThL6FWcvt7xe6hM1EWlcjcJcOrMeZ1WJdoJzlFe1y6Rf8yz7r3rSICOPRi8cwNW8WZwe0Nt3v0E68yT6F1eZ0AIBV0IDe4h8USd6uRggKtEAxf5C/I+0Y1Dq+l/ZnFEC9g65g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 7:14 PM, Harry Yoo (Meta) wrote:
> When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
> updates after memcg reparenting") made the MGLRU page table walker apply
> its deltas to the first non-dying memcg to make sure they are not lost
> on a child memcg whose memory might have been reparented already.
> 
> This implies that the parent of a dying memcg may have inconsistent
> lrugen->nr_pages[] until the child is reparented. The deltas are applied
> to the parent first, and then the child's folios and nr_pages[] are
> moved to the parent at memcg offlining, so the stats become consistent
> again.
> 
> However, if either 1) MGLRU is turned off or 2) all memory of a zone is
> offlined while the child memcg waits for offlining with its deltas
> already applied to the parent, nr_pages[] stay inconsistent and will
> never recover. This also leads to inconsistent Active/Inactive LRU stats.
> 
> This shows up as a warning in lru_gen_exit_memcg() when freeing the
> child (it triggers even when MGLRU is off) due to a non-zero value
> in lrugen->nr_pages[]:
> 
>    WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: kworker/2:0/32
>    Workqueue: cgroup_free css_free_rwork_fn
>    RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
>    Call Trace:
>     <TASK>
>     mem_cgroup_css_free+0xc0/0x190
>     css_free_rwork_fn+0x121/0xfa0
>     process_one_work+0x98b/0x18b0
>     worker_thread+0x4e6/0xdb0
>     kthread+0x314/0x3f0
>     ret_from_fork+0x5dc/0x770
> 
> Fix this by 1) calling lru_gen_reparent_memcg() even when MGLRU is
> turned off, and by 2) walking all zones as pointed out by Sashiko [1].
> 
> When MGLRU is off, its folio lists are already empty and only
> nr_pages[] and the active/inactive LRU stats are affected. This adds
> a slight overhead in the reparenting path when MGLRU is
> disabled at runtime. But let's fix the correctness problem and avoid
> optimizing it prematurely with additional complexity.
> 
> Skip gens with zero nr_pages[] but only after splicing the list, as
> it may still hold folios of another generation. Document that as well
> as it is not immediately obvious.
> 
> Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [1]
> Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---

Agree with Barry, this patch fixes two issues. Anyway, LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

