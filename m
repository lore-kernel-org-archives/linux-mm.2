Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8AB0D606A32E
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHRi0Z7/
Received: by kanga.kvack.org (Postfix)
	id A91786B05BA; Tue,  1 Dec 2026 04:43:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A69D66B05BB; Tue,  1 Dec 2026 04:43:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 97F196B05BC; Tue,  1 Dec 2026 04:43:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2357C6B05BA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:43:10 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AE0FBC0E0B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:43:09 +0000 (UTC)
X-FDA: 85494925698.10.9B6FA69
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id DC89320009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:43:07 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="fHRi0Z7/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796118188;
	b=30+54DE51+Ri2n5mHNgUVNC4zyWbZ34YeKmu6v0Ws2M6DW+GfVNVwKJoUx+Q9S9OE4zYSA
	pQrUZDUqrLgxVvlMCTCUNJNf5coMnYfkL/q8j48ZT00NadENU6IcA46fR9hb9+h6VstZNA
	3fe2LyfoWS0nuUNitWpBZOoPDUDQRK0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796118188;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JKeDEJLGauMTrera/GgLKXzXcNCxz595EKhU8UdH6Eo=;
	b=G2mmK9cCSV6RspP1OrWV9WgdmJuCX8Jh9G7AAq3OrqqC4DmPvobynD7bIaj60/bC/6TFzl
	wACXIGLz1pj6MDfjQVdQ3Iwe5fc4ZiW+MFqwSwNZ7NaF2B3V8EavGb0r6UBjzikb3AD54Q
	igVwTDL1F0K2+l4LNphILfvdrvY0iEY=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="fHRi0Z7/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 248F540585;
	Tue,  1 Dec 2026 09:43:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8B001F00924;
	Tue,  1 Dec 2026 09:42:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796118186;
	bh=JKeDEJLGauMTrera/GgLKXzXcNCxz595EKhU8UdH6Eo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fHRi0Z7/p5rO6U5b+G99iyaSOd19647G6k0pKHQoVXh0uahAkNjBM5cMFvZ9q2N1Y
	 +VBvm7MEpmr4bY6fNlkuV2iZ4Pq/GZ/COcHMvgdPGLND3W4dBIkwsAhdTU4L6AIiY0
	 qy4CJYNpxsStDLfRBpMH2/B9sC8WYB6j0xNmG9rqK8lVkEzggYOpJz7xc+lU7YjQZ4
	 dw9xRWmD8mr/C8XygVr8BmeoOivA6zFMzrZNiirqKust3/M6YbybFiK7WflnMF82ZL
	 hgF6hp/RhdtWM2XvvWrLSOTyeCqU5hnn2Rfk02C0G39kbegjLCo4TurfvrEL5PIbwS
	 bvoYox1/WW7sw==
Message-ID: <e6110cf1-778f-41c2-b555-bc27ea94029a@kernel.org>
Date: Tue, 1 Dec 2026 10:42:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/32] mm/shmem: count only the swapped pages in the
 requested range
To: Zi Yan <ziy@nvidia.com>, Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>,
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
 Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
 Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>,
 Song Liu <song@kernel.org>, David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-1-f66094116801@kernel.org>
 <DN88G7VDHS58.126NH3KZN5OMN@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <DN88G7VDHS58.126NH3KZN5OMN@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ufq1w75sc6n5etdnu1n361ywat11uj3f
