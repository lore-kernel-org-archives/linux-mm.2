Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0ED9606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dIWfwKnk
Received: by kanga.kvack.org (Postfix)
	id C87DB6B05B9; Tue,  1 Dec 2026 06:57:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C37916B05BA; Tue,  1 Dec 2026 06:57:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B27EA6B05BB; Tue,  1 Dec 2026 06:57:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8AB9F6B05B9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:57:52 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 13DCBA0E7B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:57:52 +0000 (UTC)
X-FDA: 85495265184.25.57E3729
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	by imf01.hostedemail.com (Postfix) with ESMTP id 8AD1740003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:57:48 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=dIWfwKnk;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf01.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796126270;
	b=jPP9KEMjafA6uyI+vpfktkd61hCWDwUEguv7EgS3PUjfmU+GQY9Bnh/iQDT+DeumkcpLYd
	1GaITMIrpZTYNQxgl+UKX4QTYbLK2eN9Yk1ynPa5K5rW2WhEYqW1qXJV1NAzutpsMHv4Bw
	5ITKzJ6aS16OKfTLYDEVMY9jjs7Hr4o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796126270;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=9wsSWz8vXawQXfhwODOZGPxK+9N18SdZVLc5mskjPpU=;
	b=c5OFf46gqOTpUYZA1D2E3zk0z2a8IB6z3YYAv8aigXmROJlsYx9ttqjGp9YaUZimBzuMTY
	dPjWXZwFGKSULqx2fcZpdNYHppFpSvdylwM/mm8QScKCbBRAylNGSnZ/mzWZxiiHLVijZz
	m8NtH4FhJ01J5oR670lU8yzOr9NOkcA=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=dIWfwKnk;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf01.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso78791685ad.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 03:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796126267; x=1796731067; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9wsSWz8vXawQXfhwODOZGPxK+9N18SdZVLc5mskjPpU=;
        b=dIWfwKnkQcZBXizCj0jI/HvSgCpK+NT7Py86+rMeOUZ/doDxQk+TkD6J2Ul0F5VWG1
         FBlduIPQhJ73ysN5WBWVo5PbD9/dzSIEfQJmNouR6HHc43O3Q00So4kIG48SIH0k8ldb
         gN7bUbb8rRkM2mPszUaNUzwu/kCqN4mwrk3ePTBgk3wv7aKac8X2gxyOom/fSyk8KAX6
         Ea8Q+2Tlyi5borw8nj6ayHU9u+h6VAE/8HwzxWDslPgmO3lpuZFvKzBGrHduBKERSSUI
         CX1EvFYdA/cz5jczE2bIjLAXtL1Spr+rWaUDfSIklhs8geeP9Cge525HqHY5UmKbBTs2
         Vovw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126267; x=1796731067;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9wsSWz8vXawQXfhwODOZGPxK+9N18SdZVLc5mskjPpU=;
        b=yjJswlTWi1akP6CgykfZ+dDf2KqOFHmdxcnb9ybjzDUfkEm0xJRNWB/aSnNh0UUuxx
         Q1j/aDLz4/XqH0cZlqT9f94kOsrqxHZvEJdqKd+7ASvp6K8EDWsAsLzemTKrB1r/QX1Y
         P6Ad6rQSJLPCtBfXD7MtqXQ+lis2qAIuIR6lX+WvSw68lO5qZ+1ygMCDWGODr7w0etHb
         4W+1uxOsg3kRJ/fqUApHr95Aa+tlDyV5dObnyEmAk9xtsB6C+d/RilVkzKTuSurMVzqe
         Sj25dEmDaKx2J8eUWJZ+A09WHU7NbQ/7kwo725iwtus2UCuEnq5rEQlfYHPRkzOO1FGn
         vZgg==
X-Forwarded-Encrypted: i=1; AL+hErFrw+Z0M1NnKT+G+yd/t0+Mmkq5P5czOewA9fbRLVL7dSYyuA4WT/De8oE9c0ZWbU9Jj4s0Px745Q==@kvack.org
X-Gm-Message-State: APuU4Z/0cQ72jxzVqvvPXn4CtELxIDf0SpAdbdx0tuM1tf46tzuBFDKu
	F/WVNGWkoxzRdWKpAC/KCdQeiGfl7gatKOi3Q/ncb3/QE4ZKqiWwtpiG2siSjgAWsfw=
