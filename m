Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31458606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 09:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSD9PCsG
Received: by kanga.kvack.org (Postfix)
	id 28E8B6B00EF; Thu, 24 Dec 2026 04:03:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 23F5A6B05B0; Thu, 24 Dec 2026 04:03:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 156316B05B2; Thu, 24 Dec 2026 04:03:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9619F6B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 04:03:34 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 07FEC160AF2
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 09:03:34 +0000 (UTC)
X-FDA: 85578288348.01.827B234
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 51BE2A0010
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 09:03:32 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lSD9PCsG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798103012;
	b=RqgEOonsuTU7tx+/fKqjTUrDUwoZ+CHlQu0tPsZjS8o2AceuzJNdd8Cy9JS+EOt1mxKBko
	EVjuDXCFV2jmVDMpTNr1IRedWWZtzorNWZ9v9hpOmrRHX2j/1EKmnSpxt/cwYmg5KljUCh
	+QzHsWNxq6CqJF+MzjP36J2gW+I/hi4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798103012;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aNelm78FejdfYdGN4FDB9ABr6UP/nXCX/aMjAS59tFY=;
	b=lG0rX5XzjVB/MZP2VkhfXLbdI+Fu6azO84mcicTCwQsY/cJO9Vr1Q9I33+S6r24hNorOt7
	GBx4k3DnZWqUICUo8TbeITVpd5Y3GPHB/g6CQCZ8GB01PLReQ0aOSk8Dz39E4GlY9UwPhm
	mZ7JGgav4+nRxvnxrqoDdDtq31xxw9g=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lSD9PCsG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 03B3260F60;
	Thu, 24 Dec 2026 09:03:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 329A81F000D9;
	Thu, 24 Dec 2026 09:03:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798103010;
	bh=aNelm78FejdfYdGN4FDB9ABr6UP/nXCX/aMjAS59tFY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lSD9PCsG0GSskx6bEcEY3UMgVxTkDsG++iDNabAYT7hp/5936bpQS8uZUbenmOE2s
	 Mo0CXrH6ddZ1PR1pTjOFJ7go1Pfd5Yy44odr6GCEL566f/kFTTv5w3hXYoaMaycky2
	 pGc5Hdo13g8pg/cDAMIIBb7ULvp58FPUl8gQ0jW3d/F2IyH85cW+ReGHL7ACHlJ+KD
	 U1XfXlMv4lHo66Pt08CEsui+Pc2b45tEJJKj7/hCm03+HtkRBqlIFgILJbUk8gRNcf
	 RwNQZNGo7RgeHNDxHVbY1TY7HeZPWLft6tZKJilaSIhyLQoaG3YpiA+YSkpH+Tlo1m
	 2sjjVxL4NVUIw==
Message-ID: <sashiko-outbox-287097@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH -next] mm: name the recurring memcg reclaim decision
 helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jinjie Ruan" <ruanjinjie@huawei.com>, akpm@linux-foundation.org, kasong@tencent.com, baohua@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, axelrasmussen@google.com, baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, hannes@cmpxchg.org, mhocko@kernel.org, linux-mm@kvack.org
In-Reply-To: <20261223090325.2137720-1-ruanjinjie@huawei.com>
References: <20261223090325.2137720-1-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:03:29 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 51BE2A0010
X-Stat-Signature: cskyebqoa8zr59taz95mds65gh34pfu3
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798103012-304936
X-HE-Meta: U2FsdGVkX18BsIJFHVfUBJ6iPM0OlPqj+qfz2QiKy97FXjXuNfLcTkSIQPGj1mSDv1bRc8Q9oE9F/iuUua6I1dWe2OmNCgQ6e+Up+q52qeKRQ6NQPEj1AiG7h8KF5Je4vmJnTEKNckdMjRjvTap+6OyMElIetEKRjrnzAahMU49vXTOOwuz2OxO6AtKUcfhK5PExsHWN4O06HsHMo0zVHJViI0zwYIZlacKXqkfoMrt4SR4vER3Yo/gO60H9//qm2KGiKBAt80L8ysqILN20vpxNrXAVD8OIOzDCSuZx09+fdO72LcrLz70PAiuN5JTLYE+jyIa8foGG1cnIaRTW4S3Sdq2EuHM9MB61FNHIW9uY5BS6gNYs5jzykPhJDIoARZxwhu8cESLJywWpGR0fWjJrR+p1r18gC4d2Nw7EDzg3h5tfoE+PCaKrf+f97l5RdaMbXOsmM86zX3zWY9PfhDAu5pdA1931IYfu+m40yUH9NrWdbxFaNovt5rJVjeTiQKR95u6wdVHQmmVzxHeDEPFxuoZb/i2l1Q3KmeW1MQ/BK6ebgSvY0RE/BgMTLIvAaYNtVYyGojwwLXCWI8/8RVxCWy2usle0sdB563yx3Se9zDxEM3PPa6fawOXBCgtNlqCzaAcgnQG1tJQSmhZV2eU37XXJO43rDjDBRKVAuXIFRSLnjprnB1QvrRM1sAfDgCqDn3RGylTnAUQDZIKu40EUYLSNV9TIqp/I08R7opM7u6LTLoRV7uQjA/mL4x2Dh7st3np5mMbVNtQb4aHqTPdkgK/mWm4f+EE2DguTo6x1bCUnzI7PRucgNt7Dn9GOAOav9cJef0UHYMIxGLnK/sS4KTHpBJ+tEx/KS4wcdL5EOkPhmU430SXKEf6aiSsMWVRPrvYVF7eg/hz/yXqdneEgmhgqSTflfagY9bdM3og+g2r26H4eIDQ0kbaf84FLpnn2iiazRgbaOUdob5G
 3k29cy0m
 ScCGZe0PKQuZQshwo69S1ZkVg+BjFTq6+JAHr3txzeeD5JuUT/RhjUskJ3d4oOSrw7oiWwpg79J7PjzltFkkdXQdPa2Kbu7mT/j7jg2giv/tvtNv2xg5dYL0p5NmHdMOwe+Ou4xjWDK08AVc6wxCxedgic7zS7e1dELE6PjPYDh+SDSC2wnIO86Nacom+WKty9cjgeWjEFnu/49iGrd2s7k6oaZhyO3nwLAROvpo/66x487VmH+8Kz9yfojC0ypfYgtnE1AnbVC1zYLFXuupn0wiz/LW46/Uee6wlS8VMU6+tCz1uXIvdvezktWhEPDqF7L/jkBclD1eUmCZpPAAAreFAGw//mvPgdMjW5LT37uyf420ng7WP3mIrlfkbc6yUayuE2+da/QlOSY7avLpYWZjDCeOO24zJWUrI9hXz+xfN0/79P119INMvG2lm7nP/TpPCwM2lPkHYE6KaVSH50knNVFN8toK9Pl3271+8r155LJdTBsnwLwUNm2r4IVbK6d+5tOi3KrSebg6dsyJCw3uRCDm/ITPLLs2/upJ8gNsj1WQgz1NVvCe6wyWlGcwRx1F487EnXYS4XRm9NxYqcpwGumyucl++dZQFZK+4o8DrkDXNW1E5ivjEjsdsLy5YzHB7J/5hhTHEK27Lds32LOBmhGDLsQ6/6Long4H6ZVSGC5fZSpWxOxRO++D5ONgytF/laAJhqa4l5t9NTaogM7hyA43WRJKs5XAAdi4kUZQOOcIgx+OIfqoXQpkj2PwdMK6IenB4fEzEs6SBiTDp9RMEdEuqArsQLrCHD8hDwgl9lT4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: unnecessary mm/vmscan.h wrappers with redundant args and
  repeated lookups
