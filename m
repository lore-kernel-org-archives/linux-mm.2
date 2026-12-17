Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AEAF0606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pxe2AGJh
Received: by kanga.kvack.org (Postfix)
	id 647016B05B1; Thu, 17 Dec 2026 08:20:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 60FF46B05B4; Thu, 17 Dec 2026 08:20:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E6D46B05B6; Thu, 17 Dec 2026 08:20:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E0A286B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:20:21 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 051D4C0237
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:20:20 +0000 (UTC)
X-FDA: 85553533842.02.FF93F5E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 5C9DD4000D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:20:19 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Pxe2AGJh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of osalvador@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=osalvador@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797513619;
	b=mbDr7J8N7KLrGxkGS/HlGgW9VsMVxe63Rs3Q++tC/LILCerHERHTeTi7D//SwMm2kEIkMJ
	yPjrjAL+oPd9aDx+y5XJoscGR9E2kZVvlapNeq7AZasyzh2QR7/LgwZjK0Pr1TcxVPax9k
	o8+hgzniHCeVX2wEHLruTg1C4gxxm6I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797513619;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tqhZvrvtUKv14olFtynrlktrSNRoKmHGTnQSYBvwV2c=;
	b=0nen4XJLDU+utMlC3MB1R/yfONXKUhRiQ86/zixpDSkgDuJi+v+P3J7r8IKgsQe44MYuFO
	ciByXwYKO3WavBcGTaP0229qY3k/bYACuYpBLo+Eu1DkatxCEpbM6/FcwDb+LE5YZ47WLk
	AfZbsM4yvMTckHGL79H+pV5b2w4CIs8=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Pxe2AGJh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of osalvador@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=osalvador@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3579545017;
	Thu, 17 Dec 2026 13:20:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2377B1F00936;
	Thu, 17 Dec 2026 13:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513618;
	bh=tqhZvrvtUKv14olFtynrlktrSNRoKmHGTnQSYBvwV2c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Pxe2AGJhgNxBB6TyEUlgx2J/HVUTnBZHJ3TzVrOgwDLVcWp47zNkEsQQd+HbJVv6Y
	 vA2+fExjXYaZi1FLAPPxpR6NnfQPYYboLisX4ShRqAOVJQkZqDM1l11xH22xdGshRU
	 axCZC2Pq2G72WgH1s0J9Nb74PRhrsqVui01m24s46adwTBtoHAz5MofY8WEQXAqn3/
	 4HVpGFV6WPbFHp0uzbM0JLCn988KxHgmP5WwYa9v2honlCCYuSfZEcpAdT2OKuuJTB
	 dUlmB9HhG0R/WFBpnmI+NhS6UcqAzSxgXw7cicFrF2THR6O9Er4vTgmkOmLC3iNut6
	 1/ZpeQiefFpHg==
Date: Thu, 17 Dec 2026 14:20:01 +0100
From: "Oscar Salvador (SUSE)" <osalvador@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Balbir Singh <balbirs@nvidia.com>,
	Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>,
	Xiaokai Ran <ran.xiaokai@zte.com.cn>,
	Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Roman Kisel <romank@linux.microsoft.com>,
	Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>,
	Dave Jiang <dave.jiang@intel.com>,
	Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
	Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Wei Yang <richard.weiyang@gmail.com>, linux-fsdevel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 23/28] mm/memory_hotplug: abort offlining when the system
 goes down
