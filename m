Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28167606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gB0Khucd
Received: by kanga.kvack.org (Postfix)
	id 86BD76B05BE; Wed,  2 Dec 2026 20:22:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 81C486B05BF; Wed,  2 Dec 2026 20:22:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E41C6B05C0; Wed,  2 Dec 2026 20:22:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 475FB6B05BE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:22:49 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D6A60120565
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:22:48 +0000 (UTC)
X-FDA: 85500922416.04.CE78AC6
Received: from mta0.migadu.com (out-40.mta0.migadu.com [91.218.175.40])
	by imf12.hostedemail.com (Postfix) with ESMTP id 032FE4000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:22:46 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gB0Khucd;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.40 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796260967;
	b=lTzuJmAYpVSJ0kLgL1LYhHLHZvGwcFgZmwnewAJX03D6FcNEqkR/sjwAqXx87VJxf/1rKj
	G/u9tjLuJavP2i/itn+qlD5OhQKjj9849Ye3IUcSzz6AF/3higYvBMIRb3Lrc7bif8fY64
	Dp0aPptGFORhhoY8L80VeD019F3dm9s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796260967;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8tDi55ZatBNy6y7uRs0D0Mp3BkGdscQ04TS+rXz3+dE=;
	b=O457gty7ryxzkvxo5cMKidUejHTxWWLB5ovwAUjMCoy/e20BnayoobBkVZKPUmJGKiMPHh
	eh5+ewrOuVEHo9PIaF2g6UTSU86QztomG6lRcGujQFX/zRw4Ns9RX4nkjaSiTCG+gIJkxC
	x5Fm90GEOlTRXvwCkLV4I4tTPqLQEqw=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gB0Khucd;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.40 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=GYfadkBUH36c0WOd7RK5Y84A/3OVSteXizwxQ4kXrvg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796260965; v=1; x=1796865765;
 b=gB0Khucd1Q0hZscnqNPOcvi/Xid/gU3tens6sOG5HeYAzQG5w39gi2YCzha9YskQPKbDIJkc
 C66QcSU62czQlQMijSoYs1et9JUPGKvpfH5ZxKXvDwXtafYrtTtHcQCPRRDidpkYOzf6EYhS1R8
 mootll4TQClN/MQnov6bwZNI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id a2171d73c6718741;
	Thu, 03 Dec 2026 01:22:45 +0000
X-Mizu-Trace-ID: a2171d73c6718741
X-Migadu-Flow: FLOW_OUT
From: Ye Liu <ye.liu@linux.dev>
Date: Thu, 03 Dec 2026 09:22:18 +0800
Subject: [PATCH 7/8] mm/vmalloc: drop the double negation in
 vmap_insert_free_area()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-vmalloc_cleanup_1-v1-7-6ebde19040f4@linux.dev>
References: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
In-Reply-To: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Ye Liu <ye.liu@linux.dev>, 
 Ye Liu <liuye@kylinos.cn>
