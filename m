Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8393606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNgKyI/B
Received: by kanga.kvack.org (Postfix)
	id 6F6A36B0667; Wed,  2 Dec 2026 11:31:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6CF346B0669; Wed,  2 Dec 2026 11:31:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E4616B066A; Wed,  2 Dec 2026 11:31:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EDC106B0667
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:31:05 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 61B42C0412
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:31:05 +0000 (UTC)
X-FDA: 85499582490.15.786B505
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id B2B7640010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:31:03 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="HNgKyI/B";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796229063;
	b=kjfMrxCevi6nm6kiuCIJWLE6tdDx485IaxTUVKSmvAlS0vu4c+LxjzL1cnKPoVvH1TEYEn
	lw435RRa8/myeaUmXaf6nOefxA0lAdzA87i9j6t9wHnn1xREQGLrNzI7rFCj+h8MHrMXO5
	lvX09GBT/zcojcHh1b1ZFARpAUwrfTQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796229063;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6xDsFjfg+hZyrpRL0UsaRwBQOCOdfsVphVLDNiIdylY=;
	b=tO871UD/0oSpFzqNCiOJ3FxFlhG0klE3W33ofXCYe+LVJ60xq5Dz9ylIR6bCq9HX2FR5Ez
	h/u/yqN4y+5Y+PAaN/gUIOSYQJCixj/mJ0dBb5jYnvS1bD/3oTTee3EEO4o5odviHyfDMp
	o2U1jByJ3mniAgjhc6Bz2Jvj6c5CtY8=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="HNgKyI/B";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3433361884;
	Wed,  2 Dec 2026 16:31:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7196E1F0092A;
	Wed,  2 Dec 2026 16:31:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229062;
	bh=6xDsFjfg+hZyrpRL0UsaRwBQOCOdfsVphVLDNiIdylY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HNgKyI/B0nozPpqQltLDxpUXEf3RgrIctk/s2IfdouPOGRlFs6gvE8Xpu6RgZWIXr
	 bRu5VXrD3SEp8YUiIz3ttbB4l9x/Y0FPm3WxGGDWDjCW5qfWRwWz0auhwJ+4vrJoas
	 QMAHRBw3cQFe6Ca8+NU5riUcqV27ztnh3t4+sIQhGZ2bEY/EPwtZJGtA1u5HreKSS2
	 HV4aYLwSvpDjk8Zbap8mMaGpKNpzagecVnlirkUZ4eFMcX4X+PvBbEKiTLLrly8Rnk
	 quri6Wg/vuSSByxAY5ZUyoNasTk+hPqE6bC9jMkKR5YvItKSWu591gmNNm55S97OOC
	 G0TCgomS2oD+A==
