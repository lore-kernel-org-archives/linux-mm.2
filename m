Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4AB56606A334
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 22:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VsmRY64K
Received: by kanga.kvack.org (Postfix)
	id 663E86B00EF; Wed,  2 Dec 2026 17:39:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 63BAC6B05B1; Wed,  2 Dec 2026 17:39:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 52ABC6B05B2; Wed,  2 Dec 2026 17:39:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DB2476B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:39:22 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 30AB51C3BB9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:39:22 +0000 (UTC)
X-FDA: 85500510564.04.0729ACD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 544484000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:39:20 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VsmRY64K;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796251160;
	b=UOU1kVxZmwOsJQw/9poJgJoIAyTKLYsrus1AO6OoDfotMWpN5JMwoJ/DJ/cm5P8mJZj8pI
	wZK9cXoi9raSShMnEsu5sWg7uE55NQP/79Ux+OIS694bdHeUEeE7Kwc/hD0kdaYYpYoHye
	ruFPBhEbP1E7HAiOlK6LJhQwEV/hFNU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796251160;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZjTXDmEy1+jWopXnFHixZlNNKs1ixluzkj8zeoiB+nw=;
	b=qDUucYcLJQrpUL9K1qJPnOWzuBw/e3yZBtnmVgzoCmbXZDw45ndO56hG3tbuofJIsspMC2
	UcrwTDE/w2D24+86uJfi0zz3Vw9yVeMhOrtAb+iKoOHDqupVfzFdrRbKSZM/HT8te1BF/p
	c+5UbyDUqemNCHhMsztmoKviPsXSwXo=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VsmRY64K;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 74A5141519;
	Wed,  2 Dec 2026 22:39:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4F001F00893;
	Wed,  2 Dec 2026 22:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796251159;
	bh=ZjTXDmEy1+jWopXnFHixZlNNKs1ixluzkj8zeoiB+nw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=VsmRY64Kz1xkwQ/ZLlwUml/yvRNG50y5nc9GyNuATbWA4XMCPyWZPIJYSEsJDr1sT
	 GMOZ97Hit93TVQ/iKznT74OgAnSmMvO2Q3JmXhAZt2kxs9iXOzWFkAzjpJqEex2aj1
	 gYNu698bs9ug0nrYZnFF/+WXspnckw5053hQkHiiw6Zkxv2RfIXYuxsGWPGsCkiJzc
	 GimC47Ty/lB0cVm06ta8VSuQB8DkINc7fJs2TSAWefGJt1KoMZPh0nhmQaTVYIwo75
	 4ZQe+hvuB6Tbhth62vf3HhaoBqQDxlC+CvFxgSq/rooOi2xstDPauyTF6FlhkpeZ+Y
	 Iw7kXrM2dI6YQ==
Message-ID: <5f5cd7a9-08cd-4398-a4e8-064630aaafc7@kernel.org>
Date: Wed, 2 Dec 2026 23:38:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 18/32] mm: consistently check MMF_UNSTABLE when populating
 in CoW mappings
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
 <20261129-fixes_core_3-v1-18-f66094116801@kernel.org>
 <179624796382.2841792.15919708104381848890.b4-reply@b4>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <179624796382.2841792.15919708104381848890.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: iykapsuqhyqkkk9u3r9s8q57hn3auo6g
