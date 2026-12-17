Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BCCFA606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=o3+2EQih
Received: by kanga.kvack.org (Postfix)
	id CABC16B05B6; Thu, 17 Dec 2026 00:13:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C83B06B05B7; Thu, 17 Dec 2026 00:13:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B72106B05B8; Thu, 17 Dec 2026 00:13:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 913A26B05B6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:13:25 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 24A4EA01D3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:13:25 +0000 (UTC)
X-FDA: 85552306770.09.6CF2CFC
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	by imf22.hostedemail.com (Postfix) with ESMTP id 491A3C0004
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:13:23 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=o3+2EQih;
	spf=pass (imf22.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.175 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797484403;
	b=QvbX4MM3UPxYAKgAO6/vL2V412UV9TRbW76nHG6DU8/3tWMQug+ZXaMYFf10p5E5h1ZLIU
	ZnTaYg3y/0J4yti0hOeQwqS85SFRQUKCbA67BWGLrD5ilMTIIFe93bJ6YZN2HyCdoAbKQw
	yp3B+NWI8SUtvW575aG1wmhqNuK7Z0U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797484403;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yFzVu7c2F1kqMEdV+yyhRZYy9b40plvcnh8TvwybuCg=;
	b=Qcn1aBYDUjJ/YnMQsGCsh++BgHUOUiiFOsn2aQgFTzVXOQViPN1CKwp968ZrEWlhhmg2eO
	NLt0mO9QmmmLvvVY+PYK1XZ4kPOCWM1R9PIQ90q8s1If1UfFjmAeJmcxI3La/+mG56aspv
	0NFad6Nh0jLPju/sbwqmXttVmbxREfM=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=o3+2EQih;
	spf=pass (imf22.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.175 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55eb0cae896so4043181cf.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797484402; x=1798089202; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yFzVu7c2F1kqMEdV+yyhRZYy9b40plvcnh8TvwybuCg=;
        b=o3+2EQihG5hQ7fiMpsTVPwjaJ0SqIbfe8ivgUrREszPlsd6FTV8Lhdcr/m7GxXJA+X
         jWeMt4YBSGERswIxG2ULVjyuo2gFyRXJBOqubQIsZlJlHdUuL7fM7wmgv9NKw4vu1PvP
         gm4bS/sv2Zzb1Vj7YopwQDsMIjsAD0H3JvWBd9TBunoOEyLeM3xZDnLipSx6B9Jwy2YO
         RRuFOsD0k4EN/J3Vs6jr0fekqGK2VQxDKMbKB2a9yczANqzGtfF2otVZPHGi34kzo7iH
         bXvh4hFpzxUmVg4hti1hu4EQ1lq9Kl07b7liT8tYWhl0oYfTkFULDX+PYMLMPqGKTKke
         lPJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484402; x=1798089202;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yFzVu7c2F1kqMEdV+yyhRZYy9b40plvcnh8TvwybuCg=;
        b=Yb9HRh0FszVsrlmPWLQ9F8Mb9rVAr4WmSaSC75d3s7MhK68S6xWkyfKeG2En63crnC
         FxfdCkbbqpDGqpvCjoJU08orWlDoPwpk9edsiN8a5qEHnjjQfDaVNMbQbl0OIaahyyeb
         9WGiwwugI4OlXldlJo6KWVXZY4hTpnzJYgwBGR98r8gUwyFXO6eqThqv9bwe6Nhb/iMF
         3AQhRA9voOzWth+Ds4rfScCLSQFs32Mq8bQfHQuP/s8A6/gPDmqMH4Fq3pSnxDfQB7nP
         NSbJUyj1MsBf8oDSF31Ct0RlxIxjfKaAxsJBw+bJtS+/8jPIinvBXyow9VV4wetauNmU
         wAoA==
X-Forwarded-Encrypted: i=1; AL+hErHVmU39HgdTBlyvxYEGZDq5iVGIt8A78GvMKte6TlyKrRfjORi05JvJ0YJZKUADsRDSIhlOvhWD4A==@kvack.org
X-Gm-Message-State: AB4q+uESPfgwFMT6ykmyC/v0y+ENZHvLtB4RnhjorIJSlelOwAUM1l7N
	OEmlgmLQVUlvotY+kkbt+ANJZEhrTPf0D3qvQKwJmzmpBw328q2s1VH0P/iNNKGjduA=
X-Gm-Gg: AZFdTZcBntZNwtEP8wR/ZRYQ+bANjAc4x62VJ+fmW9jkPLiaMsVZtLWkWFcjiasYyGL
	BjEQIKdZCNPVuA+wDvqit4cztkctPrbJ1N1xouQ8p/Efg38cySISaXg3rogm3M2D7GG1QPvijjd
	ZXdJ3nF+d5wFnuDjhtWrBw6SW/NTudGWyHEQxED/MIo1VeNA7+7f48hj/eZ9QTDKwgtta48aGz1
	KgXApMgoMtZeOCP9c/biCyd26561Xwby9EZHKNHIR+byexZ21QwO5gk5YK7QmhH4xxccrg39j2a
	UwwPCf5sBnJIvFzh3Ty+VQ1alz5zUppmsbeVoFaWk+2c/iLICv/6ScVe0/dWhLN5hK3dbDeDsSn
	97hzJk7KW2obvCyTqgvlrjvSfQ0fq5vAyK+VOihGrTrcFY229nm4vcJb6Sb0DjWtultEYC2RREh
	TuAEIy6GCKZyDEZqsuKExYV5ZRcWcr8yHKL2UdZ4jdSG8vTDT51SyDBbWn4AOu0ABt1gu+HXYm2
	MbWRHhUuItZbthJMUbGhMQIsD46DKXox9yUOKspgR6fU+HTL1znXA05veLBIjA7eN3VXYqanVdC
	Y6UH1OchxPyzgdXY/gIJjZLzguG8N5S0KZ1u5NP0PMvVTpy9yaTcRlsKH45pMiA2yNfl261GI89
	bDmfzdJVsX2sqUlwSwDEy6NY9Bn7f0idUnLcE9u6PC0+Ud6PN
X-Received: by 2002:a05:622a:1a95:b0:560:2999:ed49 with SMTP id d75a77b69052e-56050acb4b7mr8490871cf.38.1797484402437;
        Wed, 16 Dec 2026 21:13:22 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9244fc4d319sm10673036d6.37.2026.12.16.21.13.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:13:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 27/28] mm/migrate: reject move_pages() of more than
 INT_MAX pages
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
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
In-Reply-To: <20261216-fixes_core_4-v1-27-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-27-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:13:20 -0500
Message-Id: <179748440089.2329398.10969677620995808648.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 491A3C0004
X-Rspam-User:
X-Stat-Signature: ofzycdbq98k8rk5qknod1retrgyy7ch1
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797484403-584157
X-HE-Meta: U2FsdGVkX1+aSK1zCwkiHTIRFi54A8MM2BAIjY80OKY0V6Do/saDSPQzH9syLmRLFtFYkaqTAXUTA2o4oUtNhxaxMDGnCKDbIN04ZqIkbPOgR2XvQ/02WldPIjc4VPIFtSAcMJQ1TQGqM4NeVvEKnvnHlzlqqhuwDe7C95xTmSUTeIpwnllZI3BPSOAyUMDhVtvQAXs0kt73DFjdOld2OKirtwCLCX6iaJpLfj3AsmER18u8Jy2pz+HYIeXfm6ow4LA0zXXhbu66eGCFGdz8osdBlRW4cdFP8KPg1IcuE6XqXv0X33p9UoTdcHPQMsD6ldxyf/d0CEdBQDKatvNHgSnqG28vvyeTTLaTooX2n+YolL8TsqOOlm10ENdt9mLv7lAzDHaGVrF8jQymd1lt3GRmzXqhkY4ChHaYvYdNcpVZxtXQnQSn+bVOiKinoknBkgzTk6GFCKbJg98g/EEwa8nCZw1KJ6G/koei3ww0dtKth4cqcz4K9b6aTnV4haq42I1tuH6MGPVV4nvupDFvHPLgAIT8b+JqoaGDFMOUrptyQHaSOhHkeXQVbCycmLQhFrBM9VFN1PKPLg4aCSIkiHqQy/d0le7nI3vSJuNf+GROPLVfsgy6YjDOSr3OKwbw1Cd9KV1sn8uUMUsOC0q2U6gOIiC3wF+uH6rCVTQmu+vPpFmUUfOHVw2wykNq9QbIUQeyHK09xzumkCjZhXyg0yL8eOsSIAA235xlHcUm7MuEddh58WtrARmSA6MRnsw96D3OJUB/aBtE3igmsUJPyR+rdgOsSlMmup7E6k9MiwgJfGx3JXJcIR/p7zfrvuZXiKf18WUit8TQeYn34GBJBikKDHWgmNCAHq+88z7m5SB0duvZzryMchrkIxM1VgZl6DHkBptRzB1LqahWkdokPG+ES0reuFr+g/5vhjI5arQxbelwEJ7hNsyTDiCIB3/klHM3pzZl5YC6mIrW3GA
 uXlDEyrg
 r0Y+Ve4g7e89kPE3+vYTz+ObRQskFLmqEOcx+dWK6uEcrNh5sCqGDzgUNjnVnp0UJqAShivfih7Ttm0GLmMvBk1RU8TGz9dl2U09l/PRk8wD3fn6oy15ykj0MdgWlogFOlXYqj+pMNWhiunGsE430vSWNSlSSvq3YVdZmwxz/yBumcjrDI2H75673kaQte3b+kqLIOF5jhcJruyCsVYTTFrUWleTqnkztYnvcSDGHjmHH1p+k1lMezMZgar45t+KoTM/R6NNkcCDCgZiCVWHmaNkjmmyKBGjXY2kB5qXSIuCJ6IjX8UCSgXDO51FyiTzjeUrVqzKsCFZdr4BUMTagPPADNzL+VS3PDtapuKpN284zikmJyP6QAJECPxL0862CQgjGapON9Mpvv2QFCewo9ihetZsV8dMnH/JMxYmqIPOcsbJqzLJWD8S9yItYsZswTd0a3jLzkmOuD34aHt6jNi94tCio5EV0oSYxZAcDiZ7BPfPK+t1/DrVtxCp0oIl4sjy3yZP522vjB6KYtZ4zSET6w1vaxCEwhdD+vwsKen7jcKwzPNubFSszMoUdahHy2UuX/m4/ccBho1MXoUrepn5wdDZlR3f8xbrQDAT2c0VJKSlqZh6AZfsDjt8G7KdXVyOX1Q6qY8hld3DyooyGuHgYd6TRCKXbtKhh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> move_pages(2) accepts nr_pages as unsigned long, but do_pages_move() uses
> int for the page indices and for the number of non-migrated pages.
> 
> However, we never check nr_pages. Consequently, with nr_pages > INT_MAX,
> move_pages(2) can return bogus values without updating the status array.
> 
> As we only access user memory through get_user() and put_user(), this
> only causes trouble for the caller.
> 
> Let's fix it by failing with -E2BIG for nr_pages > INT_MAX when moving
> pages, as documented in the man page.
> 
> This has low urgency, as it requires an absurd nr_pages. No need to CC
> stable.
> 
> Fixes: a49bd4d71637 ("mm, numa: rework do_pages_move")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

