Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37942606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 16:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEC26KQ7
Received: by kanga.kvack.org (Postfix)
	id DFF736B05B7; Sat, 12 Dec 2026 11:05:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB1756B05B8; Sat, 12 Dec 2026 11:05:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C778A6B05B9; Sat, 12 Dec 2026 11:05:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5B1A76B05B7
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:05:02 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 73FF280D35
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:05:01 +0000 (UTC)
X-FDA: 85535804802.18.1A27C71
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id CE0F314000A
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:04:59 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LEC26KQ7;
	spf=pass (imf09.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797091500;
	b=AXmbIakacw4Kkn+13Fvcaki9yyAabgqsu4mos7ks9inu9fB0SSM537IwDglCkmgDHRUpzL
	BaFKEETUhFc5CgEXEz+SZpkxANuheurFEFf6H5GKQv+javo8G5oSy2QyNtplwU4gPMLP8n
	mMHPkFJkCBcJWcQ8qXrD1RpdZGgrEmY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797091500;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tWe+fl1ZUhddzsc0stcTOHL3WYB1rxnRWypgrKz/Jc8=;
	b=X+LJ/w/G25mEPOtorKJ4x0P7vqEWgAuDzpo3fGsPnoApXf2M9MDGjDxSkppIOqRY/tWFQg
	LSr2Fm+HyproaPaFG4/koFZMNBl6uPE+YXtIdkoqSSeRNqvr0H/OktwUl1gCahE5CrePEa
	zZ2/m0TsgB4QGSMSLCQxNDP8uS4W4y0=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LEC26KQ7;
	spf=pass (imf09.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EA3194196A;
	Sat, 12 Dec 2026 16:04:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C21F1F0156C;
	Sat, 12 Dec 2026 16:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797091498;
	bh=tWe+fl1ZUhddzsc0stcTOHL3WYB1rxnRWypgrKz/Jc8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LEC26KQ7WN+KJVPNC3W1qIbenss7ZUVIKwDTbdRkaUdQtGAOiWKu1M4jLTVsmLxj9
	 oB94UYSKPwJW4kMrSpAt+lbuq/7+feSuLdVSWtmSEwEIALDclFJQOobJw0fVuYHl1/
	 9bZt4EnhmdUrr6A2Dy3S2BgoBYN9e1/pfpW5AbsCB4Oh2ioe9kKolja7dMUc6dRml3
	 /qbi1+O0MGnJ2CRR7ngZT1mHyNEQ+93o7VD5I7+gZ/yTcT+QfysL/5j9hlCQFY8tYz
	 qnsxmX1O6KyoHMPvD728myVyU11iC6c3W24yV8pAdT2k+6jKkQm6o9q+V9tCr5MMgd
	 IPBUvIZ3wWpaQ==
From: SJ Park <sj@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: SJ Park <sj@kernel.org>,
	"Liam R. Howlett" <Liam.Howlett@oracle.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 6.18.y] mm/internal: implement mmdrop_async() for !CONFIG_MMU
Date: Sat, 12 Dec 2026 08:04:47 -0800
Message-ID: <20261212160448.159894-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2026121213-treadmill-veto-9357@gregkh>
References: <2026121213-treadmill-veto-9357@gregkh>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: CE0F314000A
X-Rspam-User:
X-Stat-Signature: dgzcbhcmeig4dpdnrjd1ga8sdg95xixq
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797091499-460169
X-HE-Meta: U2FsdGVkX1/fmA1JLfsT63d6ha4JisYQueA7+NhHFHkq3WfqtF5s8H9efoPie14w1gsr5luNaXdrWHL5pLuCsdvVdG3u1ZvzX/lgzlK7fo3JTPhMKMrkRhQ7DuaX9/dU0HSiTmyOCnfrvPFupLrZui1IN9akMHAcaosbfYG6jJGloI9fi8KYL2NZeMnzk9l4kMdqn7TbdIxyudqvusnH8bYOYZU8h6FJU+P3QkQlJMDj3TwlL3uDPt4a3rcGO4xTwEn8BezM6vJgNT3WxEbiN+Aa4W5Ms3CXaIb77tVqQFrlKjjbKULOrJ9PGK4IasbUn76UsDPaVMnVF0IHyuUgvJnNdam2pAg7enLZC64JsiubS4P14itBVrfETwyXIK+lqWCkAygaAHUuYfasN+/CPpUPwXZJtCMQzpodOl6MeRs1R/CMJccIsPVDiDt0Rt1tQIHrjdJ7FFz1gXEQn60OB+cef0lk1NCL4bE+UZ7wgxDirqMFPApJo0G8MAa8wm+++20AtOZusyQ9CqFJLS4Qv3rCIKSp0/ENhHrbaWnx5Xg6BYUmYAvg1p4T1Gri/Yt9+KAmp9sWF52/7+UE9BLs6mGMxKPthqgLEjFGIcy8lrtaFYd2bW0+2cr1Xdws7P6fqxJq75xTM3UEHl/fWDe7Y1/3T8iXz9Ivf/xoWKfPoC2Epi0c0lX5ztlnRIHHJUArX+PvHM2OEDooicPtTBhkRtAhIUTgro6gk/kgWaoXIokgHWLcqrXAgJTqIc5nCRO6QWigoelwu2h0kGJvmae2W6j10mRczvIZuG5Q8nix/uBrog47LMEJF9pPaKXHa1bUjJ4qesORIof22PUlquzFAOygd3jFKrdVdHBh5uM7FPCMJVaZDWbFzvZg0j+Uev0eRQvqlQpFSYVsCVvuVSjFeUuKls5jnG0IFqKOw6wo9nAdZr/eQUCoCQY/lfu88/ynR/qgllfZTYqw9TBYi5O
 zlDROUWG
 G045HhoExfFGVV/0JJQ7wiw+9aP5T+ChsWoYgvXUFWJqwR+tyd5EoiN4JHHs7WfK9Y9JYzwELWVb/Bciu9IOAnzwA7ZGwiyMcHBJTyBDBNX/bsuJ2AWZZ1f1POFZIy7xZf3XQcRa5j9u0qgXMH0MVd/KKGo1zgH54mKtI5vlVFSYl39z1KAYeYziFURyqMf3yBPp7LoVkLuuhgPVEbKNbn15PJyaN8VXlQYQcB1Q0vWN4K0mBjcJ6xUjG2s4jsbKyi6mwUOEjM6Z5gHYuJWi26nnkY6k9ZPWtV00GLBukzMRf5pw1sqsM5GDBAMZ8JjLFDyZ/4GFJ9soEMUQfgJfU64PvcEfsDkVhEyWtUn27CZtFRzRYsB697e2TO0qrg5lC++W9GlukPDwbiOXXrQXRo57cIza3PVsvNnT8f6dvBf8K4mEn++ifjFFn43r0FvFMCJ2ek6rACV4ea2w95BGRcWLEUkuHCB0L36dAqrJ84KjzM6/D6HP1wQLeA3NpwcsED/6CtHumApzUvg3MV8+CU7Mk0IGEVTSFXrqs/rrLbwAaXlM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 05ba2b7861c2 ("mm/vma: drop mm asynchronously in
vma_start_read()") fails build for !CONFIG_MMU, like below:

    kernel/fork.o: In function `__put_task_struct':
    fork.c:(.text+0x7e2): undefined reference to `mmdrop_async'

Fix by adding a definition of mmdrop_async() for !CONFIG_MMU.

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/internal.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/mm/internal.h b/mm/internal.h
index bd513f35b139a..db022055cb64d 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1719,7 +1719,13 @@ static inline bool reclaim_pt_is_enabled(unsigned long start, unsigned long end,
 void dup_mm_exe_file(struct mm_struct *mm, struct mm_struct *oldmm);
 int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm);
 
+#ifdef CONFIG_MMU
 /* mmap_lock.c */
 void mmdrop_async(struct mm_struct *mm);
+#else	/* CONFIG_MMU */
+static inline void mmdrop_async(struct mm_struct *mm)
+{
+}
+#endif	/* CONFIG_MMU */
 
 #endif	/* __MM_INTERNAL_H */

base-commit: 05ba2b7861c24e9cf14789cc51a4b3f885f0a94e
-- 
2.47.3

