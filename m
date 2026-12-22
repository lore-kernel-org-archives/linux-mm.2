Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D83CB606A68F
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YrgTmIg2
Received: by kanga.kvack.org (Postfix)
	id 3E6616B05B5; Tue, 22 Dec 2026 11:11:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3BD836B05B6; Tue, 22 Dec 2026 11:11:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2D3866B05B7; Tue, 22 Dec 2026 11:11:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 03B706B05B5
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:11:18 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7349D41921
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:11:18 +0000 (UTC)
X-FDA: 85572108636.22.31774F9
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf22.hostedemail.com (Postfix) with ESMTP id A2AA8C0007
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:11:16 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=YrgTmIg2;
	spf=pass (imf22.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797955876;
	b=iMSeoRYA6BnAba0xpzuJJ3lxMRJclnfRLZ0v8lcQLRh/GPDRlvkiSvnz7Sh0YH9rHlaU5O
	8IWHw47szHQ/4c4mPxuLMVXINIi7cdIAqmz/YFLWzNZwjkDlNz7mgV6cFDnlvjqYD7rErs
	+j5pXUf0Is7QcT+3uAotK1PqoV8XvNs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797955876;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RlLp6KMhpwrypz1JPSS1MMORYvyTe9M+/1KWkyYONxE=;
	b=VQ8sk+ccWvupedg06/n8aQS6kmaUKrDmQCcOAVb1CsrPdpobQO8BPH9AvvUhLjXoY0hnNg
	WxxqYOaXv7JlS/LkOv7B6m8PzD3xI2+dbZfnezqXqci1zmCnvP1ME89NhD1uDoNrDgbk7h
	mt3tpbg5lfmyXYY5VIWGhBcFE6/x878=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=YrgTmIg2;
	spf=pass (imf22.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0672A1576;
	Tue, 22 Dec 2026 08:11:13 -0800 (PST)
Received: from gaia.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4E1513F628;
	Tue, 22 Dec 2026 08:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797955875; bh=IT1HGPmIdsOLiOmM3YGBKvBDzt1nkyKXB/s4hcvwZZ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YrgTmIg2fZilLW9MUEmwOTMf4C+Z+joIgOC47lHCC9Q8lbcXkuxaSEoKm0+bTr6XV
	 q4pvQLHQ0lXTE7lQmwdxKSodnF6EXLjUWb3YjmPrK+vBPzIQQXsQC+vpgVTWrLOvRY
	 39GGt/glTE75t5PEPAughXzv4iknelSscGTbfvyQ=
From: Catalin Marinas <catalin.marinas@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Weilin Tong <tongweilin@linux.alibaba.com>,
	Keqin Zhang <2024302183046@whu.edu.cn>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/5] mm: kmemleak: track partial frees until the scanning has stopped
Date: Tue, 22 Dec 2026 16:10:56 +0000
Message-ID: <20261222161059.2390225-6-catalin.marinas@arm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222161059.2390225-1-catalin.marinas@arm.com>
References: <20261222161059.2390225-1-catalin.marinas@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: qpzixyrcadbt7nriufept83qw78w4st4
X-Rspam-User:
X-Rspamd-Queue-Id: A2AA8C0007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797955876-38223
X-HE-Meta: U2FsdGVkX1+73YfdTRKyZULO3x8vd1WVgjqD81rbPNQ7HFxwCwMba2oO74HFW36xA3a4px34UY9sNYYhsrOMqY9WtDu4gAgg/IwU2p7nOfQaEFomQa1KMMyceXvKQFNHHo28ikAWe1OAmB8bZEx3+wyRNhklsQbHIcsm02idM8OVu6f+V4HbheW6zg2IfAmhrvP+D0TZ1OEzcwSgpCQVpnOYEWRF4Br7IHTbVIBoNum5DUS2kddwIAsTEjEtk60aNG2Py6XyZtUHdGZ8Yq46Tz4H5nIzlbbPC339IXORHaUGFHzIpUp1Kg/sVhbvkeCOhqz5EDKwrocTWdx5Hit3GyFFpfUWCKNziwo8sF5K6fcr5sWgA2uH+nAwQph3J8f91iIlZ/zbHtybtTdBsQ3xBDEZG5/SJBDJ/Ro5e7MvlYRexXHagXZ+Xh284rDzxfqoatnXjgIOUHpGpgkZgwR29vhLIDlCJdBpHFHKLL9FTncvqquT3hbKCj/1Ovx2RoeOQFphj5ExaasWlzQYB55ZXLsHli4Srn6kRm5Jb0FfT8HGIMEmw8I977lDSUBMFWw6aPL+A0Ey+6QQ11p8pSTb3YsUq1IqaSA8mECB7dgkeqx6oQz3I8XDODns3W7+ioBMmnDSmBi4QEzWE1OvgLWUkxy9WenFzU9L1aZpPRYEy51vaHEJIU5umKBrnj9n3IFvpWZEpvz8+ubVsHkXg/oYtpWVm9nz4lHC1rfmGi26DYQU+V/aafTs1kVMjsZHR51mXjQJ+bNkQtMJZfH8KrZqcFKAYievB5l7fIho8kxSFV6PKGEt79vfG/liVaNPNnmz3jDOJc/jQ/F5YF5BvXm70ihv2CGJN55X/g3YWOIZuDEmCQJ+XMc97E0bvrGQelO0d/wwnipR11lgDifDPMhaSqwzre41L3I2TATyoMWDOnbHOhszgVFcq2J7aplHj2ApwcLiJoUgzitJ2VtAkuG
 fuqOu713
 RVXxbpsSeFtOxMdQMXgagLDt+KyWdu+K3qHyOSTrraLgGoXoygQhpfdkcMDYaORelpW6wihLhSZPqEL0kQ3+KekOq4SFNmeJV1PrxhKOJlX+rF+PiHk0ute7Jo3wLCNkabcfS8VBqvGZycw7s/7JpejsSPJcvXnjxynsrnvUDfYxCtNHXKwGw7IcZPkTPuNvwomFvnDlIsZz1Aq4WJgCWFNHm6GfREDLyNSRLOCAf52PqfyMZB+pHFZ0WaHBuikgwFNeK/oxy2NxdBInaM+U7PGhmb8q0ClL+20bagLB3ttRRPwcLTFNMAnW254Pt+mFp0PjpVGpV84yBQh/C+qyvxyEw/12TeZ/4ci+gVLmUNDdaWm39fYCxxVJiKJL8bjCq6TRmt8J87Qf+llxQ/HH64ffJVveS6B+CpdTxj8OM1ARoZ6eipcWiUsdkY5X+/o1aASYQgwsOuzcF3P8IRnqzvNX/zUZMkSNJ2JOiwY76F9ZiVPquHss7Jhi7tBJZgvxLLwJrB16tOBthmw6Kn1oz5MAG3d+fR741AgB8AIFIC4rM0Sk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kmemleak_free_part() does nothing once kmemleak_enabled is cleared, even
if a scan is still in progress. Similarly, delete_object_part() leaves
the original object in place if it fails to allocate the metadata for
the remaining parts, which also disables kmemleak. If this happens when
vrealloc() shrinks an allocation, the scan can access the unmapped pages
and page fault.

Use kmemleak_free_enabled for both partial-free hooks and always remove
the original object, even if split metadata allocation fails.
__delete_object() waits for any scan of the object before the tail is
unmapped.

Fixes: 5ea8ec74c57c ("mm/vmalloc: free unused pages on vrealloc() shrink")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-3b938e86-d841-4808-8931-cd320d86f1c7
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
---
 mm/kmemleak.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index d04372931f3a..a85c8697de87 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -922,13 +922,12 @@ static void delete_object_part(kmemleak_addr_t ptr, size_t size,
 	kmemleak_addr_t start, end;
 	unsigned long flags;
 
+	/*
+	 * Kmemleak is disabled if these fail but the original object must still
+	 * be removed as a scan in progress may access the memory being freed.
+	 */
 	object_l = __alloc_object(GFP_KERNEL);
-	if (!object_l)
-		return;
-
 	object_r = __alloc_object(GFP_KERNEL);
-	if (!object_r)
-		goto out;
 
 	raw_spin_lock_irqsave(&kmemleak_lock, flags);
 	object = __find_and_remove_object(ptr, 1, objflags);
@@ -942,11 +941,11 @@ static void delete_object_part(kmemleak_addr_t ptr, size_t size,
 	ptr = object_tree_addr(ptr, objflags);
 	start = object_tree_addr(object->pointer, objflags);
 	end = start + object->size;
-	if ((ptr > start) &&
+	if (object_l && ptr > start &&
 	    !__link_object(object_l, object->pointer, ptr - start,
 			   object->min_count, objflags))
 		object_l = NULL;
-	if ((ptr + size < end) &&
+	if (object_r && ptr + size < end &&
 	    !__link_object(object_r, ptr + size, end - ptr - size,
 			   object->min_count, objflags))
 		object_r = NULL;
@@ -962,7 +961,6 @@ static void delete_object_part(kmemleak_addr_t ptr, size_t size,
 #endif
 	}
 
-out:
 	if (object_l)
 		mem_pool_free(object_l);
 	if (object_r)
@@ -1235,7 +1233,7 @@ void __ref kmemleak_free_part(const void *ptr, size_t size)
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_free_enabled) && ptr && !IS_ERR(ptr))
 		delete_object_part((unsigned long)ptr, size, 0);
 }
 EXPORT_SYMBOL_GPL(kmemleak_free_part);
@@ -1426,7 +1424,7 @@ void __ref kmemleak_free_part_phys(phys_addr_t phys, size_t size)
 {
 	pr_debug("%s(0x%px)\n", __func__, &phys);
 
-	if (READ_ONCE(kmemleak_enabled))
+	if (READ_ONCE(kmemleak_free_enabled))
 		delete_object_part(phys, size, OBJECT_PHYS);
 }
 EXPORT_SYMBOL(kmemleak_free_part_phys);

