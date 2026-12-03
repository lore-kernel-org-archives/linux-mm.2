Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F6A2606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ANT68Qg9
Received: by kanga.kvack.org (Postfix)
	id 7CF846B05BC; Wed,  2 Dec 2026 20:22:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7813F6B05BD; Wed,  2 Dec 2026 20:22:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6BD7F6B05BE; Wed,  2 Dec 2026 20:22:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4A33E6B05BC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:22:48 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C2E84120565
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:22:47 +0000 (UTC)
X-FDA: 85500922374.08.4ADC698
Received: from mta1.migadu.com (out-227.mta1.migadu.com [95.215.58.227])
	by imf29.hostedemail.com (Postfix) with ESMTP id A7FFF120005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:22:45 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ANT68Qg9;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf29.hostedemail.com: domain of ye.liu@linux.dev designates 95.215.58.227 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796260965;
	b=6aAgiZx6tOcq87z0e/X/71od/u/I0gkLEbKpI8n00gj11YTeUeUberQIdsMgREsiztpraT
	4UTqueJjqUxcxAqFHMT+QlTAjnZ+SQoO251VhVmNCIYoxOCORCcjVwrzXzNv3pu0qwDzhP
	LtFKuemlrZmiwrHByyG0YIzuuv56pBA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796260965;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=juRoO4KdDZY8uowwCwEFu5vAa8buEud3XY5PWZABU8E=;
	b=R+rhQVQ/6YboAFJ6TpFv24hbdF4gDlAGkefEanJ4IGzu1qFj3jMD8XfU/t0CDrbv99Nqic
	Mp8msxG4adQ6o7VtB+9lel0nJ2lKIW9WoWgmbS/xCtT7mB0slNPexCtBJti+lCY57olrG3
	zuiAhe/Z7zRThhFrm2KiFYBZo7QTj4k=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ANT68Qg9;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf29.hostedemail.com: domain of ye.liu@linux.dev designates 95.215.58.227 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=n20E6gRkPUqdi1pE+MtIAEM60JtPQKcstE+PqCEj64o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796260964; v=1; x=1796865764;
 b=ANT68Qg96TQsX00BCFLMi9ZtPFGRl0nSZ3/vhxU7QHP7Yiq+9YTqZQTjSSujGP7IpbyJVW5c
 rb4Pmv2b69EJ0ZBcQ3DcZvTD9hsiFelVn/VIz2w9fpVReWTAOCjtrUaYFUSfILEY193kYRfsTP8
 fcQnboEF4i7tcDayH+BhT7k0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id d13f6b7b3e612822;
	Thu, 03 Dec 2026 01:22:44 +0000
X-Mizu-Trace-ID: d13f6b7b3e612822
X-Migadu-Flow: FLOW_OUT
From: Ye Liu <ye.liu@linux.dev>
Date: Thu, 03 Dec 2026 09:22:17 +0800
Subject: [PATCH 6/8] mm/vmalloc: report node count when falling back to a
 single node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-vmalloc_cleanup_1-v1-6-6ebde19040f4@linux.dev>
References: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
In-Reply-To: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Ye Liu <ye.liu@linux.dev>, 
 Ye Liu <liuye@kylinos.cn>
X-Mailer: b4 0.14.3
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: A7FFF120005
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: orf6n6peonyjdo14bp3r3fqstwz6q4ru
X-Rspam-User:
X-HE-Tag: 1796260965-777720
X-HE-Meta: U2FsdGVkX182DhV9sLefPLvwzr1O0M8iZyCbEcuegRVcRxM/CQM4jiYw0pvnOtVx/7ZBK7J+sGnBU1NrqB0SZFovt9ljAY25YIOJ6i6f8MzAJ5eiCk4ZeumtNbBDia328DIGOCyTSJmXm3UNsCbVcGvMXElT/X92wmwwddqEeAMko8opcNERrgkOR+6MmV0dGdpJNwbm0TmWvlcle51roch6KNqHo6Q4GAI8K1dZw7JewnrT9sOu55w6GaniED9MdGLrr1l6DvD1tVwLDV5TdJS/vv2opSxTQm3boIKFi0VAbRKKDMou4Hq65YG5f3qLHQAgb8+3M4DLzewerMXRQ3cgafMfAwI4N+Xel2pyAeCbEnCxWV7WkY30fcaitT8RoVrOJWTwaww0cgtqPXC8dyLESWbTcYu+kcN6eV6J0wrJHOcB/3UePIw3C5cQaJJSGl1RF3JyMlTPHZER1Y9xeDScNBgAu6HqhXiTct+5DfCfnOI6MP1YsmHLmJ3mbbES31AtWw8Ssaj1MSHL5//w3nXENQS/6xsYTlmucu16gSNEGn4rsCMqas6lIVerCGuLqNb9/v7c4/mBf3EAe4j1DofPMt70MJIlmYs7tGV2ccaWIHt+68G973jWfHu67yr9VKVq84Kfjz23rhkdu+4hm8eyKx2F74zIre5CoakEW5L6dJDlZuhAitvovFDc330P5mdeUayn+dmzhGtFrV8f7AAasDpiWVshXqmzg4dJNkqZNSVk849EDgVGJ1H12h3UbKd78qTAGIX2bFzDQB378IhCJNOcH/scCL7crmXkt8uvQ0KAOsKFybDXG78GsBXXDK46LrL2IiVa/01xT3eO9DnFkl3Qr6EWiKGxib+DLchbPuCuRijuQU+tMXYJ4Ml0aw39qID4xrlPfSv9u2As0LvgHbPfaroOPi2NWVYPO12B2a1G04aBYAARaoJfzu9JYTkHPMlFYqTexYeTeZ+
 +vSEq5jm
 Yq6l+ehOLCqKcZDTEpSm0sUUcV5Tg7mHk2UquYBkWoTGnBjpK3I+HmFA2QpYJ8ueStJrCeugB2cDqnB50olmAlGOwkZOdNlex4GHtqrH9biIpuGnR9hkGaZ5yUmaC1/OTN8ajbg4xpM5woq+dQgqLCSLziwVLXsCi8QaI5QfNqYD4tItlWLBMBLSqHFr9clOu0Go4rfIwOmeQjrtfgQZCLq4F1Sgfy5LTyOWbh9QIDRxBq202s1cZgTxXInnbItJ1A9YXvtD5xYgHL8zed7YFhnL6sNXU7pRz3VgHIVanC1X3Id/2+JvcIZ4RMXr7nn/eX8GBkEJ9Cpeu4FNMk7Cs44l4uCe29esN5r+b7kn5it8Qlllup+5wUUcY33mG6eOez/1Dp8jnzbxIH7gm5d0NT9ZULsbG6V6xFqID6Lu6tgq2K9MTLI8Wp7PS1ah0mJc1N8vLypVw+ReiEmP5RMKK7rrv1D/wIPWLXKTX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Liu <liuye@kylinos.cn>

When the multi-node array allocation fails, vmap_init_nodes() falls back
to a single vmap node.  Report the requested node count and the fallback,
and downgrade the message from error to warning since the kernel
continues to function normally.

Signed-off-by: Ye Liu <liuye@kylinos.cn>
---
 mm/vmalloc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index e24d04d2f4a0..03cce37466d1 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -5701,7 +5701,7 @@ static void vmap_init_nodes(void)
 			nr_vmap_nodes = n;
 			vmap_nodes = vn;
 		} else {
-			pr_err("Failed to allocate an array. Disable a node layer\n");
+			pr_warn("Failed to allocate %d vmap nodes, falling back to one node\n", n);
 		}
 	}
 #endif

-- 
2.25.1


