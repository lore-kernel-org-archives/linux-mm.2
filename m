Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1310606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSGHUAqT
Received: by kanga.kvack.org (Postfix)
	id 048A96B05B4; Mon,  7 Dec 2026 13:56:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01FFE6B05B7; Mon,  7 Dec 2026 13:56:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E79416B05B8; Mon,  7 Dec 2026 13:56:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 78E146B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:56:52 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0CE3B1609EE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:56:52 +0000 (UTC)
X-FDA: 85518093864.11.9FCF2F6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id E545420007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:56:49 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QSGHUAqT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796669810;
	b=vMN7foqfkmfP8JP2YNiKb0AQIPZKKWTq1XbD3SXGr4pI5uX1256rv7jCIw9QqlA15y6CNm
	XNh/j5DCpu16Sbn5jzJPetqfaYZY6kBT2ae/ZNa061HYZXXI1qdgpMrcGKTWrHOICVgfxj
	1eTVykQ2sk4R0kK6UZVLOvTseL8eDzk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796669810;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+xQ2hnTOS20jjz7LsFC0Qo5u5eetkmLyrI2FpiBQCno=;
	b=0DSOlrF3/4+8f87BRUn0yPPInfTR/4wrtT7ZOe6L9AJcp2Vfp4kAoDCcTMhPAIpOoZZU8e
	TkYlLaPQMMAkEiXn2sxU9fvnULujIer07BmSdhBk91zskN3OdiY90MjEEpLs8YcsKxyhmk
	zKdwdhcYadrtK6w863pbTSHwbnq5MqM=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QSGHUAqT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 88E0F44549;
	Mon,  7 Dec 2026 18:56:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF3ED1F00A06;
	Mon,  7 Dec 2026 18:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669808;
	bh=+xQ2hnTOS20jjz7LsFC0Qo5u5eetkmLyrI2FpiBQCno=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QSGHUAqTX9pbu/sS+3OD+b4MgvOhorMaiXJ+wk0XlvI2/nzPBvyCYMYtdeYL3l9Nw
	 x5+sZ8AACuElnwWS6JnqxjgdpyhiLuXpeBqtE3keWXeQl7aS5f1unyantjvwsFRt9q
	 OXCWq9HK/Yl5t1JvNPn8J71abam6d9w8XpaUTfW9LaGFUqa6I23oELGuGRcz+niIPj
	 My0OvlyWdOXEJC5cqL1fY2N8I7P+35fuy8mVeL25QRI0+YreH+uOzT85opDGWAgDPP
	 8xtSTkXYxE2f4gs1lt2dadpHRyh3dUFuro/LR15HKSSoFnlU5X0DkKzxKY76+wZMDL
	 v3Ak1NJl80Tmg==
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfauth.ams.internal (Postfix) with ESMTP id AB7A7198004A;
	Mon,  7 Dec 2026 13:56:29 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Mon, 07 Dec 2026 13:56:42 -0500
X-ME-Sender: <xms:XQEXa6eYbcpVGTKSkxazbYLBJRzHZyQM1IIJQGGESf04hrUw3rknBA>
    <xme:XQEXa8YGKUlZSYLPTjcf7pUdsCBE5prYoPJ5_RxZL9QjtMuDd0YXWmybW6YKGyH2V
    ixt__FoBTwZvoJEa6rxHlKTJ4vMKVK9MB6iX47wkY5-joVCoRWURm-P>
