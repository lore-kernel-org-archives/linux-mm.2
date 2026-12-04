Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0551606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 21:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=IYo8KLQH
Received: by kanga.kvack.org (Postfix)
	id 0F9046B05B2; Fri,  4 Dec 2026 16:06:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A9A46B05B3; Fri,  4 Dec 2026 16:06:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EDAF66B05B4; Fri,  4 Dec 2026 16:06:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6E0D36B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:06:05 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id F054D804B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:06:04 +0000 (UTC)
X-FDA: 85507533048.05.C117637
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	by imf24.hostedemail.com (Postfix) with ESMTP id 10BE618000D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:06:02 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=trailofbits.com header.s=google header.b=IYo8KLQH;
	spf=pass (imf24.hostedemail.com: domain of artem@trailofbits.com designates 74.125.82.179 as permitted sender) smtp.mailfrom=artem@trailofbits.com;
	dmarc=pass (policy=reject) header.from=trailofbits.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796418363;
	b=hrKVk2EwhvjGgU25Mqkk+VpFnl0dLgdKgXA6XQHF2qeKNUa7Kr3+G12RGXZeceIy9R9kfL
	/oKYME8+DtfjmtmdaZ/++ueZlRz5ztqHc+v/LVXLDZFJoLE4gBQeUwfPGdkMuYIE/Q/A7Q
	9BX8ru0NAo/00levGkTG3KbTOCY7CzY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796418363;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XSMdA2fGrnK3u9kY8RK6F/EYoffB6fAfmBfa0CtToNI=;
	b=JT0j+3n0z8r+uYmnabBGs+9FvpU+q4rJ+nlx6O/ZMyIULcifEQuGC9wZZeh7lmgD1lpJ9G
	r5rlP30ssNRMVi5dCISNhz1ixRLXeFpuf+EC29vh6Whgn65Xh18jkcDIzbEQkABIUM88wi
	xiwkL+1RcfTaoWNFAV4/CNoLFu8hMBI=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=trailofbits.com header.s=google header.b=IYo8KLQH;
	spf=pass (imf24.hostedemail.com: domain of artem@trailofbits.com designates 74.125.82.179 as permitted sender) smtp.mailfrom=artem@trailofbits.com;
	dmarc=pass (policy=reject) header.from=trailofbits.com
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so2029915eec.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 13:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796418362; x=1797023162; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XSMdA2fGrnK3u9kY8RK6F/EYoffB6fAfmBfa0CtToNI=;
        b=IYo8KLQH54AD8kOQMuSxTZCHPDtb3XpCEhgPMLJYtORdJO24hQ/GLLOe0g7i0jbiFY
         Z3qUaPfJZxKIZPMfOLrqUSoQd85HFzQlFiEwPWabr/EXhLZ2V6QzLEDB95lfUC4Gu9Wr
         k7+ggWF8CfSOM/Yi8vV2nOdlGei/zHJAd4Z1MnAZlUszI1Ukw0yOZXK7DE0ZGnuxbpq3
         gkCCDTXxcQYkHh6eNzGeDLkpT69X45fq72fLxMnPI9uESJPhqeB/2fgNCg/bF6RzGDAe
         P1t4FNQkvK7PM5cAANrU3O+f/EmRaYJTQqG9iAZMY4xY0l6iHbrasoWgNUWQdpwSgqPq
         vZiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418362; x=1797023162;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XSMdA2fGrnK3u9kY8RK6F/EYoffB6fAfmBfa0CtToNI=;
        b=RBl4azOkk0/QRojWQhgMwNVa8n9ffKIiMUA9fUYHyjXQg0gh+dgm20Lhwj6pyexkFG
         wCMzEho0dqzLN7B2chEelcRs4tyW35hhafK8X60atWHHrfIYxz70v6Ow9p3OCiS62cTZ
         pACL8gL4/q7hk9RFqicvJ3dF+1PcIGCtsm2bTJu9nMD8nFLxR51lOwRxkC/qCh88hHw5
         ao3IO5rFBqpFwbwBWvaoQyxbmNDVYqYMFJCI4TrK08fKSeleIrQPYAHUdqR2TDWv8VUP
         rDapu+LgH8U9XgphEng5aAOC+59gA3hcY8+o4iYVRKtsnbyzRccn8wiPNSTV/3D0p44p
         rWtQ==
