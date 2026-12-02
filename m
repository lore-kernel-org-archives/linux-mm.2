Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 646FC606A32A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anss9yYn
Received: by kanga.kvack.org (Postfix)
	id 8E2226B0656; Wed,  2 Dec 2026 10:31:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8BA2F6B0661; Wed,  2 Dec 2026 10:31:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A83C6B0662; Wed,  2 Dec 2026 10:31:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 47C7F6B0656
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:31:20 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 56C85C03BA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:31:19 +0000 (UTC)
X-FDA: 85499431878.02.BABCBE3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 8A99B100014
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:31:17 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=anss9yYn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796225477;
	b=sPFdQUiu/GcMi+FPc9jjiElVpHdk+VCwo6Vti3AvlPgoWMW2JNGMGR+fWl62FXG5//k3Hi
	4eyCQvZqATqVH03Dx5gpmRKZb3SwqXIX7ApCUlfJr+Q5tcDZIEOjz3/4picBBidCVjuPgC
	14mCtOOhtdsy00Skdo/qC4+b54E8YeA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796225477;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BmXxLt52MneCK+g/Vy83h6J+XK6R7Ya2VYy71mfb4gY=;
	b=JU52K2FQ2ndjd5vVXzXbIHsNiowfoWE5g3vny+ktAJD3P5wIA3AwRw2C38xw/xhRXiiGjE
	N33lXTXDBmkB4ra1AOWxNJPRTRsxsjjbCXZWz3iOJVw7QmeWENXpNwEQafT5PBBYh+Sn4i
	UsF3f+esvGmXigoVQqjkgaSc41Fx5fI=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=anss9yYn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2005A628E2;
	Wed,  2 Dec 2026 15:31:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B02FA1F00893;
	Wed,  2 Dec 2026 15:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225476;
	bh=BmXxLt52MneCK+g/Vy83h6J+XK6R7Ya2VYy71mfb4gY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=anss9yYnXcNdgn4t2d1AQgA4j7E8mx7alNc2S8OXvyS52JbANY8ysUadfNJHh0oSW
	 wtsU23YAqi1HpHoqABkKNPglhsFz6N/0jO/1uOZYdOd5kC8W2HUPxFYj3KfXXusZK/
	 +Xn5ijt1g0oZFVPzFB97TR4+/CqWsrCdii7mx4DJsK3L56QD+f67LDv3lygd9O2gPl
	 2NWBfaDzo3oWQV1v0JW4XXBCeCiLrBe2Wmnhozf/neDvWhCuSG13wNpjGW0o9gEtUP
	 RRajpeVxglT3jQ3S/GHeXuM7pR8CdGaRLllYu6/8NwMIJmiWuDZkkRbGEIOqnbpLmC
	 Y6z6R9DFhZrWg==
Message-ID: <e58223cd-cf93-4dc5-98e4-064a2732a766@kernel.org>
Date: Wed, 2 Dec 2026 16:30:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 13/32] mm/khugepaged: stop MADV_COLLAPSE on a fatal signal
To: "Gregory Price (Meta)" <gourry@gourry.net>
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
 SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
 <179618987921.1767256.8729691793498955965.b4-reply@b4>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <179618987921.1767256.8729691793498955965.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 1jyps48n9stqthaznofx4gtccfspqm6b