X-ME-Received: <xmr:XQEXa37ILo5gEkplesH6Vxqqej1Pnh6vWgjuau3hWysjVCA9_oWP6xsam8w>
X-ME-Proxy-Cause: dmFkZTEmXPji9bUAbvtBgS/f39vYbXiViBbmYpunq79/ISoUOHzsvyK0++rMSMs0edI/sY
    3SDGdBFEyNIUUfJkZjl9Ie0X1mYud2ljeaqSQkg2g+YZUeU78g6hGRP3YHRK+h+OdFTBZh
    tOgDjrqd3BTsIsG0nRQAPAY2YXw+2gu7Vi9dgmg6HDUV/s2xuJM4UawGAZ+NCbiQ5CNWCA
    7HRFD9PSQKWYgGS7xT7wJfAZNXd5YZBn4POMbnxpSNQwjp585LcwCO+9qwbS0W8ySmfAss
    WELrVXJ+3HEdXzyMwGU4s7PT/bI1P8B3Ml9iveIYd9P6W1TH0j3xupxWpxxVdWBKcMjiAX
    G5b60hPeKzX3IjVyahN+ADkgIx08DfXkmesWJGtvMGeV5M81Sum2vHmfbqZlUn9XstCfq+
    Y9Bfj631BF8WFU8ba+Wyx1W6otrVcJmA7Hm3fp0hUHtw70VDKiNEwDnFmkCQSQrwSv/mYL
    dBXxCTAr0e2ydlVIziDyWYRnZMc1BA8iiwrYBcgnOpUoGSDWT5Gc9v1G2TS0hlTAcFKhFG
    sHl6XsPw9iG9tACAXyyOtb0A0yoevUhtBDmLkyYmKKTPGtXMy20VjrMLG73Iuj5C50ugS3
    /fCFKU5ZqWoL4/gP9bhVvKkqmokm2k1WOK/l7KwvVMgJ2drOoM3KFxTfTsGw
X-ME-Proxy: <xmx:XQEXa7-fquVnrthUAs495edeJGOkxIynIy5NEVUd038FHTfm8UM5Pg>
    <xmx:XQEXaz0cLn9xi3Ck4Dlq_JZ3PBS8mecU2FaUAX_ZuweGu6gnbc_bDQ>
    <xmx:XQEXa7RpKB4z0JWlWpe92H-6mjQNr6YWZI-4bwMrr18aDuV2S5gqAQ>
    <xmx:XQEXa-cNu0vymSPRqGQ4jrEo16URJhFNRa7GfSxh-HnZVtmw3ib96g>
    <xmx:XQEXa22wx6uAoJrem56k0cukUDeR6AAPSdWOI4LzLouFn3jQg8KN4FgM>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 13:56:25 -0500 (EST)
Date: Mon, 7 Dec 2026 10:56:24 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Balbir Singh <balbirs@nvidia.com>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2 01/31] mm/shmem: count only the swapped pages in the
 requested range
