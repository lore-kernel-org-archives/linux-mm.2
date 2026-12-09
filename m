Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14430606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sNdqTunA
Received: by kanga.kvack.org (Postfix)
	id 998826B05D3; Wed,  9 Dec 2026 04:27:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9493C6B05D4; Wed,  9 Dec 2026 04:27:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 85FBB6B05D5; Wed,  9 Dec 2026 04:27:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6B2E16B05D3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:27:05 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D9196C0377
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:27:04 +0000 (UTC)
X-FDA: 85523915568.16.B9920AE
Received: from mta0.migadu.com (out-3.mta0.migadu.com [91.218.175.3])
	by imf06.hostedemail.com (Postfix) with ESMTP id ED832180011
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:27:02 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=sNdqTunA;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.3 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808423;
	b=PYVH8NFK/iCXXWiQHsgaG6UuZjwvcr9WLMminzeJtlv6dZco4xkOpqESm+D2sTxZp099yw
	NbxEL29nJc+aq3nbJ3YYu96PD/Aip+8xuqY4z3IRB1mvQrUMX1RZupidsi4QVuhMtKQbN6
	o/X26S++Q1lK3oBgFUtSNS0GLhj31mQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808423;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6Ny1H+WhbwPqaXRFSFnnQba1gzY0uC129KeLm7h2cPM=;
	b=PaSqXnt5IBHWvmy5RvOCCTMDB+mLBHpirJxWHFneNMHsrPR3jauAXiCzl4D4jQtGGJawU+
	z7ZKEEAherpI/kj6DzV/pKV/Zh5d2ffM4B7hFhjz6DpnfC3hMthKdqvjYIOxQA1sRKX+hb
	tXIEHXeKheXEz1aSKnxGlF21Ix83/Fw=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=sNdqTunA;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.3 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=tSdvICHCcCb/RMk3bnzwerDv17iH+0XCBcRgZQK3Q0Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808421; v=1; x=1797413221;
 b=sNdqTunA45xXO4heqbFkn22iLG/DBg3awvscq0nVzBg+5gZUZkAIC9U+JzP1wiADKffyoRH3
 BusEt8vRBFotTkawAhOHEg0/5DuMx/vWptNFOK2GVXpwd862uuvvKwAhN3wAWuOfHJ4WUBHAPx8
 I/saXjbA+vvKxmollweCtaE0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e728de18345df9f5;
	Wed, 09 Dec 2026 09:27:01 +0000
X-Mizu-Trace-ID: e728de18345df9f5
X-Migadu-Flow: FLOW_OUT
From: Ye Liu <ye.liu@linux.dev>
Date: Wed, 09 Dec 2026 17:26:48 +0800
Subject: [PATCH v2 8/8] mm/vmalloc: compare addresses directly in
 vmap_init_free_space()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-vmalloc_cleanup_1-v2-8-268ff3a99df7@linux.dev>
References: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
In-Reply-To: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Ye Liu <ye.liu@linux.dev>, 
 Ye Liu <liuye@kylinos.cn>