X-Gm-Gg: AZFdTZessrA7l1TxsvRCE13UVOIZvWsrelnBeLM14PXmdUhJwQPh0HQvxD5x8Xr+3bi
	e9HEJEdrR9dQArqBymQnvlmQJRluO5cd5qw0wCrmwBCEQqm6Tf2DqDsBBeykS0MnZOLOBitR1m8
	mcbL+eF7Js68nluWLUhulp8XuBaFg/5NYx/6gh1zE8Q4+A9sXqYBqX2OOsi3kBYBK2ZgWoGwuXT
	fnl+tBfW9IallJm79M6PFr43q91XyHE47Ts6zbPCh8jXgekRV820eV0f/ldoRV66LGgYWpdglhQ
	sOQ1j2NoYxiPFqbMW5XBGDVze7H8p7eCgTSD56w+Ldtk+G14uPFFVtRu9UPUJfAvDfgXD+aqY/6
	RzDRYdvND+tRgOWtmmgZGviIb5nqkc8r8sB5CVRyamiWPxPFGsCzQVRlUme/ZlVhZcF53pBbwiL
	ormvzxWmEDe4s+pivjMljppoSpS4JDt8Q5fJaDRXrs1DKmGoviAejVFo6WIu891B727hFBOya43
	mrHH8rOXumX1WsMHIiSIbQG6NGXOt0Hkh/KuwQYZZgZYMp6ZZqSsrIlmhilwfztlT0+gHxQQR9t
	rG+wVn3Ga8QC/PimJzyCXi2Pvmx1x933fR+nXfiuAujjrz8n5Og=
X-Received: by 2002:a17:902:c406:b0:2f0:5a4a:2d9d with SMTP id d9443c01a7336-2f05a4a3812mr270337875ad.19.1796126267121;
        Tue, 01 Dec 2026 03:57:47 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm145746915ad.69.2026.12.01.03.57.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:57:46 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH 0/7] mm: Generalize HVO vmemmap population