Message-ID: <axcBFKnzC3CBc6cZ@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-1-9aad65727632@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-fixes_core_3-v2-1-9aad65727632@kernel.org>
X-Rspamd-Queue-Id: E545420007
X-Stat-Signature: qek4coyo48kmk51s9hgbx6b4dn1g3k6m
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796669809-20069
X-HE-Meta: U2FsdGVkX18O5SmuxOmwIJY0TmAHcLZxqUDJN0YUAwk+Zoi/AJmCLgOP7GPKGGK4SWCyU1tLuuKYm7LbYNyWEf2Aw5lSe77ATHoqjRZYzuwYg8rrGvbjothOC5MRds15PWdoYE5C9VNkseiJ3crWb+rFFRnMOGt30mbFjMkM44ogzUeZ0vRdPXW8qE4MYkIY1y7DjRMOxSX/jp2TzrdCAqS+AFOg1wMoO8plRE+epuQz9uKMEH7KkW/OK+5cdmSUzLywgShNZisJWpb/ePC3PMvwIlJuv0CnvZ+khIRCCw2XHlvc0j/3PDlowZUD0R09WVzDhZ6baD8gNAtCcK6zUbPbpFbzqpEzgarRMlyUmfUzMzSyizqCAY++CyA2eMg3O5bvwpfM+NI5OTWrkNWei8nTU7DliLqGODkWwSnfDcc0RjNqe4dOPWyPVm781b1Bi/7AJP7A3hn5UO4s0SWwP2hypIFqgtG9Ee8+IHSSosB/tCnRElrJnlEL0HOTrc85OSqlcM1KtLqoElmakDoacTySr11sEsK6UjhNVeQ8ZWzLaE29IBlGC+2p6f6bx6ES0HFblv+iakzkl1EnuqTwIkddp/LnhuiZ+O2m3wFHV/TMqP2Z4nTg4bM5XvJIIO694xYimGDh+Z3J+kXCzDZGnu9CX+s4oj37KYKZ5pc7sVc2FtrQYcf8BxuHvMgVgZH6CWBa/gSQovzJRCQ46OG9UgTTvzUgSP3Rvmd+qyztcP1ZLosus+7IGdNJQHnN/+XNxASihm9s62NT77LieKLT3RQw+OcZJ+eOwNrdsNp3JO1crUeRSLZPYovu2LdGWW2Heotl472W8iVBTKGz3rl3YKVbwH9AklQyykDazPI9Gms2xgU5WXmYb4a47iF3EDL5EatzIOc2Kh8atbNz2OHSzlQOHCeY+UYFadanGWPKdiXfJXOJ+JIDn4QZCUB8NN7JDBa4+xkkxGzgLqpsYSC
 j4PRFsdu
 ziw/yunUdGJPcL/zHt0srGDtS4juGCZfAHN0gAfzWuZ1llnh4Su9JZK6OxYx5vXc1DG/EhegqxWNSxmxb33J0Kc4FYEMHZxkobeEWmhWwTr0WCD0oERZTQR3wIMvYhcWsW5yHd3G9Wdal26EG4HDIXHpPO3ZIKnOj/5B5qB0kbIwjHrEYf6JvZNH8pECBAy8qDuxD8QKIbGH7FSDpUgOiA7mIsRmcjraYPyx4KW1fHlGSP/kr7MYG/uessLqnvUmArGoilAZNXYC06Vg/IrhKslTC4nXsNVC3PC+mWMHI3yfaeY6oWnLGi6tvC+yKe2D3QROnbMD6Er6iHJu6L8ylK2VcglBAQwS1jSD3vu6FgyKUsO1NKqSB7N4U2UCaHhKfyhL6i52QszxiqzALWNpSAmnror+qcZ6uQ04/1QHeO3ly7VYY9V5UhN5PZVzyTjstPGojKvvZnb8Q9OZPXcxdkF2UQ4aYNjLV7w2H2I4WfucQzhW/zMSDTdGwrrFAuNAUqtmTmKHPEHbEWLWlrOEQYU0V55cIAuaUh545Q4ze4KoOfEWmG8ijqT4CXOKxMBd5s9txHGqoVUPYUJuDqi3xBPvhdMtq/51/4d0F/3a7hlx7OuqaQg1zbV06+ezTjITOc6ZrXRz4rlGhpRvFBHYfLNq2xzP9TRXRhTjjtSqZ8uOlSojpgZcSW7vZXGImIAbxwMt3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 01:49:52PM +0100, David Hildenbrand (Arm) wrote:
> shmem_partial_swap_usage() counts whole swap entries even when only part
> of an entry falls within the requested range. Further, when a walk
> starts inside a large entry, xas_pause() can resume beyond its end and
> skip subsequent entries.
> 
> Consequently, we can overcount "Swap" in /proc/<pid>/smaps and
> smaps_rollup, especially for private writable mappings where the
> function can be called once per empty PTE, but we can also undercount
> it.
> 
> Let's fix it by clamping each entry to the remaining range and advancing
> "start" to avoid counting pages twice, and by using xas_set() to resume
> at the first uncounted index after cond_resched_rcu().
> 
> This has low urgency, as it only affects the "Swap" statistics in
> /proc/<pid>/smaps and smaps_rollup. No need to CC stable.
> 
> Fixes: 50f381eccefd ("mm: shmem: extend shmem_partial_swap_usage() to support large folio swap")
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov

