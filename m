Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F26E606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/zd6Vs5
Received: by kanga.kvack.org (Postfix)
	id 64FE16B05DD; Wed, 30 Dec 2026 14:47:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 626716B05DE; Wed, 30 Dec 2026 14:47:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5150C6B05DF; Wed, 30 Dec 2026 14:47:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2EC5F6B05DD
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:47:15 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A94A91A0B11
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:47:14 +0000 (UTC)
X-FDA: 85601683188.27.A550694
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 0E6CB160007
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:47:12 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="c/zd6Vs5";
	spf=pass (imf08.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660033;
	b=tir0o2XeVW610WEUn1tgxyuAzj2776dR9iX/mrSJUvlcecvCUtrNAX8YlCeQ3qo/BdpgK3
	ap42QbSDo6kXZu+whV9CZMdgqAy7Q5fuUGm1Qtps78WqwskVu7SmBqRy0FxJJoMtP/qvuW
	hz48ikBl+h4nXau8DjCM+MjmZBel8aQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660033;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pAgknGmPKmQT289EJIKpWKEF2e7CeOEOw3NUTinel1w=;
	b=frkiMdBS8yP4P6GK+9Pk9vc6nds4P57UI20M4Alq2cVHKi4EZUIWfln2NMcm1FePeWtqef
	H4p2D4hEUSOgaa8azeUrr5tl+6ejbht5UQkEt3RF0mvogCiPrSQWCwvxBj4otHccmzb2sH
	5M65zRtUzDfHYWrPnVtrzJv7RL61slQ=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="c/zd6Vs5";
	spf=pass (imf08.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 599F141F18;
	Wed, 30 Dec 2026 19:47:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AE931F000DC;
	Wed, 30 Dec 2026 19:47:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660032;
	bh=pAgknGmPKmQT289EJIKpWKEF2e7CeOEOw3NUTinel1w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=c/zd6Vs51j3w0RuXLaay5sjOAIUVmDRoAialXxu/0RyAWgAUfsLrymZMEw9NgtmF4
	 mTf5cCDDDHYa0cTCM1mjc2ro9Rwk88J52xX0L+jVVOBQ+FdKDVQP2kFmQHiLTvJLZe
	 eecUyWTqk3jLO6yheyX09/TAetSwR+sVp2jd+dUkVxC5KzGg9FjiXdkgx7w+UPh82B
	 FWnRBk/vGP8SVyL1GRYvbKi3/7TP/Fzh/x29TXvxvsQy4eILaJifDmIHCgpjm/9MxK
	 wePZQpFcC0TRuHDQnKrdctbwm1FYwNjSsCEcn6lpMbfKSiyabZqMhW34Pydjfx31sz
	 VxMPQhrqgrWTw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:41 +0200
Subject: [PATCH 27/39] mm/mempolicy: don't export get_task_policy() to
 modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-27-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 0E6CB160007
X-Stat-Signature: y5phowyrfg55wii7mf5ujiippnoery1w
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798660032-32048
X-HE-Meta: U2FsdGVkX1/fTDPD94FDD3OFcJqZ9jfAvmw5ScHvLpgKI6eX6cwsxBFFtckIUv9+5H4eEeQBje4ljcAk1FHjHnmCAv/69E3VsWsvSIBBcAgHsigzCi7+zuvX+xHIURRQu/90lu2MHA3yRkdHEiBPz45mrrYkZlbeaJvR+5rWu5aaV49z1UUnXlI2RnmDqPg/OkxA2/cRSmkCFmTyB7VsBOC2MN8QpmwLQ/aPeG4ekzeSZuRi8vTiM2mI/kzAKfGjG5jjllJlEyUqxYcS27DxND9Bu2QkpzrInZfllP487dUwNYS47NuPb8pXPFQOWBJolTrRbXieB/X0zo+I7AjL4Kg7VpYQBDXCUwbvTF97Y76RRaOgqEQWpitYrReic/LT4zWHvy1pxKlyzVO8h69omEXKSB+yXTZZtMxbeQO0GJ4NWtxMpXl31RNb2XIE4NWn9K+Jvg0TfpGodKEt6vQl8ZzyPMovt0RI3IVulkNUAAaM0awig95zSHIFnYD3uMaERIhF9wEzVl38j13D3nCDM4J3gbMyYOeOQWYeFc0WwGIhHWTh4mvdYET1TagFxLORtYZd/hyiJcaHYoSJBqes6HjpKXVQwelD1PlgxwNJakkrh+EGCdQC5IeuHFbbY7hX8LDVWF5R1GPEr9gtEN8ZkSizqchIhGQFhJcbaJTSOhofG/cop6oH4tr/Tyj1acgDUDqOVYT4OsjYw9dk8CNJDzYZC+d3J7aj6zUisiw8Jl1pt8jzAp2u2VCxL43WUS/2ymywA8BgqUaWR5si5V1goWKXevwDHNvqIqiaojCOQCQTZmdqEDxSw3mLbZNFrg6jzHWZFFkZRWspRGGUCgD7GU4usMs75YEhF4BJmb+k1vG3dypX59bIbQUg41788OzjUKLLDJLOc1SB8Z09lRsUT8yWfEBcq2oxc7LUPxR+lR8pWlY0FK/3BxqMCpu4i/C85gdrN1vHLP80SpL1BpJ
 QGugu4GF
 rYX4e7xOHsr01yi6vIR0JGc3NnCZHcnmh0lRNg3eStwlz1dxWffWPKekBoEmq5FtvwngpkSAjspZ6y8XDQrDDGYpM4QzDPYOxwKxELdm8D5NGlZ/ZLSKymfibTTfEvAnymNPvM3Xt1OYRMN2wYkM+Bab2NDr0d5hyMOuUlYL1lZjyvsdqTMMdwBiJuAHfwI6PpVU5alV5Q5zDaYPNe2yi2UdCNrczoGFLvrP0UANGQKvy7WKZXk4oc9pFZm6Kmx9C/d234g2LLQB92WyYArg34DH8KSU42UQUO1EKwaGFpXMJdRqWVFuek6709+wEdF5bI3e/hdp+w1HAV9ZhGj6pCtbPZn1vi8zkGv/cpCb1JjNA73AbHQl5IhmM3PdClHC3ffoScPuTniAELf/M4Ka/2U9gGxXiuxmnie6RH+cRgWhQ7ZqpZlGvrqbFlm/A++ioMEo7DirBge6dsm+t/Lll1ko+wBGn16tMDqGnL0/OGCm+mIsmSfisgGFlvVTNOpCHBmcIgfNeyw7eQerFw9DFZyLtbp1xD5D00Nvpmndr1nEL3700PauZcMlNhA3P9RR9djNWAGx5f9emgSs0tZMxTIeuHlr26Q0/YS+MmEGwA7+AJpX02xwqGtZY9w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

get_task_policy() was exported for KVM in commit f634f10809ec3
("mm/mempolicy: Export memory policy symbols").

The direct call was dropped during review of commit ed1ffa810bd60 ("KVM:
guest_memfd: Enforce NUMA mempolicy using shared policy"). The merged
guest_memfd code reaches the task policy through built-in MM allocation
code, so there has never been an in-tree modular user.

Link: https://lore.kernel.org/all/e9d43abc-bcdb-4f9f-9ad7-5644f714de19@amd.com/

Remove EXPORT_SYMBOL_FOR_MODULES(get_task_policy, "kvm").

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/mempolicy.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 4e08ab04909c3..367ea9bd82a86 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -409,7 +409,6 @@ struct mempolicy *get_task_policy(struct task_struct *p)
 
 	return &default_policy;
 }
-EXPORT_SYMBOL_FOR_MODULES(get_task_policy, "kvm");
 
 static const struct mempolicy_operations {
 	int (*create)(struct mempolicy *pol, const nodemask_t *nodes);

-- 
2.53.0


