Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D36E606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 12:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAoOwNO+
Received: by kanga.kvack.org (Postfix)
	id 486406B05B3; Wed,  9 Dec 2026 07:15:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 436936B05B4; Wed,  9 Dec 2026 07:15:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 325436B05B5; Wed,  9 Dec 2026 07:15:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AB3E26B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:15:02 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 4830D1C39D3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:15:02 +0000 (UTC)
X-FDA: 85524338844.25.9652A4F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 8A0C2120005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:15:00 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kAoOwNO+;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796818500;
	b=N/yxPWe7sUPYzrV8Z3anv8iXvDksJjGa/aFzIZ2Dj3ufArP+cJTe9ZhJlEHslugVesAYsL
	94XUJ09AbFlmdokG63pgm+a8IF9scrV4JHYhhBDII2M4p8o1yaTTDJPUDab6su7ENLeIS+
	w4XU9l4kJyVVYkWAzxYs2DiIMvXIGLE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796818500;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0Yn7gA8KA92X1F7BvBxrZFOqgYT9cuYi7mnQlgdhcAY=;
	b=Ev1rG31x80KU+VVRVPies8YjQBX1YKQNDUyyGpXdtiiDklk7jUN25Zenz0gPtYjnco+RAU
	mUl815w9fQBsSrNIsE2nEmQ25JOU+KKjsZ39AfRyL7pnvoor+XUYxfKTybbM0BYPDL7I3G
	L45pPI8oMCN09acxggwvEeZAvwwEBYs=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kAoOwNO+;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B12774016A;
	Wed,  9 Dec 2026 12:14:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACA001F0092B;
	Wed,  9 Dec 2026 12:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818499;
	bh=0Yn7gA8KA92X1F7BvBxrZFOqgYT9cuYi7mnQlgdhcAY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kAoOwNO+4IjUZo95aFF5n2rx+iT+oOa4hHohoSliZK/tXAediWYJCu6z8n5f0yCM3
	 8S0mPKg8c3qFIxPFzG3IEkp5UQPMpJi4mGGvpHj9cfzuImfX+ZYb3zFf8c4TIaqkh6
	 mDo3hhJuL93E6SBrENE6WTQfrUUGE8DvX6vBTSpsuAWek1sxNCPmqh//PcAaG8XZGf
	 8vWEgUbtK4DOCc1kFY8YRDUukBJ9cS2e9c80xvsv61FcYE/uw9W1yXQca+i3zDSi4k
	 uYFPLj+ArqpxgMw1B6yvvz1hYQZX8DUG2O+lI1oyk01saDyF06kNUmh8pbgFfQ9fbY
	 2nOrteOxzyGmQ==
Message-ID: <sashiko-outbox-258715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Ying
 Huang" <ying.huang@linux.alibaba.com>
Cc: "Dave Hansen" <dave.hansen@linux.intel.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Qi
 Zheng" <qi.zheng@linux.dev>, "David Hildenbrand" <david@kernel.org>, "Gregory
 Price" <gourry@gourry.net>, "Zi Yan" <ziy@nvidia.com>, "Rakie Kim" <rakie.kim@sk.com>, "Kairui
 Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, kernel-team@meta.com
