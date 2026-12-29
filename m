Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4546D606A682
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 04:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=siXyvnSW
Received: by kanga.kvack.org (Postfix)
	id 039FB6B00EF; Mon, 28 Dec 2026 23:46:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F2C2A6B05B0; Mon, 28 Dec 2026 23:46:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E69BB6B05B2; Mon, 28 Dec 2026 23:46:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B88EF6B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 23:46:37 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 14AAB1208AB
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 04:46:37 +0000 (UTC)
X-FDA: 85595784834.23.BA47F68
Received: from out162-62-63-194.mail.qq.com (out162-62-63-194.mail.qq.com [162.62.63.194])
	by imf06.hostedemail.com (Postfix) with ESMTP id 0AA2B180008
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 04:46:33 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=siXyvnSW;
	spf=pass (imf06.hostedemail.com: domain of 1045704958@qq.com designates 162.62.63.194 as permitted sender) smtp.mailfrom=1045704958@qq.com;
	dmarc=pass (policy=quarantine) header.from=qq.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798519595;
	b=kfREkRgGjwLpLdEZDu9LPMWZPKuOoRWyJQdf3vy8brZxNHeh5TvF2uyPCN8o/G6XAVQkI+
	A/3GR3/cLk9sv37rA/y8ETBF2di/NZvX2qwR2iFjKFUmw8jpQFIdHDkZV3CaxxXy4cN6b7
	9lFalfl7OFxyYnbaSBVJeKL5lMf1nJ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798519595;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=rheu3HsRELciHmGMhgOfkIbcstXK8T43HUWlpeMNoGA=;
	b=M1+IJX6WE2GhSv/1Ti9BrhcktZvlBYBkIaX3Bj/e88hNwOq9b1ffOZV1dZXY4yGOaueAk5
	Z32ao7hdNKgb3NeZ71hBgcjoBTw6u1a1KvDUi7wNE15f5brekitw2gAvSZ4aiYP3MkMwoX
	sGIqnINQOKwmEd5aQqyT3Mwp9lnmyjM=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=siXyvnSW;
	spf=pass (imf06.hostedemail.com: domain of 1045704958@qq.com designates 162.62.63.194 as permitted sender) smtp.mailfrom=1045704958@qq.com;
	dmarc=pass (policy=quarantine) header.from=qq.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798519588; bh=rheu3HsRELciHmGMhgOfkIbcstXK8T43HUWlpeMNoGA=;
	h=From:To:Cc:Subject:Date;
	b=siXyvnSWuOvxB+do96Rpn2tmIPjZVdi0cBNMIQSNAadlof2Na5l5gotPMvanvfUY/
	 BDOguL8CeJJc2V7hxoEYA5bAXDzTTkc5x1bwzfsX1AdTfZpXyrUvBzytt92CDB1oAX
	 s8qhYN/jsTOb4Z22mvOVFHxC/7CMShkvv8fSgCmA=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id B98BE00B; Tue, 29 Dec 2026 12:46:24 +0800