Date: Tue,  1 Dec 2026 19:56:44 +0800
Message-ID: <20261201115651.3400202-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 8AD1740003
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: 1q8sb6s8omjrcys13qg4k9xfzx1awn5f
X-HE-Tag: 1796126268-788586
X-HE-Meta: U2FsdGVkX1+qVNQuvWagECiB5OPnxdwsLiENzNOk+D5CZ20nSkMGQNu83MSvv5z37V9dFVDF8qw/+UV2lIt3wAb63b7pTh5+KUQxw6twlBADjWcGzHZ+Y28hHXOkIC/mkvFNjgpkdvyN4qAP/4X8og2R2gq0lCXGaidwfV8rhab6H0cq0OGSqGdGd3kxq62FeUf+TeDZpeOE7Vn8M1D1znDP4NTCU/yXWC53e3o4u5KeCnKhzLNTlcbDFfU5Jhzin8DH59zjQFNUbCVl43JzNlCLa7hi/6EOQPokMVisZhczAcU/B6S5HYLlpY4V2qRBhEu2rbyzMuvby9A+9iHxufiisyTxvYC6fmZ4MyhgR20RsBe5Yeo2H/Oq9iF20MiluxaY2T18mnTFzmFUM6LmLAtXBYwhVgCSzABBo0mmQ+QYVR1oPRlKGLlSZXQMUPgdF8j3KQGlaCJZ55omSB2Fbgbvb7+UYUGNOoGITDst+N3XyxdbfT+NLZ44SDMlitJE0szDEDVISaYyPt3B+8N2ZsW4yQAp/SF8q2k5mzswwzlKXJxygs14gC0soamIOoCQT3QuHjl6qR9eF1Qx7yippcuMADZtFEwirYYMAwzuBYPNcLg0pUHEz/GzeNSZ3oVvAO1iFq9qgoT6+uGybHjzcPbZoRO6bHhPaCC5NK2h3PncCPpLdDHW6KaLBHmYoJwqxUuF2tgF+BKhypmf1g2dYZuTnuqjmuZH3lyfoe2Marbz61SKD5rSIArnOS4OoKKr8xcVBtNQ3EES0aNNlZWIwxA3pJWTU6TKYnXXTl3z7qlZlB5z1mdNepK7vhdErmrcajkWmhDJwxKCOSyESewT0fAd2sS+EsLp+NNfhQju0OMhyW4fvhDW3XHK+JA6x/11xeyBM4cdnetDhtAD1Ko+BCuOBeRiYvsaA0Vb59X+/a+o2CTbj/dGGDXM+o4hFOsjk2eYVc2xCMaoC9USXQy
 JBr3pkXv
 +BxHLdf5OSUReb48s7PvJfqNwF32swdLWm/edkFeMBtHN5zAIMp1kjhHwhHtfx5Thi8zYJFP6i9AxyBY31ISJ6JrUtjV9fK9s9QJ+JHI3L9rkwUNG3UmPGoSseA5CWznYrsd3OcRQyZJwujUbqp+sSZv/9SBzJNl+um2ONcU2WcEd4MhNVdJYMh3FMClYuxfDlBX7ZL6f7MuePw+WVGiSEvltKVFm1eV5jwAXoidcR00nsMF5oaTH7zoriDoVb3X+7fkfZzZMQUs8izRCJqMdzp3s5md93tYxyXW+4Fge0AAmzrOnrXiskWZhUWeLOkGxE4+tPFMHxOa7OJIT43Dc5UxDNhu7iRsk6RkvmW6MNRyHkt9YvdXy6KnZgllYoSGtpSKG3Ty34T2h8L9+dBH0DJ+KKxeM3RopK/yyUtww5mcp/9yUJyJFLRxh6Tla8Cf59pYKFRNwrdB+tZPnpnTrhdmwtqf5aju+rT9Ay/eTQ4XD5eR6eq1uCt0dXhNGJHv395+9bAJD3hVr9PLwjkHXdK6yLY/phlKqdoJWgmFuw6b5gf4JT6M4utYRB4KwgI0VrWwxUkfEZJx6BjLMeSmCnOE5IkyFyTM+mULk46fkkXlbOalMM9v04CwsxWWDqNOPC2XD
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PowerPC radix currently uses a private HVO vmemmap population path because
the generic path lacks several properties it requires. This duplicates the
generic sparse-vmemmap page-table walk even though the HVO layout itself
does not require architecture-specific handling.

First, PowerPC uses the regular page-table allocators for runtime vmemmap
tables, while the generic path uses vmemmap_alloc_block() for intermediate
tables, bypassing the normal page-table constructor and destructor
lifecycle.

Second, with 64 KiB base pages, multiple sparsemem sections can share one
vmemmap PTE. The generic HVO path rejects an existing PTE even when it maps
the expected shared tail page.

Third, a PMD-sized vmemmap mapping can also span multiple sections. An
HVO-capable section can therefore encounter an ordinary mapping created
for a neighboring section. The generic path rejects it instead of reusing
it and disabling HVO for the current section.

This series removes these restrictions. Patches 1 and 2 address the first
issue, patch 3 the second, and patch 4 the third.

Patch 5 is a standalone fix posted earlier but not yet merged:

  https://lore.kernel.org/all/20261030115326.1005755-1-songmuchun@bytedance.com/

Since the final conversion removes the affected PowerPC code, carrying the
fix here preserves it as a distinct commit that can be backported to
kernels using the old implementation.

Patches 6 and 7 then remove the PowerPC-specific PMD overrides and HVO
page-table walk, and switch radix to the generic path.

Muchun Song (7):
  mm/sparse-vmemmap: use page-table constructors for runtime tables
  mm/sparse-vmemmap: align page-table helpers with core MM
  mm/sparse-vmemmap: introduce vmemmap_optimizable_pte_populate
  mm/sparse-vmemmap: support PMD mappings spanning sections
  powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs
  powerpc/mm: remove radix-specific vmemmap PMD overrides
  powerpc/mm: reuse generic HVO vmemmap population

 arch/powerpc/mm/book3s64/radix_pgtable.c | 167 ++---------------
 mm/sparse-vmemmap.c                      | 219 ++++++++++++++---------
 2 files changed, 148 insertions(+), 238 deletions(-)


base-commit: 872ceec1e3caf227655a58f7407a9c8493dcf56f
-- 
2.54.0


