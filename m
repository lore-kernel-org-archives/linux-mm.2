Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1C18606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 22:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l62VqpnW
Received: by kanga.kvack.org (Postfix)
	id ACC156B00EF; Wed, 16 Dec 2026 17:28:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA34F6B05B1; Wed, 16 Dec 2026 17:28:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9B8EF6B05B2; Wed, 16 Dec 2026 17:28:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 706146B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:28:09 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0137680121
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:28:08 +0000 (UTC)
X-FDA: 85551285498.26.B200144
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 28A9B14000C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:28:07 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l62VqpnW;
	spf=pass (imf09.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797460087;
	b=cVssXUNW+zJUrBkNFYmBefxsYUeX41F+eVWRq0/YZ8bBUd6BzMsvQJ8aCBg9NQsEnD6CzZ
	vOD8NX84c3j+Gs+Lz9/MvJZO2u3mTQQYWNItUiIDHIUh2Bh5gDirW7lhmnne/f6SrsHm53
	19a23OKSOcdYSJ/ShK55ODlJfSbhKPY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797460087;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+UPOH/cC+qRkj4U+4wEldGpNNG+lLY6vt0JD5oLZn8E=;
	b=MObEfM1yNnfMtL7GlIiIYADw6uGJ+HbiTQyxeBc66rdcxXsGho40EUR/txNjJN60Gx1fmm
	1/gMnvhQNmAqetuuxVqr+eAScKmXZA1Ll4Bp2ltbIXVlE6/witB83Rz/D9geJZOO9xRhgN
	NBOSXTAcn5TyNE5wpqgiVTd3BE3YuBM=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l62VqpnW;
	spf=pass (imf09.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 61EBE4196E;
	Wed, 16 Dec 2026 22:28:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 768631F00936;
	Wed, 16 Dec 2026 22:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797460086;
	bh=+UPOH/cC+qRkj4U+4wEldGpNNG+lLY6vt0JD5oLZn8E=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=l62VqpnWRIbztrd9jsFUvn82Au1Ehr9QUjzLd2NRQ2m83/BAYlRmGurchTU42cCZJ
	 UugtF+/vWBFLs8TgfhU6Gmjqo54gHoK6MoBOVUe9nZ/M7VMetB97FI+BHiEpKBM2s/
	 0qyvst40IzAOrC+ZaVIzFr3IBD8v4CtkjzX616ixOlbfZVpvBT76LSNmTF2UdZODJx
	 FBNxeG1fb5iRz9OuDxWHrUOqG4OHCqjCgVmxhCKRqxms9LXtpJV8+lm6sJ++tJ9NG1
	 xgj/M/kT8S8+IimutMrul9nI3O41mMwRRBifeVKxwBUnuIXsnD/mKvdQ+8pRj37zbg
	 vya4IQGSq/Iug==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 0/2] mm: memfd_luo: pick up seals added after
 preserve at freeze
From: Pasha Tatashin <tatashin@kernel.org>
To: "longwei (I)" <longwei27@huawei.com>
Cc: Pasha Tatashin <tatashin@kernel.org>, rppt@kernel.org, 
 pasha.tatashin@soleen.com, pratyush@kernel.org, shuah@kernel.org, 
 akpm@linux-foundation.org, linux-mm@kvack.org, kexec@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 hewenliang4@huawei.com
In-Reply-To: <6e2e475d-6e95-4baf-a531-5b76d8e992b7@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
 <179721961025.2127881.7900370718141885444.b4-review@b4>
 <6e2e475d-6e95-4baf-a531-5b76d8e992b7@huawei.com>
Date: Wed, 16 Dec 2026 17:28:04 -0500
Message-Id: <179746008421.365485.9323261742568399381.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3050; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=Az69jKupQBcjuCKPgidUVEZ5mMv6kUpM1JkgfLm3gnc=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrIxB0WDQqOVodNn5z9NMG5TOjciUQV+R1sB4wt
 ZNPKZsVTbWJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayMQdAAKCRC7dyhM23N6
 3o4gD/9hvYpiPl9uKH7feZAwW2e9UYdNKRisKLc0XziQLdeQmXINfrCAdHKoc2d2QfXQhIq1pxK
 wq5BdEGKQem35yJiiyqYFpYl0su6hdIuwzYvaZHu8HaO/h2+wqTuOHu+LqE/LgtbPSZlQCuNgfQ
 sW5P94+LYh0hCqn888SpmEKaLxHADL8CpVMLjHWMdFRwy1rqbp6MSNJ+TcEGbtnILmEmR6MhVSN
 TYX0xeL25mHNx32A82HIw7YRuGGqC5IxqMzqPB272hr6MeGC4EdLVFEswnRvGgxxq3LoL55Va9t
 zA/JzlY/4NvsQyuuEbOrlOq6sxTF1RXaRg26zmcr8Qi8k0wuGReyZ6dPnSBf5cp9pAEm5z+n3sB
 RRxrxDDTwy8OeCh8zrGm6P2OYICV3zu2dyMyqsjWCXsnQKuKL00v1sBM9tzItkw+x2n16DIB8QK
 ui0mmhIrYiC4sgDlqcdgif45gCcIzYDr/9KPtGkhq2CAYdhWOG49dnbdm9ov2e1Zf+tguu057NH
 cecpvQK5ObX1jruqzCV8y1Rc9z/+z0gwgnusuDIIUQXWyjboVM1he/xeDNxsJfMkjFTpI6aSNMq
 CQLHB6Xs1RYK5LpW5emgxkyKUR385ku9IL4xh6MhsoXx5fSNwKXbAc6zWs6QkVLMUUvI2+RcuRv
 8CuvBYIsBv6HIYw==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Stat-Signature: tqgirkeocknfoifo4epneh4qmgb5zg6h
X-Rspam-User:
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 28A9B14000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1797460087-718910
X-HE-Meta: U2FsdGVkX192dAeP0uNq4WV7HOUO1sL+RDEZ6AUcPgKsv1jBgC8CBEKCiSod+4wPGDEX7eXbiVM9JF8tojKilPfgKYY41HWpEiLSXn1M6MFhZnU88b+M4DjSb+i9VOkLfetKOrE+S4WkLKWrt6kBI3BtAkiH0hzkTy5yVZmxCGESMgrhMX/CTn9h+btz8JzUBCqVbmTBhgUJWGHXpYPSMCK2dTOx3EwWUewLF8Wk73uVMUeXG2asMJzSgKc7ypH66HsbAw7XhvZ/rrm5q/jYIi0UabtEG2eUudTJJ0n7qVdzGaTq/NMkL7sWQqAS+eO9/YvialAbNQZFw03EarSx9sgUUPC097N6kSvu4IILsOsjOhqlImFPm8jGHR/zdenSF8qbHC8n/MssV1Qkt0IsMNwwrFYDP3V1reYiTorm72Dfm8TrvEQxYF+qLasP5NFBoKUQFPpNoIooF7Mv5+yQ/NiD4FyrjrdaOBwYCzfZDOrudqcPq/uS0UiIMHLJuPXb1ywf1z/3SzjM9JR295hVpK1w4nBZRL3X93Pny86jITt6akGKSlq4WzN+Y9cs2n0E4M5YQE4elEAD33kbDCTydxVOY4IX7P1rjb3eiGV8ZgCFcEYaArtyIhfaK8Gig58cYwhHbBgdX9n8/fxdXNJRCOVr2WOa1gONlAjA7ppTgroQpyGDEIxuepPFyPkqJl4iXtme8klH2o8wdKL66bgNldhn2fuF67t9o4CIiNaAolD//5JHb5M5f3JLoF8KxZIdaLHm98TOhjfMVCqUKtnO0JtKquxp8OZY0o/sYfdgKyxsebruW1UfslSxJU2CtXO+lPVC9OSKS0lkKxlTl8PYiXsSAECiw4dg6/tGQWHj5fotOOrWdXTIeZnP4s/1Z9VPPsBQTjMJwfuFnWqu+XKVOL3sEa+h1jrQ6TvCZjUSbVWzRMBFnk2lrBZwChGUOxntUtUPgTTEDtNZWhyULwD
 JEQIfYWh
 uxUaVTINCX4DNp0oU7gBFtLI9PC8P4IQnZpq/EWrl3nl+bG+JVXORMqNCP5wm8Hk7J4rYb4JuAykcn6KKPFGknDFvmLzH5kRLmImXAAIm+Z8ek0LFQiOKoTzQorL80uns4ULUgwFfnIZ2mtAVYEoxgkVMwTszg6q9ys+HRMRbWHYgQDvIcbatNU0GGpSFq9MdrxyHKlr9FCXfVnpfU+EhBmj9bgtY2bSdtn7ZHJrI9ASf1MK8rUjiYJVSjtQed7hKQ0U+6h1NaKS/h0M2j2hp+cE+ZK0puYpjKRrresg8WUhuu6LAOhVs5v/N8eB4Mcj7A8F11vNKeRtzjbSFRokMePDcLWPMED7ev75wrkK1uxD5L4O7XnDcE5aoJ2+VaZHRZ4MddeeNeTDufUTwG+scaXaly3O6gdZwhzhVokJhstBa3r6ps7KyD51L/qpgePKV6g/KO2iBvw9slccHDnLrJsKqbhIJA3skbru+n/4UVh3JdJDY85VjCJi++j7egTsPzgN8oiDZrzM8NVU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-14 14:37:14+08:00, longwei (I) wrote:
> Hi Pasha,
> 
> Thanks for the suggestion. I agree with the general direction: consistently restricting what can be done to a preserved memfd would remove this class of corner cases altogether, instead of chasing each of them individually.
> 
> Looking at the current tree, much of this is already in place: SHMEM_F_MAPPING_FROZEN (set at preserve, cleared at unpreserve or, across kexec, at finish) already makes ftruncate, fallocate and writes past EOF fail with -EPERM while a memfd is preserved. So the remaining gaps are seals added after preserve, and in-range writes / writable mappings.
> 
> Before I start on an implementation, a few points to confirm:
> 
> Should in-range writes and writable mappings also be blocked while preserved, or stay allowed? The folios are already captured at preserve, so later in-range writes would be carried over naturally; I want to know whether the intended invariant covers content as well, or only properties like size and seals.

The invariant is about keeping the index-to-folio mapping and serialized 
properties (size, seals) immutable while preserved, not freezing the 
contents. Workloads (e.g., VMs backed by memfd) preserve their memory 
while still running and need to keep reading and writing the existing 
folios right up until kexec (and after retrieve before finish). Since 
the folios are already preserved in place and marked dirty, content 
writes carry over naturally.

> 
> Should F_ADD_SEALS on a preserved memfd return -EPERM for all seals? Note that adding F_SEAL_WRITE already fails today with -EBUSY because preserve holds references on the folios; if the frozen check comes first, that errno becomes -EPERM. I'd lean toward -EPERM for consistency with the other frozen-path failures, unless you prefer otherwise.

Actually, -EBUSY is better than -EPERM for F_ADD_SEALS. On F_ADD_SEALS, 
-EPERM would signal a permanent condition.


> 
> Since the restriction rides on the same frozen flag, it would also apply after retrieve() until finish(), like the existing restrictions. I assume that interval is intended for seals too, and will make the selftest cover it; please confirm.

Yes, that interval is intended too.

> 
> For implementation I would put the check in memfd_add_seals() itself, keyed on the shmem frozen flag (generic shmem state, so no LUO internals leak into mm/memfd.c). Any preference against that?

I would say, that's the right place.

A small memfd_file_is_frozen() helper in mm/memfd.c (mirroring
memfd_file_seals_ptr() and calling a shmem helper in
include/linux/shmem_fs.h) keeps LUO internals out of mm/memfd.c.

> Once the scope is clear, I'll replace the freeze-time re-sampling patch with one that rejects these operations while preserved, and convert the selftest to a non-kexec case in liveupdate.c as you suggested.
> 
> I've also replied to Mike's review of the current patches separately and mentioned this direction.

Sounds good, thanks!

-- 
Pasha