In-Reply-To: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
References: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 12:14:58 +0000
X-Stat-Signature: jr9rdz4z9cqqmydydrs53571rayxznse
X-Rspam-User:
X-Rspamd-Queue-Id: 8A0C2120005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796818500-101555
X-HE-Meta: U2FsdGVkX19hQ3rlqvTx39wClCRJ7bpPnPWtycPhy5LUMLiavqO5/pD3pBBpR52yfA1DeTlWLcTkCebUn1TFecKPKdZAAWdVYqOpP0JX78QwgkXcLTsDR/ng6Bk+Jej+lORpWli5Ty2FBm5eNpHrYvkyy/h5JR9oVWR8Pp/fTYeWIzweWiaqFfsd9PwO5mJa47Gx/RXq6kwy86kxibKQtCJ66IjuXx8T0GcFbZcC7PV9Sqs2HdfoGnil6AUIKDPa2rayT7JOczo4mnLXToEdpm43Vcupj+yJOkbVB/5aURw5WHu0vPxKESDUXFbIaobQjTG3UpKdhUqjKipIaDRTs0KysZYbbq0Dzhp22KfYPFfW6s4l2HQtKDIWEkZhM2YzOub4HEli5YwDmsV6JceMJCs9T/5zgYC04OqwpVDECzSuyp4kj8d9FCJO8UptwNiKXtd8EF8bBwtY6MU5CpMthLwQfyFVKScpLvIbC4G8qyJhLnUG35FRiRWdpCSkBGOYzaF42GvLK1E5FiyguZgFLOiSKOXspZUQEAeJeZcQImPfQAHVxYkFG5PHlZkcTSjFQ9aBd5VDVPuo2/NpfesvHGpn3YZpSbKzEvgA85f7D77+nTnB1MZCJlKoOFCRPgjEhQdzgU51W6gZIJlk8SoiMSDYx2NeD5XEgyFJ6QgPVMgSi9R2yvjyn3Ay0RoAj7kb29aGohIQuxwq3lDK3V9GTd/v7GKGqX4SeOJEdz1McpUCyiVdeeMJTsrPDJv6pcjiIoWnzJnXlDxd3klfRXA9sQHaU32/N1K2h9yFlYKZ8d8v+sbvsTPBrrPSNS1iSEgRfcCR1XEriH7tLM19H9AKTDr3YDpeJQmms527/cjj5Ssy0sTApQjzN3GVxzV/WXaQ4WaQiDE/roxU4EBdWV5yMZYfoqAd8MOfxe9uIlHgp0wz5Dg8AGkV02TssXtOLEnJEDmZIHZZFxpi4qkKLOL
 RFHj8vGH
 h4w746FIqkzYvM7oXXbfGENP43TY2QoDqFbgkwicFQ1q98HgR3dQRhWvXaEyLlCnPYacFvYkdP3xrDGdjyf7DPvUnf0YNqNHzCDijzDFuwEI7c52hVwW6lAjqRYowA2WzkU6ZkHINpHyK0sVGipOYT6na01OiUnBkgSk5GFIWCKBMqf3EFV1iMoZk/5yG4i0R+44xW8LCBcGyNS9OIohwpzLT90Ec4QJ4bMBzMop4TswHSYInL7lz1Ll7XmRJpQQEDmaExKu5ABPE5M3ZMtFYnRDAoKERGjY+gLytxu3Xb6A+L+SaojHSEMYP+07e1vnlX3vj7j0f0zLLetgfOgfiq4JsbxJHL3u6TelncaKbt/N9Kn5y9H5Vn9RIxw3CatBppGbrPUGFHF4xQC2kRWYE+qfNLlQv6fudIl5xNfYANOySAqU62TiCn3+UBl/7GR6k1ewVBKSseDwI2CE1Q2G6LfEGHfMGIiWL1GLS86JJypkfXXYkrbvF7nvhGtlRsBbAJpW/owyHHnVceA9lgWfZArXP+eLbDXkmM7pRo3hdmi2hyRMDxKGsInITZ/c3oL45BlAX4GjW+cVC6g06/KQ1rkAuDLFMUGtu3k073UulUh5WiIi40V8BSKaUjkgtsKLZOWNFXcDy23UCWOWafbh3HC+8q/qBBEWEWlzDlZ00+2RtW7jnjxseukCeqw4kzvhXH/6rtCmcrfZQnTbZBZY1AoZ5BAIIlXXyGyAFIWDD4GOXw/Dn7axRlW6SbxMWshNNMZpspWEjSteSrTtTN/v58eaeS5AC463/46a1VnwgbC6CA0jEzbDa1tzseEogalbabjP0EGt2Snchm/DYyxfrm8P/vKRWTe7z7oKA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: swap-margin mismatch in prefer_swap_to_demotion() and
  get_swappiness()
--

commit 342369b54749f69e6b880ac45ce077ea64b4ede3
Author: Joshua Hahn <joshua.hahnjy@gmail.com>

mm/vmscan: don't demote in memcg limit reclaim while the node has room

This commit adds prefer_swap_to_demotion() to can_demote() so non-proactive
memcg limit reclaim skips demotion in favor of swap when a toptier node has
free pages above WMARK_PROMO plus one watermark step and the memcg has swap
space available.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 3db55735b8628..ddaca0d4806f0 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -235,6 +235,37 @@ static void flush_reclaim_state(struct scan_control =
*sc)
>  	}
>  }
> =20
> +/*
> + * Demoted folios stay charged, so demotion for a memcg at its memory li=
mit does
> + * not reduce the memcg's usage. Prefer swap over demotions when the nod=
e has
> + * more free pages than the promotion watermark, plus one extra step. Th=
e extra
> + * step keeps a node that kswapd just balanced from counting as having r=
oom.
> + * Proactive reclaim and memcgs that cannot swap still demote.
> + */
> +static bool prefer_swap_to_demotion(pg_data_t *pgdat, struct scan_contro=
l *sc,
> +				    struct mem_cgroup *memcg)
> +{
> +	struct zone *zone;
> +	int z;
> +
> +	if (!sc || !cgroup_reclaim(sc) || sc->proactive || !memcg)
> +		return false;
> +	if (mem_cgroup_get_nr_swap_pages(memcg) <=3D 0)
> +		return false;

[Severity: Medium]
Can this threshold mismatch with MGLRU's get_swappiness() leave a memcg
unable to either swap or demote anonymous folios?

When a memcg approaching memory.swap.max has between 1 and MIN_LRU_BATCH - 1
remaining swap pages on a node with room, prefer_swap_to_demotion() returns
true and causes can_demote() to return false.  Under MGLRU, get_swappiness()
then disables anonymous scanning:

mm/vmscan.c:get_swappiness() {
    ...
	if (!can_demote(pgdat->node_id, sc, memcg) &&
	    mem_cgroup_get_nr_swap_pages(memcg) < MIN_LRU_BATCH)
		return 0;
    ...
}

With swappiness at 0, try_to_shrink_lruvec() skips LRU_GEN_ANON and forces
all cgroup limit reclaim onto LRU_GEN_FILE, risking file cache thrashing on
mixed workloads.  Because anonymous pages stop swapping out, those remaining
swap pages are never consumed and demotion stays disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208121446.2571=
154-1-joshua.hahnjy@gmail.com?part=3D1