X-Rspamd-Queue-Id: 544484000B
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796251160-162463
X-HE-Meta: U2FsdGVkX19QGQZlSCtjExYsNUj0w0eHmrJMOJzFyrM5WBchv2p54oPUzL+3jw36qWn2njm9cXVBFZVlbi9qotFWJqJwHkpJtJNHUGrCaShuFlP5PXL+gVgLgcXrHxOMYqlUJ/xT48LWy72xkKrH5EJVuSQM6OITve+8MYCf5d+J/isoDR0IORYYfEfSFht3d7Wvty62zMRSloF4uCdTh0Gq9s+ZKpWfYBahwOdw3HrA/eHgkXdoPN346amuMgc6aI2wmBURz87mfvyIvCvPWKZJLlF6lw1rxN5lf1cZQg0NNuUrJJfP/3xv0M1SPGvpxgQTiEjNis3qdUzPI/GbsI+dwl63NqQRe3CbPv+68wHNHkeRdTIMtHpfZUlrOWl93h5EMXwPdDWvfqukN8jwsKIwvNLzzZliU8qfB3gcleOfL8TdLNoPVOwIpX4XAwgRgjdZkOtrsUfkqmb7Id+nH77vMJ0hRSgy/doDEx3wERQDeb/sgcbeqIp0563m3KJUPIfnYNF4/9G82BDWCcCBN7mHm2RIr0stblrgsihaG7uvzjsYs0y12mdpzbV8fQAwO0ZLP+KjC7LwJ279l7S7kAKtFsktEy4HPiVFiuWCNVvS8tfC19aQkHrN88sMM1cdRCE4j2E192t5aaUa/yK9QO8Eb0nKfGvzsTuZqgJA/GM73XkaqznXlYKImUpBp8Qh1uumywlhT5V1Qhych3yL9ahVpLAPKr7hhmjhHaCVaFbpozVcoKFYWT4Zj8OmJFeBk3hwE4/i9BcC4N+SuIERzwXDFlFaADPh8LUBvfpm5UiuDvx2ESuo5JNygs44ku/hLhGKNLoGhMzJm9kb7wekrT3LHXdpJCb3Qs0JhGMV0fg5oi8LaQD7pvl2ClOQhc4NBYnmS5lim21jpwvXNQSrjmkjtvdXmpdM+w1VqVrlQ0rD2nVbuxpCmMRktDuZU0a/aw9aue5JCfxNXAJzWNC
 d2NNKMl4
 kRbEnfE9gX5jI32+DA9DkYvpkYmemBtxcHJjUFlZpOX7toDHEQ7Cr+Ay/SbYB32zPbdbgBRYkF9kb5rdGdXz8PxeuXXzR1kfXibbsTTjRT9PK0TeVysYlE1scDq5rTAwGvzF9jhY8o4u8Q4OEhTY4VbbO5T5ctbD/7PK2P0BwP7lYv7MiZNExkKw6RqrXCaKkBp1v4swHRBKaFMQ239hI8ay4Mo7cAjYSpRykrmWwjzuCAbIPQKlgTlLiTajG4bE2OimeMhobaW7Prp+9qo3N5sNh/COBtc80CY7BxQMTqAjX5uyiRcxwULVHOhAipxeTaIJ9PRwL85F3OZUO6zg311aFYviKdafyq/LZijHokazYw+42+PeaFErhFn0Wsa6LtRSkjYrWOBVq2q8IM2P7tuREhFfoA4tZSlm3HKf19QixYEaq4mndNrXk+7IQ1XfgwIrwy8zk0MYYAqqkWRXr/VgcwaVIboAd9vLp4PvdmfsaVhUg2OHpohERSK0cBk+V4iqOL1WhRIwrrQGOmyWHclxpIDXiva4Isfuaz86aNBDNRjJ8kALQNSjDmFztV4Wr0hNl/AdWs2Jz2hx5oupLJ1G6qz61f7/c0jMZegPi3QXHyRiEcZu4EhTWs8EOlmUUwZ82
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 22:46, Gregory Price (Meta) wrote:
> On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
>> The OOM reaper and process_mrelease() zap private mappings of a target
>> MM, including CoW'ed anonymous folios. Re-populating these page table
>> entries is bad: it will look like a memory corruption to anybody still
>> accessing the MM. For example, a read fault could map a pagecache folio
>> where the process previously mapped a CoW'ed anon folio.
>>
>> We must consistently disallow populating page table entries in CoW
>> mappings if MMF_UNSTABLE is set, and we must check under the page table
>> lock.
>>
>> We are still missing checks when populating empty page table entries
>> in CoW mappings in:
>> - filemap_map_pages() (fault-around)
>> - do_set_pmd() (fault-around, MADV_COLLAPSE)
>> - the vmf_insert_*() helpers (fs DAX, drivers)
>> - UFFDIO_COPY, UFFDIO_ZEROPAGE, UFFDIO_CONTINUE and UFFDIO_MOVE
>>
>> Let's fix it by adding these checks. To avoid duplicating code, add
>> vma_may_populate_pgtable() and document it properly. Also extend the
>> documentation of check_stable_address_space().
>>
>> Also fix the check in finish_fault(), which must really happen under the
>> page table lock to handle races with the OOM reaping correctly.
>>
>> After reaping, populating page table entries in CoW mappings now
>> consistently fails (e.g., with SIGBUS or -EFAULT).
>>
>> At some point we should probably consistently just use
>> vma_may_populate_pgtable() when populating; also, we can think about
>> checking for the existence of an anon_vma instead of checking for CoW
>> mappings. We should also make __oom_reap_task_mm() check for
>> vma_is_cow_mapping() instead.
>>
>> This has low urgency, as the target MM is about to go away anyway. No
>> need to CC stable.
>>
>> Fixes: aac453635549 ("mm, oom: introduce oom reaper")
>> Reported-by: Chris Mason <mason@kernel.org>
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> used uffd + a child locked in inode-lock wait and reproduced
> this pretty trivially.
> 
> the new hooks everywhere seem regretable
Yeah, but we effectively had this already in place everywhere we were sure that
we are dealing with CoW mappings:

[...]
kernel/events/uprobes.c:                if (check_stable_address_space(mm))
mm/hmm.c:               if (check_stable_address_space(mm)) {
mm/huge_memory.c:               ret = check_stable_address_space(vma->vm_mm);
mm/huge_memory.c:                       ret =
check_stable_address_space(vma->vm_mm);
mm/huge_memory.c:       ret = check_stable_address_space(vma->vm_mm);
mm/memory.c:            ret = check_stable_address_space(vma->vm_mm);
mm/memory.c:    ret = check_stable_address_space(vma->vm_mm);
mm/memory.c:            ret = check_stable_address_space(vma->vm_mm);
mm/migrate_device.c:    csa_ret = check_stable_address_space(vma->vm_mm);
mm/migrate_device.c:    if (check_stable_address_space(mm))
mm/rmap.c:                  check_stable_address_space(vma->vm_mm)) &&
mm/swapfile.c:  if (check_stable_address_space(mm))

It's nasty that we have to deal with that.

I don't understand why we even keep the target process for an OOM running and
faulting in stuff in shared mappings etc.

Maybe at some point we can just block anything more consistently.

But I'm sure there is a history to all of that ...

-- 
Cheers,

David

