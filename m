Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 091F7606A32F
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 08:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=RDsUYnRY
Received: by kanga.kvack.org (Postfix)
	id 994876B05B1; Thu, 17 Dec 2026 03:45:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 953E76B05B2; Thu, 17 Dec 2026 03:45:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 842B36B05B3; Thu, 17 Dec 2026 03:45:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 526A96B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:45:12 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CA3DC1A0255
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:45:09 +0000 (UTC)
X-FDA: 85552840338.21.04C711E
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	by imf06.hostedemail.com (Postfix) with ESMTP id C542B180012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:45:07 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=RDsUYnRY;
	spf=pass (imf06.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.178 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797497107;
	b=KhazdXgCkWapALJgnOMOqGP8v0UJ/Ie+eB0vi6WD2YUoAOfXRVE2z0f9CfADIVGl1637a5
	NItFca8ri+oUH794EeKeQfQ1Kl64qfei7cGIWCBFRAethsM3RvMCJfqC6ZhDDIWn7ietmI
	nWsvybuHLVnLNFs9uIQm3+UVDJ7d1Ik=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797497107;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UOUISoSbiTlM3MSJnZ5rkcOS1NY013JTilGa4QAyA9A=;
	b=Em0U+5ihey0WWQTFZtiIUUldhzHVpmMI011dcYPfZ3n6y1/DnxnXw/jvbi3oB7FsXpZnUj
	5JaSvgC6XUntjGSOISwl1RZTipsFbOFqJkwZFNBe331GAdgbNKyAh+OjSBwSeS9DpLeTly
	/254135s4xWuly2FJ3xJxYYqeLmj2ko=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=RDsUYnRY;
	spf=pass (imf06.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.178 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-943e8d35f74so61149285a.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797497107; x=1798101907; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UOUISoSbiTlM3MSJnZ5rkcOS1NY013JTilGa4QAyA9A=;
        b=RDsUYnRYdFU0SFfMIQJT1uh9luRJRjcf2BYj+3iQYpsFbbvrj7KF3VyQL3rM/qzcPe
         49ojze6g8Pmp9ROP41dz8xDYGe4vdlLETMQcumu3pbMeRUJDxmm9YlvixXT/T5hxk3nD
         q1OefMIvyXhhKzfeY7u0qbR2lrt2vQ+QxEOKtWv6H5QWs4ryM/zQ/jt76ofaMDb3meCN
         ZBCv/pteI7LINL06rtPhKMHeBqJUSzA+O9dDgm0yUUbceop3wRNTR1uey+HezCI5FuGH
         PQd8XQCvTcxM9Fbd91h1HYldyH0rhEZhQFrShyWhjv5bEECMRLnTyJHYP2qwWfPXXGu9
         AkUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497107; x=1798101907;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOUISoSbiTlM3MSJnZ5rkcOS1NY013JTilGa4QAyA9A=;
        b=2JXh6/YAjpoCHBi8mfk317ILtjmXOxi8pqdINsoxeKsHH7jK4gwFSW80IaUyCd/DED
         WMzXF2t/EOiDVQrbwAKnFfh7PWOyEn3SkuXLV+FTmR3RAG053PBeyrgY22hCuLbkIRWS
         qOpXTEEUhLAvUObkrkLQaKQZ9kV1lt8aUsj1MJuWUy+qaPaxnTBuNfiZPEvOlvNqdIOo
         UizpEOdsjNWSK5BXx9WsCMraxwQNejvAY/bdOeHsZqb/R5LLZm0NiLu9uSl1B4WOsbts
         KyeIRXfpiNhVFGz8V1dqldz5gcmfJ6DYzvRXzN84hMwAXi/aBMuHak1t/94r1QcewDP4
         4+Xw==
X-Forwarded-Encrypted: i=1; AL+hErGlJKmJogXWsWaOikxgNMTrBuJrrhh71km4uqrVmKYAI/aLaUwICJk5L7tZNi7DzcpPjFWB1wejoQ==@kvack.org
X-Gm-Message-State: AB4q+uFYl2e3ci2CdvWQPr6/ut6vH1D8stsmaR1OfCrNBFIX2/hxMfqA
	R/oHwD/uMY9FzY6efLOtRMtaKksBRhgh28THgkfAKOlycz+MYisy68Ia7kLH/sFHMIY=
X-Gm-Gg: AZFdTZde1gt+BcifgDUnIZf07Gngcegw6FmW9g0uBstXZgwL1OX7paByFoWa1u7etEH
	XKjzd2mI1weDBeEpa0sblKAjbkhC8mf5+7RIDKlM6lBYGN0WoCVMtfj+Gh1c0N40mXQ4LZLBbn7
	LgVBC3uUiZ66L3RfYHhuXeHI4QIH4TsaqBVIteRBXHfDeWkZfZdA0Hp0nmbXJAJPHoENso2ruBv
	oyAwV+EcxZpbMLiS8TzIEW4bW4Fd/M55y4ipRfpcgcPntauuD5nG4zCwd8KQU4tVJlgecdQi8e7
	HoRUMJiakkxX/mJn7I8J1/7Korq5p7uaF3Df43apgs60sWSMo/JwUfPIMvh/eNVUUXAjxTK1vWJ
	IUph87y8ChvVi4xeRFx+Lz/vl7mXp77A11AFMuzkBWWWRsOAf2bMGpmfdFH07MMVi0aZvJBFXqr
	gFxU9EbPXlD5riY3If+19qbfBon9wsCblUHlivHZgK2Y2TRQSHVopGgh3Oiash5S48yXTbPjmJH
	1wYnO3wMIX5g+30pL8c3YrakXzvzPu9BovDjjy8ELsUnduiZwYlktehw7jSK9R/RtV1D8oc1Io2
	e528NnycqjqNzX3jX3346/2JpPxOevYH6j82IpifRJauvgSK9bw+LUIaJXRO7Fg2CNlC3adiKQI
	b8bL922xzaZ7IulE1DxoGlt8/eCTvqK1Oyb/sDv63IJg6NXEt
X-Received: by 2002:a05:620a:2947:b0:94a:7665:6ea3 with SMTP id af79cd13be357-94f12aa89a4mr161271885a.48.1797497106732;
        Thu, 17 Dec 2026 00:45:06 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df63e14sm376234085a.13.2026.12.17.00.45.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:45:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 15/28] mm/huge_memory: deposit page table before
 mapping the PMD in UFFDIO_MOVE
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 03:45:05 -0500
Message-Id: <179749710507.2329398.4667158629337819311.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C542B180012
X-Rspam-User:
X-Stat-Signature: med9gwnfm4jt5wfei6e37yc3knuxzc7f
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797497107-873530
X-HE-Meta: U2FsdGVkX1+YO7wZfxvWSRP71attX0RkLBilIB9DIYOmwpraL+SQTLmgF2TNP5AlZgXxSyrhq4Vn8MHMMkOzxiFRrE9UzzuW6KfhRp0sJ14B05wYgOdzxEhcPAAkilGwcpHYcQcGk3xumv1gGqqAGcZc8BSx8M3+BJXZio5Y9UhMHcZpxqZAHiKfyhoBYpbqKe7dJ6y/L3srVgWhY3PM7qaBpFUST0q16xwsjvEZwzcWETI01rgYh3XnpFw1MZxYy4H8rYaPIuALTzAdMKb0oGk90yjTUK23HcwSNWkl6+W6wXBAtTbam1n1Ds6jrNkqZqyKtacRBtMvgo7DvZFykW8e8gY9N3Ibfu1qJuABYA3NrQcg1HcPNZGx2t0dYz1Ao5qiOjnYiXV8CgSt8PMeJP3NM+PtmsuTGT35Hp01xMkYDj4lsufxQBbvgL4tISUX4K+CxyuS/UMyrBxonII4z26+4ljn/BDGOv82BpczFtrWTpMbo4X4Sse06J+0QAtj/tdv2M8yXuuy4t8F1uTrdB73XYmpK6edEF/vGcT3jxBtreMWIaN4aZBMRwxTnenKbGx9gn6CwfgWTIeS5w1SJs2yjCsYOqTgbni0r6HjsV+jI3xa/X75z2/XP0gIh3ydmbqSmAsFxAkSkEklD+mqpndaaX6ZgHsKTOxnhfdV4VMzATuk71aTW+sj27D0o+RXM8uocSBMewYyFEtxWI1RRH0IP8KYqS9nXKpnh8mFg49UUzNmuIVxIVlakbLeCIXwp9g1s5jB7O5yAEqBWZWa+rc7r07UGsTuvUzQ+dMOtU5BkpuH0xyKMoG66Rm0vdFJwtgcvnIq1qOIxNG9yGNBFisI8Q0uF5J/S6qzI6S4dpMMY+0lhww10j93FbGAqGkQZm0Ur3uFzNa5j/Xt0V+a2Ty2o8v8+/PFoIS1t0g4SBDCqk18ykECxU52U3mkoWLGpR/QMCsUse5BSvNmdok
 VvMMQyCR
 MZiiTntjDGl65P8zHxtpMApfPytQ8lSaYyAblBAhlf+9EaHW7hjZIdCPDLNZoLc0inQwl3JPvycC5Y9x6RTHPQttgquUFsv7ndwILzSyeo0V2dLqCb62LuT6qMtzJmoFZoOr+S3Q8aig+Be4wka1yU4vB5AHcttHB8kLwW8vtDgQD8PizsUBLbeCEuAlmGsnur/2DaaKzZshD6QGEX4dYxzGLMswb4uJilbA4upVsfUOAP42uibfBm/gv0dcpzkTEbeFCnRkKMZu2qYh4G50r1HEvoleUnQ7Ouk2ubjfyAgsbJywpDfu82AxE6XLXKhmgwzW3nrijKyC3hILJDEgb7D6sAOY3T545KmYwS0o2VI1Sq9OFz4AcRMNWefQAIhLGBvkzv5FHA0uzlBurmUF9ula7NtgyQc4pPjC3QWOmvf3RFHGFbdKAj05yDsGk+4d0E/1S+FKKybUFH0jcBIGZV8gjFBe0VExVXb4qIH+QLZc1X/6EceJAp7oPy106pIuVeQJ1sqQPR7nHBQFMpqpVPBlyPxwHcIoE/upCk28ZzmT5WEc+Ab2eiHctYtPr8ua513wx4dD0HmkoFR8l9ZqJ7vmA9m+pwz4vlg5rYiE4AqbLtCWB2XGEzFDUg0z1Scjq4ml3jfCUQkqkfLo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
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

reproduced and validated

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

