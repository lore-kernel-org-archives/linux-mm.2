Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0DBDE606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 22:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zvVoqhMJ
Received: by kanga.kvack.org (Postfix)
	id 1DBCB6B0680; Thu, 17 Dec 2026 17:03:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 18C706B0681; Thu, 17 Dec 2026 17:03:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0AA126B0682; Thu, 17 Dec 2026 17:03:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E00046B0680
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:03:03 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E7EF11A044F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:03:01 +0000 (UTC)
X-FDA: 85554850962.12.0A1CF48
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 1BDB41A001B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:02:59 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=zvVoqhMJ;
	dmarc=none;
	spf=pass (imf19.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797544980;
	b=G7kAFy9ELp5+ZZRqELcWHDFxGsOiG6vSSrE3y5dojO3X1WZVbJQFfT58vld/QSrq2TkYuq
	ONQxoLErcof1Jx6Ecnx54nlnm2S3eGjCbxqDaYYJZ2o6VzSV3PekK6vOARVmW/a3A93JJK
	HybTS27NteT96iJQCSzGBnKbeFyHCKU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797544980;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aCv0WnnTPt7I89XHIX8JTOk3TgPJrAnOFPdIUvaxmGc=;
	b=uU9tKmwYCHNbx/B34FDfTG1fG6ziRUl/pU1+Iy7FHTcNn/cmGVxmi/+rdMCQ/6gxrABNov
	3dVuU2+7wBkyVKM1g0TABo/mOe0YS+qbJ75tLmlN8sRah8xAd7TB9yNmh0S4WmVPppAQjF
	bDD/voAdWlTOr4NvBFI5e72xdtPVtbE=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=zvVoqhMJ;
	dmarc=none;
	spf=pass (imf19.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7C9B260A60;
	Thu, 17 Dec 2026 22:02:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FC911F000DA;
	Thu, 17 Dec 2026 22:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797544979;
	bh=aCv0WnnTPt7I89XHIX8JTOk3TgPJrAnOFPdIUvaxmGc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=zvVoqhMJfSXlW287gg8yr/9DWGl1FLgsIYqL6g1zoK7DG4CVbQd3VEUA1/TTcp9d9
	 TyxmQMmSTfuOqyJPZcU6yC+HbkdqsLT0vkx5YFvDreKBNhtpF0Xg9oHCPtIW9tHlDq
	 deaMufFyTyHFjpxPteVcxR+aU1KONEs1VFHmAMGs=
Date: Thu, 17 Dec 2026 14:02:56 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Balbir Singh <balbirs@nvidia.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>, Joshua Hahn
 <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, Gregory Price
 <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, Alistair
 Popple <apopple@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, Xu Xin
 <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, Oscar Salvador
 <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, Andrey Ryabinin
 <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, Peter Xu
 <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, Chengming Zhou
 <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, Jason
 Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Saurabh
 Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, Naman
 Jain <namjain@linux.microsoft.com>, Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev
 Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, Lance Yang
 <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau
 <kas@kernel.org>, Anshuman Khandual <anshuman.khandual@arm.com>, Vlastimil
 Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, Jens Axboe
 <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, Mel
 Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, Kemeng Shi
 <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, Sashiko
 <sashiko-bot@kernel.org>, stable@vger.kernel.org, Chris Mason
 <mason@kernel.org>
Subject: Re: [PATCH 00/28] mm: various (non-urgent) fixes, part 4
Message-Id: <20261217140256.cb28653c1a4c99cea3d8c4d6@linux-foundation.org>
In-Reply-To: <62134689-4849-4757-92cc-0aa7956988f5@nvidia.com>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
	<20261216230418.a0b8c6d572679fdecfea72ef@linux-foundation.org>
	<62134689-4849-4757-92cc-0aa7956988f5@nvidia.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 1BDB41A001B
X-Stat-Signature: ck6p89d1zc1pr4du9gjx3ktk5pf7f8hg
X-Rspam-User:
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797544979-997217
X-HE-Meta: U2FsdGVkX1/Ce3nDySHKdhmltkJ52XFOs4FxxFwAfTpndYdTZAUf5ZB8uH7eiJTLSf0rHwRSj92WwAKJ3YgyFae3MODn076TMDs58p9jIlCcxUCg2CMU539fGLHHdMlE3mBiMuZq21lwg4MXtDkohV4u1MN4e1hM10Ma0AZVPjUdqR/By1k5Kv0GTaI7mLi17eSNQOn65YVkX0qdsaXHDk0BVjy+7HA7KXaxusvaNFKoHF29Z/zU1cPdm8rt1YaD8e5FzEmnbPa6gLWOtUgF6DIQs6z1Pb9mA5kFH/LioWLqEgOwrqVPhw2GlBRlgTWF3FixCA1i1ByJuh4zaLzb7m6MpH+/tItdv0DrHoRKRdb7qXZaPlGOkqM1tDKw5JSLkhYLMr5ZrOdwch7LlwEZBKuu9ISe99qzcCcfiroar2P62HjHkwk3wkhXjJRlCEprwE4+Viz3y+TIX4sjfse8MKUWInQ4lawb/26uYULYr2ESIvLaKoVV1mPavqMi6s/QAw8TJokN5vHSDKa1SDHbbhK2HxXU5vdC0UIITvXxw3xfBM6g9ZXPr+sWFcEVZUmn6eNmn61HRcygYD0FvpMb1U1GJVKF0pSZlYUaXblvwouO8QypjpQ7A7+w7wlEjpsZ86ydcoPMWf01Tp0vn+A8JDJ6F+7IFC6SveIH9wIIiqyaD1DJefncxgzHmdsNSZoNShVMV7QHOS9CFBT39XjqLbo1qMWlBhiu/56j7g1GgYt9T+56tkjaDPJ6xsxAIQkWTiHEM9RArEo+vdc2M5G4NY+NJsWsAbncIq8G+gV64ompbuWGt4n/O/UMkGJ5jyMqOFm5ZY8WEg7LYLAmaPNQSkP/EL7h128ClG7vJbtZTeCars21AmHRX6O8NNxzSXAG68QpllIQgmbt6JvNLcPhNssPW5eVVBWJ0u9y+q1hiSVwTBsWotXzhaCaP2QcRWvYjIWvlUg7Og8deA2q5CH
 U0/BQ7Gd
 2DrzaOEAj3krq/xea0YVmGkNXZCu2XmiQbwc2gdbIAN1M/DR2BQOQYAMIKph90OB0vZ9CA9yAIsx8UO6RmNqpLv2CSITlL1VnVwM8Fkf3li+ODTPzBdEpnuJEeSy3umxbgG//rnWm1FYhxk9NX2c5ZyvduVHYAuYTtLqjlsME+/EObNFKx/2Fq4uE9V0KmbD3FdM2WT69wFY7F79+hAK4l3yJYipo/TElzBCwRe9k7HnrAzf5O+wkBrdY7/UEf5x9dxig2DuzEEbPEyD+5FVkTPVMrO0QmVi7NYNp1E77LmWUjEtbgbhRHkXsUzjaLBENQtK8mmYRWRaY4uzDIcjBCCRUVQRMp1EdX9CXmIzVo7NZR7T9WPn3dBA9RltoccTjqN1Cs1Y/g9JZaXo9BWfpe3zCQwiEr+NBbaHc+KPpAybvq78E+SNKfB8ZOsDVwIu8lxoVyhLzQCQbLEwnvhVuAeoxUMizaHNaVXP5zs2tDE6JvXc4v8MDltpKs5Ym2fMwYwyWFH7W5Ir5iG8hSLgv+VZXbxJVx063N+pHY1XkgWGCYsY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 08:54:29 +1100 Balbir Singh <balbirs@nvidia.com> wrote:

> > Performance: no change beyond noise (within about 3%) in 24 of the 25
> > measurements.  GUP-fast over a packet ring, whose folios have no
> > mapping and so hit the check added by [11/28], took about 405 us per
> > 512 pages with the series against 190 or 370 us without (bimodal
> > without it, cause unknown).

This slowdown was bogus btw.  CPU frequency changes messed with the test.

> 
> Andrew,
> 
> Thanks! I am wondering if it is worth converting any of your lib/test_hmm
> changes and other tests into a permanent fixture, do we need a new security test
> suite for mm or should we get a new updated skill?

Sorry, I'm just not understanding what you're proposing here :(