Message-ID: <sashiko-outbox-246218@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/10] mm, oom: wait for rcu_call callbacks before
 retrying reclaim
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Hocko" <mhocko@kernel.org>, "David Hildenbrand" <david@kernel.org>
Cc: "David Rientjes" <rientjes@google.com>, "Ben Gardon" <bgardon@google.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, mhocko@suse.com, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
In-Reply-To: <20261202095450.296675-9-mhocko@kernel.org>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <20261202095450.296675-9-mhocko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:31:02 +0000
X-Stat-Signature: z5m11p3dtbrxehf4zcdor4nfoptgqrxm
X-Rspamd-Queue-Id: B2B7640010
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796229063-297339
X-HE-Meta: U2FsdGVkX19DtFqQICJTMUqgHfs6qkJtCVzBO6T/66DLRMm8VGapcwknAy1qx+0B/2jRG0eFBe6d+Z+OYaiLRYobO0wbNj+KJWnqKYI0r9msz1B0T2G3coHOUZpThA7ZDdSpHqbkkqb47pqHLnoYXYP5nL2Roi2Ngh0Gcr6pi3ebeTelZKsiqXzeJNNzmt9tuAlIhd0CQq36JwPXEi2Mya85xRa7G0HbADgqF0S0JxcJCTlc9kvuaQf9ViZ2ZbQNxetbtBl3gWtyXKzKLkkiqXpqCMmP07nkKy3aTYxhTNXFihbI8cCFfqyZmskNgFt9ZdQP/aeTtlq5hu5M3XDXIXBUCO/wPJ1X4shrVdEXZTk42P9emT/gqoxJhgR0fjeqHAUVl13+udk4++exs0zew8zal7W7UieXjJPFGjzzi5VQuZFtoNvtqqnjTitrO+qqEslb4d2pvXcLkuQpy/J5fvAJB+qTSJ9tGIOWzB6xt7PIHmQtMZ4+txYj53c63ei+oI+ddVxknCwupPBqkfHZT5Eu7rleRJZ+gj15+5CpRpUpZiqG8xvTUxZcacDJFygxeqN0IC4FrPllRw5SChJqxslAwSWpr+K7ZG6aIkKFu/QMyMpQgZol6ZCvn053wzgzbC+x+zfO2pyPvMVe9L4Ns21ElKLifFy7kuZgUFT2T04gIiWikMuXN8xu6UvoCMbOYaBiQ5/sEyiokZOyck0muo/A+ZWBc/TvFgi/B0oQUI7DWKBj5ob6nP5bM0yba0O2CIrA0r4aobTgjogScj/p02j6OuOQvKHCgyci5M3k6SX234K9tMUfxSh/vKkYEUVhJkGqy6CP68BPdzIT3LmtVSdUXJ+/kiRK8ZBEHR2MmERPHM5NnBhjxBORHD751/jTjmag2CpAfunT85MOutZeQhwjBxP+ovwX1qqOMvJb/oqKzS8ZbymFxYt+aymdQZCpSu59HqDoYoeP8ox/t/s
 EmgOsqg0
 eaUp3Lb5kfIL/fOL2fdauUG7TBU1eqMFBfCyDqQZaW/C38T7OPN+wlcK3ylxes96/lqehIVfWw81F+dHkAKbWfMLhD7XAlZl9OTo8NDoI5WrYGO6t2JJIPt++X5tkG+4Am+cqgBlyOGmaxHXUvq91HQRf3Mdn39VGDg4n8SlODCS5ZNfk4qJwYxhhd077gQvTNvEsaCg0SLPTB37zhsR5Dywn5UVDqX/XUS7w8McjpG+WmJTAUKmxmUHdCCLErgwvi+0Dj8mrAHXQqTmHpaLV5W5taU2r//KVC2EHXETNg5zzvLtR6q3RQ1xX9Rk3tFWgYA/MrfTNwxA+RW6tETZKxJJRO7QqiY/cH1XvYFOcTyi8k5KQ1pIWr1mruULCkA1NcbFFLLvgU43cosjpSnECx+d6ci5uR77sSeb9cUlo6S/YyKjre2JdGLnhE1DFFsqRND/EQa+Kok6ibBl0Jj/UUzjfz2dVLR2AA74Km5Na1bco7DD1SQpTWTXeZa4e+foAQrTD+6zOjy7EuJRIQIddSjOsG01Wz1beLo5Vl28gsp3KFrfO67Hd+Z5oLRJ6KyV+rJ68jm9GD7IauEBETY4Ah6DHe4tpYLmGhN1oIU8F0b6+2QdR5fM+WoElaS/FJB5HrYcOZZj3Ri+5NgkXeJhwjB5MB+XLTmE6qLlqCoUMjihrrryoPgqknPhLTSmQjKH2iWvfY74Hle1NbFCjSBKMVli+LbF8W9zEim/xyclT/NXRsWeMAO80hG8gwpCs90qls7uAtmXIBXoVER/eJw9kZ/ajCfdaciFfMDRMgt5gTisAAdsuRx36LykD2EDqihqDuXURVH3v6eIZXnd8mPlSGgFi3M8uo/0nEc1WnPWZWO1pFhH7g1KInE9q0/xllf15+EqFkQK0lc8kSiR1k3m26N/vKLewlukhpbrV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm: rcu_barrier() in should_reclaim_retry() runs after zone
  watermark check
- [High] mm: should_reclaim_retry() calls rcu_barrier() even when
  reclaim progresses
--

commit 80d44083709f0dc6896c3ee8f1c5829f534bd7fa
Author: Michal Hocko <mhocko@suse.com>

mm, oom: wait for rcu_call callbacks before retrying reclaim

This commit adds an rcu_barrier() call in should_reclaim_retry() to wait
for in-flight RCU callbacks to free memory before retrying reclaim.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa1ed599c7c6b..c4dc421e7edf1 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -4713,6 +4713,9 @@ should_reclaim_retry(gfp_t gfp_mask, unsigned order,
>  		schedule_timeout_uninterruptible(1);
>  	else
>  		cond_resched();
> +
> +	/* Wait for any potential call_rcu memory freers */
> +	rcu_barrier();
>  out:
>  	/* Before OOM, exhaust highatomic_reserve */
>  	if (!ret)

[Severity: High]
Does running rcu_barrier() after the zone watermark loop cause
should_reclaim_retry() to return false without re-checking the memory just
freed by the RCU callbacks?

Pages waiting on call_rcu() are not counted in zone_reclaimable_pages() or
NR_FREE_PAGES until their callbacks run.  When remaining LRU and free
pages are below min_wmark, the loop leaves ret as false before
rcu_barrier() drains the pending callbacks, so should_reclaim_retry()
still returns false and __alloc_pages_slowpath() proceeds straight to
__alloc_pages_may_oom() instead of retrying the allocation.

[Severity: High]
Should rcu_barrier() be skipped when direct reclaim made progress
(did_some_progress is true and *no_progress_loops is reset to 0), similar
to how commit "memcg, oom: wait for rcu_call callbacks before retrying
reclaim" only calls rcu_barrier() in try_charge_memcg() when nr_reclaimed
is zero?

Calling rcu_barrier() unconditionally on every should_reclaim_retry() pass
serializes all multi-pass direct-reclaim threads on
rcu_state.barrier_mutex, sends cross-CPU IPIs, and waits for a full RCU
grace period even while normal reclaim is actively freeing pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202095450.2966=
75-1-mhocko@kernel.org?part=3D8