Message-ID: <ayPhgfA-L8239Hwr@localhost.localdomain>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-23-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-fixes_core_4-v1-23-294d43c772ab@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 5C9DD4000D
X-Stat-Signature: cwbb7qm1xdn41jojjgf4zsx4foscr9ij
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797513619-521308
X-HE-Meta: U2FsdGVkX18fjaMeNhIJQSmx+zrvs9GiV2omDDfU/SE0aeIHnzubMEdYWxBc4d7oZb6FUKv7Np8QT2YAHNL3IVQtWK7AC52ZTYY8rVgNZXWKBxEqq6ajA6U8sjp7Au2Pc4RChWfEtjLj2jBb80n/MQ53rZT9JOyKgsgGDljzQ6YMeUshfZbyXRVEDUSoYKvgElSCEUkBIEMn4T+C3eRaLohlTWUin3P2xeFideP3aVfW5aUnvCNUboJpaAubwSEZO3DnXwCJNLo57yY1pBQ+DrP462VqPBTo1/o5zWPpI9OnH87GFgdU9h5Qp9e896ONZOHS7DqjqP5rStrLOYLWeeJe9BzvwCSO9LGBe366Eax1UlT/CIzpQwntyhSJa8yyH/ruIvlerkg/3kzgisD3xwyOsPd7X83kwxG3QfiQjI9TTGR2vm0yUoqr6ZcQJxKYk8vvZvVZz2XqAZa9y/kIKGR4ihkLzVG4oRTzasD9yTs+Z+pIv8SX5NrBZHiWqIVsVXpH7koWkfbNSl4eczr+DQFw9PpEPKcNW1MX2N9cqP9YFR7maz1lwHghj7mkaVzkQ3TdXx30fcRF2VNn8+n3JSXdjpVKzVxasscVDEkiK6ePNosxGq4MmB46iDkhZFvQ9uZNhPiukc4gfwPs0ZodYWUOFJ7hBQ1VTedhxPiZ7Ec2od8+JkK9GgoSGuBXDGXRAixlNICjtMB5eMv83/mVIrKxCrpxY7mXkQJq0DvYkpIWIZKuM65pxB3tqwJF1FI3U9UY0ly/TwAdSh1CHO+eSGlhcATpD2qfLjTTq9A+cehmNL6s6sGhv4OMeZFgXhf+fTAOIvn+cX+Mtq+a9eYRpPPXbePDlGHBSQM3CxZdE7HWOwiXhbJOKDkuopf1c+V+J1DZ2HqF2W33G0DZn/Aw8fGojzntE8TKIZ5N5Sf+wyGo6zUu3NxEXkOw37GRDpO4qJXJ5NocUV9clB3yVaw
 ullra6cD
 ROtv7tQxliDy6IOakAbF/7AuVNhKcaj4zeHN4Cmp6mah1YPtPYHVwffYHadArzUEaWjomKAq8nzw6wVUta0xdPrHmW5EIhY68o/9Y4/AEjb/2WQljuh2RMGVl9zanc8VIF1O6h53uYPhUlPtp8oW7Y3WHohnH4TiNOKOp4UhX8g3kgkeuO71psnHL3Z+ItrON+T/mZGBkSIc9ACh5YBBPyKAhgSdULY1+aCphZ2KaOTF9iQWmpnkOSw5jC/WvNVnC4HihylDu5Xvy0Kegi5P57QlWOyyTOIcK2mQCRrVdsmmz0JKuMX4XKlhmaNzxVUtApX8DTcNaP3rlaOHm/B5j9ZTMQealMhWycTunWFhM/hRReHIwnh7BOKrRNnlzibuaKXWMOaWDU+k1sITjxi1UImJVnCDfAbD5VRbZDAS4ZLyUsV3nMkHSlQo5S5B/tQKXzBSzDtU6ZaJasNedo5Ei8O6sb1ToSOS6T3hu3YrXmCgWrmHvulFrJU0ipRxneOjfSW60FLunVhcTYinEP6GEDMx6Drn/0XfIeAn3tM4x/hic/77Z/q+C9NFzTOWrlcTwp8X7MUgc9J8/iPohYEhfcHxfLvMpABUacILNQGbDxGiu/Bk1z2j4DJ1PsA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:03:23PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> offline_pages() runs under the device lock of the memory block, and can
> take an unbounded time trying to migrate pages, until a signal arrives.
> A concurrent reboot, power-off, halt or kexec can therefore hang waiting
> for that device lock in device_shutdown().
> 
> Offlining triggered by user space is usually not affected, as user space
> gets killed first, and virtio-mem is not affected either, as it
> fake-offlines all memory before offlining it. However, ACPI eject and
> pseries DLPAR hotplug events offline memory from kernel workers, which
> are not killed.
> 
> Let's fix it by just aborting offline_pages() when we detect a system
> shutdown.
> 
> This has low urgency, as we haven't hit it in practice yet. No need to
> CC stable.
> 
> Fixes: ecde0f3e7f9e ("mm, memory_hotplug: remove timeout from __offline_memory")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>

 

-- 
Oscar Salvador
SUSE Labs

