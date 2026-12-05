Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99F5D606A332
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 16:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfzxTUqM
Received: by kanga.kvack.org (Postfix)
	id A7AC16B00EF; Sat,  5 Dec 2026 11:48:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A2BDF6B05B1; Sat,  5 Dec 2026 11:48:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F3A96B05B2; Sat,  5 Dec 2026 11:48:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 637636B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 11:48:55 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B9C478057E
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 16:48:54 +0000 (UTC)
X-FDA: 85510513788.19.2E47AF3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id DE3B014000B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 16:48:52 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hfzxTUqM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796489333;
	b=cuHPVyJEOwF7FkfwrTM14n1A4Y/C9JDfKZER7W2l+Z+vBD9Vsn+rlMVrVTi9TYakt6MnU3
	gHbtz+yijAR1o3J53Myub/M6Fnp7QeAfXYcVJA84Ow8k13oKObun7C192fyAKVp6wKJJkU
	pO51GKCnF7T1Rsxca9d5oOdC5IJ/IYU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796489333;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H1Aa44pAlYV4vC/o2D4qczfakz5oWdw2PZm0pkKte2Y=;
	b=QAFd4TnjxcZaWWbNIeRWIzAT833os4unr+x1S3UD6pV0N8zMvf5Jjb7YSA0YOHYXGmv8Me
	33XYQHy4WkU9Ez9yJCMMu9HN+6OUg6lCzZDTs37t4T5vY5GmJe0AOqsMAsbkDqog/7Dr6W
	OBwZjRdgE+bRvoWERmooWvI+JSt139M=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hfzxTUqM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0994B418E3;
	Sat,  5 Dec 2026 16:48:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95A8E1F0092B;
	Sat,  5 Dec 2026 16:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796489331;
	bh=H1Aa44pAlYV4vC/o2D4qczfakz5oWdw2PZm0pkKte2Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hfzxTUqMxN4I4yDruZ0gVh81HPlGeBtrdtlrmpRIDmdvfc3PkDc/6myq3/3hh96/l
	 0cIw9agsVkVNWGCG5l8cjqNdW5TLTOSkHINXeA9umfAgFWNUBUowtfK/PtsIE7bWOP
	 UtMud1Z4vIE4rnTFplnffuxXR/fiT72IYpC6qm4Snbgo9LFSh0YpBRe/o5lbMHHOiD
	 ERBXFFZnta2CADDPoRsNvBD2eL+fw6iAiqsEYAC6v0dO6vBZWAOc7zBV120fktPU7t
	 CwHQSJKeymtzOqZPGMNX476iwXFppXX1QrRMFOWm8gl9U3Jxd+qGMKfdGsOKxLGUfL
	 ehRU31z5U3c0w==
Message-ID: <91e3ff73-653b-4485-b007-ac1ae92afab6@kernel.org>
Date: Sat, 5 Dec 2026 17:48:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 27/31] mm/ksm: don't convert a shared anon folio into a
 KSM folio
To: sashiko-reviews@lists.linux.dev, Hugh Dickins <hughd@google.com>,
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
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-27-9aad65727632@kernel.org>
 <sashiko-outbox-251540@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-251540@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: od334xk8hconcbqkmkcdffibro7966zy
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DE3B014000B
X-HE-Tag: 1796489332-149145
X-HE-Meta: U2FsdGVkX1+spxQYNvPTSuREEqfiwJGHz1+cplNX8oEAwQTbICNvlAkOajtyS6i/YDDJ+JhjpBS4zBNwO6HfgihJ9XFQ3vv4yFc/S0XYy0ye4lBWkuefRY9zzhPQwl1DFhu6jun0piiA1/ROCM0hqIH4D8bsWZFkhgwJJFlAYlpO62sVQw1eEUvs5EySPWVwIQNjtqwJRl0inBkn4BKkVfLkj8c98ihhc4wtqcHqnmoC/UDousYk1XaSLvXYEPWDMolTHptmmTYs44uiih0mR29Hzp3zCh0qP/QOluhvDk8DLCKMdL4exigVWE5gKT6DlsLYo9ouxqgXNzFAK+FdqUEwBs3tuREHTFdVhfRYamIJqiYpOeVqXZLyiHsfA10GWyBsgYh8AKDO/owhaLUT8IeZSxCb2iQaDtxp4ZmpV7gVGK6cQHZ3NqZchXNGIqU+0w9XTHb9P5XSNC2KMUEozeciOGZiBmHX09QIc1EBEebIvqBMhyq9J43gC4BDmteF+FiQmlc+RsOb2D9elWmWwTWX2OlrHByYXEzLQZV5WByBrQWYen36cDHoALsHpbHMuJ2y34+0h8c/g+4A299F3/erU731MWgJTZOoEPBJ+klmIn1hc7t6ZRXTgcTHvrcAevWe0zX3EivSpahUnagsasDOxeYfj/J5++GQfiEtQFf3Ct7m1Uyp6zvBKJhIPm6TNcat+k0/8x8KWH1k44oV99v6ez9zJVgOoTjKuCbNByRHuRpMm+y5+FGwwRcP9SsHR1VpSrLHndUjoW/kK1BqmKG1Bw/UqfIUZWImigewpbPLGLT3bu+qNnfi7oo/1pJaGyo+ruVnBGrjk2eIGRKLI/4PkBZqCh4uXP4MYWGy7GOhdXWNQJBB91MGqaUwNzCL64NFl6f1q2Q4H11JqseadOmtwc8XpPj7QWWPOUVQYcrdpfI5XO5cVPJLqub4eCOCOUcL+WVpGLAZzIWHTsh
 cTrAtza7
 N7YoDc882CEvwCKVJhGQda/gKm1qJpedSkWtiW5VyV5Hrj37c3UMWVMoMAzMsaMnUaOdWeiljJa3iL+7WybJBFQaYPzHYdOfke2je0YJelzy5GBclFj1qkCbxrHX/CJP9pspkGBt/nG4sNmMabwo6N/s/D6sdosbCe6oWvZz0rvgTPRvx4E5tjXwBeJYSb5oi9+2yv7x5XPByZQjXnFqctbxNcK/hFU3d8svyCkzeHBsTyJ2OBEewcdLxZ4+gL1EiMzGVs4OiuM4VoQPvEH/0DjZzFV1ooMFCF/GaCy3P76mBY1kNh+QpXwrW4JbvTMTbBWYk48GLIF76qaZnbfFKCETRAMtszKBnM/vH/VpyoviO+el5INdnoisoPLqYErmyWbMh1usWZ9Jf3Q3n41KeJI/osDnlPFu58OUg+F845wm3XKBemJulGsaiBZFaIDupfusoRlcVm/s1/0FJTBN19iNlAk1487uAkZ5kKp6Kxhxs8/E4SUdgCg/tJuakuxtyD6uFZkC0oQkk1Bk45T+ObIup2i9sc6ZKek62zy3ZWVFtzCC6jbsY+xKCYlGvJmoT5p7U/CJdo5SSn7w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 13:59, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/ksm: cmp_and_merge_page() splits shared large folios after