X-Rspamd-Queue-Id: 8A99B100014
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796225477-238382
X-HE-Meta: U2FsdGVkX192ghrHAY3KSzFty92oFBqjOC5TLyYx+z3JReoDWxMW/PxnlRptKXq02wtdoBPozoQXE2q9im4/Si9CcBeLGBI6TaMHP5Q1LIqPruoMCRvC+F1LVdtqZc7AEMjaDAsEMZFm3zay8rz2ILG0gLC+NCHRxKQInuDiha67kz1RJu3ztz89TLttnt4xmZcITVM2FWZRmbCPEaKnci3OUwyhleSvOxqwjkZyDafyUzuAtu453AeJNdmtv6FVPfjK35p8AJetf/zdgqQ3CmwRaAkPjBnAZgo20u6/UbzKOeMSgnqekZvmnpywX/FTB6ojXvZEQ2WMKGKwz1x2Sgfn1WLPNOSGC3cbWQ4ZGOx6xGe+deKaYSBgEJ5JyfGMkljYc/Qqk9nvbmSkpEIavaA8VKDWhwbnOwDWP0A7Z5itSbVJnWFDFPxhEZ620o8PSmHGnCGpzuIkSrXnOm/t+g4XGllnc24BA0QX2p0cqp6ixcheYoTQxuyN+7NrSQV6YDWHUnRDo6SCwNLtguTdQ0Y1S7W1NkQ5PW4TzZkZTmmFxp8+tykb0sKnIMtSZDN7PZ99OpQrR/WcQiEcW+dBXnQsG0uQV92CLWiug5Kw2B5nOSmnbitBk45ULyxaOIv+PX4U/7pTqYG4pjy5fnLcoXIXs634NbtQ0jsE+dmD0M/+FDrrAPXSzqyRcsWMGO4eCnngLo2LK1wCk8VPctu8TRi8F4FO+R03klBC8x06lLO+QZOesJ/El+XbN4BsmEXZ4D+iS0pjfd9itW8tVGMl0UGqbU6ZE10mT45XEASeqxfDzYMol48QBp3/kp37AflqYoatQvs3OQk5+KQQ3Iiih6BCPX30xLQWE2ByPDSSbJyR7/Is1RUpYRp+gM4xqX1PDOvC2q8zyYLgJL4d9ytNNgwd5b8qV+kS1l91YPMTPqqqQ4Q3/juFkib8W50Yk8QNLzBWQvU/NRfpq1uwHho
 qsNPtJvx
 RqSQDA0werz5vQyyOfLhhuADS6sH2+VyqYzEiNu/Pfd/AfXMTufNs1ZDg2LbUcdmHISe+g+FJWI1/5vkY5OyfXJDh6HYBOpEcv3qzQVv8tPZgdi0UhoHsVIsET/EZmYAemys5AxX6Grxxn2emxSTR60pmntg1cknKxGVdU0VKT5/TkEnv4VXixKQfTQpc9gu7+T9pc1yO8AQumSk8wytYEx0/D52pD7VHxuYx9GN7xl67MgNt5ukcPlGkXFuz0LVl3E0cDQwepMQLqiKY2PaEQlIIzKxYrFOLTWHW/1TOOtT2fwEDzNAr9jXoyCgsqJq3MnPnMp5N1wtMq5MCWs1u4g327or32iyeT7VWDF8xgkSywQ673wYzhrooWfragVY11m0H830pWugJ+7axUHwpyprQgP1KFN9ICLJ3EXLtpK5IeJhTaIxEL7jZbZOrnZDf/z4SMcNtpUhEIzm7hncUfNn6Laeu8eSesDHx21dFeypDKqh6U9OQ6n1jbr/VgrF1Ql0xoxSOKsI5b723C5/a7chztGY3qbNKh02lGJ/0zeW/eIxEUs7PblK9oktb7h29vGHCJ5sWiOdqyWbEMGg41LkMwLwhi7RyToI/PXOyzJ/1CFTZU6QIrUiyHiOE1frAEQAh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 06:37, Gregory Price (Meta) wrote:
> On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
>> A task that gets a fatal signal during MADV_COLLAPSE keeps collapsing
>> the rest of the range. Consequently, the exit of the task can be delayed
>> for a while for a large range.
>>
>> Let's fix it by checking for a fatal signal before each PMD, simply
>> breaking out of the loop. User space will never see the return value,
>> so no need to return -EINTR.
>>
>> This has low urgency, as it only delays the exit of the task. No need to
>> CC stable.
>>
>> Fixes: 7d8faaf15545 ("mm/madvise: introduce MADV_COLLAPSE sync hugepage collapse")
>> Reported-by: Chris Mason <mason@kernel.org>
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> I enjoyed this test.  mapped 16TB sparse and the collapsed it.

:D

> 
> before: 4.5 seconds to exit

4.5s, still surprising fast. Did you populate a lot of page tables such that not
that much can actually be skipped easily?

-- 
Cheers,

David

