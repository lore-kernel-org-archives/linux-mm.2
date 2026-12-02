Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6B58606A335
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LQpzRMAN
Received: by kanga.kvack.org (Postfix)
	id 9B91A6B065A; Wed,  2 Dec 2026 10:22:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 942F26B065B; Wed,  2 Dec 2026 10:22:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E39F6B065C; Wed,  2 Dec 2026 10:22:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4DE756B065A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:22:47 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 49EFF120338
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:22:46 +0000 (UTC)
X-FDA: 85499410332.02.EFB4EC1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 69F0E140006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:22:44 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LQpzRMAN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796224964;
	b=ach5XkfhTaInI/0s2+RuVuPqtzhP6KYBg2oF0nE1fJ0hsFM9Q+Ef3lMWbkkJigjotheIVb
	LqlZkNPnQ+WqKNSR2h25imaOQSBT9AlCeRkaPVbG3RuLZmcOBqPr/B2ESVYuWuKp28yOb9
	rdkcgU1N2O2+NQ6gDoV8sv89ugj+fRc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796224964;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rUJ5qH51A5viYuzfhTnNNm0KianPc8KOgLOu1IdwvB4=;
	b=XL4T3P0bQ6GgUQXGevEcV4GmOnZWcTk7n3fsJz6n/M86reID8QozfnhhskR3X/CawFEV4y
	dJ0mgw5Wdaf2wob8X76Pq7uMesegII/11WN2yDEzc7ojnWpOb2snkHvRGmPWnqaIWkdRb5
	60MLxg9R1+MenIPiIx9YVTUxdHgb3Cs=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LQpzRMAN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 886CF44810;
	Wed,  2 Dec 2026 15:22:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D94D21F0089B;
	Wed,  2 Dec 2026 15:22:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224963;
	bh=rUJ5qH51A5viYuzfhTnNNm0KianPc8KOgLOu1IdwvB4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=LQpzRMANZtj5XB6eCAQJpAEMWs1xCBqiqcTdgMWFlw4UbGjGeP3MfHQBlcFQFMsHP
	 Df6Y4qpgyTEIge0se+7nrFu5Sbk0xzukF4U7KUxpY4+IHiZGriDLcFOS2O81BHQ+Rh
	 OR65/R5WSM3ofR6INUn8WWVugfeNHspRmBWEcx4hnDwLMVDBNnSgwzk6575M/KmzBM
	 2/qzF5wXPJgdaGghmoOR9KS2x+q7BHlD6NF0UTWkGoqbXaNyP5KIb8HPN99al2pMr3
	 SkjVt8w6Rky4pg76fWiiQRni7LrDy5bGzyXSdtjWdHQfs95seSl7ZyxGg+v8MWCZXJ
	 eMvpWAVsiuWpg==
Message-ID: <f9d8fa13-171f-4243-94ce-2ac92f0ceb1c@kernel.org>
Date: Wed, 2 Dec 2026 16:22:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/32] mm/shmem: count only the swapped pages in the
 requested range
To: Baolin Wang <baolin.wang@linux.alibaba.com>,
 Hugh Dickins <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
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
 <18f0d812-ed97-437b-8afb-54a55ca08850@linux.alibaba.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <18f0d812-ed97-437b-8afb-54a55ca08850@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: yuq8gexyc6ia8jzkzmsrfrahen555uej
X-Rspam-User:
X-Rspamd-Queue-Id: 69F0E140006
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796224964-350547
X-HE-Meta: U2FsdGVkX1/Z+yM/o0O9G1P/Y5Jwx8kAM9aTQAq4qwzgEIvVWBXtNtY/uMGNRvcSkG0sqsxOIjP+zK1aHf4nnkGH1CBaE1iP2zs+GkEReJpOAyCnPCiAWulboXH24gGMs4lLIwTCE1cmQghwtqPMnMO8NI2py+vc200nZTxXDkyCTE2ehL6hRCxKZ046Gl+nWeXpadszj96l5XfgpmTgvNs0+0KuVEYbvZ0lO+PizDErJJVaiO6Vpy0vctJCf6vTfC2i7WZAi4o12vy7TZaRqfg+z0w4P53Q3gemWnYSVCJujsaUCyNC/LYDIxanYXTc83OcTKQTKtfNqvR4wsnqyRXsTu43no2oPVkKqI+h1OSoMtI4HeAUCq6mKMrtDV0Jx1wJmBjxkVDbYINU4+6zN92uNY+qbsGehfwUHbRjbMx1YpYTARe5W4dSwf6STlVLQlQBR4pNc/4Ln8xF3cbpn48qKAWrRxE6uA5K7S+8GjW6HliPpTpsJrL4IkzV+1P4NEUoAsDiW2hsAZdtjjMgYz1BoLleaud7U3hxaii+AAnXbLnX+DO8OTYx99WKPv481dJPjj9FdEicW/7pVUlVGjKj5Mr3zTm4ydHP11Veh4oFMjDgfRaxEuA7KI9Dy6qAq52xeU7fRJNTC+0J7ErveAl/WkXFV3uBwfuK8yzucPHQrVrDVC83EvsdcMIC+VUg5EIAQIIGvi7Y18fowXLw52Q4ZC+3lBplNKpTC1MU5WbgWQ5Ne6XBct5IgvSqAAjrwkh/1A5cUotH5jAsz8MSYLfxYYBfAHPzhAhoj5gVoKzn1TKCiLifb9QdxHTqJk8NMTe4lEtFvc24ygj+C1mQd4hPEctoG0iwxj/JE7fGgeCYPB22suvKtNnjjteMjlpk+pytvlnb7yg3mxdgHL0wwFrDgkas6jjtgDMThOYmeDVryRm91S52Vk+/prWiK8KAhbYyyuQfTKv8wP/Be6Q
 j9UntmHf
 n83RkNn+44sAQL9TSjTtk6T9x6q6vHq7BFQvYnmfh/47jRcrV1Arx1K3eL/SsSoP278x5DLNk2RiE9voQyaAENnK6j6cNqaWevpMKyRmH6Bzeg2a1Y8MY7Z6ynhAZgMUK6CZ923FDZLeqOMtWTSCk3hpsZzjnFfP09YOsHu50CNe13Nnp+tG17wAPT7GmD9UmEaKwH5hWcxPDuZSqKi6q1BU0uUhqTn6IfH0ZBM+Veqg3Eqfp/NGR1V0wIJU159LaAmacHmmPgNiqmwnqI+LV2Ibf4pxMsp0EL55sapnCHDi3CiMGIF6BH9RBY9yuQRQnv5RTke7+4AukobOpm1LX0cCzL/7wLDryWkJnl3mlG2x2r0zH88HOuoekjtcCwYd5E0i4Iu6tv9hdvvxUiByyFTqzXR77kryYsvgXavrgBMsSOWZ5Ou33giOwGoJ4/EC/i4sI9nhB6tLAstOnycFz429ESbVc1RQWoYVT+DDVpUotS8jSFXQh5rvkyPAQYfbQM7PXCFCxq+6YOUe16ChsFUNRowUP+1QBc5hmzWvp+6vJZSq2wYXcFEFoWvb7VkQpZW/ygoamT59dgAI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 08:29, Baolin Wang wrote:
> 
> 
> On 11/29/26 6:06 PM, David Hildenbrand (Arm) wrote:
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
> 
> Agree, this is not a stable fix. I remember I discussed with Hugh early 
> on that the smaps accounting is tolerable here, since xas_get_order() in 
> this function is not reliable either. 

Thanks for confirming!

-- 
Cheers,

David