>   -EBUSY
> --
> 
> commit 999d85f121ae9110b9d07446c1254f5c0a633c39
> Author: David Hildenbrand (Arm) <david@kernel.org>
> 
> mm/ksm: don't convert a shared anon folio into a KSM folio
> 
> This commit refuses to convert an anonymous folio into a KSM folio when it
> may be shared with another mm or still has unfreeable swap entries, returning
> -EBUSY before locking or splitting. When merging two non-KSM pages in
> cmp_and_merge_page(), it retries in the reverse direction if the first
> attempt returns ERR_PTR(-EBUSY).
> 
>> diff --git a/mm/ksm.c b/mm/ksm.c
>> index 509bd78156583..fe7b3b60540db 100644
>> --- a/mm/ksm.c
>> +++ b/mm/ksm.c
> 
> [ ... ]
> 
>> @@ -2359,8 +2384,19 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
>>  		struct folio *tree_folio;
>>  		bool split;
>>  
>> +		/*
>> +		 * Try merging in both directions: if one folio is shared but
>> +		 * the other isn't, one direction will work. Merging will fail
>> +		 * if both folios are shared.
>> +		 */
>>  		kfolio = try_to_merge_two_pages(rmap_item, page,
>>  						tree_rmap_item, tree_page);
>> +		if (kfolio == ERR_PTR(-EBUSY))
>> +			kfolio = try_to_merge_two_pages(tree_rmap_item, tree_page,
>> +							rmap_item, page);
>> +		if (IS_ERR(kfolio))
>> +			kfolio = NULL;
>> +
>>  		/* We might have split the folio. */
>>  		folio = page_folio(page);
>>  		tree_folio = page_folio(tree_page);
>> @@ -2375,7 +2411,6 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
>>  		 * split_huge_page should succeed.
>>  		 */
>>  		split = folio == tree_folio;
>> -		folio_put(tree_folio);
>>  		if (kfolio) {
>>  			/*
>>  			 * The pages were successfully merged: insert new
>> @@ -2401,7 +2436,9 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
>>  				break_cow(tree_rmap_item);
>>  				break_cow(rmap_item);
>>  			}
>> -		} else if (split) {
>> +		}
>> +		folio_put(tree_folio);
>> +		if (!kfolio && split) {
>>  			/*
>>  			 * We are here if we tried to merge two pages and
>>  			 * failed because they both belonged to the same
> 
> [Severity: Medium]
> Does flattening ERR_PTR(-EBUSY) to NULL cause cmp_and_merge_page() to split a
> shared large folio anyway?
> 
> When page and tree_page are two identical subpages of the same fork-shared
> large folio, try_to_merge_one_page() returns -EBUSY early to avoid locking or
> splitting it.  Overwriting ERR_PTR(-EBUSY) with NULL leaves split set to true
> (folio == tree_folio), so if (!kfolio && split) still calls split_huge_page().
> 
> That breaks up the shared THP across all processes mapping it for no
> deduplication gain, since the resulting order-0 folios remain shared and
> still return -EBUSY on later scans.
> 
> Retrying try_to_merge_two_pages() in the reverse direction is also redundant
> when page and tree_page belong to the same folio.
> 
> Setting split = !IS_ERR(kfolio) && folio == tree_folio before clearing the
> error pointer, and skipping the reverse retry when
> page_folio(page) == page_folio(tree_page), would avoid both.

We could throw in a

diff --git a/mm/ksm.c b/mm/ksm.c
index 33c270aae3285..330b06175d509 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -2478,7 +2478,7 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
                        }
                }
                folio_put(tree_folio);
-               if (!kfolio && split) {
+               if (!kfolio && split && !folio_maybe_mapped_shared(folio)) {
                        /*
                         * We are here if we tried to merge two pages and
                         * failed because they both belonged to the same


But it raises the question how to handle folios that are "maybe shared" but have some
unshared pages that we could merge after a split.

We could also drop the early folio_maybe_mapped_shared() before the split this patch adds.

But ... I don't think we care about COW-shared folios all that much.

So I'll just fold the above check in when applying.

-- 
Cheers,

David

