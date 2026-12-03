Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9AEFA606A333
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XyuI3HkJ
Received: by kanga.kvack.org (Postfix)
	id BDBD36B05D5; Thu,  3 Dec 2026 13:15:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B65726B05D6; Thu,  3 Dec 2026 13:15:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A54D36B05D7; Thu,  3 Dec 2026 13:15:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 785E96B05D5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:15:36 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 084D3805D2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:15:36 +0000 (UTC)
X-FDA: 85503474672.25.A49A8F9
Received: from mta0.migadu.com (out-79.mta0.migadu.com [91.218.175.79])
	by imf27.hostedemail.com (Postfix) with ESMTP id 0BDF540006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:15:33 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XyuI3HkJ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.79 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796321734;
	b=toqstxYzFaYgct4kRlsjfjtDBidsneHXPU7SKWdn2/3cAT0woAvKGkHmK78QqRhoAr+kkN
	aiAy5ovBsjbEdU2x5JsCM+rmpUlRYbYizwCJFtlreryMSBn9hSYiEMWsC3LL73KJ+QulRm
	F0CVyvbErR1SeIuct9C6pXsN6rGCEAU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796321734;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u51Hml/815ePahubt5eraDjyWhN8XWrcXLCipnDWDfY=;
	b=Zl9NIwpSKfui6fAG0up7BAZIVpsAu1T9lCzH72YZRLIWaezu08wsHhGr5NhNoxmxnjI1A7
	sfYYPVewiHfhX3wWq53egDPb5hR5qiiw6SEmU1H8jRxNpASjlLCVzIEyCbCrpwxzURiWB6
	MbAXqcKdWVXKeJ5HVFbfbAluWC0VG4I=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XyuI3HkJ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.79 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=DYIuPaX8WaABvU3h5iqlbjvq6DL1qcAJc+K5TrFbiEA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796321732; v=1; x=1796926532;
 b=XyuI3HkJ5aU4BtR8cWD5qEmGIedMT6S/en22RBXcRE/+9t2KrRpQwGHEwFIqewjEILfUSIxj
 iic5ieHBqeYxjpbc7Eo0WIkEXAmakX+ykN4Ws5AkTKGmnquu/Ut233svRVqxJw6FqM5AwmoPOSS
 kX7SKP7zT/9ipeP6+dzW/I7Q=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 1d761d2cec22f162;
	Thu, 03 Dec 2026 18:15:30 +0000
X-Mizu-Trace-ID: 1d761d2cec22f162
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	hannes@cmpxchg.org,
	corbet@lwn.net,
	yosry@kernel.org,
	nphamcs@gmail.com,
	muchun.song@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	hughd@google.com,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v2 19/32] mm, swap: do not charge zswap-backed xswap entries
Date: Fri,  4 Dec 2026 02:13:06 +0800
Message-ID: <20261203181319.901844-20-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203181319.901844-1-baoquan.he@linux.dev>
References: <20261203181319.901844-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 0BDF540006
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ozr3yad81674fiisqorgj1fjanks8s16
X-Rspamd-Server: rspam07
X-Rspam-User:
X-HE-Tag: 1796321733-686088
X-HE-Meta: U2FsdGVkX18P4ZFY3bJNIVPDqB3EHB9z2Hz48xO+pxvPDlKyawQPPWhRlr1MwVSNLVVv633WNhmfQIWsYdA4DV4XgRvwzh0tDTjeRm1HjY1FFg4ZzqWvqVfYjFeiDS7vHX2E4pVJiBNvnMPzeJ5qVKJNdkRDFaTbDfYojAL2tvceONEaiAioxK0YzR8FNvYExUuwTbuwYa9Xvi5TXJb9xV13/4gjCuyDDcMGXQhE/CSkjSkhgIK5NzYeB2vlRIzsVQqtKO0nbzx/ryndqQ/Jj6+iCWRNOx7/nCYazAoifLshqcmqdqmGug2Di/9BSyT5JTLMPophA//q7/ayfOLUCfGhGTzgbgsfULl0dF3DIwt6FUWfP2ymtNb51kGTMm+GWQC+N/lJR+lrzG7ZTb5pmFmFtrFSFMHisqdQ7pIfSavg7joEvzy6eN+nM4F58D/PDacZZrrFf+W9ki7d1O3N9753LKsH4ff33B8lzywt2jlHcaeeqUAmREP9BEa63mO/CdA+QcNUSWwsVv5l/1wzPd6PgqIpldASHgL5MchlfLu1PaGmtdH/vK+Pih7S0yWm3V6yRa7NTW7whDig1JyldjUSsJMUnI0omc5bPr7EYJ/WUJDrMldp75bwk8lexQAxwDIAGfn6NgbLjDd8y9gHzVnMr+q0Wp6lOVhMaDvakIEs4SFeZrSVrP3bf5xrUS0Fx3+wHwdoEXpi+HL+sJUacZxRow+3CFP2tdAIy5yjnOuoIAd0MFSST0IoZ9nQWcVckMxsQ6ter9F+BWukeUgX1apr8T06boNF9LvHUoIwRS41I5Wm8W4ins4g2S7UEzq1grn56JE4fHW46kmep6IdEOrVrFfzHv/8uPIkK6xgmt4u7T/lpdO3jgQdyuEVC97KEfjeoSKxmobANXHn2vhxGhHZaLlvHHIaubwDQHzO7Ejkfec9CE3Yac0pQyAIcRx6vHGUZLPMJCBHykvexd2
 Q3kLYqQC
 qMccUrzJskMd0zJrrRjF7oxCUMTc0fU5d7d9wO9abyExQbj1kLe4FzJ3vMZ9pQwFSVbFjT0SkCoyytTs2H7/exIMiN+MO4NXpsFeFUbJtnpRJ6f0I3979ZDAvbONjVruHastz8uM9UUSRwFo126B5ZN5hgSCJH41kShlm2rtB9Re7b3d4/41cSFH1SYhMUYix0aSj4K8PXijP8AFKmxJjNho/4uLCN4Y6S/ws4C9wkzobcoJr3Tha9wdavu15MUmQzxCXVNuvUa+0m68+xd+udmNDH1rrmdywmTmsDXPR4kmey+VtuvBuC9Kq/k3mgzYXVkK8s0rXDmxZfuRbX3Mo/wqCcmKbKGVfHprZf9DRjCDU1JTkTMzl3WzEexIl8Jg1ZN+MvCMdSin75bt5MB7xHcxfNetRDMesHNwsUXpZDH2C4YHUMPyPnUosGMRQyjg8HvaN6kouSXU6jAdIGRw9cG1KKmuH/PSzt6xqNxgTU3/QO00j7UOGzg9fmZvK9nH0Oarz65E05yBon31Eh3rqhsGo1Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nhat Pham <nphamcs@gmail.com>

