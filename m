Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92B05606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 04:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdQuUaO3
Received: by kanga.kvack.org (Postfix)
	id 7D8D96B00EF; Sat,  5 Dec 2026 23:22:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 789B16B05B8; Sat,  5 Dec 2026 23:22:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 69F4A6B05B9; Sat,  5 Dec 2026 23:22:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 351CE6B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 23:22:04 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 980241C4121
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:22:03 +0000 (UTC)
X-FDA: 85512260526.18.B5AE72C
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	by imf11.hostedemail.com (Postfix) with ESMTP id E07A240002
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:22:01 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qdQuUaO3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of hang.zhengyang1010@gmail.com designates 74.125.82.177 as permitted sender) smtp.mailfrom=hang.zhengyang1010@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796530922;
	b=qAKLxIxqWFBImkPRe4w35t4WWWgilIn4UAMC2S1oQflsGiGpNlBu1HAKBYnRh1l3s0WB0J
	SX3CLPh/IFy3Lmqv2KQURqwFETSODaG5tjC0cg4K4TvtlXSXFSf7P7zXGAjTaKxT4UoSfw
	0gpyfPCzfB3Tx9u9vY6EdI/+kxDbyX4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796530922;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=In3nX5z1wvHGAvaNUEckwqhLuN+HB57cm3BNVay8CtU=;
	b=7uvas3iwNY7dtKWUDp1w/Y2zDflf5MD/qbyfphq4WTfuwYhCSKiTg8zYa7jsI9OhEVe+Qw
	8ZfoGlvHDPdUSG3S+Q713qfwX+WtK/pZZqqT56Rrq/pBVgVcqIVaRk5e3oSR2KnLmz8qrC
	sIQ/czsBp27SHADJYRYFbSRkfay2t0M=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qdQuUaO3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of hang.zhengyang1010@gmail.com designates 74.125.82.177 as permitted sender) smtp.mailfrom=hang.zhengyang1010@gmail.com
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-385d8a00598so3155431eec.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 20:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796530921; x=1797135721; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=In3nX5z1wvHGAvaNUEckwqhLuN+HB57cm3BNVay8CtU=;
        b=qdQuUaO3HKqWqPID9o9KLdE5aDMcbVC5nLuWW7Edt703NgFePsspz0eX2aR9x6J4+K
         Rs/G3gq4Zhv1VtlpQeagrBO27KeHJEyY8MxLtuBnthajxhUQVaDID72foKQdyIUdMFkr
         q/QQkY38KDzX4p6jAuSgnSatR04QqL67Zp8mLrp9annZb07milZIhc2fXLmhDwUyMdJe
         VxOaRWUBsHsLzYSxdljIu7E3kPjiXhtvAaZYEIaPbsg1l8BL6HopNtRgeEro9eDywv9W
         GAzICzqMhtP3RSr/Gdu4zoDGXg6KifIGdCJqUsFaN3NFUCz2vezt9/x+ya5AWoKKsZXN
         2dTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530921; x=1797135721;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=In3nX5z1wvHGAvaNUEckwqhLuN+HB57cm3BNVay8CtU=;
        b=IJ7OZJCFRszBY6KGenArC93BJ2+elnfSZGQGdocXNGZ5HUpxRR3IMVW5L8Ktif9xpU
         4Rb+3e7zTxougLSo2KuaJFxezCJNeFgarMXiuFS4jwHVEnKk+3Uw2Ty0l8DC3arMqy3h
         FQ0Bet7c+6c8+M6xEsBsAVNYW5XIQVp4ZYv41xv4/EHY5CiQCYOPGerrTwG8tVmnxFGp
         ZS0BcAZh2cnBl+f36ZtE8gWsoP+fHD0SqHkF2/5xfnukEm2PUcJsquwLwPFelVOTGnng
         elRgVf6QJlxXh2L7iojwvx3KmIMn15D9zhpvOirD2oYJLCCuZt2kIrWSAwZZMVOpHl9Y
         CWeg==
X-Forwarded-Encrypted: i=1; AL+hErH6awYSRI7p/cRIXGRrV1vVsQ5RyFBlzf8RiUZ90caECx3zyDb/MadlnpSwdII/FA9Pr1Z1kfxZNQ==@kvack.org
X-Gm-Message-State: AB4q+uF90yX4zaIBMNWtHOFTJn3SLICKEY0PAcQkZ9pgqfVVBBIX41PR
	/H8z+G4FCNuLC+pjWX0D4m48+CoEPTppm1JvhmuSUoKLLkH1X0HXpCj+