--

commit b34b75347705dba6833bf71b13a30642635cfc0f
Author: Jinjie Ruan <ruanjinjie@huawei.com>

mm: name the recurring memcg reclaim decision helpers

This commit extracts three memcg-versus-global helper functions
(reclaim_lruvec_page_state(), reclaim_nr_swap_pages(), and
lruvec_zone_lru_size()) into mm/vmscan.h and converts callers in
mm/vmscan.c to use them.

> diff --git a/mm/vmscan.h b/mm/vmscan.h
> index 6551f0a6691a2..8801cc7c617b7 100644
> --- a/mm/vmscan.h
> +++ b/mm/vmscan.h

[ ... ]

> @@ -116,6 +117,34 @@ struct scan_control {
>  	struct reclaim_state reclaim_state;
>  };
> =20
> +/*
> + * Named helpers for the recurring "is this a memcg reclaim or a global =
one"
> + * decisions, so callers do not have to open-code the mem_cgroup_disable=
d()
> + * and !memcg branches.
> + */
> +static inline unsigned long reclaim_lruvec_page_state(const struct mem_c=
group *memcg,
> +		struct pglist_data *pgdat, enum node_stat_item item)
> +{
> +	if (memcg)
> +		return lruvec_page_state(mem_cgroup_lruvec(memcg, pgdat), item);
> +	return node_page_state(pgdat, item);
> +}
> +
> +static inline long reclaim_nr_swap_pages(const struct mem_cgroup *memcg)
> +{
> +	if (memcg)
> +		return mem_cgroup_get_nr_swap_pages(memcg);
> +	return get_nr_swap_pages();
> +}
> +
> +static inline unsigned long lruvec_zone_lru_size(const struct lruvec *lr=
uvec,
> +		struct zone *zone, enum lru_list lru, int zone_idx)
> +{
> +	if (!mem_cgroup_disabled())
> +		return mem_cgroup_get_zone_lru_size(lruvec, lru, zone_idx);
> +	return zone_page_state(zone, NR_ZONE_LRU_BASE + lru);
> +}

[Severity: Low]
Do these three helpers belong in mm/vmscan.h when none has callers outside
mm/vmscan.c?  Each open-coded branch already lived in a single function
(reclaimable_anon_is_low(), can_reclaim_anon_pages(), and lruvec_lru_size()=
),
so moving them to a shared header adds indirection without deduplicating co=
de.

In reclaimable_anon_is_low(), replacing the single memcg branch with three
reclaim_lruvec_page_state() calls repeats the NULL check and
mem_cgroup_lruvec() lookup three times across out-of-line
lruvec_page_state() calls.

reclaim_nr_swap_pages() only adds a NULL check around
mem_cgroup_get_nr_swap_pages().  Handling NULL directly in
mem_cgroup_get_nr_swap_pages(), as mem_cgroup_node_filter_allowed() does,
would drop the branch in can_reclaim_anon_pages() without a new wrapper.

lruvec_zone_lru_size() is only called from lruvec_lru_size(), which already
encapsulates the per-zone LRU size lookup, and takes both zone and zone_idx
redundantly without ensuring they match across its two branches.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223090325.2137=
720-1-ruanjinjie@huawei.com?part=3D1