X-QQ-mid: xmsmtpt1798519584tqmla0bqv
Message-ID: <tencent_0DE92254B80801C307A0A1B7149CB6BAC70A@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25GayIsjfduyOoGwJX78C9pSP7p1OE+MvgqHtl8oMukqWhM43fNBr
	 pZhl36XRBeAyq/F08nY/7j7R1L2YZN4CI6iqZGGX+PIA0KPvRKrgaQkdmw+W5E4vmvzsBcmHQ6Tm
	 3j7qbBpSMjx+iF3urHWaIcr2ZljpbFyWbaqnHImvigVBgn17hGCnBTqoa+812df8PW9yuPhoRzhJ
	 AzQEKrnJAO2UxtWHKwfqFxLui+wAzq9SKr5ITmEb4qENPLVkiYtRfdrQNcLNTFr07xYrrB4Vj5rJ
	 LR0fj+a5EQzToHDXwAgjmOAulvMPbkJEb8hppYz5ishfXgr5Vb6GhmL9G/tA7/nRCREDJbmasYzq
	 peSo/Nl5SRQ4cC4jYlGL9qG4M7gpnE0u0BjM8F6LRmvO1vLaDxlUrN48NOK+sOcP4DQwNbRQPSvr
	 N5EeJ5Ak84/ChIwupnD7MKVDx95LNCl7WXhON292376i6tbDyq3iWAVt+f7kLaXX9rTq6pACbtVN
	 LGTnN3vHpg1pt7fkRmnjm53DflafnBNFVWMoBSupLnj4xEyAVwu5iDRzXTEM+/YSTpH+J0UMbpJK
	 RuonVvtShmI3vizs+CGQ1HN7RDiGny9vEZpn62uEtx1LRV2znxHb3pkoAObGCWSFfXEkwke5/xoO
	 2e7RAyqUtaMPx/jfZ6ar8Y6YSGEb8Ai0XzSGqzygMfYcrfZoww6FmKapbCynSnyo3YJdEJyvJjMU
	 32ZngO6pQvjROON9grxaxg+kh1B8zpo0LQm0qSYCGcs1VXOWOMURHQnbIkxm5SHabhewsJwvFY6p
	 iz1ih82LlyrHh3hyDLKvbyFOCPpDTafLzmNRBlWtK67Lqr0zCF2wGr98lxlyBiYe3wFM/lMyjp/y
	 b4VNx7XO9MhlV2tn0tbpqTsb0849hDqBPIsoB2i+bbhVZlKkem5IskV21uThdBvd1i6GBCihIj7T
	 /LnGkrQwbRxj70+7YcXM6fmUm1oEprg2vWbLA0MXgCbEs44wYR11JrJSPHE52dBaOL2x95yKG2Py
	 pn1GiOCM1rYUqlrVE/k9C+wkChHbG+nhbjcK/La8JYlzNwIPzozUnk7IAGocK3EO0/oQYuuiboYN
	 l4X8m+0BYJigy/QOy+r0DuX+xcMsoJVTk7Nrx5n3rj4vuKjfQ=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-USESPAMBG: true
From: Jingyi Sun <1045704958@qq.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam.howlett@oracle.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: [PATCH] mm/vmstat: use div64_ul() for unsigned long divisors
Date: Tue, 29 Dec 2026 12:46:16 +0800
X-OQ-MSGID: <20261229044616.23963-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0AA2B180008
X-Rspam-User:
X-Stat-Signature: qirg9wiqiwjby9odikmcgej3xe3nct74
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798519593-141777
X-HE-Meta: U2FsdGVkX192RcvwB7BjJ0twV3v2hvDSIHRLVpEyP5+iFxsrKMoRhjrzpmTgnTU9NseDPY3z2KaX3/J9LRLgq7F+wANwLkM59MMGjoDeNrpxpjX73F97NO5gCsJjwDRVXVu/J/XJr1GuR/SaQ7pokLDv2glX61dVqFE5kBNaaTo7XFCFK78CNVR/OmrQrejn+JU1Bs+BmodMeitjc0p/yzR3G2hAceoCbQkLLDJuHLbHbeF3WPfSj/QqsUfDMzocEM7M6d77ioEYC0UCJpdzoChknVsdiQtIC1B3p2460dtnhECkwV8dKnzwhOPUb4GwmEcaSgSwBMyzPrmp7Hd3ShaTlgEme92GW3Wzy3r+8OMICFxeDYKJ0KdNnOwXhOFYO/zJCOrBkx5vscM1pLrUBl8gf6zIGY/nQQliX86J6U1gla1/31nPJDduRsiflt/Lz8ydEHVMFTDl8jH6izhU6dwkxRcu6NB9LVf7Dq+2kydSFkpT4M2crCw69CR2xbm5KbYnEMx0tYAvAlVn6IOLHFydkNVvhsR9Msb/VjFYWatSHJxceEEtJSGZ0ccGGOS422xXegD5vV2yMGZKu6WVfNPO6AD7K6TAioHDHos+w8YI5aoYI1wMyq5reE4BFeDZNowsD+JwZUOwh/1+vnnWThMWmOgV8fEJa18XsBp5OYhZjj+ubaCYavZL8n+f7tZ08epvONAzLmLxDY+lPpQt/lHwfS2taUK/DwTFw7Ru7KcocUqBmT37BThU7zjC7F3fYe8pcBAGbWFpx4gntI/lGYg/DqvqGDw48IIzinprEmN2wQHv2MSUEEqucdEI0BrHXuZSW7dSSp0cVhugr0tJVI/zgROLiu5fEzlbsi+EBZ1tixzKGmoyvc20l037gMPmR8B61aEqXfr0K2Oxta7GxxFlGaBP3JnL+5yVx3jMgz/MDBv42hur9wyzb8t3WrYoHmEJHo+ZsyEaxbf6W86
 TtPVq/mR
 wAI+XbkpP+FmDMExOJxZr5WhD7U5aE2ol40i8JCQ599SsU8haRHlee6DGEgqrCeiNsMABUPveUl8AC4hhQwJ8vuHWNX2E9ovRAOVf1AckkdrMLTiSIuSplSwgsOxSs6p3KnUOo9p8jJVLONWfIjJcnnFpKsX3Uq25SY8AgQjRO1qm4WRP5FTpD/b4hEhYiTat5ysqJCKsK4tOGg9+H+eq2LPkxlfLBhvx7cyy7lq3oPsSa/a7OozLon2KnDsVSUfHTz+bgVGXdpRHsjGyaRIJzpgbCMphB3FvpSuwM/8cCq7BVARTHKWmB6ZUKJ+/gF8fbGGukvno8Dn4KBiVgvc678m9OYkrtPSpQg2m3EputFK+QM1/rZm75aXocjKHmQyHT6RCkQizfQL5P49DKwEdSxy/ErJAM69iNMp/26Q/o5I4AokkePEIwb0OaFor07iMOKb3vz74J6WlitzXlGfHYIX8wuGJubLw3kjKkrf7dz61QkFcjtG24nsKCQPMWmAHTAYDjMWRklfpQvewcS9SqEA/FpiCChKh3CUzXQRWo3W6ECrkyqWAuQEf0jyByaGmyrBc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In struct contig_page_info, free_pages and free_blocks_total are