X-Gm-Gg: AZFdTZfX7gVkTB/81asL+dVMx/+eTJUMRw+D62HemCZtWeb/LQ+Ax6qJq16Nl0eNOQM
	eUsENzs0jvPMbDqXwLXrsXi3K1xa/UkAaV20s6ohcj7THQzR8oI7nsKqz7O5rblC5ZovU7rSMlJ
	t0ln1fZNuh3ah1nZkUjjsoP0eMc2EPJmoFs1M3V6AWbphw9nyLqq/3czX5FWS7/W7YNQskxOBKS
	JWhJlSTUURF8wCsZu1ba+YT9Y6YFCB0qGU8Fcyt5hy4vVKj1qmb6vVUm3kfrpYTJ1bi7TXI66Yx
	HDEuLAq9CguTnaJnIfzIcPGKEtadNdjqVE1waZXNz5G4KXol8u+B4uSQVXr+DKoVRD+RM6vuTA2
	22FWPBxE93ywKeKxMwlNSIhoPEYWzvNDZB+U1zHNoa++z34hwgqYMf77mYVK8cp4G2c3axW5YCU
	hnYKC5MimO3hbezDzGBVJGV+CtJpscjacDup5SqNsmD3iREEkHWs/26i3MJotQtatuz1ZEaQp60
	PFQRRrKS4Aau/biGti2Q1VRlWKEK5SRZvzaEiGHLrwT4XZRkVygpTqq7TC0jchsfEs5xzsCdxKp
	j+8nCEv9vfQ07JbSg/8laLw8NM0bCPDuNlh3ekCxWKvjiO8QSSm+veXgeqt7aFbOpg==
X-Received: by 2002:a05:7300:e116:b0:386:b429:fe0 with SMTP id 5a478bee46e88-387521656bcmr7441758eec.16.1796530920508;
        Sat, 05 Dec 2026 20:22:00 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm28661760eec.3.2026.12.05.20.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:22:00 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Jann Horn <jannh@google.com>,
	Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Kairui Song <kasong@tencent.com>,
	Kefeng Wang <wangkefeng.wang@huawei.com>,
	Usama Arif <usama.arif@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mm/mincore: check each page's own swap slot in a large shmem entry
Date: Sun,  6 Dec 2026 04:21:54 +0000
Message-ID: <20261206042154.2023282-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E07A240002
X-Stat-Signature: 1f358fzoipn7rebapahuorommuxegy9t
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796530921-751417
X-HE-Meta: U2FsdGVkX1/tgjt+mxpN/ucZBXv7V0Cyns5SUiCI2Gcha1K9d5oZqYVsgWoeWk43CsDYjeCISRMlzvmul4RxBY3SAf+EgRRzZ0XsHPNxlv5ownebZnnsYRXaJqAwDBCEj2BRm+baoTSbtSJJWxtGMyWdtomI7F94izdxD7+NS9SBNJL+6KBZlJ7GWa2TGDtqc745ouUaqqYGgs83/h9qFZMFlro1306ZeNtc+g3yiWlBjKFGZipnues2SWMrU9xT34e8zhVLBbcJJlimk3m5u7Lhg9OEScpErcjEdacNq6yqqc/i8yPmlbH7D9bD04igbnCvLIY1PPITYwUxpmfO9xLESG1jaoW1Th0nlxM9zHdBqnmndrK2GewEFNdDhBsgbiPDextFCNthwFsQeqCKhAtep8NMpDUCf9CfLEMEfWAdJYyhNOxidMI4S2x6Y7ENgU6mz9Y8kZQWgLsRaaccZENdH/n99BJ/3LTHs0f08injTrJlDAFRIL233AI6wPNADvu++ZjU2qAZOxKLamduUK3JgctFJjR0IbGO6e1iEklJtsV4yac1cnbaZEuA2xcD1mgwYyW+pTm8rb8gTmK3qgG1MNsmcZHQLggKBr+CuRUzmD2QzRJVkKoYOolpIxywbNFthhko59QWzCYplaIKn/CtmDEWNPwwSKLRxrN51oxklB35lQF8X+Xov/rQJtzHw/MDcqu/+D+eiopGEb/R/KatfGqebbdY4ZPPORuO4zt3qmu7SXPdE1Hh647NxngYl3C9wsxA0nHBVYKMz6+refq3UrkssvyfbiPrnA19m95nnw27Wzq0+38J974THQntznWbTvxWa0Fl8s85dXiTfBfRg87X2EdvYU+gIJxF/EGEcUOtfD4LWWheF+FGXolUN37AdQXtIMs6i5uZxTExY46DranGnvvnIFDD2UDngDru5sAyoLiHejFMGfr2ZWeBPcbmQBDkgAua3rwlyhX
 ixMS//CC
 SkKmX3BKCZdG2Sd1wxO5ZybaKTaOaL/kBPt7XSIQ5OnJAc+OeE2JHHrfj87LJjCQ3NvOaGRF7d5f7q7JVRzdYP9XKKDN48KvcL/ghSSbW4S4YxMqXLHOXnPznyNcFpDgVCB1SJgWky2gcdwPXs4Okh7LYZTTjLtcnPeuYqruBm8RheL9wkKOc8kSVqktiFA0oZBRRJexPmQnwHYgIOyaApP8I1NjY7ogarEkvc3ObHVMf2X4qS8BJWsdpuPcbsH2PQtf5miJlWVpIAVJaViIxFgJv7Im+G+NluJFsL22P0Rr6kPe+dKX1P1G96z1Uzr40+ZJkgHrKdUuGDyJCsTVAusf4QsIeeIjc1cyjjbbBZSL/5l+aNnqhHtdlRO82UL9Bz1HVVhz2gG5BBHOpYK/uieoulxMLCNveYZMsB+uiuS9h5IoCH9WhUiHmDbyyM+H+I8fhFfb2sJ2aipOcE360wzckM8qc6Uh8aBLUh8cJ5YqXToUywmhyouvL8gVlSEh8dm5eyik15xCBeR0tWpM3kH92i7MqqqTKi3MtWXPGs+t8j1fPOujpPxcGyzuJCz1Nh2ZYNhZYbL8trAqtdtL5+TDjF6YzyidvqENotRbxKYY0U9J7x05KlFkPY4T95KCSAsZQaqcAL9gLZyDUZBTv+nCkqpmpwKDeWvbmRCY+9wqM6BzH24kO3TJe4e8a8Swq2HUo
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a large shmem folio is swapped out, the page cache holds one
multi-index swap entry with the swap slot of the first index.
mincore_page() gets this entry for every index the entry covers and
looks up that first slot in the swap cache, so every page of the entry
gets the answer for the first page.

