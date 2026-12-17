Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79999606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=AnW9rR78
Received: by kanga.kvack.org (Postfix)
	id AFDB26B05D0; Thu, 17 Dec 2026 00:48:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD45E6B05D2; Thu, 17 Dec 2026 00:48:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C3F06B05D3; Thu, 17 Dec 2026 00:48:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 61AD26B05D0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:48:26 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id DDA4FA01F1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:25 +0000 (UTC)
X-FDA: 85552394970.26.FAD0A89
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	by imf12.hostedemail.com (Postfix) with ESMTP id 117F340003
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:23 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=AnW9rR78;
	dmarc=none;
	spf=pass (imf12.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.177 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797486504;
	b=2XC0Tkk/+7hzPXU3iSvWLlJcQQUnsS6QeXXsRNbW3xVmlgYByMz1AyU5ouQZ1caPmMLoo+
	VN8e1r3dECP9zHrpsrmtDo16T9v6jdsywtGR9w3QNJcwJt4s2lv2mxRE4xb6BIoaiCY7k7
	AKN7gyiqdq7eYV1kFaFKd84wETa6Ho4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797486504;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sYYoNH7NcMUmwlMYE7YXpAqhEpBVmBXsqf6kNKjfnGM=;
	b=0r1i+rv/xYIfyD39mw+sxoFpLPF7hjMkR5efqNksZletUBGAWdpXbtQ/azgMa8Jo0H9Vjw
	dGoodr+AzbKJ1g1pL16Exo39vp0VHBkwl3vJBtUdhCl1JObeV8QAayT9MGMrw2NX1458lG
	H+hJVAmTAJSgquJS22W+xBTr0+zYAXw=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=AnW9rR78;
	dmarc=none;
	spf=pass (imf12.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.177 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-945e6d9ceeaso42004585a.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797486503; x=1798091303; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sYYoNH7NcMUmwlMYE7YXpAqhEpBVmBXsqf6kNKjfnGM=;
        b=AnW9rR78Spdm/CO1Ai/o7J047OQaxBqa0JIV8MUvGDE6Lv0ktrfWCHJyZxfJd7eQ0V
         jS4pVbUyh37X9pbWb8ZKLeAEDfyhpuJNv4tychmK2a2ddELiwTTN3FqP8FCWiPNS8IXj
         udjVzXuXrniF/V8qwXCM/IFRmtPzb6y9UdMqYDchXdQIdTDk6U8X1cRe2C/cGDSbdktj
         OgGHR7B8cHwQL4cEhsK3ItZ+rvoFv9zk2S8h1SFbt/qTObmTP9Jyd9D3rFJ1dWMEb571
         MjiAhAjgWugCJYBsjAn2Ncko0N9xqorXgf/Brj2v5P8GVJwKtRsHgdhcMm+i3LGuXvDt
         wO2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486503; x=1798091303;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sYYoNH7NcMUmwlMYE7YXpAqhEpBVmBXsqf6kNKjfnGM=;
        b=fLNpicf/TuUgRvtL/Z6B8bNvkx3Pliaz/rONq56OAv9T5p0CIj6xbtxlWykPcpofdr
         kZpAfkc9FeYDmOJU8H/Yt8YeUvvSw4RUQ364yeUQ9H2JHC6igGzIOed3P0oLZCfzDrRp
         ZSz9vd7bUhqhHdJSpxHIj6uNSXAC9AL5siX64ymrk4VGxfseXwU4BHpH4jybPsrT6gpj
         ACjxmG674bFnuyVk/uo/G1S/DjnFDJ51x9AtrTZt6BtQGOHJ184alsrSNqbU8GV7tCD2
         2Ado9cDrD183K7RaYSoVQQ1joCjt2YJ9OeRVxc9glnwi57lVU8E4GaIg/ggEV5630sxp
         pS9Q==
X-Forwarded-Encrypted: i=1; AL+hErF5JAwoumWuuKSxnZuu5OrC89rue+tQE+mlPgDGRC2vaVn2ERjPlbyMlcHqMpdzkRNcLN8syEX+8Q==@kvack.org
X-Gm-Message-State: AB4q+uFRCc2iZiBzIQvdcFf4Zp/1niHupbsm+hC2TcetJJJBYLb6kFIR
	W97ayYenk42r54ypMgflQ3TnJUCGOIlkJSwsMtP3s0quQyzkDq4RGxMtqvusHBmpZ2M=
X-Gm-Gg: AZFdTZc9wc0va5YNHbgJVPn1P9fsFJpY2+x4OtbWl2kZi96ohaiBWQri+7dUr42OAL7
	pBpwE+dUiqhu4NzdTa/AKDqil0YFCz6N9zELjAZTAncIl46n+ihm5pGcUYRmnhd5QPZxlWP/V9C
	yz3VbD4MQytO/N/hsqf1Ju7hl0MQy9u+JoFsPxiQeeUD90xhFC3i+mT6B7gH7VTvw6q8ejyzmih
	uS4401xe6nXE07CR+KYuTrdjJ4MzbhQrfVau39eTG7CEIUC2FpddbYnOEJ3wKHvxWQ1azuY1MPr
	+5ioW+tJKtyYBXyAxYEbzzGyrkj1wFS7Ad+soTT96yg5Qg3vbrpy3SCLrnL1CGdOWRPz29fkB7S
	Pb5UgaO+5X8Kj2G9/BmbrifeH5kIPm97prLBZfZrjL2OvQE+BPTNmG3Cyx3V40C1Qw1AwMK8Cci
	vcu5lIYtgas1bu316lGJDnto5sgvtBcw6krraU9+s2Wk55scGKu8JrjI8b9qUN86cVg2+zMLDMg
	NbJbbRsBderGPZaTYrbYCnS9bKPPoEJsPbfIt/ecKDiDt8/0tb7a974lQdQefuTY8S3wbn36RXI
	wrsd2Bj8/ZCP8ELcnE797m4WmGp6iZkTB1XXbBJLqIEJD1rLaXq08iFEn6vpxN2ycdmIK0Qf7Yz
	hsY6SV8etqXmdc7+NZf6W98sj65LJCSTpcu3qCWPqr5mtWtSo
X-Received: by 2002:a05:620a:4407:b0:949:caf1:48d2 with SMTP id af79cd13be357-94f11ffa43bmr109984585a.45.1797486488200;
        Wed, 16 Dec 2026 21:48:08 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3de6aeabsm347008185a.7.2026.12.16.21.48.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:48:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 13/28] mm/gup: stop populating on a fatal signal
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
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
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:48:06 -0500
Message-Id: <179748648671.2329398.3708916195913146178.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: 4is37jc91qbwpfys44opdrd376rgsews
X-Rspamd-Queue-Id: 117F340003
X-HE-Tag: 1797486503-813956
X-HE-Meta: U2FsdGVkX18wRRtDrNuMeQeqNRCHLBwWuNWwbuH7TWzhiKLNh4yA6hqDCZzLz0lw53bYYkKPCR+Hk5wmn2WKbYpJG1A5ND282tTBq8BQd6c8mnrP1JLF+GTN3dVw9PQdS07Q1k+AaUfeql7W4YLhuFYwWJmtAcYIZyrj/xEQXecI3KyIvzGnGy775ctcxzaQ9hfuGDMJTLtXIP1pWfMVhsgjADcViIyR3ed2t/oVgE2MKxm42889Fc5HLJZbK/B2f8kVJi11ErUyaoyldhnzbO1mA6wnuS5vzRQCtT1SIixl0WWgVVpiNMP8F0Wrb5VGJb6HlqguQDQOJG/XiStGhBqztxQSMbZAmKTYVbTHncDuh7uDzoHt8s8PH+QWcPIYpiEj0rLALQNpuQX3ZQT0/Zjbg0boK8D9Mp5U/GzhFhi57aAHTIjSkeISgKFgVGjTw13YJSTN9RcIuIVJiCaVk6sPiN96Ce7TIfL6vASyf/T4q4Oza4Wy9oGCYNzSWC3dXtcM+Yc+sYjeT5NZ4T/7n8PL9TYRcXgPi0Q6wnVzJeOf8jcq9tS3SLrc44UiZ0gYZfaOIf9NapVrukCEf8ASYkkrjFW0xy28voNGCQSheUA4hV/A66RTnTWQO7I1r4jrMYKtHBL2ercmx4YUiSVn2LtE49qGDIry6hRXlEEaGG4838mOBtiYGX8tkH9v+oeqjeAtLtySICx2Wgn0g/6DyUW66ZxUHxTO1rp3YHiXl3htCEd1VoGPJLlhO4LcVNXtyrdoWOTbQflvz5EC0aJXKT/6Nr546/rPhHzNB0Tkod4kM2IuT7yI9ue4haCpOePQyboV9vMAWqRDuZwXzxK56aMFaNND1a0rAErHweXx/IoB56BRvQdZ3yDPdhCPMsG8tvDqFr3L2X6TGQtd3aQuZYYNFV0fioC/5gcefUhsVJ+8ggvBJAGhAauSjrr57eiWJAO1QpXC03/EGNs1U38
 ADzZqbpn
 IwIQfHdShEQsUY/Ey0vwMaYU7OFJi1EZOV66/nYTpN1WSQm8nQWN0QaIRoxVpBwjYzFKAI+hj6L/0DlW+nWKk6BDLLfbFKn8hcRedP1g30WhYvsNToHVP1FwxhioX3Tj0U7P0nCt5qUNlRn8w7T8KyR4zTz6PtgG2eMEckopEMN5+P5xqeI8jxQEklta/s9gvDg65ZmKInjA0XY/o8642YYOfTjzG5hUJs3itp3MVhukYyZ7RE6R0fkUqXReffPdm3Jsc5f2GTKjI4gm8f/k/43sDcxeUDrdgpTrId+MUdt44/rRFQ7C+rgCxHetXPZ/c9myz4FKbCoKEtVANG6esX1asHR5a/IX/6GOVgvn+k5iny4FgPq5WSyGQLzhE2qThyspSOzVG+hOxDqxQMK02yzOmDjIriGb81pOTlXhxNZi369xwhdsnbl6OUOvT5IFAuVqRz/aGZ1ouqMMLxYtRghnoRgP2+QLn3mCDRrsLw6lSakQ2krhHwDV7AWul6eyYQOlz9KpINssLr3x0HMYd9s/x/MYMIRp2cbm2wMp1v4EYnZkkAuLydTMScgueuz1a+gwa7I1rTsCh4QFxkTlCVBeXag==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> __mm_populate() ignores errors when populating if ignore_errors is set, and
> simply continues processing the next VMA.
> 
> That includes -EINTR, which is returned on fatal signals. Consequently, a
> killed task continues with all remaining VMAs, getting -EINTR for each of
> them.
> 
> Let's just stop on -EINTR even when ignoring errors.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

