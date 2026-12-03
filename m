Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7979606A697
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LjNPS1v5
Received: by kanga.kvack.org (Postfix)
	id 2EB196B05BB; Thu,  3 Dec 2026 10:25:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 274376B05BC; Thu,  3 Dec 2026 10:25:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18A9C6B05BD; Thu,  3 Dec 2026 10:25:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E4CAB6B05BB
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:25:23 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7E737160718
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:25:23 +0000 (UTC)
X-FDA: 85503045726.24.B378EF9
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf08.hostedemail.com (Postfix) with ESMTP id AB56416000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:25:21 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=LjNPS1v5;
	spf=pass (imf08.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796311522;
	b=IdO+BG8vxmhAy+Hhiu/ltLSjAmFH2yTxk06JF1T0R5LDE6knkI26YI0yUwaIJ+TCIP7l6K
	Cb3O1y02HNee9d1ZUJVnIbwAB/asT0KP4Cj5oOEFh7rPbAvaRyvyepGcepm5v45xv3+QIX
	qHT9DN3o8hlICujAuzy8Mmmm+Zr9xiE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796311522;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Tt0yyJtOeJR0WJNwhNYI3MLFCnm17bLbGQmeXDL/CPY=;
	b=gmiHC5cPByzHt9GAXKEMVyCeV/xfRYfyJYgSFcexNFiZmA6bFviSAamPjD9d6WCGzR4tK/
	qLI1Mwkv1Yr19Nx/DSFgIwRw8V8D5LvAtBHCZz68kv1C/vpAbAobj8I2LjI7vGQm3iJfZw
	ovyYfzcKHLyxtKLwMLMnpsmyg42Wq8E=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=LjNPS1v5;
	spf=pass (imf08.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DBE5214BF;
	Thu,  3 Dec 2026 07:25:17 -0800 (PST)
Received: from gaia.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8DAEA3F7D8;
	Thu,  3 Dec 2026 07:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796311520; bh=bNOD+ei4BO/TMPj3INlilNukIhE2xZs/vrwRkXJdX0E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LjNPS1v51+zYL/CKlLdt9eu+ZS3aL33khN2bhn7bujacZ+Kp5TvEN/LTWysoeC4wB
	 uFdPPf7/HfCxtQfe4d/1Y6cqBfPQmOkgl5kyc+hrIhudW+nTgLjeB/Hjtim4lwqId5
	 /q77KX2J+QcVDctakxeOt8m5Dod6oVaoutKOyZTo=
From: Catalin Marinas <catalin.marinas@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Weilin Tong <tongweilin@linux.alibaba.com>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] mm: kmemleak: take kmemleak_lock in the disable-time object cleanup
Date: Thu,  3 Dec 2026 15:25:12 +0000
Message-ID: <20261203152515.2270778-2-catalin.marinas@arm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203152515.2270778-1-catalin.marinas@arm.com>
References: <20261203152515.2270778-1-catalin.marinas@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: tc8hsemmds6bbfpwcxo617g8z59cc548
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: AB56416000E
X-Rspam-User:
X-HE-Tag: 1796311521-385574
X-HE-Meta: U2FsdGVkX1/DciO4hdLUkrnifEDCyYATbb4yY3xt+mhdRhoAlnlvXi3vEnQLwBijSRL/bUFpGZ+EA0MCNNhXlPbrUz+vVQmZxkwaD40bVrr9BcD4QU2xlhsHjc/lrReaO1o1PsWmvg8rHjnRg1AERHUq5LmXATh2UHpQIloPabdANu2L3o9I6/7r7ZcalgdOUQZ2zJEttCtj9dy44cnA94N6WTNL89Dov1QCQrRYWxCRWedGAN/esCKipFU1J2y8jaJDtHEerv17I+4QhzGAlu6AQ8nkdxGv1gLUesUZ8PMpfzPObtBIktqWm7F/+3Ib+AIc8zmOZiK7LFeaGkXC8LpL3nZFTyuwAcui4LZADhMEzW3W+VzDSpYqysh8nD1BrnNQeC4FKX2/KdCPd2jz7kF9cP9Z4t5bDlHQwr6VTMb91U1oRjFFSGI3+Ea6l58h4YI1PgXttpM+IzPGgAt4qqmhMy0iVJ3gCoxxLDsoCziErIqaOjDLUQKZL3hG+r+XjwR7sHiQ9V3Cvr4m8OrC7aByt4GNR7Q1uv8PhEF8i1fesY7ZbDD0VYaN7lZ/imWLPVmuLm53hrimKk93cXV3wg1hUpjtqKV4R4BArEL5vWWxnqI5U3dt9KX3CWfuoBLdyzEp5rnJXbTfwH9bchxDKpPXPkkoq2JG88aS8G7tgTZZpE6NiwwWsyUuWKz+7AecIvGByBsXvgdrqVgB2GhEHMeTv6lJxpP8toiN3To0UfMIaLis2WJEBB93lHnINfffuZVVsHt8u7qUckVn7Ugl+t931r8586P1aCgrc4Z0dwVNOL9LQcz1gwH+2yYoLiensMS/XU2wc22CGTno4cQ8VXEreOLr5m75wcHrrmjTm892+Ei/kbdab06KuHc/vdKuJU4M7C9c20aOTcNaI2v85bhc/9T1wYKyk9fT33MCR9hKBwPHhnLfiYKBUSsqq8OPtbVWoRD7kdMjQ/boaDA
 NfLgsRRy
 rsmmHxK0kXhCSubGZjY5TTyqgARiw5cYDxBXr/duY6rWf1SIBNo0xS9ojk8atW3bGlUYog3z+JbQpK6ha7znlg+iIKWWcTNBtI/bwa0JLAYI3v8RNizacCNgdB7iR7vCs2mURtoEgJuUnXcsB1RmKGaiiO87jdttFcKsCZg/VvsgtW+xQBDQCSj/B/3WT7lFrvGGDeF2iS9+tsCsApPzhPHrW/Zp/m3K+wbgN7kR2o0/RRMvWkF9hSdif3hTXVIQegjBvY/NySeZVbgJ2BKmu/1p4ahlDBG3OuxW44W+hSQeKasylijFFmtpEJTk6ogS18ePsXkGt1Rqi8LQtEPqPRfULBp5LgR5kvMDs4wvSuBkjQ+hNnl1H03WgJVH4IbKPP/RLTj5oZsDNd0BBCJPFw4EL6JcOCLTj8/4/vnVNsqw9oziYcuFkz0c3KPTz8FmMT156rDdpE2vsVkCQZ33LczokSkdN9KW8xFwok6hr7ECftpdQ39LHzfFBmbPlsxH1kgMSESTUzZHwEK1s44qYeYVgwrPUx93zootcds0elIePSJUFxU/cFFfq4U4LRrZR45yCr+udTCksTF6N4U2a5u53DKluT5jUpfF8mivVkwgDaB9O8uxMW+0Cyg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__kmemleak_do_cleanup() removes objects from object_list and the object
tree without kmemleak_lock, assuming nothing else changes them once
kmemleak is disabled. This is not the case:

- a "clear" written to the debugfs file before cleanup_work has cleared
  kmemleak_free_enabled runs the cleanup while frees are still tracked;

- a "clear" written while cleanup_work's own cleanup is still running
  starts a second, concurrent cleanup;

- when kmemleak disables itself, e.g. on an __alloc_object() failure, a
  kmemleak_free() or kmemleak_alloc() that passed its enabled check
  before the flag was cleared can still update the tree and list.

The concurrent updates corrupt the tree and list and lead to a
use-after-free in rb_erase().

Take kmemleak_lock when removing each object in the cleanup.

Fixes: 2abd839aa7e6 ("kmemleak: Do not corrupt the object_list during clean-up")
Reported-by: Weilin Tong <tongweilin@linux.alibaba.com>
Link: https://lore.kernel.org/r/149d93f2cfe20d355f4d9882ce2bf99030217772.1793871596.git.tongweilin@linux.alibaba.com
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-d5496447-37ff-43f3-81ed-e1a5616df463
Cc: <stable@vger.kernel.org>
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
---
 mm/kmemleak.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 20c0eb41c873..9c2d01fd4113 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -619,7 +619,7 @@ static struct kmemleak_object *find_and_get_object(unsigned long ptr, int alias)
 
 /*
  * Remove an object from its object tree and object_list. Must be called with
- * the kmemleak_lock held _if_ kmemleak is still enabled.
+ * the kmemleak_lock held.
  */
 static void __remove_object(struct kmemleak_object *object)
 {
@@ -2473,15 +2473,25 @@ static const struct file_operations kmemleak_fops = {
 
 static void __kmemleak_do_cleanup(void)
 {
-	struct kmemleak_object *object, *tmp;
+	struct kmemleak_object *object;
+	unsigned long flags;
 	unsigned int cnt = 0;
 
 	/*
-	 * Kmemleak has already been disabled, no need for RCU list traversal
-	 * or kmemleak_lock held.
+	 * Callbacks that passed their enabled checks before kmemleak was
+	 * disabled may still be adding or removing objects.
 	 */
-	list_for_each_entry_safe(object, tmp, &object_list, object_list) {
-		__remove_object(object);
+	while (true) {
+		raw_spin_lock_irqsave(&kmemleak_lock, flags);
+		object = list_first_entry_or_null(&object_list,
+						  struct kmemleak_object,
+						  object_list);
+		if (object)
+			__remove_object(object);
+		raw_spin_unlock_irqrestore(&kmemleak_lock, flags);
+
+		if (!object)
+			break;
 		__delete_object(object);
 
 		/* Call cond_resched() once per 64 iterations to avoid soft lockup */

