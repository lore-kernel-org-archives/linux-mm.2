Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D602606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYQkjzm7
Received: by kanga.kvack.org (Postfix)
	id 582A76B05B8; Tue,  1 Dec 2026 04:40:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 559FC6B05B9; Tue,  1 Dec 2026 04:40:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 449D46B05BA; Tue,  1 Dec 2026 04:40:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CE2026B05B8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:40:43 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5CB45A0DFA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:40:43 +0000 (UTC)
X-FDA: 85494919566.27.401DECE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 8CEDDC0008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:40:41 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oYQkjzm7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796118041;
	b=Bdsyhfy32Z1ycbqLUFwkX1rdi960uqbDilMU4gzRaGVjnLxJC2X4BS8eWls78OAdZvFhyp
	hfgdg0RLGEBymnGzO9PDPCKur1tf9ODmJ7MXjXcgsOUZFyYTTC1Fwh3mRoxyTpbgkixxKc
	LVcnMcpxP0PaLu3B6uG7IWFuS8fYScs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796118041;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XcktLPyizLbpTbcGBz4It5ITM0QtYGefJFnTIw7JfdU=;
	b=t3ByWiG3xT/wpKhnaSJLghRZDyGxl0heoYTzpGiMr9C8UYWbibAoRG06v99BR+IKqeXfCH
	IAyFJkB79cORA2TIjUhy6l0Lz334/eWlEIfbufLwM4C/ARPKOA4S9906ARFsVcY7MBwPhq
	4IQyLCydC2tYUTYV5NNW/popyUERP5c=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oYQkjzm7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F02A143748;
	Tue,  1 Dec 2026 09:40:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5BD71F000C1;
	Tue,  1 Dec 2026 09:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796118039;
	bh=XcktLPyizLbpTbcGBz4It5ITM0QtYGefJFnTIw7JfdU=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=oYQkjzm7DlMsefzHF/DDR8OkHiQWckyft0AgcvBhpjjw3cSgqBLx9U/UUgyzcX5H1
	 rLhiCkpt6IfjqAtq7mThwV8lARwy/WZmvJkC2EoemWWu2C+mDHn99IFtIRw/61HDNW
	 6KBSopqa3mclS5bqelfP29XM/mkyfauWI1pave3gGi0K4VRPxvghb8PdasQFeynE2O
	 gF4uUudpecIiL1SJk0Qi/Vim8WrHfJbGZBgvCgQ3wFQh14erqgq9B2ED/9UKGO+i3R
	 5HLFaBJ+q2H7QpC+aZPwv3eachX+zKSXmucl4jXZ7fAumEQxdjcPTPNON15jNRvEzr
	 08prowlKvMmuA==
Message-ID: <0b0086cf-456b-4db6-babf-3841c50845bb@kernel.org>
Date: Tue, 1 Dec 2026 10:40:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
To: Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>,
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@hansenpartnership.com>,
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
 Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-cxl@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 SJ Park <sj@kernel.org>, stable@vger.kernel.org,
 Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
 <aw2cCGYgk7XnIbv8@devbig011.atn3.facebook.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <aw2cCGYgk7XnIbv8@devbig011.atn3.facebook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 8CEDDC0008