X-Mailer: b4 0.14.3
X-Stat-Signature: i7u3cid85kqpfskm9oas6qk5fdhr8szj
X-Rspamd-Queue-Id: 032FE4000B
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796260966-995637
X-HE-Meta: U2FsdGVkX18LAMg+3GOjQZ4IV7SBusQzchYdh+6gmvs8Zt/BvKm+VPpijVAWMBm83uaBRMJOtXQGCy+UxgE8E5tr9gAwIl7KFjj+32+z7ouysX7YYeneuVt5HgR2mcXPrps0vb5uqbpaSfAMvKYsEHOeK0HQt2J9QqIveOeOIMZcSX+39K6kK5IqAtRPMnomX3Wm8Jc0/bh6t1jxyuj2XR+dt6vbYGaDshCfHKJySklCDqodKzCZyanPb0w7Hym4davHw/hEkP/iushX3vLKMTP/P7qicg1grsCLTbBc6HFlHs0mjp0apfE+M+d9DF5rJV/151wDgsZyN/rNSMglszvrsRs44zIvKMN1pitgmpYbiNfgH6rit2GpwPHc0PslpYMVL/zN1WXdmcTusf9GMBuQFN76kAbDoOxiVyUg/ZLPWfjFFc4tAuaKRfIs5piHcuhNQHisBLa0sojEbqzlCMNcHBLxjHpMjxmWbEl/f7NyAvbjYM4ORX9YSCAJyLpBrU2N1jRITnGzqPiRzbWm6tZ9gZHE9MgIIZxRc18rjqYoK/Earh1aIDLEBGy3IoH7lcaxx5TVxLYKvmyps9Eso7om/rYlQBm4mwdzBFlwl5dTh23yu3GGFtDRwvR+mhb7rzJk/2q6l6W3g9s1GReEernBMomXsEjnNigVqeH7Hv8cJjnrMEk628Wl7dbCe9hYQMXGXw6XmYYk7+OCEnVfYiL2IoK26reeZqOr6cwTjHNoZwADaUS5tMVx5TYBa52ia4nYksg5JDBfIraps/TiNusgZv7pI4kp/pd3Ry5hC2ONvKtLw5tIG7cS7rVLPaB/WdYMIDD1DH0GjWuYsVJRfeeH76iYMiy2k9mToTZV8tumJw0r3zr4e+teB5RL730ho71A2boh4PR/Z3g3V8eMi/XlTz9WXbQnuJUcXQAb7epgUkXrhHbBDyn3FDl/zuUjHuwDoJPWdP3iYmj/CRE
 ZCA3DNo0
 pqrbyntnXkQC9SrHlVaH9x0A0e6ef+0IOlt/73LmJBe4sQsAW18437PYR+cluhZ109+ksMVgO0z0ETG7/8rW7ICXg34P29lD7iJgMvQ1+WM41bHsoYYzooHjeouy9Pr8WmMMMOLPTHzso0aasXD77euhl73a/a+bfFJIat12pa5KbeZJKfH7QhSj3TK1cgPlfZkG89hMNTahVqL28OfYNjNyvRAj8x5ST6vkwjX+NwwhW98hf0h/hGMCk/XFXrSjNLOs7O6IENYJVnn3FORTpUQH8QeGr9ODHygu0wdEvyB3G+DakEPAMcRVhXWD5ZMYwlTTNdfyEk+7jxITCoBWGXBe6y02ZGWSviGRu2x8AtqR4NqGNFHXBVVvdAwzCls7t9iR55vMeYyiDdsjCTz0gwoKemaIBbzu4U4lLgjfAuBJgVpyCbPkWwvhuFptQsF0hsLWDs1WakHY8lLAdpQlQmYvkUqMubPKUQk7X3SlG8GXbs4Ku7OQlIEbl+A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Liu <liuye@kylinos.cn>

Invert the WARN_ON_ONCE() check and return early to avoid the double
negation.  No functional change.

Signed-off-by: Ye Liu <liuye@kylinos.cn>
---
 mm/vmalloc.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 03cce37466d1..66206de44267 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -5638,13 +5638,14 @@ static void __init vmap_insert_free_area(unsigned long start, unsigned long end)
 {
 	struct vmap_area *free = kmem_cache_zalloc(vmap_area_cachep, GFP_NOWAIT);
 
-	if (!WARN_ON_ONCE(!free)) {
-		free->va_start = start;
-		free->va_end = end;
-		insert_vmap_area_augment(free, NULL,
-					 &free_vmap_area_root,
-					 &free_vmap_area_list);
-	}
+	if (WARN_ON_ONCE(!free))
+		return;
+
+	free->va_start = start;
+	free->va_end = end;
+	insert_vmap_area_augment(free, NULL,
+				 &free_vmap_area_root,
+				 &free_vmap_area_list);
 }
 
 static void __init vmap_init_free_space(void)

-- 
2.25.1


