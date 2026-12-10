Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 170DD60A263A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 09:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=QkYJaBQ4
Received: by kanga.kvack.org (Postfix)
	id A63556B0765; Thu, 10 Dec 2026 04:30:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A3AE06B0767; Thu, 10 Dec 2026 04:30:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 92A096B0768; Thu, 10 Dec 2026 04:30:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2A3746B0765
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:30:55 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A7BFFC0396
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:30:54 +0000 (UTC)
X-FDA: 85527554028.20.983BAD2
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	by imf04.hostedemail.com (Postfix) with ESMTP id B6EE240010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:30:52 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=QkYJaBQ4;
	spf=pass (imf04.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.178 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796895052;
	b=f2G4w9wcAXsyysqRfYvlBQcogyaB90JeEG8QoiYLVgWjtlTsLKtQJ6AcgIplwH+6tp8BZG
	AGZguueBeMtRr8Ycq1tIaUs6N2ZPG9H0jelYZNOoG3pt3LO/VWMQdgV+xFbLyXXZlope3n
	xTdJ9FsNP5GPeDvaj7s4BSJgy4zfKCU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796895052;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uWsxje2ZQ8ul0IrCDSjarbPKorLirMf/V1/dCGa2tw8=;
	b=axaaYbF+epTlZyzLlw61D813Yn1oQ7cczOCZcK5Xha9xoQdVwEz9/YSq4js822WI/RcvMZ
	h86CxkrVJi82R96bQQn6lRpBZXXqe3SDh+ijvXJLFR1B68Vy0R5zhoaMYIkmw7eXmeT95r
	Ij4FFFupOSqwZk6GtoSC63JiBn/r1VY=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=QkYJaBQ4;
	spf=pass (imf04.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.178 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-9495d543b91so28467085a.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:30:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796895052; x=1797499852; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uWsxje2ZQ8ul0IrCDSjarbPKorLirMf/V1/dCGa2tw8=;
        b=QkYJaBQ4kuxUVv6ocISJK1mS9gzhaLZsuERClRWNd2BEModDTNmTyKZJnNefY2o41D
         R/lm7l/bKEz4uIVq+Nq9VK17cuuz7vLJOPn9XgXNUBWVqF9xE4NOBHH43P4Mk491j8ox
         XnCyWszyJjfASQuj+DWnmAwmJD4/chaeDuKy+pUhnJKPfqZF/KNAQIC96G/RzXZcRruG
         KPp0d+DLjDaWdhckHArNvudbKgqw/8MpMc+lEgc/Pcg6a+tdDTWDpGbOqA6JZGPF7uMa
         4pkwfT5V4pWJeApYK7FFSNDHXkd6SgB3zwRJ1ZSou0egakhk6DZgrdYMExyXeuJzb+bn
         43uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895052; x=1797499852;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uWsxje2ZQ8ul0IrCDSjarbPKorLirMf/V1/dCGa2tw8=;
        b=zX8baRFxHkWSMYJlXSMma3LDs2lp5CuKygMmUcULX6GHT0RPnZY4nngMYEGpObT5fb
         Mu8reaKtNIXtiD0fUM2fmP5ItR+4FN/38YnBvBTRrmwDqH8cMi5tNJn3LK+o/jxlIJ8k
         t7Fv1Ej/BXMYE8YsG1+Utba7n6IU3DNhnbSWMo7sqw0vkKGPVIGCRkpC/79CMU9h2jf1
         E4Wu46/DBocdKVSqiDPimyDmDxluFu8fUEfrMz/LyUPP2GktrtwHUKiZ+hSsF09cV0oR
         qhShCO8SH2uXvndWU9qQ04gN/QWBnPWq+Fka4lePLgHgTtCBi0TcsY8WYDSI1maFxJvq
         8TYA==
X-Forwarded-Encrypted: i=1; AL+hErFQHcywUFFxk7/QV6OKAJoemNBzfkIiycxcoZchgY88vjp/t+ptUlE+A5egtu/lr0TKpaufD6ecrw==@kvack.org
X-Gm-Message-State: APuU4Z+vuDgdvUjD3fPAe9hD3jz96vI5WJMXppWrWEHxrw7Q2yS4pJ2E
	nrPXWP4NxXO2HQMOOEW8h7pjNUhrpMsWdSSClx+RfNHI3yJHTOoYvq+MlJzpSwzf/jQ=
X-Gm-Gg: AZFdTZc9PaXMV5XQcIlwEmHtdR232cIiPaB5iLcdg2ZSXXQXXGD/sERsXGrBYOiNYg3
	znZBj0wlIVAmjjPSRZdMLePb5/rZT+Prg3WOmaGyh4ors5rBd9JMNR2Seh9UaRYvjX5SDXvuGN0
	v3/xxrJUcFhA94B22ywxJINFGTEFAmRuqUIDoNBlACiarmupMkvx5SB6hcuhJn/tYNrBKdATNqD
	SsE6GW8qJ7dH39wuND/EySVHR1d++w525xSPr1H9UM3gaqNuct6UiXmOASQ+FKQ49F63TYpu8jN
	ZcBVoCxjH+BCFC60jSMiC4FZ2EBPu84buX8LTrazhseb4l9a8YVSBb/eaHHlMvHkQILbagLOT1r
	7/2Y/3KKgiSqHBSN6OFKw16JovEcOuk148qqBxPiNrFTx4OLCHMUVvqHqEjrW4D8qAsNDwpTDe3
	182OuuHc7pfxv+BiD5MBljVK8NeIt7BDidhHOkxJ1qi6/gIAbrpudhzDNLynwtR5j3fzUhiXR0q
	RhgoPjdIMiG+GbVaAzMwX+OTDEtxmoUsIM8uVT6SqMPW3vmGsNp5HFXbx5v4/8N0bzlFMk+Cp/U
	fdbRNd+uIWBhKkofGQE/8OEJ/lMlFC8F1101h+lfbn6CQKk+TTr4m290bYfZn1Tt9WfGYLt/CkS
	HEO2Q45aSiPxDMvc38BYkwF3Iqjhr
X-Received: by 2002:a05:620a:4409:b0:93f:34c9:9252 with SMTP id af79cd13be357-94ac2f2dc2emr950494385a.55.1796895051784;
        Thu, 10 Dec 2026 01:30:51 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac444d7besm399561585a.33.2026.12.10.01.30.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:30:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] mm/slub: Respect MPOL_BIND when taking remote
 partial slabs
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Andrea Righi <arighi@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 Vlastimil Babka <vbabka@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>, 
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Quan Liu <qualiu@nvidia.com>, Lee Trager <ltrager@nvidia.com>, 
 Seth Forshee <sforshee@nvidia.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <axpWoaMu4f2TbPHV@gpd4>
References: <20261119160430.1113397-1-arighi@nvidia.com>
 <179519202192.412063.10960263756664574511.b4-reply@b4>
 <axpWoaMu4f2TbPHV@gpd4>
Date: Thu, 10 Dec 2026 04:30:47 -0500
Message-Id: <179689504791.3270528.16745644462893659237.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B6EE240010
X-Stat-Signature: juwjeqgyt83xqu436t36qb1sd9bdd3u6
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796895052-361620
X-HE-Meta: U2FsdGVkX19LPJ8P2bfPzNoJgtWJE8VwUkSOR8jQQKr1DpRUhQm3tId+1/ihhwbEFTLyJvqY/SPYlLc4QqgDDzmxnADegLQNlSj6UK/55X3ikfr0st8LQRjjgXWbj0FzjyHtoLQFRKIhkq9cCfp0kYpqw0V3euB3Ea2HjTJsNW22K76Zhv0YATSv1EG4IecP/UEgW5+762TeGkQdybPCOtbKkuZjiIUZ3GGO+eLOmhkSEph7LC9Fy2XCjDcopRGdu+K2DwoJKC2JMnNHRmjrMejV0UfALqq4GHdT09UyAXO3dxrC7VapV5xAffJB1JnnkHPpsZoZewCPoFj4+G2oaQ6uMLLSSR5rIt/9c6BFUEMwKw6YZ5Ihjih5ZQM7wfRnmtNtO3JzxgfhiDNzJf0H7q4Di7gFrliPY/c58O5GJglFCc+JhtsIpdmMN6rUScgTII6bP7+fnFvLW1yYPpFOHNtzPMllmzPd7Ge9MyVYZBX9pojDIUWrRZ+wxHpCr4XpAySgj8NRN9ufi9Nr/oSr1sEOMLhj/feLUipxAfDvBMgmr6dppJgA1PH0AtLvScizuD+xKfoVk9He1gOQgeh2qv3/cH/98IrJJsny/64CTahVKSdreSZ5kvaEuy+MMeEXVFye1ukXoikuuHS7ikxrvfD2lUZEpejnIhlcH9zawV8CMEY8WgEBqZfwzSqM6vwcFhWpjLF2oyeSxL1rgkyu7oX3K1axLdscRh380rzHbzdwIHQUtHAjZFpINkWGUr1TKeUU5De2iEh1KwoQ6/OrJ6xjcsyzV4k8bAL5KuSbtmUDlCrVP508Fc+ZLa9y7STD5LjntlCQoJroCDKyHvtiPpSaLgTqyFUXOo97MrZi6rcobFkIE2JBYH1DtwF4zaGm829bemxm3UlijSHSYSlB6k1D0KkS36WdhhCsIpC9NMP41hFHiIPOtjZ3JC5C+2MO8KVaLKePLnZIwhTJjvG
 c9Nh5wvC
 KQKc//2Vty9M6MLm55MNVHn9qNAhttl1zWrCGs80PFLMtY107+RKgyhxRwUBktslyoZr6asVAJPt/ha0oOKb7i7FmofMVJoMgcG2U5oNCngIe8bXC+RasYGJVHTDsZeQk9mgU9nK1NH/5Wvu4bY0PV1c/Shsnslt+tNxh7mj/t2eD0lXL7dUA+uLsoUf0wHMV1L9cqUD9kvYyVhLU8SAfeB8+B+rGIeIuQpTuGjtP8Bi4b8vdLhPyWeZE2vCVrXPXtgrO58tJAQPHZgqpoppjHnDc0pGpILQJgyCi/OdJVyvLA6ckCHUQXGvRDslwQG2uRNUgNwjts6Skqmrs2MRLRyN5O/KmQh3Apj+qJz2IJHcBlFl2kHEZcoNJImviYsp06r1MEM0LIv6IvTC0zNoFcrNny+VXNCjQOLNV60G2tp7extZB0do/J6hshN7Zxw4HJxcuKdxc3jZXo3dG4To9GhdV/k5mYkW8cIO8dauRvFpdhstGZ9CZClBgRmQmgmvKFSZeem5kBFa30zIvlZPa0JrerdWXu1V/KtGWSgI0oUXc9gpl+NMzkZ7HYg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-10 08:37 +0100, Andrea Righi wrote:
> Hi Gregory,
> 
> On Fri, Nov 20, 2026 at 11:27:01AM -0500, Gregory Price (Meta) wrote:
> > On 2026-11-19 17:04 +0100, Andrea Righi wrote:
> > > +		nodemask = mempolicy_slab_nodemask(gfp | s->allocflags);
> > > +		/* new slabs for the refill are allocated on the local node */
> > 
> > hm, is this true?  I think it prefers the local node, but with a null
> > nodemask it would still fallback if memory is short.
> > 
> > Is that ok?
> 
> You're right, the comment is wrong. refill_objects() calls
> new_slab(..., numa_mem_id()), which ends up in __alloc_frozen_pages()
> with the local node as preferred and a NULL nodemask, so it falls back
> to any node when the local one is short on memory.
> 
> And it's not just the comment, with the patch as is, a bound task can
> skip usable remote partials and then get a fresh slab from that same
> remote node anyway.
> 
> Would it make sense to change the order for MPOL_BIND tasks (with the
> local node in the mask) instead of filtering the remote scan, i.e.:
> 
>  1) partial slabs from the local node
>  2) a new slab on the local node (__GFP_THISNODE, no direct reclaim,
>     allowed to fail, like alloc_pages_preferred_many() does)
>  3) partial slabs from remote nodes
>  4) a new slab with the normal fallback
> 
> This keeps objects local as long as the local node has free memory, and
> never skips usable partials only to get a fresh remote slab or fail a
> GFP_NOWAIT allocation. Everything else would keep the current behavior.
> 
> Whether this should be default for MPOL_BIND in general or only with
> slab_strict_numa is the open question from Harry's reply, I'll follow
> up there.
> 

this all seems reasonable to me, but i sort of hate the interaction
set_mempolicy() creates here.  At the very least we're externalizing
fallback logic from the page allocator to now slub.

it's making me question whether the mempolicy is the right tool here
or if it should be done through cpuset (or maybe home_node if local !=
preferred).

-- 
~Gregory


