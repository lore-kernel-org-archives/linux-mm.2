Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32AA3606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ciXtvnSM
Received: by kanga.kvack.org (Postfix)
	id E2FEB6B05B5; Fri,  4 Dec 2026 04:38:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE0A66B05B6; Fri,  4 Dec 2026 04:38:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA9DC6B05B7; Fri,  4 Dec 2026 04:38:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A85F36B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:38:26 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 26ADCA02FE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:38:26 +0000 (UTC)
X-FDA: 85505800212.09.5202EF4
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	by imf06.hostedemail.com (Postfix) with ESMTP id 9B8AB180006
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:38:22 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=ciXtvnSM;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf06.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.132 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796377104;
	b=uZjyGLY4gqoFvAL2ZjWtp5IXsctOkOgAg7UdkCSTbR/BWRbrzLlKSmQjqM/0lMUwbyUk2m
	+Vy9etXL0w4iJRXrZQQWCoH7qgg0KOzBbjuky/M3z4cClCtJXuL2mdznSwmdN4jucgN7kH
	17KCykH88dUflR13mqjizDpJHCl2LdM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796377104;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O8KqoLkl67O15YLOTnW51nCORjsF+tsR1pI5HyEhxlM=;
	b=EqxnoyWLZk1KQf4ZE92a0ZSWMSiueUKW0isfzfOwHQXRqKdX2PB1Cado62+sJBciEFJ1Tq
	X1G2qWeHTKpBIljUFxHbAPaMEJSDe6Xkqmn6stmzZbGhneFYg468EFaO+ta4UzV9by4tqk
	YPHDMns7nKp/+SjZsTsVSh8ZpBvVgo4=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=ciXtvnSM;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf06.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.132 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796377099; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=O8KqoLkl67O15YLOTnW51nCORjsF+tsR1pI5HyEhxlM=;
	b=ciXtvnSMIXxcs/1aucvlFmcP7KMSIf741afyNgB8IMwr+NVFVv3A+Avh4YHxHXV+0WXBZFzyi6FLEfiz/VzR9bOmyOj6xc7lHcn6gluGWvPQuix/aaDFyRJmLmnhgO6qAUMK/+CFJ3Ieood9eOGLtxEwvYwdF7BPYX50Bb3xJXs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R311e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=22;SR=0;TI=SMTPD_---0XGGtaio_1796377096;
Received: from 30.74.144.139(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGGtaio_1796377096 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 17:38:18 +0800
Message-ID: <d646b874-8f89-4a51-aef1-841da1b89bd8@linux.alibaba.com>
Date: Fri, 4 Dec 2026 17:38:15 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 7/9] mm/huge_memory: avoid transient none PMDs during
 lazyfree reclaim
