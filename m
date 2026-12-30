Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5AF7E606A688
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmFBzwGK
Received: by kanga.kvack.org (Postfix)
	id 6A0426B05EF; Wed, 30 Dec 2026 14:48:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6503B6B05F0; Wed, 30 Dec 2026 14:48:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 53EF76B05F1; Wed, 30 Dec 2026 14:48:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 28DB66B05EF
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:48:21 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8507016093A
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:48:20 +0000 (UTC)
X-FDA: 85601685960.24.0BF6F03
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id D573F10000A
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:48:18 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FmFBzwGK;
	spf=pass (imf05.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660099;
	b=uTRtkubuC/5WQjJtMCOCs0aH+BvDTsK+jeMCrhkVfJRcpd3xp9Ttoly4fQAou8al828wZn
	HjOiiaMqV1TZdVeoL2Y9ZxnsrCW9p25/73o9ECeXsbK9MGSO+iwYhmvBX+4X2FKm9iS5EA
	aFf2Bwypn5GxHPV8p5ig7+V+vasza+8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660098;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nmd1b1YoKjgxDMPMtAyLQjb2cM81EtiLMqoiUTxqmVs=;
	b=oHdQZmlW4IpkWDZ1Sl4WufXDIXSQtPcw3oO07NSHg31jxlyugi8ngAVchVxLWawVYy4R/8
	R6lGXDxd/8aANqowMeY0GUHgUu3w+yq1pjySbMHQjVHqz8VLoMhjvFUMzb3Z8Eq+kLjM9+
	O1EkngGwSDvk5eGzcZSNUuu7NSwQO3w=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FmFBzwGK;
	spf=pass (imf05.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3D60D43544;
	Wed, 30 Dec 2026 19:48:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F0881F000DE;
	Wed, 30 Dec 2026 19:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660098;
	bh=Nmd1b1YoKjgxDMPMtAyLQjb2cM81EtiLMqoiUTxqmVs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FmFBzwGKDENzI+2Ka0fN+00yVKySUD2JuYQhVRLQObwm/QDjLFI0PObMnzNb9awbV
	 O1clHfCOHwfSLHaCng2Ea1GRySaQDAS6//eZAM5+ZXQUWtYKcXGMOL3xOYtH5mGVpw
	 /0yN5eGyH+Pq9/HC3dU1wreW8pKT5pg6eWkzHIT0iM2ptgJyBosCkQW7aHpWcPTCIZ
	 g8zvtWih7wYfy1UmJwF+liG3NKTFP+g+PJfzMRQWGcn4J5al71Q4426WB8Yxvp1xZo
	 453hVzeQnTlPBeqNtA4I6vTwmtctgQO4xoodsnb4MCZIn23Y1dsoNAomHwPR7ssZVH
	 Td1vjjPOu3WVg==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:49 +0200
Subject: [PATCH 35/39] mm/util: don't export copy_remote_vm_str() to
 modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-35-2b0dde337b57@kernel.org>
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
X-Stat-Signature: 6byb3xk7wn8xscht1j7n9gnr8p5msmen
X-Rspam-User:
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D573F10000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1798660098-624341
X-HE-Meta: U2FsdGVkX184t1/rqbqMjsRofczQMerr0tcr81XUFfFyBBfOBa2SXQNnjFyQVkGhat0dTWJaVOaXF4+j+bYo3z9Ra5ml3rNlOdzo3bk+oNH1cVDgMj74n99SSdkndBaEn9mUoY1jr6nUTxOgGoBTCQoJ9u4fe7HzY57MO7zBRDS0cLRSEJ47vVYCJQ21cTK4W/mREoZc0hp+syDNJIwS4XkW75742wTSkhb4O/H7LzQN8nOxjfjisnA8oPcTPcF2Id45Fu0NpCrGsAZLyO+qb7VwKQH+HRmpjVYJe/HBnOt7PZQc0pplruOrj8hStfK+rKclTqufyre2KvB/hYXkRIBURa7eErNTa+BEnlx69ctljcP9IEsxk6gLwZnXzxLONYo3ikNcfKSbq3EycwutOm4Lsri9Tf4DlnWcrRIcg6d8BQoHuEsEiaQeHlA2K7In/en23Gyc+j4WUpbWDF3w6UdscZMcl2gJ57U5kjkzlBbWI66DMtUBstgSGIvELOWtDJUgDqLDOdi8Cae4EjaUotKcXPK3riVLiSMRtz9ACSlHU2E576UUa3RbUMxXlq6EUUzXw/UxZoLOWNKP7dvrzwBhPRe8Nplnw4QMm3SpjfUZ6W6i7lM5SBlK1GG2jBRJCXjkxna1BrMjFJe2negmaSM/uecXm7y5j9MbQMk85Rwm3sA1PrxHXdZn+t4DC1lIZ0rRQcA5luQ0PWsc0PrGBVdhv2dv4EMA3aWACjg9Ebs0FMnf5o+ofDMGylnnHg4rwtFyLqR+hSlryvULsKu2eoY+9zQFhddn27L8R5j/l6ElzceGMZqASlUZPiNruiHyiFYM060ItO4BT5BbcfzLqBYf1oJ5LRioMXsB9ZgBqbGx/0wG1T7OiO8ZgI2NueM6dAHzPevsgqFTPycoOmEF749WgZd5PIc+Bijwu/mGkN4a7/u0m1krFvUUQ1fq+aY0PnuzxHsFGjRTSiMiQkj
 iEUx/f5z
 5Q9JxC2snuOyiUP+xP8BWfEjDQn6vm9pGZBYykFmaCQFdT0+XxYpn2BvNZ+ljsAeAlWQEfKUT5NILQegj24tI1+BsoTFdZn4bO4M0iPR2MC/2Oibv5uIso0CR8ejbX7GTCIMJ+brNmnArj0O5ljjBze0U2W70Ajc9+UYj8LFrIJSv2lEX0vExOThqJmzQeQzr7ZhPAXtZ1O5MoVOeXle6iTiD95L3kq0F6kyA+nfKNvFXjeq7vJJCNyC4/LVKQ9L/q7Lu0cKDQblnnmAbszX50K/yI6d3NR3OxZjTBr4WVrySHXE1U586m9Sbme/8T+PtDNmXP8UTbyKn8yVgKpQxl8hBPGb8H0GNbvuAxH9JqZVAp3Pj4gfWk0vIlr/ReB5EeYELS9X/QL0Pzp3XeTUbKRntsTqgOIiqU69CHA1kJc+2d/xJTLrCzy2G0X+6uXWDbR6W7mNeRYmklpsQX+3vp7IJ2cAPJrF3y+4dcATV08yZh0X6PVH73TxNX1OEC62x4eX/hOrDsdkMMwoQujOtcKn2FkT59FXyGJ4HtvXh9ek45ddY+hdRK8WuiGnxHZTVm3Xbfk1XoLkx8zJMZXgbckzZ8g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No in-tree module has ever used copy_remote_vm_str().

Remove EXPORT_SYMBOL_GPL(copy_remote_vm_str).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/util.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/util.c b/mm/util.c
index 5e40f83966c69..009d8ff85b1b7 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1130,7 +1130,6 @@ int copy_remote_vm_str(struct task_struct *tsk, unsigned long addr,
 
 	return ret;
 }
-EXPORT_SYMBOL_GPL(copy_remote_vm_str);
 
 int __weak memcmp_pages(struct page *page1, struct page *page2)
 {

-- 
2.53.0