An xswap entry occupies no physical swap space: its data lives in zswap
until a backend is taken.  It was nevertheless charged against
memcg->swap at allocation, as if it did.

Record the memcg at allocation but do not charge.  The charge is taken
when the entry acquires physical backing, and released with it.

memory.swap.current therefore counts only on-disk swap usage, not
zswap-backed xswap entries.  A cgroup can reclaim its anon memory with
memory.swap.max set to 0, provided zswap is allowed for it.

Suggested-by: Johannes Weiner <hannes@cmpxchg.org>
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 mm/swapfile.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 3ac91e88c24d..313aa2af0b73 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2235,7 +2235,12 @@ int folio_alloc_swap(struct folio *folio, bool may_enter_fs)
 	 * The owner is taken here, then charged and recorded.
 	 */
 	if (mem_cgroup_swap_get(folio, &swap_id)) {
-		if (unlikely(mem_cgroup_swap_charge(swap_id, size))) {
+		/*
+		 * An xswap entry has no physical swap yet, so only record the
+		 * owner here.  Its backing is charged when one is taken.
+		 */
+		if (!(__swap_entry_to_info(folio->swap)->flags & SWP_XSWAP) &&
+		    unlikely(mem_cgroup_swap_charge(swap_id, size))) {
 			mem_cgroup_swap_put(swap_id, size);
 			swap_cache_del_folio(folio);
 			goto failed;
@@ -2407,10 +2412,15 @@ struct swap_info_struct *get_swap_device(swp_entry_t entry)
 	return ERR_PTR(-EIO);
 }
 
-/* Uncharge a batch of freed swap slots and drop their owner refs. */
-static void memcg_swap_free(unsigned short id, unsigned int nr)
+/*
+ * An xswap entry was not charged at allocation, so there is nothing to
+ * uncharge here and only the owner refs go.  Its backing, if any, was
+ * uncharged when it was released.
+ */
+static void memcg_swap_free(unsigned short id, unsigned int nr, bool is_xswap)
 {
-	mem_cgroup_swap_uncharge(id, nr);
+	if (!is_xswap)
+		mem_cgroup_swap_uncharge(id, nr);
 	mem_cgroup_swap_put(id, nr);
 }
 
@@ -2427,6 +2437,7 @@ void __swap_cluster_free_entries(struct swap_info_struct *si,
 	unsigned int ci_off = ci_start, ci_end = ci_start + nr_pages;
 	unsigned long ci_head = cluster_offset(si, ci);
 	unsigned int batch_off = ci_off;
+	bool is_xswap = si->flags & SWP_XSWAP;
 
 	VM_WARN_ON(ci->count < nr_pages);
 
@@ -2458,14 +2469,14 @@ void __swap_cluster_free_entries(struct swap_info_struct *si,
 		id_cur = __swap_cgroup_clear(ci, ci_off, 1);
 		if (batch_id != id_cur) {
 			if (batch_id)
-				memcg_swap_free(batch_id, ci_off - batch_off);
+				memcg_swap_free(batch_id, ci_off - batch_off, is_xswap);
 			batch_id = id_cur;
 			batch_off = ci_off;
 		}
 	} while (++ci_off < ci_end);
 
 	if (batch_id)
-		memcg_swap_free(batch_id, ci_off - batch_off);
+		memcg_swap_free(batch_id, ci_off - batch_off, is_xswap);
 
 	swap_range_free(si, ci_head + ci_start, nr_pages);
 	swap_cluster_assert_empty(ci, ci_start, nr_pages, false);
-- 
2.54.0