To: Zi Yan <ziy@nvidia.com>, David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-7-3d4c746e8839@nvidia.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-7-3d4c746e8839@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: mjg4edtnos4t5xkm1y8ifhd9ium7ia1z
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 9B8AB180006
X-Rspamd-Server: rspam07
X-HE-Tag: 1796377102-739345
X-HE-Meta: U2FsdGVkX18rGxRAi2wRqMnA1W7kl0Ucf/mPRCJ4l3HNGQSEvTagkTpIrS1uv79+ArIBVj17PiYt4WrrfZjIkR0oyuJB9SY2A/P5gSxkGA07zd8N4LeqwaAqqhitAdl97BD0+VQAI5kfUWSngFN0p7bqz+WzVFb6KiNj1njPLEjrEcNMaF1XbyvislSAO9nJdlgwuTOOp0e0BUngtzAArnezjNpumLlYHwtdWMyItchBm8Zo3xDM5efouPNvi584F0W2iqatqg0E90xz604kzeADqSGdthW7+HDfB9oJcy+d+pjKOPeX/dLp03wfaCUgmiXXcNOUsjTPr+XHl1rZ8SNGfB3DvEf8iD7EvJM2A1lAtgAE0KQnFj5J5SKogq3ArtspMSFZGvgSuhwK9Az2nUobtGm78VtxgAQeH5iDGd1hFpMB7rB+YDHn9dwJp2iMN1RDLIu2SyI2cRCandQQEyDCvqQqZpySd1yvnz5DywMYb2U+NvUF5XddKqMM8BT60yaJXRLxQwLN+hjN8dUGwgWJr5rscnCiCtI1C4IkySOfpaH60N7f6BjSqfKVFN2OrSebIsbnnvcsHd7qeHZhef1y0I0+jIGbbXYNiN8qwWfybHTkZd/EgW2RrxMaJib2Jqu1ysFRKWSMFnLGRnsD254feIPhr99MkplYf8LJ48RzL3iLr40ukyaduhREW2537w/DdjbivDvIqYEdI1uml/A4ds3Hvpjdq+HDx5fX2T0bBy2r/7aaFPzMz4Z1n56oJKPMVER/CnyOHZRYFk5TSeaJXFVZmkcBZhIKgalK637EcffVQ/fibY/bKF+W5++9/Zsz3GFIcLoS7ddtcvUz2mYRCgJAVGD4Yt3OoEWYOTlJI1EeRXg9IesqKMBerYbWCoOaU9LKb4f2cXP429zhB3MKmr6TopNYq4EThNNJU0oP5jPAv3sWNttBGl1Wh+gEQQrJB/shU6bpcYTZ8X8
 tEZuJ+c9
 t6qKP59WoA4arZrEodVDjz7LviVcbIRq7xsokW+ZCm8OPjwy1wkqYFchge0TQE89UyX3xBMNqW00y93s8XyalUM4PZjF22oInKDnJO087UrfP0l/D03lkWyOe5ZHDMdfT3NxiTa0Obc4/Ta1PHmMnTjnsfIKUIcoOOVjB1vxxFaJGt4JOxgzQomyykUeCWGlqI6kufvz/TCVdd+v35f5gg+kgQK/kKV7Ow4m4td2xPZ7IGOrHIpRD2cgXUD9wDXlAJYRrNXLjQS+0S0etGyQSndMXvriMvVO+wOYcKQ2rQaRmHJjLDvtXhy34YAI2xomPK+yGhvlGJARf3Qy24/Mbol9oVX4WF+VgIGNAgwpmo7jDivgUjrgHQYiF50mvX0BBU9WM+HLqZFDzKZ82KVlL8godfepetDd3m/7Nz6ghJvRuhrs63OKi9TuCzmJzr+PLpelZ44SnpbEpSwJTproSoJ06C7Yx4mjz0mFk0kILjzhEn4nP0TPUZEbe+0qjoNqKzZvqc6bZNzpf9LBYHb2XVZAl+OgzsV2iPavOnDVcMqvGRV+jg7JYNURwUe1UZ2TLZQy3t6UFazVXLMH2M6BX3ivESN9ptM6efjNibBvQLb5XRpMPRLtdTzu8v+1Tv3uhk7kWTvMbgvHCYX/e5EkuGb5Gd9eZXFtebYUVY1Ulq/ayXCvJIHerHAC7b0nM3FrStDXmW02Yy52ZQKOEXvp9EOACAfs13DfLycROqvCK2lMxZaDyxG0vO4qzQucZilK6osvC4yfCd3KItxOjE8/VkvdZGrjAjHfPL2i+ft8gJJ6lqHIdzmamZbSmIK/n5MYWe5s8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/26 12:17 PM, Zi Yan wrote:
> From: Kyle Zeng <kylebot@openai.com>
> 
> __discard_anon_folio_pmd_locked() clears and flushes a huge PMD before
> checking whether the folio can be discarded. If the folio was redirtied
> or has unexpected references, it restores the original PMD. Reclaim holds
> the PMD lock and the anon_vma read lock, but not the owning mmap_lock.
> 
> Both zap_pmd_range() and mremap's get_old_pmd() can skip a none PMD
> without taking its lock. A concurrent munmap() or whole-VMA
> MREMAP_DONTUNMAP can therefore miss the PMD and later unlink the source
> VMA from its anon_vma, leaving a restored mapping behind. The anon_vma
> write lock taken by unlink_anon_vmas() waits for reclaim to finish, but
> does not repeat the skipped page-table walk. Once the remaining VMA
> links are removed, the folio's positive mapcount no longer guarantees a
> live anon_vma. Racing lazyfree reclaim against MREMAP_DONTUNMAP as an
> unprivileged user reproduces a KASAN use-after-free in
> folio_lock_anon_vma_read().
> 
> Use pmdp_invalidate() to keep a recognizable, non-none huge PMD while
> the discard can still fail. Concurrent unmap and move operations then
> have to synchronize on the PMD lock instead of skipping the mapping.
> Clear the invalidated PMD only after the dirty and reference checks have
> succeeded, before removing the rmap and withdrawing the deposited page
> table. The full invalidation retains the TLB flush required for the
> dirty and GUP-fast checks.
> 
> Signed-off-by: Kyle Zeng <kylebot@openai.com>
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> To: David Hildenbrand <david@kernel.org>
> To: Lance Yang <lance.yang@linux.dev>
> Cc: Zi Yan <ziy@nvidia.com>
> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
> Cc: "Liam R. Howlett" <liam@infradead.org>
> Cc: Nico Pache <nico.pache@linux.dev>
> Cc: Ryan Roberts <ryan.roberts@arm.com>
> Cc: Dev Jain <dev.jain@arm.com>
> Cc: Barry Song <baohua@kernel.org>
> Cc: Usama Arif <usama.arif@linux.dev>
> Cc: Kiryl Shutsemau <kas@kernel.org>
> Cc: Jason Gunthorpe <jgg@nvidia.com>
> Cc: John Hubbard <jhubbard@nvidia.com>
> Cc: Peter Xu <peterx@redhat.com>
> Cc: linux-mm@kvack.org
> Cc: linux-kernel@vger.kernel.org
> ---

Make sense to me.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

