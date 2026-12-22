Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B291E606A338
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WAuXbtud
Received: by kanga.kvack.org (Postfix)
	id A75A56B05B5; Mon, 21 Dec 2026 22:44:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A26A16B05B6; Mon, 21 Dec 2026 22:44:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 916A36B05B7; Mon, 21 Dec 2026 22:44:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 666196B05B5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:44:48 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D645714019D
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:44:47 +0000 (UTC)
X-FDA: 85570227414.15.21624C8
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	by imf22.hostedemail.com (Postfix) with ESMTP id 1F157C0008
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:44:43 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=WAuXbtud;
	spf=pass (imf22.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.112 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797911085;
	b=aXs0haZ/KXeTvKjRIOoTQvjMq+MziDCaMinzZSi8RpedJyG650hkXZ900TrCNJGaxb2GL4
	/vemxBA7MEyQfW3xAosR1WmaB3ak/oJzWLnuKzDxhasWl9ht2B9CjKgR1JbNrpmUHo2G0t
	dZZUZgmvtK+q9eWNe89qwERpCd863vQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797911085;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pjMMrWZd74CJy2NueJ2cHxiHlusqsqNgvcHEGc2OOvw=;
	b=TLuk1GRR2XedgRV/1z1SvQVnPRdL3Oq/mDiBF6xF0fpLRmTjDzzd2/YHWMy+CBUaH7U0HW
	NCNpxnlv3G3Yu9tLjpDFnKET5Wy5oi3H4GkZnXyvjumAw2ZR6ir46Mwzu7BoC8dlStKECZ
	mUYt9ZU/27pUpHt4ctc0keXtKo7wxyc=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=WAuXbtud;
	spf=pass (imf22.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.112 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797911081; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=pjMMrWZd74CJy2NueJ2cHxiHlusqsqNgvcHEGc2OOvw=;
	b=WAuXbtudaFIOIW5Ek1PC/5lQ4aumJAkFqvLappmAVK+bFGeGprfwDQUmYdprnSL1PMoqzs4BUbAPe5GVc2nxdQKU1APBUUVg+RQ2PYATGDV3xGdElIl5H07zury317/T1TpnQQxQn6TNI/nI2IoWT5TDpoHnJ14DK9dHlvZlkBk=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R881e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=62;SR=0;TI=SMTPD_---0XI0tfwe_1797911071;
Received: from 30.74.144.130(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XI0tfwe_1797911071 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 11:44:35 +0800
Message-ID: <6996b103-8d3c-4fcf-a80f-bb9f8608c7c3@linux.alibaba.com>
Date: Tue, 22 Dec 2026 11:44:31 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 15/28] mm/huge_memory: deposit page table before mapping
 the PMD in UFFDIO_MOVE
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>,
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Naman Jain <namjain@linux.microsoft.com>,
 Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1F157C0008
X-Rspam-User:
X-Stat-Signature: j1en4b84q14136mytyhqjrpsctctnou8
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797911083-198986
X-HE-Meta: U2FsdGVkX182YOb4nhWZupqj/aTg6rkrpDUcTsdRbrqSB7nWnyQ0pq/2skuH/Q7+hlhw1FvU80aIQWYWBh8gHr9miOUJ5XPVdrXnb7xu5giUrqPMeiTtKLxRjtwM8gKBp4xjjHHN6/HF8Mdau8vr6BlvARRxM0SLBcHC56puR5cfUHQ1gaAB2++2eWdj1K8vNazk/LUzIIlGLYDHlPSsffQAQSlY/ZJz6RQh33tN7tjeevyi7050xEndi5DgYcaW8QIzfztrku770R6wVhuusqbv2l13Z01OgzMfhwMovTgSu74VgskOotjMbXnGb34AxX5ryciYHGA9oOFCcJ3le1V5G2Xc0sYGXfCIBBSOtBG7OjiChj+S7itaQ/sZv3N3YUI9lmKDeOiThHvquhgUk8WYYAJE46FbgXQ+AvUetiL9kPYftgeRiimrfG5vN0c8tfKRrkKZXYRzDhtLL6MqZ8bWYh6VtnIYMeSbZANHaTM4/q8hU8ilSnHrAKd4TF5s5MI7L3QgZ8SVlD6YlF5JXIR/LBvluqDwHKPsr9VanbStM7htDZMAwN+dJOdkoyeRVUnJaawJyUZDp1/RdT76RvblV9r1VS/t27g32N4gQ1va86HJs491013ogkxlHoK8kimrrQB8BX418ybNRe1vQ4HGIgqEtjxW7BmFl396Ps6juInIkQMji1HEczIdz47ZJuf+O1DISFXt+3wHAkeQEs3jVYuolG3kXrnzud6irRF/WZi5HCRIqRltdJkgnPFNOctowAQczFov6aiChF5F6EnTKz/5A5GdBVZ3zAOFDsVlJTSVD3HnDATvN5s+4Wpju8pBU/3GsNHMaYq1wWsGpj/MU7qWMBZ6dA0ubkmVxKNVr5a9ac/NX1u1/JqtZ3wRp3KApAoltQgmfXdQN63t0RvxXLolq1kpBiaVfzwbSoMUdLY3QlVDbAzLRHJ95HSuBT76wzsgAHHlTpHrJ//
 VwlM2Kiu
 1x9rviqFHLDDeYPq9PBZlb+ode3ednHz7/KalGkRCpAP8s1IEYFF375QEHFvmcRj4NHTTsV8m+ffobTOqPcp2uOghoCrOfU5an+Fp47857lhKp3PN5sCTBDKBlZkXdiv7fYE4Kacau9gPAJsqcT/HouDOjNFlwSkk0v0szDsq4GaHZuuXkc1RKDIaFMtQWrDAmO3BmscQ1HAai2ZsRP0m+zR8XluFBy6WnnKFaHl3hThVttHaAeFz3TnEzfLkrEfP0cl8sZ86cQ1xeNtFCPKz20iXi1x/lU6XuxWi0jJA0nCP0d5SiejFRtQD+e7j7XQlHWGqM8/e1zogaf+wdDiNL8WHLr1IQ1T/hC8JIdQqL6q0cwQk2iJxQVvtJm/kPscn8hpFJmNZbh3bM7bL2i84LiPKy3PWUp4pR4/Dd6DZe0XMaRDZOGNTC0aGlexX6gtK5W7U0yD7yG8cGZ817/SgxNRkL7BMfJIk1dMMAXCdxYwGbQpzBfjYRErwzBHzEiFop1nsgu8QWRFp9OuPelG2gcosMuVzHJMTGgbpGuIYVIiwKYJpBpERo2a7YqoHHRGNWk3slOHsVxdqdJ9IKs7I4fRw3A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/26 4:03 AM, David Hildenbrand (Arm) wrote:
> When mapping a THP through a PMD, we must deposit the page table before
> setting the PMD. On ppc64 with the hash MMU, the lockless hash fault
> handler relies on that, as it will use the deposited page table once it
> walks the PMD. Note that ppc64 has proper memory barriers in place to
> make this work correctly.
> 
> However, move_pages_huge_pmd() sets the destination PMD before
> depositing the page table. Consequently, a concurrent hash fault can
> dereference a NULL page table. An unprivileged user can trigger this
> through UFFDIO_MOVE.
> 
> Let's fix it by depositing the page table before setting the destination
> PMD, like move_huge_pmd() does.
> 
> This has medium urgency: it can crash the kernel, but only on ppc64 with
> the hash MMU and 64K pages.
> 
> Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

Make sense to me.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

