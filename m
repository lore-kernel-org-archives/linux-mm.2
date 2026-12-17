Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4D66606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 22:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLGLKBZk
Received: by kanga.kvack.org (Postfix)
	id 9A1146B05D9; Thu, 17 Dec 2026 17:18:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9774A6B05DD; Thu, 17 Dec 2026 17:18:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B40D6B05E8; Thu, 17 Dec 2026 17:18:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5CABB6B05D9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:18:40 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D96BE4046A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:18:39 +0000 (UTC)
X-FDA: 85554890358.17.2B62DBE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 313D5A0017
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:18:38 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lLGLKBZk;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797545918;
	b=qtEY1B/5S/JbIW4b5eZkUjtmUYKMdtpAOKJZHaKiu6nqteSONV42P4NmZLJkPNL7PB4ilx
	Ux59JwrkB4Wh2lQSaVr9Kon8yz9xj4Gueb9IqJ4BtwSLfRy7V1bK1i7oookz0JOEFxZwkQ
	uaRcpf33gtkkwTfVI7WwMM4a0Qk2W8U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797545918;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2RQkEUByZqUD5FB8nfEj2pYTqCI6GvKMQ1Cva4BZHE8=;
	b=tCE8VPjo5/8zPkzDCXjsoYdpE7OAzL5kxbbem2MELF4RUv3MohNr7LUfpQhiYtCYI7kcf6
	swedj4ofnYEiZnTtw82/p0wL176HIK6XMTjZQWBSS/cF8PVBPqKHTdMULQzUP0zSXrPQ5I
	Wd4Y2696rDtbAwoucxKP5mYhJoMua0E=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lLGLKBZk;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2440F60CFB;
	Thu, 17 Dec 2026 22:18:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE5641F000D9;
	Thu, 17 Dec 2026 22:18:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797545916;
	bh=2RQkEUByZqUD5FB8nfEj2pYTqCI6GvKMQ1Cva4BZHE8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lLGLKBZktpt/ZeMnNAoG+ancaDUjHUo9zoCAm7fYVU/Tki8W+hrPIz/tFCswWlXru
	 IPMDdaVN1W3wgeSkMT7pSo0goD96onUAgdPKr8WbHShOmdx77qpACMt9B8FvTHqTj+
	 9EE+vmwxCbVrVj75dCcZZ3ItGXsgv0qa/uY2QqBvpvs4aWDc42jY+G5JXO7BfeWurv
	 wjFMDmSrDFon7KmAzI7dPCZt0z/eDwE/AhN7orC1WQnAXziKu1aJ56H32Rh/bnAujF
	 lXNRSp+xVICtslqQUzFZURo5W9f9YpzKUh64HNnXi96+41CZdDfvy6oUGr4GffI5Yi
	 qn3rF+ZkAcl4g==
Message-ID: <sashiko-outbox-276318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Andrew Morton" <akpm@linux-foundation.org>,
 =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Johannes Weiner" <hannes@cmpxchg.org>
Cc: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>,
 =?utf-8?b?Vmxhc3RpbWlsIEJhYmthIChTVVNFKQ==?= <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Barry Song" <baohua@kernel.org>, "Qi
 Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Michal Hocko" <mhocko@kernel.org>, linux-mm@kvack.org, "David
 Stevens" <stevensd@google.com>, "Ridong Chen" <ridong.chen@linux.dev>, "Thomas
 Andersson" <thomas.andersson@gmail.com>, "Yuanchu Xie" <yuanchu@google.com>, kernel-team@meta.com
In-Reply-To: <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
 <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 22:18:35 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 313D5A0017
