Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27342606A327
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 06:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=cTlMsf4+
Received: by kanga.kvack.org (Postfix)
	id 444BA6B0600; Wed,  2 Dec 2026 01:11:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F5EB6B0601; Wed,  2 Dec 2026 01:11:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2BD8C6B060F; Wed,  2 Dec 2026 01:11:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E7D696B0600
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:11:26 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 500F41401D3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:11:26 +0000 (UTC)
X-FDA: 85498020972.03.D72F4D5
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	by imf07.hostedemail.com (Postfix) with ESMTP id 6C0FA40006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:11:24 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=cTlMsf4+;
	spf=pass (imf07.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.52 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796191884;
	b=YTBKMeZNSIqJgt9BDYvg5PznEsWiws8F6o1rzSvq4HVof0lIjLjqLLAL4b3vgD8d6eqFb+
	X6GXTloLd5hYO4+VxXUUHlvz5ryPKhOY03Jn8K5OQP4a8a6A+VJ3iGVpshqk/mX1t0uTWN
	5cCFPzXqY7WclPvpzFrYIp0nLFrwPWc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796191884;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+DDSuT9JtnEpfN3/55M7zaUHmfC78TPj2jN3HPwixwM=;
	b=JdL+9n7I0DJMkzBVRctj8JtYuge/Ymt66NjgKG6zQgP70qCfqw/HbK2HdhLmBuSCqsG4nz
	SS1iC9RNuf7/JX3Ayz2lKDvjcQRluFYP4lhsWAja4Z1dVOeQSjv3LT+QUR1d0zVSie/2lT
	DV8r/m2mc1Ep+IsRSOoA6TkFAcXtrOE=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=cTlMsf4+;
	spf=pass (imf07.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.52 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92107df3f13so119245436d6.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 22:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796191883; x=1796796683; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+DDSuT9JtnEpfN3/55M7zaUHmfC78TPj2jN3HPwixwM=;
        b=cTlMsf4+75LoU/LQULUC/37HZkCEXCFnofWyM43VzASb//LtSYozlUqQ4qQ4/g9ARR
         Zn03vD0fs/YoY7b0HJn7BhR/oKuFM1xOY5/6jpBwddUoMqygxVyyKPDyFLbYTmtk6whI
         JSK96ureTFNUlROEhEAmntso4TBryvDaN7j08YbH4MWOhm6wg7WSiQzLqz4IxXabAaQs
         lMH9pKTx/CsOTd/WfYU1V0RRs1C1p7axMsKULtaTp0aPnH+jRvdlypuVZUGaQHvrPTn8
         swyTLLOqHvOiSH1FMFs2PRcCXetQ+PqyMyDZpbOp7Fh8yXD0nGCLyZvPtj1YoGaFxvg1
         CM2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191883; x=1796796683;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+DDSuT9JtnEpfN3/55M7zaUHmfC78TPj2jN3HPwixwM=;
        b=CWhimFPolAdEiR5tTl3nq86tpUntNAwUlLlyrBUlLcBnRMjuqMrc7prAuEBidMLB7a
         A3TEdLl2IP4Wi6CdMwJE3zeiUf/qiWQYmA3SiDL53O1Q3x47JJGKvI/6xKK+229R2bns
         GBeZ3866KAxuR/xu5LIyoPp5U9SDteHRJ1P0eOVdgrYdpdobtSucUcTQO/fThxnNwvsX
         C1J2GF22rInnDj0UHzrWsjOntXorFwdnfGSD9whMHGqW6M4sxm+j7nCfrOb1B9/4ghjd
         IATgSVUnUy8Oqlq63Dk17K6yzK3GpERw6pyvHJk3nrweE09bOEIK1VL4UztfaoGlBI49
         M+kg==
X-Forwarded-Encrypted: i=1; AL+hErExR6LEqw4Tu9iFhwTdMYnezZZgswOqEMlq5ZOFa0yDx7fH2Kg5zLazjvYqJPq7i4iD1vvDAs013g==@kvack.org
X-Gm-Message-State: APuU4Z8hdXHcFaMRHrcEYsqr6nmGoGmtndu8v4uG1KnbITFeRvETVAU2
	tfjSvqZyhhXN5MeWrb65CbXUJzUauYCP2Wivwq5EzG/LqYalN6cI6UITNqFJr7VkYJQ=
X-Gm-Gg: AZFdTZdiQnfjfqLDHSrfsg8/dmWc/fCy9oYsFOkiMSTkH50hDT8Z6yN7Ud05ulPKHX2
	8pNCVt+PNeDQ8SJHGNm6UxW1sXUhs4tEq0Fl8x6lZdifpANePgF7B5+ftFG6URqsfnQHvcG+kAb
	ItKzJ3aRViX4ucEpPEcRKTkNADvJS4XooPpd0J09jFY8YFTizcm4zBIJsLDaJD+mJjaAieO9+5Q
	aLYprzcShypb2ObG/1aHxk/NdcoUW9Wwdhk5sHQowgAJJ9d0fvDt1rg5IcIUm4aPu0gUptUahFU
	bRkT9RCmq2kfPdGVov7o56JDHt/fVjKS+mE7OAbWji1CrgG6aLgYzuorHGCUiUaZ2YW4Z+Zg/Fk
	H6xJv8K7WvdQmJPa2VSxV4zQczCgHHiiqDSmWQcqsBInOIHEx1Me3QyflrAPm8j5gOfI+EtwU8p
	tG/8mqULvUouscxhHIvyL1DEly5gSC0q1sL72l6IF3cHgqUAXidjaLNwOjGihkbFWjIdm0rfXUI
	jxd1Cupc16/OXRdck8S7I78ounxvDBuYN4B47s6Fx8/OPMJghN9rUEDGbNeGlnvh5eS2gbpzWEu
	oO3e01uns3kGWZ0HHlHMG0P0hGJfiJtQgqMVNuso2QHSKyexmy8A6swnCyUTIQ+4CCiPPZFu901
	tCX74nYk=
X-Received: by 2002:a05:6214:8616:b0:921:1ac1:34e4 with SMTP id 6a1803df08f44-92134aefa1amr744136846d6.27.1796191883530;
        Tue, 01 Dec 2026 22:11:23 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349ec64csm344214616d6.28.2026.12.01.22.11.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:11:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 05/17] MAINTAINERS: remove inactive migration reviewers
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
 David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Youngjun Park <youngjun.park@lge.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, 
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <acd04edd-0f97-43ad-92c9-326f0272519a@kernel.org>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-5-a20c7610600e@kernel.org>
 <20261201193049.294531-4-joshua.hahnjy@gmail.com>
 <acd04edd-0f97-43ad-92c9-326f0272519a@kernel.org>
Date: Wed, 02 Dec 2026 01:11:21 -0500
Message-Id: <179619188155.1767256.11684456330742947919.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 6C0FA40006
X-Stat-Signature: bktf4qmp1tmp1chbc4yfsno4jc6guy7r
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796191884-732611
X-HE-Meta: U2FsdGVkX1/AqEtfXsvm83IxlH+81ZvNKQuN2+a1Qc5G64GwKogQCQjjmEi5ZPPLtOfpk1TbQIZBftnKNkIzsHCBnfe06ENngxKJgyhiOMj7YDM7ppa75wKIZZG6bWVzUXdGjnVcNmxFOma2Ti7DBZMt4utfxlIALLsqi4NftHaXAXo+C+CfDRbaPS10C4TTWkrAMBW0RkIkO+5i9Ym9EaaXm8iBupsrd6T9RSAPDKAPtQfO6Xu0sw3bgpctemMcZV79HdqfPm2OOOS/qjewdo//E5pTrTLC77urole1e6nXcyImEkdCNXiYhah510l3zDL5oE/VWMoGZ7o1KUjrhPV0uVK4EmN1KIKO9zi5mUX1g6ttsdVmWiRwlU0/kRLuZTQcFPpV6TUASYkfAvCLZZW0x48csEXeAs5AHOYtXGonjul8L20Jx6DQWIkSqEIoSZT8Su39xyYeX687HLi59Nljw4BQd22jAy1bfUBYdNbNU4nDSvhosCwrStX8kJu4dOWtrJXZDhnG44uKHB33RGbivs6CdHe4icyOcBPi2/k3kUYSvaqqN3ZHuxKudnYpVT8JxsCxZffJZuyVfAuirEG0zko7CK2zq45nheNUtkCLSPeOfTDi5mi2Y9cknFqmwABNBSDQHvqok7IDEEWGC438ABQgkMkbBYtMacdikIB/i8w+MXnJsShNAQ5vZnzvhAvJdFofwpwCdPf1eAt5DaysLkF4Z4bgDprqfHIw8RLjbzfe/3UMWD1KXHH5LMqDRLjsHy4MBuGJ905O55R0aDM6Ca1uUoQi9TvD1W3rx1oClbFv8EFw5Iw0jUIS/PPSgnLWZ4nEKNHKda0Cqo8Nx7neR83rRInP5KtEP4I/nvjznj8X9frjXqREgywkE6TPymGlo7xbvGVW79OkgnqtJ5arJwMPiitf4VAprDuh90wBocdLghTUqqYzshlA71K2/f8kLVnAA8X9J5uNkuv
 esU+6hTq
 qaNoErSDoVCjWq0KmW22gTwhiVtVA4oghzFyyPtLTUnrXLNrKsw27k9ML/kPyZVKdRuxDnoYbeoxYAcR+RojjBgy4wXFtHyOywVo8jrEmPz2AGefISj2kylbGrs9JripqjhZAd2JuHCUpPNMPPE4K6wxd5HSzai+4c5uolcglKB0CNVzcaIGVNDqhVnK0h+/A091FokJf4XWzWPe14DsrXLOLlDqrfFEkupZFdd3DtGYa1oJrWghv5nfT9uQGRZCQVa0XiNsr9fQMKrhXCe2Ng8p+FshMymIAhkr0WPs8WiFwai04sdhBHDa3Qg3Iwyc3Wdlj8tlLKLXIvjc3InhWISOMiRmhurqnDunknMvRqYtyx1+q/w9WQorogUnE3a+VR8VLMx7vx/9irz1/UD4VQE6cjsxIYBaToKT++xc7sY9xqzv+u6afW4jFrIOPC1pBUcNyykmn+Hoqvb75USdnd0hK6TEsXtl1/qHN6XWn5w0wCt6mjWw1e0kPhjf99xOwgrTXe8CHuQxj60pwnjnHASwaNg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-01 21:12 +0100, David Hildenbrand (Arm) wrote:
> On 12/1/26 20:33, Joshua Hahn wrote:
> > On Tue, Dec 01, 2026 at 06:58:57PM +0000, Lorenzo Stoakes (ARM) wrote:
> >> Over the past 12 months 282 series touched the migration entry, drawing
> >> 1,328 replies (182 series, 772 replies over the past 6 months).
> >>
> >> Byungchul Park - no replies.
> >> Joshua Hahn - 5 replies.
> >> Matthew Brost - 23 replies, 3 over the past 6 months.
> >>
> >> Remove all three as reviewers.
> > 
> > Hi Lorenzo,
> > 
> > Yeah, I think I was definitely not reviewing as many migration patches.
> > I've definitely been more active in the numa placement section
> > (migration and numa placement used to be one entry) so this makes sense.
> 
> I think I just recently split these:
> 
> commit 711d886fe76e28854814759f51ee175e279ef8c7
> Author: David Hildenbrand (Arm) <david@kernel.org>
> Date:   Fri Sep 18 18:34:24 2026 +0200
> 
>     MAINTAINERS: split up MEMORY MANAGEMENT - MEMORY POLICY AND MIGRATION
> 
> [...]
> 
>     Let's split it up into MIGRATION and NUMA PLACEMENT.  The latter is a
>     better fitting description for mempolicy.c.
> 
>     Make a best guess about which pieces existing reviewers are interested in.
>     Move the split sections to keep alphabetical order.
> 
> Maybe my "best guess" was bad ;)
> 
> But it highlights one thing: we have to be careful with reviewers just added
> recently haha
> 

eh, there's enough crossover with numa and migration that it seems
reasonable to keep them lumped.  spreading it out too far has its
negatives as well

fine either way.

-- 
~Gregory


