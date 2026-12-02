Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0836B606A68C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2Yi8hDS
Received: by kanga.kvack.org (Postfix)
	id 1D0FF6B05D0; Wed,  2 Dec 2026 03:10:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 159076B05D1; Wed,  2 Dec 2026 03:10:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 047A26B05D2; Wed,  2 Dec 2026 03:10:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8AC606B05D0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:10:48 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2F3D2401FE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:10:48 +0000 (UTC)
X-FDA: 85498321776.30.7EF7DD1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 4C4061C0009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:10:46 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=k2Yi8hDS;
	spf=pass (imf18.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796199046;
	b=NzAw2HWvkW+rdb+PvmtJpkcNxJSyY0mbWXfWNQhs3Cq+qzr640mq2sU9foiopwdWJiRLHV
	qWamxeheHc1DklWM/Z8WAGj0ckewLuTql70tXnTSfwlHNTigUoC9BgS8Ug6m5uOX+WdckY
	sYhErlp9ZrfWvMhFudfkhmoct0cUm8M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796199046;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8wRRBrWTjO92/F3+dLPnT1RVhMvtp0YE3nUrX8YGzc4=;
	b=HWY/fSohRFiuowJmSPHcjAOgA7ZLzw0ZJ8XCj35NtT5LkBPuG9JUKwdNclgeYQadFpYAoS
	5v7TnvkU+KIziEIaGnC7hq0A+Giq2i8eP6yJS0/VLlkVT4PasHEZbFI2mQNqnedpEdfa1y
	oGvcRKW1LHkDC+2tgyHKIdvTXrkuxLA=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=k2Yi8hDS;
	spf=pass (imf18.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5CCC241153;
	Wed,  2 Dec 2026 08:10:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0A521F000C1;
	Wed,  2 Dec 2026 08:10:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199045;
	bh=8wRRBrWTjO92/F3+dLPnT1RVhMvtp0YE3nUrX8YGzc4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=k2Yi8hDS56SbICjj20jMTLaiuieM4DJZMe/zT5P70+yUYOhFBQY6zlhdNayH7LN3D
	 8r1JsPC7h7Dz9+2MHghcNwC89e+527BRfNK5GnhdXmKgyc7Q4vwmPfBUjyipp2UD7l
	 0j4XRHMJ18C2jR+KbgfqBvCUuPUGy+qaPAcLnoseDD6PDIiGo0JMzz62VRoMR03DvH
	 hpKWGgU7/t1HXvpCkWmZ8QLD78h0axBV1bjUxLVJOwPDuGLZgWqiu/XSlCc0ih1cUT
	 AmNYC+Pl1/OHGZTVU+mwVG6DaE1tDjdMGkpglCW8OgYqzR0HjPgeFTem8zg5LsJTPi
	 GKBib47XcMZEQ==
Message-ID: <38a454d0-1568-453a-a5ef-3cb49ce3843b@kernel.org>
Date: Wed, 2 Dec 2026 09:10:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
Content-Language: en-US
To: "Gregory Price (Meta)" <gourry@gourry.net>,
 "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>,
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
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>,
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
 Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-cxl@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 SJ Park <sj@kernel.org>, stable@vger.kernel.org,
 Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
 <179606232333.412063.9827468608746549903.b4-reply@b4>
 <658d4809-6d38-4c0e-b432-bb9ae8dd0c08@kernel.org>
 <31bb0227-4545-40c0-a6b7-a5a8445eac2b@kernel.org>
 <5f6a8c3c-1bd3-48ff-bfd2-acaff2ed477c@kernel.org>
 <179613360848.412063.4518613320510841501.b4-reply@b4>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <179613360848.412063.4518613320510841501.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 4C4061C0009
X-Stat-Signature: bg5b1q6p76p46wy8nz3ejy71nfs4s4xk
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796199046-197539
X-HE-Meta: U2FsdGVkX184BAsKwM5xpnWf13DjXtE/JH3WQrrl+V7x+k4johFEf8nf97/LGEF2bMIpdieIxN2F8IGe7ivLMla8CS4pUysI2/X58DquZnTwkRGtvDdOl3sDxO4C1+a+9XFCwXxmyyC1AUqGosM+p+mYhu8neDkNADDkaW2v14+enRZoO3KCXeRxi29Yle+hI0bgNQyul1w0gIh03286AoBlcue89QxwTVs9misE3fvxH9pCBTX/2QgVlaxUSnENG7AjHs7Du7dluo49+8+Ylqoms15JUXHwGiL/n842OkWkcSQZgdgMxVN1r6ZNXMcPjOyfGetfWDhUBlTjNKEqxXr9DMYKsGpAsWFyTveeA+VikJoz8FIbipidXjUq3i5ZKWNL46Hq+MKTv2Aon13TbiGQRuOCZjuDgLgaluTXveQgrJbOQAqsFeclj6d7+iDTmPalpm5sKpwNNtWjws1QXZa5TGr+zcoCYHCXHG0ixtvGgQ4JsRSfHipQARu614dQDTYXVum/2tfWwuJf/LF/fWDe6zY6AplB94oNXGxGLKyMrI+2NxclPwoiYDUHI+F+0czd1KmSKzcd5g8Mjiae091Cnps+detIsHDYKYLHqg9LVSmJAxbfk0+A4sCYv2ZSJxGNH23j1MSDMHxu4K6F1W0dacB5G3ojTq5MSTIrYNj+lwnFduuY2DprrL3Pcolev4cRFYNBTciG6e9ZFDz42wDDi66bElIzYlgFTIvfOpT+/QoTrr8fGUZwwGBOhBcWkNsIboZ7AOjUIzU5RdffPjjfFYA8j/eHrKiAyHfR5JoUVIWPG0CfSvXClu0cd4eBpoMQkBlAz2iUqaBQxI5bpF+PVqj+GO+KllJiUxs49srNeAhdXw+w72kMJ7QdBeGKDBLAxDIsSrPkoVIFJach7zw0a3KmprSRipRL9qwN7eIuC8PREAfvKHT1hXUJNr1/QTu/TRdT8ZT0j1VH3jq
 5f+0D40/
 5CyesXej5+3BIarqzwRoO/kjdEL5bWmigA5uIO/pZZ/p9TGHYnoxo8maLJMG5GIWMhkqDK9+DnDNQsDRsZtupO6yqvwei8rWkuY63XktTT5R/S4CbIgdmmpIs3tUXihzkeqX/AR6uHK6TpKDzfUvuZmfvRnsjjq6LvVnKwZms3DTAQ3y7IWd202/qsMKgzHP/9r37uUzvLVmW4KZgHvm66M23U1ZJMvQ0WsQ/2YafTYfDa65/yOLcRidBwZhn7LDUAN9iPy7QBy/cCpApkMSVQoNmqyNJm5viZzZL3Dauws/3Y140D2udPbpkPXWJ291LQUDPDqhE37qYk0bcRXeQILouFqw6r7HxxKDGxaPDPrWhhSJvuBXiZnfnR6W9bw9eO0dDC+zx4A+LTjAr6xZApHoSzS88B7XJL/Jo0jUXfZw/PAMIJlW3IW5TM3F1VFsgVVfwtjg6NscyDrD9iyGWCUNSJI/e2FPNX7PdYAluS+gIdoqxg0RSjcYY0DNx5JQmDio8DSlDc+0ePzaDxDULa6IhLOfezCOCkwHLWRlHvzJfStOx+W4O2aZAkIIAce8R7iZ21jIcTdHJ+pSCQwzc26qfkp6YivXtEN8QVbKcKZUqBQQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 15:00, Gregory Price (Meta) wrote:
> On 2026-12-01 12:58 +0100, David Hildenbrand (Arm) wrote:
>> On 12/1/26 12:44, Vlastimil Babka (SUSE) wrote:
>> > On 12/1/26 10:39 AM, David Hildenbrand (Arm) wrote:> On 11/30/26 19:12,
>> > Gregory Price (Meta) wrote:
>> >>>
>> >>> Should we just blanket ignore mempolicy when spinning is not allowed?
>> >>> If another mempolicy gets added later we have moles to whack.
>> >>
>> >> Yes, that's what we get for merging half-baked things like kmalloc_nolock().
>> >>>
>> >>> I think then this just becomes a slub.c-only change where we ignore
>> >>> mempolicy is spinning isn't allowed and always prefer local.
>> >>>
>> >>> That also makes the behavior consistent - no-spin = no policy.
>> >>
>> >> I'm not sure if that's preferable. @Vlastimil, @Harry what are your thoughts on
>> >> this?
>> > 
>> > I think it's fine. kmalloc_nolock() are usually bpf allocations from
>> > tracepoints/probes that do their own thing not related to the main code
>> > and its policies. Preferring local makes more sense for them anyway? And
>> > if they get remote allocations, the bpf programs will just be a bit slower?
>> 
>> Cool, could one of you take care of handling this in slab code then? Would be
>> appreciated :)
>> 
> 
> still recombobulating from the holiday, but yeah I can.  Vlastimil let
> me know if you've already poked at it.

I haven't, feel free to. Thanks!


