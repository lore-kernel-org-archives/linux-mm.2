Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 036AE606A331
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GQvT/zZO
Received: by kanga.kvack.org (Postfix)
	id 2A9246B00EF; Mon, 14 Dec 2026 09:17:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 252816B05BA; Mon, 14 Dec 2026 09:17:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 169666B05C3; Mon, 14 Dec 2026 09:17:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id EAD1E6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:17:33 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7605D12039E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:17:33 +0000 (UTC)
X-FDA: 85542791586.12.3D60117
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	by imf25.hostedemail.com (Postfix) with ESMTP id AD88BA0010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:17:31 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="GQvT/zZO";
	spf=pass (imf25.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.222.177 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797257851;
	b=ir1ggk9NBJPtunciWhWXSPZUD0ntbim0qU4Fqt8Njsud1HNFpY+skN//puG7eTaP6Conwu
	a+jPeSNwedKQVTCRS9BWb3BOGyiz+gjfaEQOMDKWhTAKfmohvLa6+UoWb1p1GeAu8zC2Wx
	GcpAvc07pR5BHZASdzKv2CPO1LDjmA4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797257851;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=B1gMMQdEAemyBev9Hi5cYP4wAP0FkmwGkxhLdsNeyJI=;
	b=LXJODlNuT6KTXzH/LvPH+Xq+EQHSLbFSrpHqv6ZITl0sRbO0XSc+qNVPvVZ/glEt+uK4CY
	0zOFxbK2ScdnPKA81OLgLQdxTYNNhcITSYRxwTP4soo7u43QhvsK0RmqdsemjA1sRZgMBr
	xbpGEfrZGWyOElIquamYMRZSbQt7qD4=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="GQvT/zZO";
	spf=pass (imf25.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.222.177 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94c96db5e9aso95161485a.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257851; x=1797862651; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B1gMMQdEAemyBev9Hi5cYP4wAP0FkmwGkxhLdsNeyJI=;
        b=GQvT/zZO8P9MpMT7qjz3vmUgOeEYI63IzvSQRyMReRQS0yaMWjtdcumb76WE4AjQ5b
         L2mPDfJ/UYovxR8fGQuP64pxObG5W2YIv16jkxTTElNXkbQyzZJohkZTGyD5jhHfPA2u
         PVO3Qq2IGV0d4nTqpNY2xauiPa79sqdxYecfGKEiZIZrDEibeeQrL5En44j9o+lE22tK
         2uD8VT6/0VstONPiHrTW+194NtYSqdhMY63k+ZeaZKv/tKlU+855o4MBqTsCizCWfstQ
         +8CRKt0ULjO8Rs9aKStjoa7B4kol/UjWK7TtBLL8wKgDmc+g4EOWqRocklwF9ecu//Pf
         p13w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257851; x=1797862651;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B1gMMQdEAemyBev9Hi5cYP4wAP0FkmwGkxhLdsNeyJI=;
        b=D2+BM/1dYAP5s2T4ESo4y3Ac0/L3TUGn5Nor8CtM7Qk5Z67djOzy519qvcO7Z7b0GN
         Hoc++R8gO+UpwhWFRXlK/U8k8fJuNG5CutkKlKEeAHLESssylUBSoMCh0+84N/wh9Zgg
         TP4uctD6AlwHdzmegBzvyUQPheo8Iy0HFcLVtakqdQaJqB+Fa85qmxTuDI7rm1beVZIP
         tb4k6B/moVtE9tfmJ76nwRj3DW1l9pDPDXop82i1Y5gT/qi2ltZ05sInWmjGGSIqRklj
         nWc+TZDo2l8uxbykKSp6agUlkXkQffnWx1n4FHe6iTnz8fvCqJjC4XotMqCF4O0AeMOm
         /uhQ==
X-Forwarded-Encrypted: i=1; AL+hErEQxiJD8aI9kFf5kah9TJHxpYk4QqtoDiDvuPE0eO4HW7n6yLMObfUvZFU1nf3p45ytjIVuXhQcOg==@kvack.org
X-Gm-Message-State: APuU4Z+KeWJ93jE9xsXXdvvTyzdmhdiNHOCCP0jf0sdDaIV6FdS0d4ig
	B3NXuGcx4KSBh6MBG/Q6x92aWTZd82EbZqv2DKDTsBzzgEo4B3sWV03X
X-Gm-Gg: AZFdTZfVRP+5sQsaLbx5Rhtm6U3oN1oX9h0pLdMu5YqomL/5kXlnbItW8gu1CXTm3yK
	Tlb6JKcE+MdWEc7fe2DEd4Q/dEaXquLWMKl6FMS6J/flWinulDc3daLMmlscGGuXcwtYFEZxSZW
	M3nFi4XMFt/JQmL8h4kguXVD/F4QWLdHYuTU5x9nkL2wajzbQVkuRnMuL/iFe3gvYMHT5qHXpUN
	DAMejTY5SkGQj17n+DgxWUcsSNo3AhslnnDZJXULgfl+jtY+UKaan3tEiSpqDGalROUvrcmGFHa
	XAQ8oYxmL4n0OP864QUnuBAc4B55rMWxNFMR7AWzl6f4ntjGPLBA7YzLRIMVrd3bACI4AuUL5OQ
	oo1U4WTDJZH06MdB/2hg3uIuu3uqwzTCPUynUY7Qwpm621s3P0se+0kPW+DSNbd9zQ9Xr7p8NVF
	ajiNwhtIn8dVTUUC3vaUdaS0doSMyfek725irHzGMGIXDglGS702xVQqmJaAks9wHuYNm9H5h6q
	pbFDYqOEEBHOJ2Bvy8w0/befjts9aU+vhRtxQ/3oUBEPGgUhkIDRCyYH1hlvn+mEusZnkyZUzBa
	9UFl20sXAPG26eZcG8FmlpktS4HZwzlgXzaZ+Gmrrg9Yl4+vx727W53Dw6gC
X-Received: by 2002:a05:620a:2941:b0:94a:86a:4977 with SMTP id af79cd13be357-94afde6e9b8mr1378307985a.41.1797257850577;
        Mon, 14 Dec 2026 06:17:30 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:c::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27327115sm413682985a.24.2026.12.14.06.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:17:30 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH] mm, swap: don't retry swap table allocation from reclaim context
Date: Mon, 14 Dec 2026 06:17:28 -0800
Message-ID: <20261214141729.2689622-1-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: h6g86ikwrrq6uxs7wnzxitii4qskxtwa
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: AD88BA0010
X-Rspamd-Server: rspam01
X-HE-Tag: 1797257851-731104
X-HE-Meta: U2FsdGVkX1/crWQz2kZ1wmHctjRKqYUqMrctWA3ewbXPPYq4c0acrH4MBXnc6POVZW6Nqb9z+sBPnKmBBC9TYn8DXARutZmGe/WUBwfy7TWowakAD9aaE5af4qE6/5OhfVSY5lGF8dQKx785JSWg+S+fDb6PQjNA6fjoskvDDJAf8mDHP4DMk63t/+htoPvfSH2NwXdOZ7Bfm7L3w90/6ZJnTY2IPHYm/t9+ZLkWHRA3XQnDwc++6Mk+jyAWx2qoVBosjTBj7h1DyRadTe8Y7SOxW86j7nQP808AZkhtI57EM4wuxabqz/x5iVEDWUJiQI9y8soZ0IlDv4TpJ3Iaf3UvW+MJjfaaXCDPxE7fucvSifjFS1XYE9zJL+28DwtA7S1mTU9EDvqXk6+CW2igEPpZ8vRieeTrwyMA4zFNmn45/I+w02f229jkCMGM+4P1uHZhqzlS+D8ByGMD+DirEMFqfO3DJoJEuKF6y+QiyaVZU0OPGJ+GdKViz4N8WyLOwroFjkMylGICiCSZgBd3Rfr2FIwy8U5VtTTkc9jqAV9iPBHy6E00GwYYxwQeULwDc7SnwVLzciZd9fRKTTUFmH+bmxDmzFjPOyCFm2MNUxJOkJiFhrJnRnp4CgR5gbsxkRd2jWECHDqhp6cEtv5NFnTfnAfR8VkGM1LgSdQqpfQl3dQVD3X1a1vWP2Ya1lz4qOiPtLTeAtYhA1xgMtZU1JYwNgp2UDxIDFo47nsCaLvPGchTASIRMbFxzFZonK+ASQOHTWHjKWMg9a9p8wt5FLtKQWX9D5R9Y1EskbfeDbahumx9AHjmP9BJKyFxQztCVkBGw9MaDdWLU8dBP0xtvac3wJhaNkX2r4RBOLS5lPuX7AmIfEjxNRmqsy3nhwS3ueohMErE9yllPv1etnF7Vnt2DiUDwKHCuNBXTtkm/nVJwdSaG6X4JVZyNTtwqyH+dfAIq8Kwiu9uhjxprJY
 DZJo5Mze
 Fl5JQifWTQbgJ0j3Wr7dMWlHjXgYMwWqNMTym7kGVGBhzKqt38WtzhqHR3TqcK+bDecUaxE/h4TcY+tVLyUHnuDIg1Li/jx2Hm2/dl6vn/evGi2hCD1hNebX72iOQ3X+fvTA0WBUnsTiYh6Nh3UQgwIQbEg4b4TyZu2qgvt4okeNiKtOMvqlQ5Lhem/AJMdJQfjfrwhki6wV8WSmZfvcDtt0Hw9d8//IomWILwHrvS2rie+Nhfv7wmD9qmd4BCt9Hk6qnJ8k7RyUxGJF2O4eLYGEJbDLzYs8ThQ4BB8RjD5/R3IowaTY8nFT17h8Pm5nuzJ4EtIn5cL9ZFi0j5Ougw6AgsAg/HQLEU2dYBYtzql2hes4PvjK9WKDoFRckMM30ncE1m1lBQ2eE2x8q2gkJ0lS4xpWqL1O6ad0IMR0Kq/K34t80CoN+2c+6gEh58fVN8uUBUtMdmB2l6Nz3IBTVwRZ+Untlbhs3p4gmRjyag8/UT1Ht1OR4/89//nE2rV5DrkyqjORFtT0/3VS2ecauUkiDy/FEYwEYnKMho1rHm1kBkfVtNqcntH+nuulGCEmPiZWb4PHcxeKt7xwd+bmcze1Fzu/q9y0E9ikBucdF6YY/hTm4CoDCUOyxh1P078+q4dLq0XbU8Uwk+ON+f6pCkqvtLfgWo2JQ0MvgLPEAo2kJ4UcURjPfkU8AB4DEnMDFDAX0NyvycS5/hJM30+qWnRfpp2xagZptZ+2k
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When swap_cluster_populate() can't allocate a swap table atomically, it
drops the cluster locks and retries with GFP_KERNEL. Every caller of
shrink_folio_list() runs with PF_MEMALLOC set, though. In that context,
apart from waking kswapd, the retry can't do better than the atomic
attempt:
- Both attempts pass __GFP_HIGH | __GFP_NOMEMALLOC, so they get the same
  min / 2 watermark and no access to the PF_MEMALLOC reserves.
- __alloc_pages_slowpath() gives up before direct reclaim and compaction
  when PF_MEMALLOC is set, to avoid reclaim recursion.

In theory, another task (e.g. kswapd) can free pages in the meantime,
which would let the second attempt succeed. But in a VM with
vm.defrag_mode=1, none of the ~160k fallback attempts under PF_MEMALLOC
succeeded.

Skip the retry under PF_MEMALLOC and put the cluster back on the free
list, as the existing failure path does. Callers outside of reclaim are
left unchanged and keep the fallback.

Previously, the futile second attempt was made without __GFP_NOWARN,
and at Meta this led to O(100k) warnings per day across the fleet.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/swapfile.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index bad1e45878cc6..759bb5746aa11 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -570,7 +570,7 @@ static void swap_cluster_assert_empty(struct swap_cluster_info *ci,
 
 /*
  * Allocate swap table for one cluster. Attempt an atomic allocation first,
- * then fallback to sleeping allocation.
+ * then fallback to sleeping allocation outside of reclaim.
  */
 static struct swap_cluster_info *
 swap_cluster_populate(struct swap_info_struct *si,
@@ -591,6 +591,16 @@ swap_cluster_populate(struct swap_info_struct *si,
 					      __GFP_NOWARN, true))
 		return ci;
 
+	/*
+	 * Under PF_MEMALLOC, the fallback can't reclaim and has the same
+	 * watermark as the atomic attempt, so it is unlikely to do better.
+	 */
+	if (current->flags & PF_MEMALLOC) {
+		move_cluster(si, ci, &si->free_clusters, CLUSTER_FLAG_FREE);
+		spin_unlock(&ci->lock);
+		return NULL;
+	}
+
 	/*
 	 * Try a sleep allocation. Each isolated free cluster may cause
 	 * a sleep allocation, but there is a limited number of them, so
-- 
2.53.1-Meta