X-Forwarded-Encrypted: i=1; AL+hErELQV/SpfwIr+vDed7lVnPvSMVQ1GTZhsd7CCI9SkwkJHv2AHRz+gq2phBc6p88BHApojc4HUBi+A==@kvack.org
X-Gm-Message-State: AB4q+uFnUbKW/uX8k42Yfvz9acd0MhDRhzI5CqHnTeDKCoUvBFdBEmZm
	Pa6BJuWqo9M+Ym6nVq+bhQcySKF62/+334WHHs5a+bx+/Czc1dXSU+r/lzofZ4j4WBo=
X-Gm-Gg: AZFdTZeWFXIsgch4nGg4/FgjiLkKI9AquSN3tjsmNCUsKPp5gWoPWJ9mBG0XZ8wXwDO
	yM3FpKvGQDjEuAjkDOqRf8XKWkqmhH5yPKk0hlkmt61W++9Nu1OLGQKl0SNzVxargyrW/PS8Z+l
	8zZvvoE5XuW6Fy/m+Wpw+4tha3mdM2+UsC7xXQSGuNtn647ZA5IHOtuXE9YgnkGVNCDiFMn59WB
	pVSdSlGVWyBmp+sKEOSCQEwpm60OU8ESPWepwWsLVp1VPkENQgeA/bjON6cy3gsDoRRxYOpdgZh
	EWzTamvsHJLu4m7LafYqnjVW6tjnxbuCcmLr5bTBnhXDj0y+DZ8jwdGBeA+dMbYnLSoEoWKKQlN
	96VljMKhF/TpPXttKRjna/GXjChrdGZ613UapPI5NqZn51ssQyuZxZdGKSdTnBeriYIcv1NpqDq
	SSUrUfNj7sesHvReKOcjLE/NwWLPoQcQClK8f6X/buPO0T/WKTdInvSml7GUzfsodZbsyK7mw5S
	FRkbf4Dg4L+ilEVETjX8fqTAOZGcTn8CIbT33MSrtvN6HRQZyUhZV0DlzYXdNQ4Nq650N9XI+Wu
	xjgd3Nlx1xCA4fQ7USTJ/Rkg7u7ezCbjy5ASQy+hOO7rOVRdMAPXSjdtmV0wqtDxmFW6zWOarAA
	HeQ8CYqaM8Ye75tw5hk8p1a3CzhIluOhVk1IDMLBEnz0JMwSJ
X-Received: by 2002:a05:7301:42a:b0:387:3203:ace4 with SMTP id 5a478bee46e88-3875218b801mr3060714eec.18.1796418361683;
        Fri, 04 Dec 2026 13:06:01 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:5df4:147d:1396:804f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm14878027eec.7.2026.12.04.13.06.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 13:06:01 -0800 (PST)
From: Artem Dinaburg <artem@trailofbits.com>
To: stable@vger.kernel.org
Cc: akpm@linux-foundation.org,
	brendan.jackman@linux.dev,
	david@kernel.org,
	hannes@cmpxchg.org,
	harshit.m.mogalapalli@oracle.com,
	linux-mm@kvack.org,
	ljs@kernel.org,
	mhocko@suse.com,
	sashal@kernel.org,
	surenb@google.com,
	vbabka@kernel.org,
	ye.liu@linux.dev,
	ziy@nvidia.com
