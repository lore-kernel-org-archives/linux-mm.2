Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1F07606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 08:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EHiKhcPQ
Received: by kanga.kvack.org (Postfix)
	id AF4106B05B1; Thu, 17 Dec 2026 03:02:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ACABE6B05B4; Thu, 17 Dec 2026 03:02:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E0DD6B05B7; Thu, 17 Dec 2026 03:02:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8008D6B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:02:18 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 770E31C2AD6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:02:17 +0000 (UTC)
X-FDA: 85552732314.12.AE70190
Received: from mta0.migadu.com (out-119.mta0.migadu.com [91.218.175.119])
	by imf02.hostedemail.com (Postfix) with ESMTP id 48F958001D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:02:15 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=EHiKhcPQ;
	spf=pass (imf02.hostedemail.com: domain of hongfu.li@linux.dev designates 91.218.175.119 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797494535;
	b=EY0c0iTXWfVCfl+lVAI7G2Os56kLnyvSehrveGP9/MUxwqVnZOFsRZZEDDsKV9DFstOaD8
	gEomQDg4hP+8wk1hFF7i3+5toL73YovxCYIjAyrwoju3rDw2qQ6IyAuWN0abEVF5vx0FAj
	GgqMG7vSECgiRc659Ai0ZmsMJc8ovFI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797494535;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7ebKMRjEcF1wJr+61ogFohQl5SqX2SDwphll5RJAwws=;
	b=dR3ukRpnUx9z3gEOqQtQvksc6ZVx/d31to5FrcqK++fZibLmeiX1MmqUnqKnNonTozo+zl
	fTJ/ykP1igf4v1LJz54Job1AeUZNDzjbAds0QGMEpG1XkdtCwgKFQOmXG7ln7R7BdC8hZJ
	/V9Ik0GzmDBxpAp9As5mrjdurQO52AY=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=EHiKhcPQ;
	spf=pass (imf02.hostedemail.com: domain of hongfu.li@linux.dev designates 91.218.175.119 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=24QhpWvum6DPOHsxi4P0+VkkeSCAmIJOtX6an49BR0U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797494533; v=1; x=1798099333;
 b=EHiKhcPQF1sjzp77ZDDEVpD/ls5L77JI/qfEsSNMtksBYOYBl+h5XMYhK+PXQJtSR58XxXDj
 Gm2KlPxrgj0S+X9m1UwPqmBqgNXHavUcp85eEknwCiTjS03ypjrEQKdL/JM18w/IjqOcQ840L1V
 pW6eZlVZo1TBkrF2i3HsFDtE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b5b61dad513a4685;
	Thu, 17 Dec 2026 08:02:12 +0000
X-Mizu-Trace-ID: b5b61dad513a4685
X-Migadu-Flow: FLOW_OUT
Message-ID: <ced5c32e-2d5f-4bf9-b97c-0e063fea38ad@linux.dev>
Date: Thu, 17 Dec 2026 16:02:04 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: hongfu.li@linux.dev, dri-devel@lists.freedesktop.org, linux-mm@kvack.org,
 kexec@lists.infradead.org, Hongfu Li <lihongfu@kylinos.cn>,
 media-ci@linuxtv.org
Subject: Re: [PATCH 3/3] mm/hugetlb_cgroup: fall back to root when the mm has
 no owner
To: sashiko-reviews@lists.linux.dev, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>,
 Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>,
 "Gregory Price (Meta)" <gourry@gourry.net>, Dave Airlie <airlied@redhat.com>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <20261215-b4-for-memfd-cgroup-v1-3-124d43ed4e63@kylinos.cn>
 <sashiko-outbox-272770@kernel.org>
From: Hongfu Li <hongfu.li@linux.dev>
In-Reply-To: <sashiko-outbox-272770@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Stat-Signature: oo4z3mfzju3xhddpcsooto1a195w13ux
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 48F958001D
X-Rspamd-Server: rspam01
X-HE-Tag: 1797494535-250783
X-HE-Meta: U2FsdGVkX1/kcM+eEBKDI6v6DUKEh7DuRidJY7Y74pdJ/4mq1SRms4SZO55zYlf7I51+mQjawcj1prFtq/aHeTT24R92Dr1GHoe6jSPA70XHxjDEhS/8HROSyKEKX8C11EJc1RT4Ht7T/dcde1/8cFAJNh0/y+RV224ckNGI6L7yRg2esUPHhtFe/V5DE6DDBRCYrpQrUiwegEsaDfZ1BWv2tK2WEVkApPXw84N1sP0iccbYTUAHCkafVKnBvyqeQr7M2PGym2ZaEHl85MjZnvlw/eteMwz+JacJ8Y4L8YW3f5oMTbzXKJU5uY45rRFfE9aHj9xoFJYT1um2ZWG4pWSD/6KQlC7Mr5izsmXQ+aUzH6pcJd5Th2rWgii2NGkTo07CEamVVnIh6iSltEfzA8pRQlnydVJ5PHfZnGqA3BCj2YsEdA10OozlQaFBXemZNk7k9PHDalOCK3v0bwNl/mz81OWzhwoc2PIhlNrVY1W0JMUhYkv4O/pZEWc6phBW4YmocC19tafafXHGiPCLCdc+DhKOMFQ+ag/o6xYtLWsqCQPO4HO4V8SFNWVAabFKXa6rwRF8DkxPUslJxE3uPgrj909sXG9HeA2C0W0y5R4U19ZHwX9kyrtR62J2nMFFTzZaK8FxYA5JDIGCIGpMrnaxdJ91BkMEokAo8n39YjU3bXnQ9zTwnHaV15VspWB8L4u5jw38aozhYzQHcN7KU6/CEdsOrXmFA8P/Qv5f9wcpTXgEFO3GBAOwC1Un+KRCuNgBgNcroV0Zx5CPF1f46050H35HUfBoVBi9ZJ5QlPRygfktn9W2n2KbCiDnfIU6sITSg+Mq+EpdXa7KB70QsYU8uAod1Y97WxuTGMh4SLlTPMPpzjurQpGG9p7T5QrCD/X6kJeJrNODgnFX6xptUCr7VeqgeaLMWqXiyNM5Xm8Vw9H4IGGNY3TyjuzGqkTkMzVVQ8X8ZKLZgl9ezmp
 r+ZW1Zf4
 +aFBgNNXKatRH/ggKkRQmPvdaQ+dOjwdhiKUPK9zVglIIbrNtJLIJavmjDEq73y2pp7B0sERcPf/E7i07LlqaYNABnMU9sh0ctwSggUePiM6EefnK+3m8W7jAhRmVsy4cLPiR6JhHj1URMpUFZU8maHTYeFJc11NVqC10rU59EEQNHZcGrs29vmLRpPfTHPYWTSS41geO59SSLgkZLallb/DKx1Vm+CNf3ySGmE75yQka2yeDl1nZSgBYdnlZsAjTV3phz+14pO8DxFzmJQAH3jlbPwKLjM+pAvWIP12tQH31e+SNSuZ2znvmGMrG5htDJiGpBygKf41b+9t69ip8PBLxVR450w/WuJADA4k3wNS1RKciziczpgjLsz9h8aoyM4tM/ICgzBPXPYfRyJDz2TWnHicUCPXJzB+MiQi58tx4RmhhuFAo6GFEiTrMkEoBhSQN9UCzap43mJKTd3HXL6IG3IS/JQNSpbsqzC4ptfJ5VHYkowzqwaiOwUR0rOowDWr9yC4h0JXa1ZeaBlK/DgfdjUmObhIegoZGf7KEgAhiplQSlL/+XJducM1bM7AzbEiPPuNylhj/xCEav1DlaVIuDG1UK1KhZISMgAr99Exq8xs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


在 12/16/26 18:37, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mm: root_h_cgroup fallback in hugetlb_cgroup_from_mm() bypasses
>    limits
> --
>
> commit 0e8b7876cefb8cc561d577cf657073e58370e6df
> Author: Hongfu Li <lihongfu@kylinos.cn>
>
> mm/hugetlb_cgroup: fall back to root when the mm has no owner
>
> This commit changes hugetlb_cgroup_from_mm() to return root_h_cgroup instead
> of NULL when mm->owner is NULL, and removes the resulting NULL check in
> __hugetlb_cgroup_charge_cgroup().
>
>> diff --git a/mm/hugetlb_cgroup.c b/mm/hugetlb_cgroup.c
>> index 67446ad417571..51a62f4c4f09b 100644
>> --- a/mm/hugetlb_cgroup.c
>> +++ b/mm/hugetlb_cgroup.c
>> @@ -292,7 +292,7 @@ static struct hugetlb_cgroup *hugetlb_cgroup_from_mm(struct mm_struct *mm)
>>   	if (mm)
>>   		task = rcu_dereference(mm->owner);
>>   #endif
>> -	return task ? hugetlb_cgroup_from_task(task) : NULL;
>> +	return task ? hugetlb_cgroup_from_task(task) : root_h_cgroup;
>>   }
>>   
>>   static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
>> @@ -307,11 +307,6 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
>>   again:
>>   	rcu_read_lock();
>>   	h_cg = hugetlb_cgroup_from_mm(mm);
>> -	if (!h_cg) {
>> -		rcu_read_unlock();
>> -		ret = -ENOMEM;
>> -		goto done;
>> -	}
>>   	if (!css_tryget(&h_cg->css)) {
>>   		rcu_read_unlock();
>>   		goto again;
> [Severity: High]
> Does falling back to root_h_cgroup allow an unprivileged process to bypass
> hugetlb cgroup limits?
>
> Commit 5e8c440eea2e ("mm/hugetlb_cgroup: charge faults to mm->owner")
> deliberately failed the charge when mm->owner is NULL because root_h_cgroup
> cannot have limits set (hugetlb_cgroup_write() rejects root with -EINVAL).
>
> A confined process can create a hugetlb memfd, fork a child that maps it
> with MAP_SHARED | MAP_NORESERVE, and hold the child's mm_users across
> process_vm_writev() while the child exits.  mm_update_next_owner() then
> clears mm->owner to NULL while the mm and VMA remain alive.
>
> Subsequent remote faults (pin_user_pages_remote() -> hugetlb_no_page() ->
> alloc_hugetlb_folio()) charge root_h_cgroup and populate the shared memfd
> page cache, letting the parent use those hugepages with zero charge to its
> cgroup and exhaust the global hugetlb pool.
>
> For the iommufd case described in the commit message, userspace can already
> transfer pages->source_mm across exec or fd handoff via
> IOMMU_IOAS_CHANGE_PROCESS instead of falling back to root_h_cgroup globally.

Patch 3/3 does not match the behavior introduced by commit 5e8c440eea2e
("mm/hugetlb_cgroup: charge faults to mm->owner"), which deliberately
fails the charge when mm->owner is NULL. I will drop patch 3/3 in v2.

-- 
Best regards,
Hongfu


