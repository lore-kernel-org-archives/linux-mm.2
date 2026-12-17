Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 205B5606A320
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:03:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=pwBS5YJm
Received: by kanga.kvack.org (Postfix)
	id C95AA6B05B2; Thu, 17 Dec 2026 00:03:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C464A6B05B3; Thu, 17 Dec 2026 00:03:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE7886B05B9; Thu, 17 Dec 2026 00:03:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2501C6B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:03:55 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9902A1601D9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:03:54 +0000 (UTC)
X-FDA: 85552282788.24.131FB09
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	by imf15.hostedemail.com (Postfix) with ESMTP id B06B3A000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:03:52 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=pwBS5YJm;
	dmarc=none;
	spf=pass (imf15.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.174 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797483832;
	b=zob0lg5bzQWWa7RaJFzdPRQJK54+C0xs2yVWyvdZ8of6R7nsHZlgrInrybEhuvQ5xGeb2I
	kGoeyfIrPSz5s9WCLNKxHj00vzKIsUxnnvIYoKkEnfxVHnL8+UYagDhUIOlDbduwtf8B+B
	ELcAuP5yRqyytZdzZk7Gbe3hzfYxg0s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797483832;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IbgTCrre7XRaq4b3lM5hcGlLyHVibKVNn5uA2wWNqaI=;
	b=ptyyfE7DR9oPcvpwrzAd+vc74/lOHoiKBVT4l2mTklXdZgX/EuTrotYdh/Ps5ekaWM5FKb
	szzflylyEnTnr6NbGeZ8A7VEkkygKZXjC6yBOJX+ZQu21SNdAMVrHWnTeXpilggs7F0kk/
	UPi9lg/zgW+nBLTeREQpnTH//U8MFUk=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=pwBS5YJm;
	dmarc=none;
	spf=pass (imf15.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.174 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94961ed97bcso49093385a.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797483832; x=1798088632; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IbgTCrre7XRaq4b3lM5hcGlLyHVibKVNn5uA2wWNqaI=;
        b=pwBS5YJmcmzDOM5QlrIP+C7DT5GnUWdhWyFo1bpSooG+i9RZjsxJR9xeMu9gAhMIkR
         mj1IV6CBRqQrdIEtFM1TI5bzKNXMAxd66d/lhG+le20MCK226/zpwgS8/b6CIZNwWhDE
         jHN1xhcSGtK2RStF72Uq2pJlgoHv6p2cjKBpBxfcVaH7nlEr5T/sMLPoPYVZjAIKxdnN
         3uh/XBo9P0dhJ9ydvEW8IxpqEXGpHyynUA4BHFymwP67dhlQagQWgSNvJfKmm5lcTK/k
         O8HcESu37ECS1GE+/kG6l1msq9hE06Vs9AQdSB4IbhC5kR+DAoMAZEjGNM93vvSSzcIE
         2yCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483832; x=1798088632;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IbgTCrre7XRaq4b3lM5hcGlLyHVibKVNn5uA2wWNqaI=;
        b=rOnunzHqRTQAl9PVi8Nciaa03XmhMh3bM4qb25JsHlmX/kjAkKck0UcKTR6SQFiCoE
         K4Qt/AxAYlj5w1YZQvr3LNtm7Q4a6YWZrfdg4fod/M8mxdf7eSImy3iGN2Cq+m8vXud0
         c6POnXQOmJCHJYk5I3CtJHY+w25+9Fs4XmQHDs1zOoAY8KAx6CNZnf9R/gkX+k5hWYCR
         mCcY6+wSfQFJJYH8KqO9ZcFx94vhicWJ//Non+ZN2mRy5xKsp41Sf4wStbUDdVfazpTF
         NdxhHVeJUax4cj9dyCizMAAelvIqhvtRtCScSFX01ElUuMXG+wQYHp+HI2xV39EXNNeu
         2ftg==
X-Forwarded-Encrypted: i=1; AL+hErFymlUFldsX0nwaX3UYbNatOXqyGwCjKUbdNhFl2eqINyJI7l7F2bI5YZwh+LYmwq7LwM0fL+lYVQ==@kvack.org
X-Gm-Message-State: AB4q+uHY0PpZdflR813RP9h8ZAXqg/vAcVMN70z2G63EUPQbOwBQL7II
	1eA/bf+81tXxIIJjXqF7x9AK4a8ownbkp2dzzfazfMJAfxcnhRQ8Yrhu6XDtyeYM5uA=
X-Gm-Gg: AZFdTZcFfwdRl2lURE1eIxI3f90YlxVXHcTMe0GWbvI3+3+QeqeAIdGSvZUyJH0djAT
	tdMYSlWhPZx0/BZRm3UIKyjqu90XZgp6Va3HVRvL1+2/SMyF8TPZ8BILpu7oeQPuSFFX1qfwor0
	u46cPKUrS/PLt9six9ZlYEbzx+un2GsYv8WAzqQmHNvg+wje61gu0Y1ICkLjpZUlpuIGAZUIUCL
	Yw7DZ9DlJbDL+ohRUiIvscGvQxTdNmV/1I7yJAUvG6nNoRz7j1Uy+0q20HSXzprZgsF6w3rIa7f
	QlHjVukjLDPLZUEk8V2wYV4YO16cxgS0QittpaORjrhQ2JnoLcGI1U5l40AH9aV6di55gtpPSFH
	Ab1Q9RDRAGGMSCwPftzWUrwHb5Nsu/Q8h1xiLu+W/M64KJL4/DcPi4z3lGBkzXqbv+BlYxziNFV
	rvwp18gAc7q2sP+n+VppQ0dOueByxV2A8SUvWjj6Nvhi7au/Dm5CctWkHKpyJ8gQzeSEklMmu77
	dcgoZyeeJ53ruRBPJLbGVlwnITWyxHTxV5LqUDjmV7Y4hc02QCOOMOySerFxnNO8D1Klgf7YpVb
	b9xZzpzyQJDOGFFwFJTeSJWy/iX0boMjGnLFZhulDfjckjsgLCA0VoednVZiFBrzRIoWy0Uhy6p
	0G2xkIyaIKTLF6FE1AALV4I41Chg=
X-Received: by 2002:a05:620a:400f:b0:93f:3120:6c6d with SMTP id af79cd13be357-94f120f335amr111864885a.35.1797483831858;
        Wed, 16 Dec 2026 21:03:51 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fd35fsm35832766d6.23.2026.12.16.21.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:03:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 08/28] mm/userfaultfd: don't move KSM zero pages with
 UFFDIO_MOVE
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
In-Reply-To: <20261216-fixes_core_4-v1-8-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-8-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:03:50 -0500
Message-Id: <179748383039.2329398.8246917715268221122.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: x7z7g5hd1zsng18bwrbws3eopr1ec166
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B06B3A000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1797483832-827124
X-HE-Meta: U2FsdGVkX18LxxDWOJ4BTS2bgmQAPl/NanC31LA8HOXiTk5KpG7ObDpYITSFm+lA/GVB7dTsYHF024dC/wg2wOiKAnXhPAJum2kZIN8VGPcGpd0AZ4fXgLJfkH9qjbyWL2hQRfxco0Lhl7QaHtDP3Xu7oY6Mx/w6ruHbdv1mh7FgFfQD7mEkvLqWlbdl2ODlN0gRjFJ56ucMHbKJ0Vfnn5Y+lhNkEzFVIDUj2MNCeJ88zShFWTEAZavsIxdFHrpBcpPp+Uq5WjrNsQ0wdartgk4LAujK+gs2H/LXaWyZkYF6lhP1s+r0mGI3zOizO5aWI84uEk57/xoxc/FVSO21wB4XntWrtac5NFd+pFHxXdCxQNN0AUT/cOqCtlvT9DC7inFOwgNprZBOunIPFdlRmT2IsuK/BMDRTa7jx8k+5nO2kZJlyO3HSGBR06f2Nb9wBMFmbPLiXx0lR+01o4rn7Xc9iAylqGIxJ5ANDv/zeX/RtFfLu8usUMUphIBdsDplLJiNamNuDQgpigcPyx5pTWJfG+W7o8bnUNOp84U4QlD3L7y94Mpbn+vRROGaa3kqRFQEOwJUJfau/q8j4dgzsvJNMf3Q5XNkqjEDk75ml99//ioCRYP+7qpHU1YM0Baw3P+f1l4I0XJVAKNQo9ew+5p2H6alQmXcaLFVn2mI3v8U3knw1JeB4ch8mJ9XWR0/Tn4sOKaA+iD1kgvbiGyzoz9ACZH/lye3mTd0FKXEU35hIc2cgjG5+CfaHRk1+DDfuhv5I4nJZ4Jxj1SrXaikN5YgoO9XKT4lhQ3tqk2xuxj8BjMzJoaHeTZPezVgJG04rxVEdg9c0ftvegYBPKUImkayFdzu7c41V9f6Ru6mFVlaj4HBweBpdxXCPIlfHTyZaco0KtP7AveC9FTVjTdA7QaySr2nIpLovW1lOZLvuGh8mYZbFsPJ5Fu/AnFZPK/kRMJ1eptpAj2tkZ8Y/+z
 UBaO8VQE
 /6OdZYj0aYOdU/ZcYznHJ0LjB5lWWdvFqntgxk5lHGf2bjj19G2a9WnDQDonRcFYD6oIZvsif8+qKIdtfmJxrxxRTmYuFtfM5gLKK6Ex29kRaSwa1MByTRfhZu36NC/I94/lR2QJ7a7S1gR1Kn8YAuY/eZm38W16CxbW93oIJx7dZQ/9Dw7edmoE3v/Hde+G6bZxknhxrARZunTszxC1AH+estIQODm0n8OujRftOesp36N1It36i5RyanzLPeGxmj5DZUDA3rjPyYEvmgesJkE6ZY7LRYjPWuLtwwlMmvjFZ+TqlxmM4DleeE/ku1Gf41iwd+z2o2YakxyShbBjsi3An4H2yv62lzJCBq8/qAwyGnalC9Js6kSsuacx2ODkp/7PZlGBckt4aqCozoVeIVzfISCYDUmXg6FqREPR3Rzydt+dCddhjq5jH5k7y7Kl1lYm6PtAXcLPvWVnUVGn6+tyn7Bc6rNoTcp5/Aad/V5oBvM6Y7MV/aKwbM2HRonvL0FCQJun1DWgHiX+CjkdeNfKlZblMFhW7bHtYDiK4XXAcTy9ipIqSSmbQW6eQ+AmkevGva7pUcjOaCUUTeOh+H+tRGMcKpSMWNs03y+94iuj4FyHq73mxEA5YB+o2w33cd1P3C/v+3B65NBE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> move_zeropage_pte() installs a new zero page PTE at the destination. If
> KSM placed that zero page, we lose the KSM marker (dirty bit), so the KSM
> zero page counters never get decremented.
> 
> UFFDIO_MOVE refuses to move KSM folios. Let's fix it by refusing to
> move KSM-placed zero pages as well.
> 
> This has very low urgency, as only statistics are affected. No need to
> CC stable.
> 
> Fixes: eb1521dad8f3 ("userfaultfd: handle zeropage moves by UFFDIO_MOVE")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