unsigned long, yet __fragmentation_index(), extfrag_for_order(), and
unusable_free_index() pass them as the 32-bit u32 divisor argument of
div_u64().

On 64-bit systems with large memory zones (>= 2^32 pages, i.e. >= 16 TiB
with 4 KiB pages), truncating free_pages or free_blocks_total to u32
produces wrong fragmentation indices and can bypass the preceding
non-zero guard when the count is a multiple of 2^32, triggering a
divide-by-zero exception (including on the live compaction paths via
fragmentation_index() and extfrag_for_order()).

Use div64_ul() instead, which compiles to native 64-bit division on
64-bit architectures and expands directly to div_u64() with zero extra
overhead on 32-bit architectures. Also widen the multiplier in
extfrag_for_order() to 100ULL to match unusable_free_index() and avoid
potential 32-bit intermediate multiplication overflow before division.

Discovered by a deterministic static analysis scan for 64-bit divisors
passed to div_u64(), validated by code inspection, and compile-tested on
x86_64, arm64, and 32-bit ARM. Not dynamically triggered on a >= 16 TiB
host.

Fixes: d7a5752c0c19 ("mm: export unusable free space index via debugfs")
Fixes: f1a5ab121057 ("mm: export fragmentation index via debugfs")
Fixes: facdaa917c4d ("mm: proactive compaction")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 mm/vmstat.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/mm/vmstat.c b/mm/vmstat.c
index c6beac6..532c189 100644
--- a/mm/vmstat.c
+++ b/mm/vmstat.c
@@ -1131,7 +1131,9 @@ static int __fragmentation_index(unsigned int order, struct contig_page_info *in
 	 * 0 => allocation would fail due to lack of memory
 	 * 1 => allocation would fail due to fragmentation
 	 */
-	return 1000 - div_u64( (1000+(div_u64(info->free_pages * 1000ULL, requested))), info->free_blocks_total);
+	return 1000 - div64_ul(1000 + div_u64(info->free_pages * 1000ULL,
+					      requested),
+			       info->free_blocks_total);
 }
 
 /*
@@ -1147,8 +1149,8 @@ unsigned int extfrag_for_order(struct zone *zone, unsigned int order)
 	if (info.free_pages == 0)
 		return 0;
 
-	return div_u64((info.free_pages -
-			(info.free_blocks_suitable << order)) * 100,
+	return div64_ul((info.free_pages -
+			 (info.free_blocks_suitable << order)) * 100ULL,
 			info.free_pages);
 }
 
@@ -2342,7 +2344,9 @@ static int unusable_free_index(unsigned int order,
 	 * 0 => no fragmentation
 	 * 1 => high fragmentation
 	 */
-	return div_u64((info->free_pages - (info->free_blocks_suitable << order)) * 1000ULL, info->free_pages);
+	return div64_ul((info->free_pages -
+			 (info->free_blocks_suitable << order)) * 1000ULL,
+			info->free_pages);
 
 }
 
-- 
2.43.0