X-Stat-Signature: 1ckpj8d5kadenp8zf3jyq8ex9ubwe6b8
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796118041-578167
X-HE-Meta: U2FsdGVkX1/Fc5Jv3uNNQ3BPOUvwf9wbtgubG3WpdY5F/U7CT6qrNZn5S7lyADfKZU1EL4AchTjgQogcu8evE4qFNZlpHgWLkMWIHs2UXnKCVxh7DLdYaiBlr8w6PEB3Y0Nhn0WQqPwUz6VjMgYT1MbbgrifA+6j2xYupKkRW2+KgNJhqgpgUdoHMurVq+CiMU1qKb9f+pqqmhGuwjNLpBDNQmNPb12xU7NAFowQMjgIk0UNFo5PLyEm5d4rtM/GHEy0Nnoz1dxmiw/yGUW5n1yrRtmnvuwq+BIEUW+AtdOtv68c7YXPkDac/WuoMIvCVITWbyTgiwichvQMQUkwPVs1wIaeAmKGySYtlKlmNmvEhVVYukqE5cyyB5TtiMJEbdn+e/OhMUsa1RI1lyjKVIXBBUHf/5NCB1CUCL+w5JahDncChtNDr0JMmbrHsWC/1OTSTpGgxMcCG4CEFZwfFXfNwN64munY3mig8+EHj+lX3pbl5CITZoxKGdLF+nMFGDh/9SJYnB7LQP1ROF53kIA+882mYUTVsmxCu7nIgKm/Q3yuiZRWwOQI/5oMZvyyVTEQGeIk+0AyVq+ln7RPZeDPkVraenc2hKkF66BijWIk5xp2YliNu/butoK/WOwIi0W3mM3L2BvphyabloqXe3lsACv8QbaHHXqGrgM+fGZoTKoZC5U+LHPu+cPmA6jwULIU+tZqT/Q4aRpn13E/3idirTADbHnWgZU27ybHyw9a+K5b33Dn5lx6LjodtsR12XHunMYyC7THg/oFN4XY3/Nw88q0E1fA4nr+2PXesLudT1kWqkyTKNSA8L2tyYpvWvCJ9QAe9uIUD8LaW+JpU13Af+F3r2plbk7SZEiwEKLM/kQPiFX5OR6KB406zi2SnGke3gIX31rgTW8mhtWjqa7WferAROUm1YV2fGOnrmVsUdcDT/1MsPyKjbcdNMBImY/BHPnqYHrOLyxuMgq
 GurJDBuj
 vhzDNLbXbLcoByLQ06O2Oda/RnB0UR4oPOp+EPdN1fJiAK8lSIE9tr6bKOAjwT43YSPxgcmZxxOFk/FfRSD8iBGbSm0zDgv4aLMbhpXf5jWAtxa7vuy5wneUbQ6xkjsggzU4JFZGFpEaqaj9XCv/kpZCW784hQ2WfhuLBtC8xMEpgQtJVu0ikf6VPIimEyqwUmdjfVv034pUrIyiE4ASihir1N3yF4h8b0OxfCa9iWd3VsDk72Zr+w8kZZfUzKyBX1AVPS8B/vjSE9w6xbaFiEIJhgUu8xqEmAmnq42gpdc3bnLHKh38bvdIugRciFj0aaTHd9HZufBjf2SLNVgWOz+ZC+pgsapsVt2HyEGH3xDA5OibQ1u/oUbWu4eIYxEhK9zN52lyw6UYSsdGVXHK2YPh1JLXBdtjb+jGHtolfyksSymlfiVK7t46fb75j3goN89XIm+vhkFOOKOR6dRtKNnbHiGj1atWaMCzblGBC6m1yjznVoZWEOl4obaUpi/QPIg7kfGcdSEFO8Zk1fFXjryvAKw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 16:55, Joshua Hahn wrote:
> On Sun, Nov 29, 2026 at 11:06:56AM +0100, David Hildenbrand (Arm) wrote:
>> kmalloc_nolock() must not wait for locks, including seqlocks.
>> get_from_any_partial() therefore skips read_mems_allowed_begin() if
>> spinning is not allowed.
>>
>> However, with an MPOL_INTERLEAVE or MPOL_WEIGHTED_INTERLEAVE task policy,
>> mempolicy_slab_node() calls interleave_nodes() or
>> weighted_interleave_nodes(), which both spin on tsk->mems_allowed_seq
>> since commit 274519ed414b ("mm/mempolicy: protect task interleave
>> functions with tsk->mems_allowed_seq"). The same applies to
>> apply_strict_numa_policy() with slab_strict_numa.
>>
>> Consequently, a BPF program that allocates using kmalloc_nolock() within
>> the write section of that seqcount, for example in
>> cpuset_change_task_nodemask(), can deadlock. On PREEMPT_RT, waiting for
>> the seqcount can then even sleep in atomic context.
>>
>> Let's fix it by passing whether spinning is allowed to
>> mempolicy_slab_node(), simply using the local node for interleave
>> policies if disallowed.
>>
>> While not perfect, it shouldn't matter in practice, is in line with
>> !in_task() handling, and slab interleaving is best-effort either way,
>> unless slab_strict_numa is set.
> 
> In general this one looks good to me but I just want to note that below,
> we turn the strict slab_strict_numa into a best-effort case when
> spinning is not allowed. Maybe something that is worth documenting?

Yes, probably, what would be the best place?

Meanwhile I figure out if we can drop mempolicy support for kmalloc_nolock()
entirely.

-- 
Cheers,

David