X-Rspamd-Server: rspam03
X-Stat-Signature: xoruqdknpn9qi95spp1s1rh8spp7ajjg
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797545918-863316
X-HE-Meta: U2FsdGVkX193bQuwSI4o7VOgEPYuBw49VGPmJlYDtT6BqCuQEU721Jcr3VnMGr/rNREBwlAR6fsuDbmc2N5mrXD2/NcS7h2/jufghbjgmgV8rJk8DSQyhq3rS+gDnxudnhDWbIeX/zz9UOgNQxiztsD+1tOZpVXhWzSjun/BfcDtALozfkAASxyPoCbk2Eo4+c45lqCGj7o7alOa4pr0me1ibztCWZgO3wTmrTNl0SByg7kVfYyCL9+TfTd0UQioU0Xv8I6Lij2gnxKB7YbJqLeNrNC5Q12s0AZmGCsRdKq3Iw3KdvB9uDlL5wUxKDCcp2H4FYpSZUS8JvurzCVdyXderURRgd2CX3wBo28iwRRJVODhFokN8wnG+EMkNR6Qzr0jgMXeLDimStWeBrhqdWSppXSFpO0phwn6XLUWSJFp2NKus0VULTntv/5f/5+qOOnkcYWYzS7HOxgC4KlgrGzj2zsqsUxUUQnDI9/OsTlpivlxDnm/Zh3C9rX05PgH10WIx0J4I0Hn7sQhzQrybTjiiocRnb8gXszF+8KWPYmka02b3hydViTW3SrryBZohTVRK+thZnpYot0i3J3iyTlwTyA5dBWWC/jbiDBC3urSk7kP9KyXrWsuDBuCz5I9uTvCZpz9kkGw3OO74+Qn045z0V7LM3joKinzcLrR30dvRicJsPulbnH1g2c7JDZUzIGqSSYMOduzv3GycYTENpyZaLfU2SlAYVVEd/bReG7L1eEjc0Iqbz9eFcqF1kcNOkDlVreU9UQ2KZrO8KKc4TQLXyWbHE3KfAPZcRJ44l2l/xeI/xZ7EV0mv5tKUBo4MnWPNa3sXjH2hZktJHI67WNVjJdjby7Yk43uzEpI/hSOJ1eCLb9U5C6Nmo8El/eLuSbgp7xh29EFfIX46ABD9xmaPxZYp/BWbwrvr1sXYkL2piZUiBX+NBGpIPy/i2/mESRpeThSRjHp+DhsmTL
 N+sGc7hg
 rh3dhBbthIuxhN0c1AG8ChIhhjoVNmN/a/3bmRJ07yuKIRv0z8lAxgUx/goajRrdu2ZxM0H/0YPG52gikC7Ih88xW5sNEFK93Zli0c/cAeZfKuIpsyedly3I64Yy2C3bU7B53Grl2pKsddenELzfOvKEJBYuoYO/d0OoCMhAnIv3bvteUXC/l22aC/M03PD5sITPyJ/4rVi9rrWt3bovjcSdVWQpKWWNzepUxRVNGf0B0InNOzb+r/ZNlDFCWholW5LrSLNdQgnAXez+0LCdGMsNepq+go3htP9si4IB1NeZaG3AIWBSgh6d7kbdockYdsQQjxUHh36v+eZXd3D6NPuxdn1RG1IedTU32/W2ngZ8sP5bX0fy8u700HlM9XMrtx4kJ2LSvTaybuoF4mo76cL6WlA8yW+eXQtg6oUknoqsibiVdmCyegd7+i4a/dAol0jXYs+0BZpoR2LoxfnlFgd7FfsxY7kUiFjAZSM/dyuv4Kv2I2qwvicltbBhRS0KDGEmmxHWK/w4Zwa0Xa3dmmHx4OiXmMSxxAzw5pMnPVyPEw4CHsAluNcc9WARvdDUcrAnJn6B6Wfq0D0MwV7s3iEiwovQIleJPOiB11uiIN9NVjrHGeJmkwW1WD/O0l99s7tOhrB0KU0ZE4+Z80C+s2xTP8I8ksXubAbjLrPaFm//uGOxIXvVjnHkkP3xZZZECH2ocBOdB5+Dve2tFaqNVmfhWj0SM7qGix4OVQ1bZGTS04edaCXNu5uEhTiGhvUvas3q81MbofB0AW0kLkjjqScX8vG1jdvlg5JQpENwDunwownP7ajLVVjRL624JR6SUONBJV9Wl5a+nNUJ+MDTgf0aK45sFuZdpyZsLgEPi8X5piI4XyloNizO0u4tmxvf4DALPptczx+OgWBNKD+0rJnBu/BtO+nrYqwc3Hmmedk5e2OfQ6uS6Wmio0ayTVPY0/f2T
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm/mglru: shrink_all() omits should_abort_scan() and
  mem_cgroup_iter_break()