Subject: [PATCH 6.18.y] mm/page_owner: use memcg_data snapshot to avoid TOCTOU in print_page_owner_memcg()
Date: Fri,  4 Dec 2026 16:05:56 -0500
Message-ID: <20261204210556.47905-1-artem@trailofbits.com>
In-Reply-To: <20260906181100.reply7-sasha@kernel.org>
References: <20260906181100.reply7-sasha@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 10BE618000D
X-Stat-Signature: 98xi6dozwz1ea48xq8tj7ic47bmakxwh
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796418362-513012
X-HE-Meta: U2FsdGVkX1/Yvv6kmXGciQ7QjlzHs4xNExEoJIak5DPXRmkEzG4/GgtiNc4CWuR89Q4U4uOrhhqhv45J0vF5nwxT/zN92PwQi3HZDmD3ShObUyYVtyQW5ADazrR+nKHQ4KBu4tbdlJ791ZNyZMzJP3I8qZMemcBdvsJj+sMA8E7qRrmzcOtZaacIBT+ujznqDXoZe+2H2StrNn+sYwWWWfIpmQRnIEucm5ecKp+6SlqboLq+Zy5TxIaJz1LxyeSFkp4aWxDkcmNhollZVWlJp5KymjlN7awEReGCxh7uWIF1DaIQYW7nwH3to6HInu+qhx+0vlQIllWc/v6j4QRJnqv+RowQa+9MqM3+PMpCaVjYbUwm0FzykmgqaH/3SsASyMWOINKNjRxs1J8SyIy9JFRzcRoMjHW+YwYoUdbf9ONU/bRrGk1LJMKpKy9HiGwHojlVnComwteSIqZAGG6u9UloReGd3g43Rwkhi9r6rZp5A2Dz30HR0ZNO32cDFpBNzwxJfamWgkUQpnzlBe9NyQgkzpj8/sonOMfv4la4LFvqo4WoMAUQST4zx4Jj5QFD51iDgIBfdVvs+/xqgRmSI9eWCgPAhkZyTPyQGSs3rrJclO+tThsPmIqaHb+17yBo5wHiPdvimbbZp84lkXqLZRcMervMbN3ax8jQzheWLt4hpdKZ2Ehmvw1DpsDku1+hKvSICE2neHoaSEYIA2Yd/fownx8o0tLW67qV75k4oYIuQzchNLl7TADr31wG//lQnxrvVTghhzJ+/WRend2PtyfDznAFdFti0vU/eUCZJ9Nws4Dsofp6zmIL7i8Yf9Z+USui1Upx6incuux61igpSXXsM2tSrdQOy9pQHb88aEuoZDKlk8C9h1xqus3x0NwcpvkCQwRZuB7/Lz3vffrPTH4rXCUBSx17K/Vfqaiua3hPehUKIPFIZv3VIZHWzAmUnyHqg2NaYBTRE5JegK/
 uzIt/GwW
 HWjuQ7EUN9iOvzGNLRjgzuCPQ6mTTZGhXjZiXTvvMluQegdeOim1DALL5z9DvfmYtNLCjQoBPb5PoOYtbCw82e6m1DdP85vY2Ztj6wYqvs5ILDJj6Z0lzkDaLzto0DCRaz/dc8DFgrcTxhiiBPUcUhA2yqdMPpiz26PMr0boiJp3/OjUm6VuRQ8rrZbgupsSKuXTFJWcOKsl+ZrXILixJVrJGPQcC6vbQNpAWwtpPsYauDuCqRGvYJUxk4MmEpoYCmio/aPPPTxlDHQBMDb+sOHWyM+b4iT7b8dOjQrlEh4Ud31wcvZGagQWqjbfvaJ4zXWmJZu9BFaW9drYnlj4Xfoitv3ahj7NouSqih5TxmTCxw3qJzvrwsW7q/ouh4ZCYzUQPci1U7qJuGF7roU8lauG4coZCtivbq9M5zVHMz53G3DDqVv8EcFHPh3mhr7ofa8FKLwCdZ8MAVSstoPp1BbLXd3cjcRnHlp3NaO4pyJxIoaWtGPj7Vh2rdVB3Fc7Z08XJFRC2CJX7aYSUbpedmLxfdhSPEq1LHmT7g7yayL6sQw9UrIVyHw10VlNdxjGS+si10JjS3003tKhdQhgsEEN1hCK9I2/oALZA/29RqgBrQVVnt8hzt4XAk1LSv3X0/H0GYhO91mMSbvMY3nIPxC5PEPnVeHHchbzLOcerb2yeWe4DoQWNmFAHIMhvcGvg2q9oCGf+s49xmoYp20FPusvZ/9xSrr97vdw/ALKcKg+TXpwwtKX9Lgf0GAX7SD+Urtlr4OrJ+B7/AfwRs4BE7TmafmBeK0nN+A0BUPzg7mC3Jo4+efPnjwBjSaNIuNdGUJMVGqhgPHWT47JufD99uDEZ75+KgKcGRPEv2Huez8xwGNzmEGt2KX4QtxvJa7F6WZCmFGtleN8ESA4VtuVUvCeCqhEuYhpimuG7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Liu <ye.liu@linux.dev>
Date: Tue, 14 Jul 2026 09:51:08 +0800

