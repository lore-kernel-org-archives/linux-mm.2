Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E740606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 10:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UR5zmC+v
Received: by kanga.kvack.org (Postfix)
	id 2E3316B00EF; Sun, 13 Dec 2026 05:29:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 294706B05B1; Sun, 13 Dec 2026 05:29:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1AAC76B05B2; Sun, 13 Dec 2026 05:29:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EB58B6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:29:54 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 623CB40DED
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:29:54 +0000 (UTC)
X-FDA: 85538589108.18.45B10C2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id E18AD180003
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:29:52 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UR5zmC+v;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797157793;
	b=XYAZKvw1NQSdS9F0zJBH618K8DBtK9xAhgfTFmpbMY0sFN9+jN1gRnT4b9wFKJuqIkyvwT
	8umRcebMP1c10n9UEw8P40KtP2kS3+oP64hta6M4vfmLlY6qUvQP4ZXj4ps4+NWPj6VzjR
	qUGeU0RhD+G93zcLByqV6QgZoH7PW7s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797157793;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=FZDAieBhu7vrOCuoVBh5atj1VibcJ9cZsiTQqEhU4Sc=;
	b=ijk8eJJSUdgtQf3N8AYfzZ6Uyyl/JIQndaJGZFmCaTN2powzJ0WRzMta8HDc40RujA0s4I
	31JhUckFGLs224zJdR3ryK+Kp3HP/HgfS9gsthjrJeDzDh7muvRQalCyjE4vVccrTN9aC+
	ir9JVtsDr5UDiTQ+HI2lEXhTvF5JP7g=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UR5zmC+v;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 154CF4322E;
	Sun, 13 Dec 2026 10:29:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4373D1F00936;
	Sun, 13 Dec 2026 10:29:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797157791;
	bh=FZDAieBhu7vrOCuoVBh5atj1VibcJ9cZsiTQqEhU4Sc=;
	h=From:To:Cc:Subject:Date;
	b=UR5zmC+vKqg/THZgExrXbJQZMqOdL54MRyCMnMtG+/Bs0rh1098p+D9Camrmf+4tY
	 wIJy9oDgpvRJv3XbwuJVxKx2xV9aMG1yenMT8x0ZWhpfVmYkNWh1JSK/snoT6vVD60
	 PgccneQGxzxnJxWeH8fVSkc0JRdgkhXb6PmreE8w5Y9/8OyN3hFz0kPGDoxO0EDFvH
	 RwmQhM9JPUd5uxpTmRU9nsCHBxmP8Xp8Pn5co90Tr1zWOIBoycQo6aDD8S5B2WwYXJ
	 G5X/eQVPmRZ3Co6cI3Cix7ymYsoOvs//IB+plg1cvBJeheKnVNRcYl/P51HA0g4TZn
	 9iwyD8w13TowQ==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: akpm@linux-foundation.org,
	chrisl@kernel.org,
	kasong@tencent.com
Cc: shikemeng@huaweicloud.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	youngjun.park@lge.com,
	linux-mm@kvack.org,
	"Barry Song (Xiaomi)" <baohua@kernel.org>
