Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25DC7606A681
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 21:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cH9jMuPi
Received: by kanga.kvack.org (Postfix)
	id 0149F6B05B1; Tue,  8 Dec 2026 16:10:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F2E3B6B05B2; Tue,  8 Dec 2026 16:10:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E43EF6B05B3; Tue,  8 Dec 2026 16:10:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B88BD6B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:10:55 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3F9051601FF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:10:55 +0000 (UTC)
X-FDA: 85522060470.15.3CF2413
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	by imf20.hostedemail.com (Postfix) with ESMTP id C54401C000D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:10:50 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=cH9jMuPi;
	spf=pass (imf20.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.178 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796764251;
	b=Q5aGummhBPPKcZIgdd2r3kuGY25UpCKBgWj8QQB/ISq2HDgfuUtlulveeqNIrnym/sxUxe
	nArsgsM8v+okeuiLaBbHcM7rQ6QE3DTb7BDqgeDaiNBYu9bFGkqSPrxJHiwdW/hYpfBz1t
	Bf8wbJ2irkhXd6cJaB8pKw/eRLTxbBI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796764251;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=G8kuqveEtrxz6AI1mPx3UcwwFLCvMgM+cq6yYA9ZGjY=;
	b=yYkvtbes1Ikkvm299pr5T/Jti1E5uQ9///LjJp2KW6+WowatuV7e1/3SB5QnSFoj7un/qy
	EFpQrRfrdcbPJcmlA/CLplInjUsDGcacXFaHokJXFZn6S7f2wSQ+PrfzN3VT5VTcn88kMt
	UH1LdI/OQ4Efn2HP9QpWOqgrPeF5d/k=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=cH9jMuPi;
	spf=pass (imf20.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.178 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4d07494b0so14362447b3.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 13:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796764250; x=1797369050; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G8kuqveEtrxz6AI1mPx3UcwwFLCvMgM+cq6yYA9ZGjY=;
        b=cH9jMuPiQMLt+TupmSWmjiK8qhL9JEQkL2B0yqiBVoHvytmJ/lkDZeGPqOCcOwNVNO
         4x8dphJSMz+KKK4ea6lyP7XbwXM5o2GgzF3o+Az4AsBSReOiN6KxoasYqxUXvfRdc2ET
         es6mo/cPTmCiIYBx0PVrWauT7p06kAI5XwAD0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764250; x=1797369050;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G8kuqveEtrxz6AI1mPx3UcwwFLCvMgM+cq6yYA9ZGjY=;
        b=LGNS4pBB1Pj4iwdBz4JpzAjbTH88t30GolmBEkb/tqcNZfJDBvtBg7h8/H0JbppG3t
         zWzkvDPxaakNdDkDfcFrieh6EaCbjyQgvFNtsFVwADmVk+CLB9gJh/BbG/CjJNC5Mtgj
         FdJHTfSdNrDCra7cRAvjtj8PsvzjllIMPu7o/RMiW0B+JGJuDyW3TdAwOxaSWokvtfW0
         wI++ffeFIp3qbZpLpJPniJK3/QU9QfE1QPib5pu8mNHVnBu9IXNBQ2JVA41Ss9OZwjkh
         YUrnUAct0aDchzVsmg/PPwhKrmiwsBcQfh8WkLJmI8moY2clH28bip9w998B2QZOxjSY
         cMGw==
X-Forwarded-Encrypted: i=1; AL+hErEBlqQR8FVyOPwzpX4FH+TacNxXp3VC178ymGMphng6Ci3yN8LHbPYuXi4oOGTVmNYwS8GRK1jRoA==@kvack.org
X-Gm-Message-State: AB4q+uFTdhgN9jN3pjnNm8QSWg28avP1okF6qll2W9gp3YPvmcZdIhfi
	lEGU393Q17eAv40YQz8pqsvdycrrzWgHFrK+3u4ZdGS/EjP0o6B7V4Za22HvOVSfH/M=
X-Gm-Gg: AZFdTZcln+g5j1QdAJx2ZBtOu+Hg1vn3lfBOIe7UMmkiiIDWBcqBdWCanvICqW7ZPzu
	I3La6qMAhY6JC33KTRUoKipg2cAM+LCmw6FSv5/+R/a/fPIrgeeR+Ye8I+1BRVJjlolbIMPnVrR
	IfRgbGo+VSRkVpHn/R+aQbyaJCVy0MU8nERuDUKEcocg35yqrnqyi9zogAxuQE0iXpK/NUBsNl9
	lu9o+PWyAAy3NjiFLcwxaQURr3LrXofD7jvOrPd1GhVEk4AHfmhTycJBbPE3gACxM29Yn5qU7Bf
	z8wpNcxuflEb1Kzh3Bn4a+A0CUK08uKxGrCXJBDbOFAzSTvkZCG67L5moG+Orb8LIWOZs2t0N7v
	3GlQ+gncCKpgBAZ9dF75osV+9mul94YmAV3aVz/vU4CCmbnbx51LoQJkzXQwNria7K+qkqisu58
	0/sp2DnKlyf2+Loth5v8j2sgEwvEJXhmEbUq5FKRd7/ykT9TmAkk8lAbbcUAlSZ/MovuQTkwnY7
	rF34NxgvmYNT52lmm/6atFcsbfpo7f2MNtwIctuSWyNXUbx0xPRtKmw+IToATNxwl3iiPiF3X9X
	EAxGdz+LLmvafkvQNqOwXCi44zUWq1L197OHp82zwq2834+imKI5YWW+gcCfE4Xp8/OnlfkJRU0
	9GGr9hv4Ioj5eo5MZomXEQ4e52h8VkZYI0ary22WTB4YA0C5IX90iO1ZM86d0Mns+TcpxEq/93W
	OzqqN6HUnfaynKaRmn9Awa6W7EiCXbK7jKTxY6MVeFOLCpvTcJm9hh4jyHGl28VIM8diZg36qWv
	H0ngGtdt8WxotuNtN0=
X-Received: by 2002:a05:690c:7:b0:8b5:635b:51e8 with SMTP id 00721157ae682-8b7359da07bmr2765947b3.9.1796764249647;
        Tue, 08 Dec 2026 13:10:49 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736827f58sm1192617b3.44.2026.12.08.13.10.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:10:48 -0800 (PST)
Date: Tue, 08 Dec 2026 16:10:47 -0500
Message-ID: <cover.1796764025.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH v2 0/3] kho: exclude hugetlb_cma areas from bootmem size
 calculation
To: Mike Rapoport <rppt@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    Muchun Song <muchun.song@linux.dev>,
    Oscar Salvador <osalvador@suse.de>,
    Frank van der Linden <fvdl@google.com>,
    Tarun Sahu <tarunsahu@google.com>,
    Samiullah Khawaja <skhawaja@google.com>,
    Suseendran Bhaskaran <suseendranb@google.com>,
    Changyuan Lyu <changyuanl@google.com>,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C54401C000D
X-Rspam-User:
X-Stat-Signature: n4gm7arahx8ryt7bd73ta8icajcoz43y
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796764250-724446
X-HE-Meta: U2FsdGVkX1+FBaW/2/VI4+0UKGRxvK9tNHpKN9c/Mvaz9b1h6k/qnpB3wYRrCoYJTLeeu2StF6tJ4ufSk9FEPzrItyTep06bONQ34aYvuuZcvmBvPjOKOlypLJec3R3uWGZvCRHHb19Yq02YgSyQtfh52zPtaL7VQqltByf//B7AkC+LUmJpFox4HAzVKBLwzzj6DBd72MYWOFe+OvUZYN9ja7UTp1yHW7TVvBN0O6TJ+a3E7mrQIgN3pGshvtl+bEQRyd/U2qOS7BOudVfTJFTxCSiy2dnR04PuZW6lk8VBnZ853+k8EHUdZTJT+4N9xaEhYWSnQzP5vtBr3bmJJRDD+0WCnWoXDB6UNMsDRRuPW8P3nQaanT8A88U4eiIHiVPett7MnqyAVVjm57XVRoIM+z/pNVpRLV/bz8G+kBK5d7qx5ItdTDAHvsk12GgQ5GY2IffWpxNnGBdJNsc4GXYnZKta1XtMxHkeYbHQrQjsoNSFJR5wh7HQcFMZGbRL407dyY3yxVyvPpJqbrSY5FiPQ/aPi9W5dzf6aJpvQhDGCys2cdRONjkFlLdH3XaeHfvChyBmpm2lC0JuSlYzaE0amYhC6v/kkScs4r/DEgjhQ9ibqzrOjXAzsWBog/PAZScqN29KWkBkbyF1zbkc8wWuu2D41HSv/qUPNQKXfFbobnxlfJ0KlulUA6mwI/8ZA9wDZMR/yNynMkLbCGqNgoE3MutwerNdSOU7RaWcx8by1rUEDWhcPW4tPN/rwzbTpc2LfIoa0j7Yc7uR+Qya+y00TdwxwLzLEyknZlguWSeBabDCXPYHoVB4O8e84mV2mb9WAClz5oN4On7wCTRtRWX4tbgLsoyhfR5guZQ0ZlX5D/FujBOY1yw87UFccmIgssPU2ApR3hiEnuxU2SiB7MLWiy7mFGN9IXEtD3MEj1ryCTZngCj3iNvTz9FHHLEpTRwumU+ESza8/T+rx8y
 9gs5Ulqi
 SPLBiboTf7R+v6g5WekTjqYE/2MiPlraGk6xHjzSffn25zwwr/DpbwNiHbbSP4Do+YoDm9OefhKrwa1ph6b1IznMqS2jO8Vg5a62FYQNE0SHcO/qbbSMGoXW6wtJg9ocSAxkkFnLwqIET8oVZU/aX/kk77+fPPt9HLpJ0MaVNoO9n1mBxgSEFE3AgnUSjSOVYqAmgB9WRFyPvD9K2Pel/j4x58Vn9j1mdxNkupiX6RL9uXNKdyeZjg59t1AImaHcnknBEqO2qhZr3DGeqRPloJQdsjClwgXV7gXEruaaa8+7A6mIYSy4D6FHsviKDQlu5H7F22sLDpjnGU0Vq0sUHV2OC0nbb/iFcaVU7zQyFFsLWiRHlxQccCKhqWs06UEM6diO8mDlkEWIYyfrzc3c79Sw0tekAUoYvjq9JYK9NxluY1d4XfbQurGxIDb2VAMK9FEkamqVCgfQayAQRtd4/FSaeO8VuigAKzcSWdzoo3ZRpl/BDsrWs1/Cpt8/tiLfUpsMR2BM5jN8LdgDk9UnnC8ZLqvGr73PB5xPmQdmKoeWyRDOU7vL2KpmHSvvoUoKHo9poXHnZY0bH8YaV4wJ9abnNYZynby6JvbJ5lFR2DOimZPOAu82CgzqTtt36dXKX1//zRrGdoBfuLl0aOf7a6Ch0NQDCbqC9qX2B8Hwo8eXzAVeI6KlK7TGRFNQZLh9aMGFER5cw0WKG88AiucYHKNZxFKaddTRKB6q7SysVV7jK0MQ4UGwyEYDA7OoOI2twivJBvBIg0XQdJZxztMZXsmfeE9KkDnwwDpJP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KHO sizes bootmem from what the kernel has allocated from memblock.
Importantly right now hugetlb_cma areas count towards that. With "kho: fix
bootmem sizing" from linux-next, every GiB of hugetlb_cma adds 2 GiB of
bootmem, which can only be used for movable allocations. In Meta production
the hosts we want KHO on all boot with hugetlb_cma=6G or more, and on such
hosts that is about 12 GiB of bootmem.

Boot time HugeTLB pages has had similar issues until fdd843f2be1a ("kho:
exclude hugetlb memory from scratch size calculation"), and this does
materially the same for hugetlb_cma. Patch 2 adds
memblock_phys_alloc_hugetlb(), which takes an alignment and a range and
returns a physical address, with memblock_alloc_hugetlb() as a wrapper
around it. Patch 3 makes CMA allocate the hugetlb_cma area with it. KHO
already subtracts such memory, so the end result is that the next kernel's
area stays out of bootmem.

Patch 1 is a partial extraction of Suseendran's patch [0] which is needed
by the rest of the series. It is needed because, after a KHO kexec, the
multi-range fallback can build the area over preserved memory, and with
patch 3 more next kernels get to that fallback. The 4G part of his patch
was fixed separately in mm-new [1].

This is based on mm-new for "mm/cma: simplify
cma_declare_contiguous_multi()". The numbers in patch 3 are with the
liveupdate tree's next branch merged in, since they need "kho: fix bootmem
sizing".

v2:

- Fix what patch 3 says about sizing the multi-range fallback's ranges
  (Sashiko)
- Fix the number of retries given in patch 2 (Sashiko)

v1: https://lore.kernel.org/r/cover.1796592593.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/20261202001946.1226273-2-suseendranb@google.com
[1]: https://lore.kernel.org/r/20261202113910.1412130-1-rppt@kernel.org

Chris Down (2):
  memblock: add memblock_phys_alloc_hugetlb()
  mm/cma: keep hugetlb_cma areas out of KHO bootmem

Suseendran Bhaskaran (1):
  mm/cma: honour memblock flags in multi-range search

 include/linux/memblock.h |  4 +++
 mm/cma.c                 | 59 ++++++++++++++++++++++++--------
 mm/memblock.c            | 72 +++++++++++++++++++++++++++++-----------
 mm/mm_init.h             |  2 ++
 4 files changed, 105 insertions(+), 32 deletions(-)


base-commit: fb7215802075673f30f2aefe28ccf4e0dfcf94d4
-- 
2.56.1