X-Rspamd-Queue-Id: DC89320009
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796118187-91283
X-HE-Meta: U2FsdGVkX1/JHwML2hi3OfzvHx1d93OwcKkQgYmhDUYj3rAvu79K0E5uNo1MPcIGTzU3goqvZpLiDixQoJiXj7UmShrc5I/QFikpeJ9upiR0gpqV62eac6ja2EdZs4RpM83c6vhgT1s2AEFZCWareKSngDVrVqQAXCr7e8SyfWsZ3uFsxyWnU3CrrA6irpaQxbnnCWrRcozPPJOFFlowZEoRywqsfEKozIT+A7yCbFZkAky/jOcZrt/IViuCom4oXkEA9wJ7bpmPCEKZMqCoI3f437O+siRfPwy+7sepCApo2u1RtHcdDShfyY3Wl7PLjW3TBVYIzWtWpO/4dym9ynMZp1aMKkpJBvCpx8kRnzlRjukOQgn+KJIGPHvBKcrF+VQh2xZ8PTm7nClFLYLodN78tsidt4UFCMU3uhNMo2V/zYj776zn9mz1wwpIho1R+woG4BoYUZf494DHTH5Ie8mHWheZmdS9HHuIvg27OK3JLkAX+KEeHjySo+vwE80fj5tmx3NGy1/Pq13y8xvTVPPEY5z3x3Zt5jLL8EZ/reu+3wrYVBu1FWTI/w79bf0teAuzxRg8CiRCEF/sx8CtUkDDV8rC/sLl75dOyjsYJ2OgThqcZRd7Aj+xkyafARdwQwok+oTsjbP4N++RRWjIA3UwjrwTCiWpNg4gw1NCoyKKBdQwDlGAuizKk3zF1rO9dSZxlBttne/sjZQ8wqef5OyqoKuYXTlwox+N2U3iSq4MmoEA6AyXT/sM7mr6tABltgYjrAJEDfzMX/SA/UF6UQI7AXC+Oulc7fZwz2gTVAnRbGM5pImCvXbcSsvDqzjYlaLEtdR/D5kMUyzUW/d0VVznKQYpsNG4tocDPTdP6cdYcLidKcr4cmXJl2eNBarEaMLlnQkjQDfHcouEodFAh5zKkLKKB3XE2vVx6fV8FypvvKIZMkV/0bH1ZBzxfKF9ZOTX5c0rEWFxfus1kMr
 +XGq38Qd
 ++1QJkK2ZSGlvTcIvwB4DNU5+rk9M5FPsztkHA60TD8qJlgnmKIfxHyqKqsNxL0/NJEh6Ls3fmErOeduSjjkGG27cfM2Uf223wh4Ck5xd2QR4tUD+MpZMOrlPlEvuzMx600irlovqr/qbQ62mf/WfxizOfifgz2JfqTkd61sgp4v4fPBa1yHYJgvXj0H81/6+AB1cmTQVmdfnAa02QD3czVW6TitGoFs6aZyg+huhi4XAqhvPHu4WddcphXoJonvubcQQ1HM1005ll8d5zXBbZUuCorIzUmvBuO5N2LcCkXbcEfp6vwvUSi7tkPugFeUVouFSY2oIkLzYAp73FSiwHY1O929iD4kVFbxQx31DF08VLmY4OVnTasRZEZkEXydYhxfhmU4tRxh44B/l4ajFLntRf34pXV6k+XKw3d83j4vkCCE5NHVpMCNAijJYzZVnh+CLpE4XUhsgJt2ceabLIQmIJigixWGBNyNMbIaIC5JFfXTLNJo9I7zVm8Nc1KPbohtP69es5tm9yfLQ/AQuA46UjMVUOt9Vm6mFgGKv0F6rnnkfDazaR8LhPgvFGcCExiqhveDqHj0C2z5zbPWUMaNNcL9GLKUo1lQkIF8vvOTyUOo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 04:41, Zi Yan wrote:
> On Sun Nov 29, 2026 at 5:06 AM EST, David Hildenbrand (Arm) wrote:
>> shmem_partial_swap_usage() counts whole swap entries even when only part
>> of an entry falls within the requested range. Further, when a walk
>> starts inside a large entry, xas_pause() can resume beyond its end and
>> skip subsequent entries.
>>
>> Consequently, we can overcount "Swap" in /proc/<pid>/smaps and
>> smaps_rollup, especially for private writable mappings where the
>> function can be called once per empty PTE, but we can also undercount
>> it.
>>
>> Let's fix it by clamping each entry to the remaining range and advancing
>> "start" to avoid counting pages twice, and by using xas_set() to resume
>> at the first uncounted index after cond_resched_rcu().
>>
>> This has low urgency, as it only affects the "Swap" statistics in
>> /proc/<pid>/smaps and smaps_rollup. No need to CC stable.
>>
>> Fixes: 50f381eccefd ("mm: shmem: extend shmem_partial_swap_usage() to support large folio swap")
>> Reported-by: Chris Mason <mason@kernel.org>
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>> ---
>>  mm/shmem.c | 24 +++++++++++++++++++++---
>>  1 file changed, 21 insertions(+), 3 deletions(-)
>>
> <snip>
> 
>>  		if (need_resched()) {
>> -			xas_pause(&xas);
>> +			/* Resume at the first index that is not counted yet. */
>> +			xas_set(&xas, start);
>>  			cond_resched_rcu();
>>  		}
>>  	}
> 
> This part reminds me of Lorenzo's fix to filemap_cachestat()[1]. But
> there is no fix for racing with collapse/split like [2], doing
> xas_set(&xas, start) regardless need_resched(). It is about smaps, so
> maybe it is tolerable.
> 
> 
> [1] https://lore.kernel.org/all/20261111-mason-migrate-et-al-fixes-v1-2-3d2454362e8d@kernel.org/
> [2] https://lore.kernel.org/all/20261111-mason-migrate-et-al-fixes-v1-3-3d2454362e8d@kernel.org/
> 
> After the patch, the xarray walk code looks very similar to
> the filemap_cachestat() one. So
> 
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> 

Thank!

> Later, we might want to come up with a common helper for them.
Yeah, some pagecache handling code is quite unintuitive ... I think some of that
needs a real rework.

-- 
Cheers,

David