- [Medium] mm: shrink_all() omits RCU-tasks quiescent states via
  cond_resched()
- [Medium] mm: shrink_all() triggers O(N*D) ancestor protection writes
  via shrink_one()
--

commit a93b6d29e3d0e5b5ea6ae742b458d606e589b43f
Author: Chris Down <chris@chrisdown.name>

mm/mglru: actually full walk on memcg_full_walk

This commit adds shrink_all() to walk all memcgs via mem_cgroup_iter() and
calls it from lru_gen_shrink_node() when sc->memcg_full_walk is set.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index ca2b39ccb1f35..5bf826741bde8 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -5698,6 +5698,18 @@ static void shrink_many(struct pglist_data *pgdat,=
 struct scan_control *sc)
>  		goto restart;
>  }
> =20
> +static void shrink_all(struct pglist_data *pgdat, struct scan_control *s=
c)
> +{
> +	struct mem_cgroup *memcg;
> +
> +	memcg =3D mem_cgroup_iter(NULL, NULL, NULL);
> +	do {
> +		cond_resched();

[Severity: Medium]
Should this be cond_resched_tasks_rcu_qs() to match shrink_many()?

On CONFIG_PREEMPTION kernels, cond_resched() is a no-op and does not report
an RCU-tasks quiescent state.  Walking a large cgroup hierarchy full of emp=
ty
or protected memcgs where shrink_one() returns without sleeping can stall
synchronize_rcu_tasks() callers and trigger rcu_tasks stall warnings.

> +
> +		shrink_one(mem_cgroup_lruvec(memcg, pgdat), sc);

[Severity: Medium]
Can calling shrink_one() directly here cause O(N * D) protection
recalculations and ancestor cacheline contention?

Because shrink_all() runs in direct reclaim (!current_is_kswapd()),
shrink_one() calls mem_cgroup_calculate_protection_path() on every visited
memcg even though mem_cgroup_iter() already walks the hierarchy top-down.
Each call rewrites emin and elow on every ancestor page_counter, bouncing
the cacheline shared with min_usage, low_usage, and watermarks against
concurrent page charges.

Computing protection once per memcg with mem_cgroup_calculate_protection()
during the top-down walk, as shrink_node_memcgs() does, would avoid the
redundant ancestor walks and writes.

> +	} while ((memcg =3D mem_cgroup_iter(NULL, memcg, NULL)));
> +}

[Severity: Medium]
Does this loop need to check should_abort_scan(lruvec, sc) and stop early?

Unlike shrink_many(), shrink_all() visits every remaining memcg even after
sc->nr_reclaimed satisfies the reclaim target or a signal arrives during
root proactive reclaim.  Because try_to_shrink_lruvec() evicts a batch
before checking should_abort_scan() and shrink_one() calls shrink_slab()
unconditionally, this over-reclaims across the rest of the hierarchy and
delays signal handling on root memory.reclaim.

Breaking out on should_abort_scan(lruvec, sc) with
mem_cgroup_iter_break(NULL, memcg) would stop the walk and drop the
iterator's css reference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797540904.gi=
t.chris@chrisdown.name?part=3D1