X-Mailer: b4 0.14.3
X-Rspamd-Queue-Id: ED832180011
X-Stat-Signature: pw8aapmk1eyidu1hfi1g7mcgtgbzwxfa
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796808422-196564
X-HE-Meta: U2FsdGVkX18Uk7f+84Nyb811B+cmH4EBVckN1suXDRNIpTfpUYBC0m5HpjMfgoCUApQ9RjmA+EPedubs3QHJGvDyVLuD8l+6lwhf0lowYGtHxKmn14wIhCge+OLwypwpyJRIEIWj8Aeh3pj0It/O6doH9TwGC6ILBPbczFTT2E/P7tLPvell+GvyVlX4FCZ2bzm08uhNzTjSA/vre03cPA917XY6JrBIlWJjm0qKNL6qAfFV3JfXX7J7pnpu8ZWICHTNnRb0inv/8U9EpH0uSxNvdIp16xnngqbLAyQtYnMGe6AipAAeAUEJMyzc+PZAO8oRb2LF8lpngEzQ0PCFMx4lJ7cE6xSD8QdRJQI7Nu8Vu5nlBEjBaYDIdaBciqM3JYLoibxe/bRdkS7orCt8cOntckp+QDJIkaGsxUfehP5g3lzeLKdbnBMu2U7RHYs4qkXKVJSocyxpecULwN7tAEhz23gDd3Z1LPSlPAttwAf6a+9UUanisQzd0cOI0w6XzSJCq+dEvlhPvjwSNJN3uo1AyaY1Nld3rko9dNfyr+5LTSCJKOzocJUR1wwlPYYKYQe0wHFTG/khtlLavZ1JcERKRYgY1tA8m0AKZP2NL4kxNKk8z5uSV9t51WJFQsetvIXCTcX4Au6mMRdQR/ry89/lOaa9SQ4UkVH9kbXALBgWgDVbA5bvs8b8ZwXzONpXcJQL5S6zyg9FphwS32fC8ngulGNJoSfb223LbPPA6/nM69sNh4lwnvqhEmirVEVtMVqIdne92qa1tY4LAwK9W5+0SYSNM/nWEg45ikIeXMX/FFXu5bfbIx5iDbNkvJoLFEcCO4J1rVZhtXZ44lowUWeXQK6JOIcXxUcXCu2C0lYG8jyW8CPjg/JMO9t4W8P/YD+taIsV6OPxQmeBGFksEa4vl2OkXuTZqNpGS93zC373benV6Gh+tD8r3WitUsdIgZKKLuWmGwkRomRSmOu
 Ui7muTqa
 0RqeMNvvc1KHl7HmSu8+7Apu1O9jXkNLvldEZoCAVzseKaWldNoCv1d9Kd1VRYHFufMRniivm0ylFrLMfzhfK4LsX3f+mF7LcrtFdUN2/RI3wW48xh1aAxH6grqkIWqAKHy9fTNMGnZi5BMNlrrh7o2EDOe7NduIFHG+SGqyG00mMW0Iq/uaUfOAR0bszOZABhqPdKiaFh5NmKA7bFwInYY1avtka9F5D9dANhVHQwhC+gnxifbCRM8rgMrrJMYbQzArM13tvweYOL7iDWWV/NuylXDkU3tflyyn9ueu4+PIlaRt7i3jCeKVAth6fXbpwlg/w0YeSYs4lIGsVeZ3BV+255ofJjMFvU2m5J31cxNwZ07FWXzysXYDfo4TWeXDCa3tkRasY6ktPB7zUvAQdKZnFi1T+XyOb3GwxD51nsHZM0AhvdQyj1c94m4/8g71cs5jjWqTTihJMxc4aWgq8v583Aow184FgzBD31TtLBfZ2hYp9n9AbSCmL9N0Qzj5fbxZN5W/IE0wCmug=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Liu <liuye@kylinos.cn>

Use a local variable to avoid the repeated casts and compare the
addresses directly instead of relying on unsigned subtraction, which can
underflow.  No functional change.

Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Signed-off-by: Ye Liu <liuye@kylinos.cn>
---
 mm/vmalloc.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 48b0395ba890..2152885b15b3 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -5663,14 +5663,15 @@ static void __init vmap_init_free_space(void)
 	 *  |<--------------------------------->|
 	 */
 	for (busy = vmlist; busy; busy = busy->next) {
-		if ((unsigned long) busy->addr - vmap_start > 0)
-			vmap_insert_free_area(vmap_start,
-					      (unsigned long) busy->addr);
+		unsigned long addr = (unsigned long) busy->addr;
 
-		vmap_start = (unsigned long) busy->addr + busy->size;
+		if (addr > vmap_start)
+			vmap_insert_free_area(vmap_start, addr);
+
+		vmap_start = addr + busy->size;
 	}
 
-	if (vmap_end - vmap_start > 0)
+	if (vmap_start < vmap_end)
 		vmap_insert_free_area(vmap_start, vmap_end);
 }
 

-- 
2.25.1