The swap cache can hold some slots of a large entry but not others.
MADV_WILLNEED on shmem reads in only the first slot of a large entry:
once a 2M tmpfs huge folio has been swapped out and has left the swap
cache, MADV_WILLNEED on its range makes mincore() report all 512 pages
resident, but touching page 255 or page 510 still takes a major fault.

Add the page's offset in the entry to the swap slot, as
shmem_swapin_folio() does, after checking that the entry is still
there.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
Tested on mm-unstable 2d2d9f22c9c7 in a KVM guest with KASAN and
lockdep, swap on a loop device, zswap off and a huge=always tmpfs. A 2M
file is swapped out with MADV_PAGEOUT and memory.reclaim, then gets
MADV_WILLNEED. In three runs on each kernel, mincore() reports 512 of
512 pages resident without the patch and 1 of 512 with it, and touching
page 255 or 510 first takes a major fault on both. With huge=never both
kernels report 512 of 512 and take no major fault, and the mincore
selftest passes on ext4 on both.

This only tests that pages whose slot isn't in the swap cache are no
longer reported resident. I couldn't get a slot other than the first
into the swap cache while the entry stays large: MADV_WILLNEED reads
only the first slot, and with swap on a loop device a fault on a later
page splits the entry. So a later page being reported resident from
its own slot is untested.

This leaves MADV_WILLNEED as it is: it still reads only the first slot
of a large entry. The patch applies down to 7.3; 6.18 and 6.12 need
their own versions, which I can send.

 mm/mincore.c | 33 ++++++++++++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/mm/mincore.c b/mm/mincore.c
index 0fe50f8a7e62..249078990071 100644
--- a/mm/mincore.c
+++ b/mm/mincore.c
@@ -85,6 +85,36 @@ static unsigned char mincore_swap(swp_entry_t entry, bool shmem)
 	return present;
 }
 
+/*
+ * A large shmem swap entry holds the swap slot of its first index. If the
+ * entry at @index is still @radswap, return the slot of @index in it;
+ * otherwise return the slot @radswap holds.
+ */
+static swp_entry_t mincore_shmem_entry(struct address_space *mapping,
+				       pgoff_t index, void *radswap)
+{
+	swp_entry_t entry = radix_to_swp_entry(radswap);
+	XA_STATE(xas, &mapping->i_pages, index);
+	int order = 0;
+	void *cur;
+
+	if (!softleaf_is_swap(entry))
+		return entry;
+
+	rcu_read_lock();
+	do {
+		cur = xas_load(&xas);
+		if (cur == radswap)
+			order = xas_get_order(&xas);
+	} while (xas_retry(&xas, cur));
+	rcu_read_unlock();
+
+	if (order)
+		entry = swp_entry(swp_type(entry), swp_offset(entry) +
+				  index - round_down(index, 1 << order));
+	return entry;
+}
+
 /*
  * Later we can get more picky about what "in core" means precisely.
  * For now, simply check to see if the page is in the page cache,
@@ -109,7 +139,8 @@ static unsigned char mincore_page(struct address_space *mapping, pgoff_t index)
 	if (xa_is_value(folio)) {
 		if (!shmem_mapping(mapping))
 			return 0;
-		return mincore_swap(radix_to_swp_entry(folio), true);
+		return mincore_swap(mincore_shmem_entry(mapping, index, folio),
+				    true);
 	}
 	present = folio_test_uptodate(folio);
 	folio_put(folio);

base-commit: 2d2d9f22c9c7ae457ba93480ba82ebf57cbf0df8
-- 
2.53.0


