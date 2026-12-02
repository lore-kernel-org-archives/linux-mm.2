Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52334606A681
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0ZsCHMt
Received: by kanga.kvack.org (Postfix)
	id 600736B0667; Wed,  2 Dec 2026 10:33:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D7FE6B0668; Wed,  2 Dec 2026 10:33:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C79A6B0669; Wed,  2 Dec 2026 10:33:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BDC056B0667
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:33:26 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6638D1A0306
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:33:25 +0000 (UTC)
X-FDA: 85499437170.09.EEFEAF4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 7DD08C0015
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:33:23 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d0ZsCHMt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796225603;
	b=25i2ygV1whqguZ5VQu6tUk6+ZgilxOkKziz245VYOhMW7BTOPdSU93ukoUbdPV1hDF9lZB
	4S4Ei8lfcNB057THAh9rF3J+V9BHCoRFS3z+k+E1igEKwpxArEjHzVpoZ30mP+QzeuO+fn
	7hUkl3hl3nRU3EIAXbprsEHeszcCnCI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796225603;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2VBR+Ej3lMq3r1HVsEOZL5M9FZrt4VWeoJwpm0sx5u0=;
	b=nx7zyJvlU2jSp99GvEyVDRF5pl5dL0HJwaQHYG/Rtp7sSOPA1LL4wYTaRZ2gDTyEsBczd8
	2//Ncad5Ij02uWk115CSAo4P1Ab2BJrsYWutMo/wjsSNKaQGOdrIVPpsMCe47kaE6Zqe1k
	ElfJP7HN/c/qRhhSGFo+G9gALk2ZXgA=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d0ZsCHMt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 548FD41A35;
	Wed,  2 Dec 2026 15:33:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 589191F00925;
	Wed,  2 Dec 2026 15:33:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225601;
	bh=2VBR+Ej3lMq3r1HVsEOZL5M9FZrt4VWeoJwpm0sx5u0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=d0ZsCHMtUL/xujSeum9C/MOCBkNzsPA7Nvwktp/EFK/fUzAXXQ9kJEp50DZZIBQMg
	 rmQ0jqC+FMI8n+YIuR603Lo1UiWTHo8BkbnlIwusYnTqe37ielX5xA6tGSwGEnRYWg
	 pQ084ouChXRUv8yeXkQx/z2pYioBKxTr8CwOyl1QxieXb3vJ4+Uit7wklPmeUNy/XM
	 99wqSMvqVecyqrb3cvoVqkb8UB4HgcwslLBu2aL5gnHFdl3kZ7otoVOhZCMwEnUfkG
	 KJfb4FC9OXUmBbVh3+dbEalo2FaZXes2yMFzNvM+bSoNd0gDdM2o0B3xxLjGgqZDWb
	 omTi1GQ5qlOeg==
