Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E787606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 08:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMCtWZm8
Received: by kanga.kvack.org (Postfix)
	id 58A006B05B0; Thu, 24 Dec 2026 03:54:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4EB676B05B2; Thu, 24 Dec 2026 03:54:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 38C816B05B3; Thu, 24 Dec 2026 03:54:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 159196B05B0
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 03:54:53 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7AE91140A90
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:54:52 +0000 (UTC)
X-FDA: 85578266424.27.DDE912E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id E487480009
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:54:50 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TMCtWZm8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798102491;
	b=cdfzx4avqVrdCLALTVlXJ0/nFz9Aom6uEqDfKYWRj0sY2oH6wzv4XWN1pe/66nNvPgIqVP
	dMmyYTyYZxi7DtbTUSYAcrbTxwNGZtuLg4ddO8Lz6LCVjxtXFn7m3FKfvcuUw1zTathNzC
	0PfGu0aczJ85sho2DuVIHovtaf/MohE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798102491;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UetjTny4ooorc6pxx41XNthoQYzsdaUtyn/EqzW+HZ4=;
	b=gN0z4eS8QzsaeedtB/J/y3ZHLMz40wkbOrFPRRlX8lDrvecdJCsYlYiqUT1HfkeNW/MZMI
	GGt1MkgUoymbUhvKbD9pkz41B6kowi+K7O1rv8tbrDf5R4ipcOjhdjT2ydPD4r3ExkuaRL
	4k4QTUmgHLftPldA2ladx/0z9Nuo7LU=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TMCtWZm8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 262DD429DA;
	Thu, 24 Dec 2026 08:54:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88F7F1F000D9;
	Thu, 24 Dec 2026 08:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798102490;
	bh=UetjTny4ooorc6pxx41XNthoQYzsdaUtyn/EqzW+HZ4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TMCtWZm8UN5phZUyoPZNdsxXeiCzjxi9dVxR3/DWpF/9iiCg13aAIrBWMcicXHmHX
	 kHKq0wrbcp7IkgZ97wIvSLNPqCFjQXVbH9J2KaaGhHPyCKScFLMU6jQ/63D68S6xwZ
	 TG0LOhimvJkVVSsERHQx4hzLUvYZjqanPMSigMBQhJSc3LsSwmTcuR20JVJsfjTQkB
	 rUlKIVoirGywCzYe7Ko2NeYN4j7juSW69VdAXpxBJsu6J8sNcqZqAY6DrvUE/mPgBt
	 3jEoKGznsX4GOiLRYhZfTXCG7O2xW5RrJtb5MNbUImH/T8E1cmvllCWfVsfwPeqyjh
	 vqSknFJTOyI/w==
Message-ID: <sashiko-outbox-287086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH -next 2/2] mm: move multi-gen LRU implementation to
 mm/lru_gen.c
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jinjie Ruan" <ruanjinjie@huawei.com>, akpm@linux-foundation.org, hannes@cmpxchg.org, mhocko@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, kasong@tencent.com, baohua@kernel.org, axelrasmussen@google.com, baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, linux-mm@kvack.org
In-Reply-To: <20261223085442.2106710-3-ruanjinjie@huawei.com>
References: <20261223085442.2106710-1-ruanjinjie@huawei.com>
 <20261223085442.2106710-3-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 08:54:49 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E487480009