Subject: [PATCH] mm/swap: remove unused swap_entry_order()
Date: Sun, 13 Dec 2026 18:29:44 +0800
Message-Id: <20261213102944.90268-1-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: nf5fp515ji6epeoibcuaom66gjm69uaz
X-Rspamd-Queue-Id: E18AD180003
X-HE-Tag: 1797157792-90043
X-HE-Meta: U2FsdGVkX1/G7G4FBhWnju72Kudum3SAIRQSvpardXwpeUjVX7W2Suf+XjIIBXpQZ+RG1CILhAOH8v3IDRPkECJ08zgWSG857LYFxkkBZZ3rxjjzPaFwcikgbnhmEc4eESj9pG6gUsnuy8cIDKtNnuVavxI+DnTee24EHB+zmnv+R8FphcORm0pOV435/a3oVPclzZ11aI1BvvnWbK/QVrRGbeMZ39TBLc7WswVkZkv/7PJxteweGPFHdieLJctDw+cxEPc0MmdqyS1O1zw6OPtBg4WdBWqGkEafs/BWOuz4IvYYRXy5540r8xHTALYjqbbZ8DS/54WA0bPsee/UZ/HHp2rwSRximbRQGdDiMLuXWIescc/p4NKqTd5DDvqHe65noiY/95UKkdyzc3SJs11F3jxikUBI1dT4ldACynNI8+BMXfGM3lzQ/B+8sqBPojsR8b47v1Zl6fZgjtBZywFUEqneKgNT5u2T0F/Wl635bHGP8j1ZHKM0yCnAasTBAU/bS1UUK92mfMppEgzwNPtCIrOHmRez06VM2izzP0eA6tT8kZp/o1lUv9As5bb+pEw2ed41UiyrADvbqoJ3AZ3IZE3oEuQcozI3tq+R+29Tv4+G/0UB8xqSEFQE38T0nocNWmPr+ywcVzgOWvJnv9E8xBNnAMVJKoLIyrnry4AuauEOfXJQazaIa1ywZxj/MK0qfBn3BMhlJhvYMAinx/dj15E2SwgL+TFSS+RdHA8Sfq1uRUCqFbm2LgotwyqlW8Awp+FDxQgeEmNeUlx1jrLBvQo0R04GFRFu+GNNDK+F/MFtgfVS+QpigtMl7k/xDmbKm3IhPooVEmgRE4snbJtj8Kamw4xAwxc51jbrUX0s75PwJjnjM+M71fAZvyWzepWOTrAoaCFaauWjCBsYXSoATde2Y9VhfgBeYLUMCWi8bPkFcnD7pbLeitChf6duzLXXPpJceigTe4wIByw
 baSjOMMP
 TZbKDmaMXuncjHVXK3f+Pg6rPuNW8+dIujUpEmwaVqpvW2U5HeihEpZPE14YkYlNspP/3I2Fgu+YMID9QMnSlBC3DgEg2JTo9CV1UH4M1FG+noP3l+0iuE3CcGHaYl/3W4LjDL07pdz+t504PPuJNb4EWhz7UdqULOcF6x6OWUCLWzGxv2ttbSIWvVsSEFzSxapmxMuAb0kBm8y3d7dr5iD/n258zGaEt6wv6dcHdccZa22t+Iz1+gDAras/0p7xyp2nYij3spzX61B4cuHHY9u9st6S+unzW6pQBMsXKAcM8JBKIBWunIu+w0Y6RUYNnoYuFvoqmI2ziwcVB6+OvirrnaNQ4B02XUFRy6m8y+9xfzawygz/7/Vurta1Ok+AnhTXLJ551Uc5rPseC1KAbCAgo0OWhW1VO4oFAjQyXdGULpi3YaqG6xH9yPfdPRFCNmczM0GF7a62R+6X1swNbnSV8fMW7Zd6KvUylRM4hfHVvNbg9S77UHLla15fHaed5m7iZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 270f095179ff ("mm, swap: add folio to swap cache directly on
allocation") removed put_swap_folio(), the last user of
swap_entry_order(). Drop the unused macro.

Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
 mm/swap.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/mm/swap.h b/mm/swap.h
index d488a69c2809..bcba3196bfff 100644
--- a/mm/swap.h
+++ b/mm/swap.h
@@ -30,10 +30,8 @@ struct swap_io_ctx;
 
 #ifdef CONFIG_THP_SWAP
 #define SWAPFILE_CLUSTER	HPAGE_PMD_NR
-#define swap_entry_order(order)	(order)
 #else
 #define SWAPFILE_CLUSTER	256
-#define swap_entry_order(order)	0
 #endif
 
 extern struct swap_info_struct *swap_info[];
-- 
2.39.3 (Apple Git-146)