Message-ID: <a2888085-a347-42ab-a9fa-d2415b5e6056@kernel.org>
Date: Wed, 2 Dec 2026 16:32:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 20/32] mm/migrate_device: don't collect secretmem pages
To: Alistair Popple <apopple@nvidia.com>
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
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Hagen Paul Pfeifer <hagen@jauu.net>,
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
 SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>,
 stable@vger.kernel.org
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-20-f66094116801@kernel.org>
 <aw-XP6biCIj93iW3@nvdebian.thelocal>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <aw-XP6biCIj93iW3@nvdebian.thelocal>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 5mrprybqd8epkk9bo4cpnn6rp83s6qd1
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 7DD08C0015
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796225603-965284
X-HE-Meta: U2FsdGVkX1+izVkZM8sEo70y9HyXO6pIeqbVeIrcvAxvUSEnZZ17Ba8iM7JE/GSqc9pufHw0QAmpg1BSE6KhloIpsJwe4JqMd2gDSS6RwHiVc1r9Zdnnqzlw3lr/8RBh/wnycIFmSOxu1bhE1zg1uemdsBqgicbCcFgLxug7/sn2tMhXeWN5wzOgrSa5nhRA2eC/WwZR2l6BcMq/qopsp1GF2AqQJ4VTuPLpxiJ8ol7l7rnUQwG9wdATtcjn87XUrl/zc8v+yzL50RPo7eLbsKPPf306bVJhe/6pCjaDMeRB/YikCbw83QSO1osQKDD5zeAugpJ5cDpcHCsh2Z/RzlvDSrxUREbt7XCCDPUJN2aRDkPDdST7j4CXFVojS4IJwq9sn6fqxFtCNtzwBiRAcEcNDgXFCu1en1Y+yX4iNrCBGhLl9kI1D2W56eAIwSU6T7ANm4p/jVS9luWLsghddlTF8Z6gy46afWTnxgS+CKD5xLwsIiEnZBlkg2QtgXgVRf0bNHUbrup2nO/8ux4Q3joJ8ujtxeqs2Xl2pasffUsOe9WGlfYg+oM2JRGb5FyHLpSml7asryoknbmmrETrwhfZ46o5n0PzIP/7x6ZiG/Kgefyhu8n8QrHQ+mDUrzaJbe89LFUThKOLjIrz6Y0CtwSjs5HMXGTwHQqsTutd20Wz33WqnghC8IEIwDvgH4vJg35os5WYBOFc2aAlHyvpco2IQShky6o5ZoynVDqaJkpmbiqSAg4kUF3IuLRse9GGHThLJpiWLchxijzuEE3S53UoMiT8fvDy0fF2cHSXAOQKCVLwuf2kndlkZPeW8x/LvuPi3B26jQ6x7aeJoLaJVjOUy0eu1oldly/tFJD9xBrQCGBhd7v2hL0HMLxa9spcpo6A6WEH2hj21HkJBd8Q3/DD7yLCXrVTDxBq1euras3YFEAJvfuEGmSj0iYyCyMpNrLR53GZFY2g8y6crNE
 RyxhbjN6
 7b+KiYJ0jYTvR9dVkG0H7S06JvLFtrJgv/j//3k9fpRjQQ7d6iqIIYjN5gvp6NIqR0xdT8SyH9sRFLdSe+V7wcfiWDsVkmg8Px6pj3HNwB6v21Xr6Zfof2WoIhzP7xhsY2RR1k3qg1i7qRX1bwVUyT8/BJjPOFwbD1hHUQXyidKq+T5pOh++hA2m3RmhSAr60p3AK+foVGo4FZ8aExg/egRqSrh2Z1Dm1K5cGmZdxLoyehWdy9c7Oo/USFUovp65UoHhtaICRxm8jAqKShl+0JzgYLhKKV+4F9eWeFtCuTBplNxsspdsW9TQ/HdNmMJZoEIbGo5QIDgMyIO5vrXzzm24IHje/2e3nFOhGs1RTa5MXXPyYgFXLEtHx9jnAkV8fERAWYXiYBwL8fl2wzc76ELyWD4m+oCWa0hKcBOBoO83G7JwUG7xSAjqM47QZYWHoK0HxepEqaXUIUtOZvQyR82dV3kVNqIPBMm4QdfERKk+OcrdypK9Jaj/R+9U+vve31TAGHXUqvdVSKyg0905zjho4khRkRNN5st2OX6ehOAXa5XFgwJlKMR4jAxpj+qEY8+jnjEvKWyCdw5H7oNGVBjUwn5zddwMWmxjMjNGig9lb1lHKQO7skPEYSCX2FBFcHnEQgZ1dkrrAUx7F9PTuA1VugR0mBSQnjnys
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 05:03, Alistair Popple wrote:
> On 2026-11-29 at 21:06 +1100, "David Hildenbrand (Arm)" <david@kernel.org> wrote...
>> From: Chris Mason <mason@kernel.org>
>>
>> secretmem folios are removed from the directmap. GUP refuses secretmem
>> VMAs for that reason, but migrate_vma_setup() hands out secretmem folios
>> to drivers.
>>
>> Consequently, drivers that are not aware of this might access these
>> folios through the directmap, resulting in a kernel page fault. For
>> example, test_hmm copies the folio content using copy_highpage(), and
>> nouveau and amdkfd use dma_map_page(), where swiotlb bounce buffering
>> reads the folio through the directmap.
>>
>> Note that migrate_vma_pages() refuses to migrate file folios to device
>> memory, but only after the driver already copied the folio content.
> 
> Ouch.
> 
>> Let's fix it by not collecting secretmem folios in migrate_vma_setup(),
>> just like GUP refuses them.
> 
> Sounds good, but I think we should actually do that in migrate_vma_setup() not
> migrate_vma_collect_pmd().
> 
>> This has low urgency, as it requires a driver to migrate secretmem to
>> device memory.
>>
>> Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Chris Mason <mason@kernel.org>
>> [ david: adjust description and comment ]
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>> ---
>>  mm/migrate_device.c | 8 ++++++++
>>  1 file changed, 8 insertions(+)
>>
>> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
>> index a953e7acbea61..4d1b2067b60aa 100644
>> --- a/mm/migrate_device.c
>> +++ b/mm/migrate_device.c
>> @@ -13,6 +13,7 @@
>>  #include <linux/oom.h>
>>  #include <linux/pagewalk.h>
>>  #include <linux/rmap.h>
>> +#include <linux/secretmem.h>
>>  #include <linux/leafops.h>
>>  #include <linux/pgalloc.h>
>>  #include <asm/tlbflush.h>
>> @@ -244,6 +245,13 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
>>  	struct folio *fault_folio;
>>  	pte_t *ptep;
>>  
>> +	/*
>> +	 * secretmem folios have no directmap and drivers are not aware of
>> +	 * that; don't collect them, just like GUP refuses them.
>> +	 */
>> +	if (vma_is_secretmem(vma))
>> +		return migrate_vma_collect_skip(start, end, walk);
>> +
> 
> Ie. I think this should be in migrate_vma_setup(), as there is already a
> nice long list of things we don't support migrating there. It serves as nice
> documentation when trying to debug "why on earth did my driver refuse to migrate
> this thing".

Makes perfect sense, thanks!

-- 
Cheers,

David