X-Stat-Signature: f1kmz6yekq33zeow44xfqx4ffth4fyag
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798102490-827240
X-HE-Meta: U2FsdGVkX1+A3CPAcIF01kFBVv8GdsAI8NSbTRYegrMJSdiVnbXGOC5xT4HS8t/KtM9apSFK6PAfDjuWlN1KaenFECnRhiVgRk9OkNUX4lOmrBIfTbiNRLn/u7fU7mvTao+b3Hmpa+/hsxeec1qtSz9J5vySQSNenW/le49vCUEi3rb5NzXuWAfSYxeJ2ioEnvlPBtY/VwMTmUULPgkXBmdFQFlKIGlD4PJT2f0OpawSufaEkwcoWehMvXPgwqD5y1RakDaQpnNwC0acM4AJQuUyXw8/EWTbfv3gBDChP80M57oyDtXZu1vjfjNheC8HmJpdEOJH192ZCg36kqToUFW8/BBwIyCUG+snd97tWVbkmo9GefeLesgpGLSEgzTm6pEqs2J9jsYNeZrf17+4pBPtDzhyQWiWkAJO9m5yaOwBlEKc2eizV4PbhzdrpFY7OaW3bpz5m89cmqMKPsR2iAjW947DLbjmOyiyBw6WfMp5JO+yXcIRhyYBzLhrhHF0rFu0Q12Kvy3dNPdwVQohTvSLfwNJVjTXhLiUkYcWQQ0ykdJffdfgMhg7Q+QkJVyaaMHZJRAqxw0XXpaeUe1HD92qcQtnxbxAhlWcmjRM2bU1in91zSX7Y7Bwr2KtMlCvRlMaVPgbkyXulC5Oc6oEXQoRNQ7DURUwWt6/Fm8calVR0qyhkZOpd6bgfbZic3V5iPlRx4SLvaP1UahtOb4yvSgHrnZEvRO0bHYRObfUBZD7yX4qNd8iArzA2lRxzkkFMzfKO4aG3asxkNJxa3cMBB2opEmbO9waXNan3siQSK8X9jMiWZKadJIpbS3au2EuVtYPLmhhenN37y9pQY3Pa1TjqsdPZuGYNImwbITqaUG+3zE/SyzwdqNXjtovSdxkGNtsOnPx31WxPvNN7Dt6FLY5nDofq6EG9Hp8EA/uFOKjkNVSZtTRmtNekWSr0IwAFttM+tRkbp10kdj2JvY
 5Jhqi228
 Jgy3Azvpaxib4iudiiZqrqnljJoBxbYcqkioQpHZfhlEuYwUq6Xv3sEunljO/tzO2Cp411sYU2vAu/yzqvnSs7WS+ykzUdFYtZYwzURt2nNpR5J/SgfrG97zP+h6klZPDWhE1n/d1lsCyAWo0s1oAJ++9JiFuww4/6WbkQQ6We4YHJYGJWkH/2UJ7X0K24nYvtN3zZ2dkMYbwtl8XoZhCaqWki06ngkP40uHUfageDHWqN+1Mv9HBcsMTYNYp10c4Iv/DLvxUAmTx7m11nqwgDdce33ZfMQb2mnjyG2vb3mJZqkZl7wVRhYKTuAgGdgHM0EMl/ssfpWI+ANQgfknryMloF+qXwBISgBmujzui35a8Px8nD5vIg1z2mUOC/BhpHl55VIRQEI8bLYn4hN93szYLIv9xEyK79wrLTDRFO50TK3SDjbcQn6QbT648Yite0sp8pzEucVVIkaGvy9mwvK7CDWDYhQiCyrT2NmujW17rVxSosuNevmusPx3Z32VGcVAltu35TX7FXCqfYhWPU3G5/qj7rTSImdAvbfc37hli8S63mh60mCeKW1wOh0aV1vZ9MdQpNHgmnsa+rIZkFrliyYKDA983rjKNWmFwknywSAETFsj8xyUvZz8X3yDGbJaThL8LqZl+7A3JgjrdNpVoCfd2PVHktxoQJBUOzRK2bQoJGEvsSujVWd6RKsYUi3Dnbw+iSC/XRiX+IdhCVT5ndHGCVPDO4n3fQ7p4WjDDAupSDBXOlbWYyvyuggVNf5sieji5oqhqJ6/rjD2PDJWyGHPVMCDDRq1Ixc5UspLgIg2LyB5BAfPzR6aitzG38wyV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm: missing mm/lru_gen.c entries in MAINTAINERS for MGLRU and
  RECLAIM
- [Low] mm: missing mm/lru_gen.c kernel-doc directive in mm-api.rst
--

commit 6ad016dfb030503cfe7080a832c06ee6b72fec53
Author: Jinjie Ruan <ruanjinjie@huawei.com>

mm: move multi-gen LRU implementation to mm/lru_gen.c

This commit moves the multi-gen LRU implementation and referenced-count
feedback helpers from mm/vmscan.c into a new mm/lru_gen.c file built
under CONFIG_LRU_GEN.

> diff --git a/mm/Makefile b/mm/Makefile
> index 149195570b590..1745822021857 100644
> --- a/mm/Makefile
> +++ b/mm/Makefile
> @@ -102,6 +102,7 @@ obj-$(CONFIG_MIGRATION) +=3D migrate.o
>  obj-$(CONFIG_NUMA) +=3D memory-tiers.o
>  obj-$(CONFIG_DEVICE_MIGRATION) +=3D migrate_device.o
>  obj-$(CONFIG_TRANSPARENT_HUGEPAGE) +=3D huge_memory.o khugepaged.o
> +obj-$(CONFIG_LRU_GEN) +=3D lru_gen.o
>  obj-$(CONFIG_PAGE_COUNTER) +=3D page_counter.o
>  obj-$(CONFIG_LIVEUPDATE_MEMFD) +=3D memfd_luo.o
>  obj-$(CONFIG_MEMCG_V1) +=3D memcontrol-v1.o

[Severity: Low]
Should mm/lru_gen.c be added to MAINTAINERS under the "MEMORY MANAGEMENT -
MGLRU (MULTI-GEN LRU)" and "MEMORY MANAGEMENT - RECLAIM" sections?

Without an explicit entry in those sections, scripts/get_maintainer.pl
will fall back to the generic mm/ entry instead of routing patches for
mm/lru_gen.c to the MGLRU and reclaim maintainers.

> diff --git a/mm/lru_gen.c b/mm/lru_gen.c
> new file mode 100644
> index 0000000000000..47397c7536b48
> --- /dev/null
> +++ b/mm/lru_gen.c
> @@ -0,0 +1,3818 @@

[ ... ]

> +/**
> + * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote i=
t.
> + * @folio: The folio being accessed.
> + * @flags: The type of ref: FD access, or mapped access optionally with
> + * executable access.

[Severity: Low]
Does Documentation/core-api/mm-api.rst need a kernel-doc directive for
mm/lru_gen.c?

mm-api.rst currently extracts kernel-doc comments from mm/vmscan.c, so
moving folio_inc_lru_refs(), folio_reset_lru_refs(),
folio_inc_lru_refs_walk(), and folio_inc_lru_refs_isolated() here drops
them from the generated MM API documentation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223085442.2106=
710-1-ruanjinjie@huawei.com?part=3D2