[ Upstream commit 90f095b816e25c6a9e4446d299bac5007fdcb3df ]

print_page_owner_memcg() reads page->memcg_data via READ_ONCE() at the
start to guard against tail pages and NULL data.  However, it later
re-reads page->memcg_data locklessly in two places:

1: page_memcg_check(page)

2: PageMemcgKmem(page) (via folio_memcg_kmem(), which includes
   VM_BUG_ON assertions for tail pages and MEMCG_DATA_OBJEXTS)

If the page is concurrently freed and reallocated as a THP tail page or
slab page between these calls, the VM_BUG_ON assertions can trigger on
CONFIG_DEBUG_VM=y builds, crashing the kernel.

Fix both TOCTOU issues by using the memcg_data snapshot throughout.

Link: https://lore.kernel.org/20260714015117.78351-10-ye.liu@linux.dev
Fixes: fcf8935832b8 ("mm/page_owner: print memcg information")
Signed-off-by: Ye Liu <ye.liu@linux.dev>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Cc: Brendan Jackman <jackmanb@google.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: David Hildenbrand (Arm) <david@kernel.org>
Cc: <stable@vger.kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
[ Backport to 6.18.y: Commit f1cf8d2f36dc ("mm: memcontrol: eliminate
the problem of dying memory cgroup for LRU folios") changed ordinary
folio charges to use obj_cgroup pointers upstream. On 6.18.y, only
MEMCG_DATA_KMEM denotes an obj_cgroup. Use the same snapshot for the
charge and its label. For ordinary charges, use the direct mem_cgroup
pointer. Keep the existing CSS_ONLINE test. ]
Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
---
Hi,

Please apply this 6.18.y backport for CVE-2026-93216. The September
review dropped the earlier version because it treated ordinary memcg
pointers as obj_cgroup pointers. This version keeps the two encodings
distinct.

The fix is in mainline from 7.3 and in 7.2.y from 7.2.4. The 6.6.160
backport handles both charge types. Linux 6.12.114 took the
unconditional obj_cgroup decoder, which still needs correcting in
6.12.y. The fix is also missing from 6.1.y.

Compile-tested on 6.18.66 (page_owner.o).

I used an LLM to help prepare this backport and reviewed the result.

Thanks,
Artem Dinaburg

 mm/page_owner.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/mm/page_owner.c b/mm/page_owner.c
index 4862fc52c5ec8df41d3bcbddf3bb32f05b9434c6..e4bdaaaa9ae21bb9d8a7483c6dc231a21d37f94d 100644
--- a/mm/page_owner.c
+++ b/mm/page_owner.c
@@ -504,6 +504,7 @@ static inline int print_page_owner_memcg(char *kbuf, size_t count, int ret,
 {
 #ifdef CONFIG_MEMCG
 	unsigned long memcg_data;
+	struct obj_cgroup *objcg;
 	struct mem_cgroup *memcg;
 	bool online;
 	char name[80];
@@ -513,11 +514,18 @@ static inline int print_page_owner_memcg(char *kbuf, size_t count, int ret,
 	if (!memcg_data || PageTail(page))
 		goto out_unlock;
 
-	if (memcg_data & MEMCG_DATA_OBJEXTS)
+	if (memcg_data & MEMCG_DATA_OBJEXTS) {
 		ret += scnprintf(kbuf + ret, count - ret,
 				"Slab cache page\n");
+		goto out_unlock;
+	}
 
-	memcg = page_memcg_check(page);
+	if (memcg_data & MEMCG_DATA_KMEM) {
+		objcg = (void *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
+		memcg = objcg ? obj_cgroup_memcg(objcg) : NULL;
+	} else {
+		memcg = (void *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
+	}
 	if (!memcg)
 		goto out_unlock;
 
@@ -525,7 +533,7 @@ static inline int print_page_owner_memcg(char *kbuf, size_t count, int ret,
 	cgroup_name(memcg->css.cgroup, name, sizeof(name));
 	ret += scnprintf(kbuf + ret, count - ret,
 			"Charged %sto %smemcg %s\n",
-			PageMemcgKmem(page) ? "(via objcg) " : "",
+			(memcg_data & MEMCG_DATA_KMEM) ? "(via objcg) " : "",
 			online ? "" : "offline ",
 			name);
 out_unlock:

