Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 501B7606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 14:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apY4eEwd
Received: by kanga.kvack.org (Postfix)
	id BB41F6B05B0; Thu, 24 Dec 2026 09:37:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B924D6B05B2; Thu, 24 Dec 2026 09:37:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AC8AE6B05B2; Thu, 24 Dec 2026 09:37:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 84E786B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 09:37:09 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B23301A0B81
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 14:37:07 +0000 (UTC)
X-FDA: 85579128894.15.8F8EEFA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 145C9100010
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 14:37:05 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=apY4eEwd;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798123026;
	b=cEQpLwPMy7u5gChwCwR+VOgfCTFpvEAsRhWwZfMlFVn73NS9HvjvFmg2A8vDRFIUzANKaj
	RZbTGvsSZZz5SuaCgYchGweWA1sx+bOPayowu9lTUGLrXwegB0xgvPe6wG5ZDanyTz2xAr
	5HvFGz+O3nkIruodzosmsnP+n0PZzBE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798123026;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0OS1YlR5M+QN6VvCanzybGHsTbn4WB7XQ9BPU3p31N0=;
	b=zf99tRbFMt/21zT0KcF/G+068DvbZTHCGva2lY11tlLiFu3IHG/opGyNMbs47uryiO4NB4
	1AH4HzNP+jUylssmEzcBZb7Of4FscAqYgE5mZGwqdi61QNX8eBEIzfL4u+Dr/a4u5XqPaJ
	C0z85MtKvFRDnJEYcgfapxu9achjg4o=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=apY4eEwd;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BF4D06021D;
	Thu, 24 Dec 2026 14:37:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C286D1F000D9;
	Thu, 24 Dec 2026 14:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798123024;
	bh=0OS1YlR5M+QN6VvCanzybGHsTbn4WB7XQ9BPU3p31N0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=apY4eEwdHIlv2cWCVvxI0vcI29VSm7q/XRVnsknl10EOyMt+y5NLN8mzZGqEv+zdq
	 AfryFv8F3WYad0ZK5hodl1Bs839F+4H2YaNDLSZo5DDulh35vDB+LEUCqEnuq2kOTa
	 U1As7Ma4F7DCRQym38dyhFeulUcav+h6bpiyb1b0CEDgbxYTCy6Ec6slcJjQAnKVzG
	 a+U/rmtAM/FWBsRj3imn5aboH5LMjr1bvFT3xQYMfHK5fRzkgzkOcc/QdFTze0JYIE
	 g6rLMci40hXybpxSTiQXmcgQ/QpTLHOncUhZxCujhpb2f1JyZQUOKEzzmX1SVQlk2p
	 DvaMIXs0ahftA==
Message-ID: <sashiko-outbox-287431@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] mm: zswap: check memory.zswap.max again after
 writeback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Yosry
 Ahmed" <yosry@kernel.org>, "Nhat Pham" <nphamcs@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Tejun
 Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Shuah
 Khan" <shuah@kernel.org>
Cc: linux-mm@kvack.org, "Shakeel Butt" <shakeel.butt@linux.dev>, "Joanne
 Koong" <joannelkoong@gmail.com>, =?utf-8?b?VG9tw6FzIFNlbmFydA==?= <ts@perfloop.ai>, "Hao
 Jia" <jiahao.kernel@gmail.com>, "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, pdaejun@gmail.com
In-Reply-To: <20261223-zswap-max-recheck-v1-1-4303ee403756@samsung.com>
References: <20261223-zswap-max-recheck-v1-0-4303ee403756@samsung.com>
 <20261223-zswap-max-recheck-v1-1-4303ee403756@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 14:37:03 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 145C9100010
X-Rspam-User:
X-Stat-Signature: niqsr5wb7jeo9nfbyfuozf1rxedc5ryw
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798123025-412116
X-HE-Meta: U2FsdGVkX18YZFquwrlQi9afVKCpaMWL2BC11nmzDDs2fPQD1MPE5z+BLEzBBxgoScyD1m/qnqfi7/USyoGhebfR+oAFXIXUt39say96jc+Y0qXXoA3faMlreQuTe+LCsm5wsgIwBn9h4TAxYJUtJbeqLJkH5zG8xbWrmFOgLtX8Qyajb6wGDre2d03kXiZq1T60BShPWEyIARo549gsAdcil+OeQQ0/LhEwJy2ZuvMz2/97ueJbYt5nxIK0tPIECaUQsXBYLn8WD8egHSnLwBSp6QZBDhzbgVkcZd6f4eHvpvBhNTN3woE73N8R/CWaLr1cvypug61iKIG4ye9DclBGL3N4RJdtLRTr8mOCvefKl0lkSkmv77YL7VbI9MyKtzikFalmdxrgwS07QB+0KfGhr5B9wxhKq3ydcGjmi78TUSuwHkr1syrJC+GdO8pdMVEu2f9dnRC1/cBf8TE2FKBLOBmHOA1MqDsj6c1Q3O4ZdpTyG530njZKjIEeXt950Imy3DMdbkII262/NzmY9jWzihY2b9+XG1pCAeQ1x4aXANPb+5zBFvlMcRkP+VsvqbSCQmsIeFZ6ySuFxMRcapaEGn8LBXV91OgIfmxcUmBfI793ohIdNqwf08MOSat5UD5ZI0kWp8Z5BGF+8CPI04jIrw8anmcgMBE0YdfYxmMKKsB5n79kYTyfmdaV4J16qTNWyF3pnohkLNwQ0RBe9zP0Kv5jOpMajHNNXOy3DtVfxJTDfvKE59yHwFXvvi7yy/F7i+xHdSrQ56sl4zHRUMJ/nrZ5zruQhQOAnLBh/upxFFZrI9aLho9AQ/qJnfQjtTUKjDZPAXSV31Bz5v7gIDHYffq3LRr0apy3xxHfEEXCIAtPwT7m0j4GTn9ZgI3gP4bmm+wB+4pQH9O2P/a0WQ2cqjPZfNA089RN6h5jeljUzfImvb85gEzI5h8ATuiDRPyfJpZMEm79IpnoivG
 nnCFiqWD
 LpfEhs7G9ffb24SeSkzvqkK7HwJVrhUL0XP7awjDI3/2ChxLctaFHndTrXqF3EnCmMhYQShaufacGKwva4GWXi7kGy2ZyXYFu0l7I258wxAwl/t/vt34MZLpFZD3gdBRnEU14uOFjvwLSpe/PiNr9qIsz5auUjAf7KEpt0GezJoiabvmVA7V7FUvDe8XyuVGsjSRKRsyQmhsb6WSSGswgpCF3Hw0LVqhzFb0sP0UQF6ggITI41f1M5HRUOLY0ufjOytYY9aT8tO99i3ay0VbVsAmtvftPIbiiD5jbqEQ55EL3jwzLVNd1lYM5uyYlbqH4KO7hXO9Zn3AOKcfc9fzTnehkDPqiYxycJEmbCBAkmId/NOzAWjYf5epMP6fcxJVlt7Dt4xrwkYORIj7b9HNGzr5FPXuaGmOWdiSQyw260czK/CUvJeKQPJLzJpqwHwNi5IpCGDPZu/7krZGwcp9jHbK/nBaCqXO3Zw+7a4mHTihllYkgTEPgqafOywD7BjXrLQchpN0DXqUudV0GOPZdnGr6Jsifx9GQDLx+6mkV6pX+q2vmD1okN+TZndey2I9MPs4wYj5ezTxyDiRSZF9iwMmBzuruzv4GUY6xQCWLtuP2+2/hTcOeVHXFTkccwYrTGxXe0XYA4QYUeaObD2CKLt2AuMvUEZ87zbzvsn7p55AjCsYCCtxV1MSIP0LMRrjLs19acH0TJ/awi2nRYCKwowOzcxBQ4tI5tVF4txnXfves0CrQFnetCP3imAZyhJdIo0fEOz1NugaAbg8iYELNjqNTSS3pd/J7bLmvrsyNSqiKyeLdmUbc73nelHGLA0eDnGk8MjWXLe1Ca/7RRIOqDkhLgw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: zswap_store() adds second forced rstat flush under global
  lock
--

commit 11ad6bd77f04757321fd4eaf3bcba17fc481aa33
Author: Daejun Park <daejun7.park@samsung.com>

mm: zswap: check memory.zswap.max again after writeback

This commit re-checks obj_cgroup_may_zswap() in zswap_store() after
shrink_memcg() succeeds, rejecting the store if the cgroup is still at
or above memory.zswap.max.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index cbaf928f869af..033f72840879c 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -1636,7 +1636,7 @@ bool zswap_store(struct folio *folio)
>  	objcg =3D get_obj_cgroup_from_folio(folio);
>  	if (objcg && !obj_cgroup_may_zswap(objcg)) {
>  		memcg =3D get_mem_cgroup_from_objcg(objcg);
> -		if (shrink_memcg(memcg)) {
> +		if (shrink_memcg(memcg) || !obj_cgroup_may_zswap(objcg)) {
>  			mem_cgroup_put(memcg);
>  			goto put_objcg;
>  		}

[Severity: Medium]
Does this second obj_cgroup_may_zswap() call amplify contention on
memory_cgrp_subsys.rstat_ss_lock on multi-CPU systems?

When a cgroup is at a finite non-zero memory.zswap.max and shrink_memcg()
writes back at least one entry, swap_writeout() -> zswap_store() now calls
obj_cgroup_may_zswap() twice per folio.  Each call walks non-root ancestors
and forces __mem_cgroup_flush_stats(memcg, true) -> css_rstat_flush().

css_rstat_flush() bypasses the threshold check and loops over all possible
CPUs, taking the global rstat_ss_lock with IRQs disabled.  Under multi-CPU
reclaim with large folios at the limit, this runs on roughly half of stores
and serializes against all memcg rstat flushers host-wide.

Since the first obj_cgroup_may_zswap() already flushed rstat right before
shrink_memcg(), could shrink_memcg() track the bytes it uncharged and
check them against the excess to avoid an unconditional second cross-CPU
flush?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-zswap-max-=
recheck-v1-0-4303ee403756@samsung.com?part=3D1

