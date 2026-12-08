Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F3BC606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 08:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OCokr3+E
Received: by kanga.kvack.org (Postfix)
	id 277A96B05B3; Tue,  8 Dec 2026 03:54:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 201586B05B4; Tue,  8 Dec 2026 03:54:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C9076B05B5; Tue,  8 Dec 2026 03:54:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7DC636B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:54:12 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C134BC0A94
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:54:11 +0000 (UTC)
X-FDA: 85520203902.17.6DE49C2
Received: from mta1.migadu.com (out-211.mta1.migadu.com [95.215.58.211])
	by imf04.hostedemail.com (Postfix) with ESMTP id 710AA40004
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:54:09 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=OCokr3+E;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.211 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796720050;
	b=EmSzHLLV1fTx955e7YMajsqmUbKKLanIHs9nBsIbFjwyE/hMBtSUhZ49Wj6+NcxwxgsqTo
	U35WmP5NqfLYuEuAFQ+Wk4SlbRw2DTHTKvISfx+eMRZPsah6whc9VPdOXK9f2+evd2pME1
	2BTTJeH6yTCAMgYr2tzhju1p8tY9YcM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796720050;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=0QcOV2Ps0/BzVqtBJ1GYK+xvn0Q272cSGpji0SGJ/q8=;
	b=XlIoZQ23h2oKxVlAqAm5vU1bxGNN81+VMgEgEN83xXOaQfAIOWS2rYGABzuJ350EAEWMzp
	3ibUKkHiQSwQ6rUDBtMNPEt9SP8DNh+SS+xwQXrea2xhzyK/oHBJxvmPBEs2c49yZeru9f
	I7UE/Ita3Ubb8MvdkumO3wo3u6HRUO0=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=OCokr3+E;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.211 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=KXnrJ0PL/TRioiq4LGsbHy5upTEb1RTh8DD4O2Vb6n4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796720047; v=1; x=1797324847;
 b=OCokr3+EKCXOtb7qNzZ5TusjTYcFcTfC5PMQ/QhwlMKNqkB7kexrwDoK8Kgd4id7dGGPMM8f
 xxiD8Lj61fQA3mDpvnQM66ZvWOKozV4p/OfHPplVWmSUDa2+GJlh5cfm9IlIVFPVaxU8JIl/GFT
 pGOazo1fPIkjKF50eRb8MQoo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 520e1b6be4fc0e63;
	Tue, 08 Dec 2026 08:54:07 +0000
X-Mizu-Trace-ID: 520e1b6be4fc0e63
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Tue, 08 Dec 2026 16:53:54 +0800
Subject: [PATCH] hugetlbfs: report MF_DELAYED from
 hugetlbfs_error_remove_folio()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-for-truncate_error-v1-1-c9325c3cd376@kylinos.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrBtIshDpVURKMk50ukjKJJaCe
 PeOuvx4vH+HSsJU4dntIPTlyiUr3KMDXENeyPCsBm9977wdTCpimmwZQ6MXiShj1NVhsjj0oMe
 PUOLfFR2n23WLb8J2luA4/jcAj9N2AAAA
X-Change-ID: 20261208-for-truncate_error-bb2021cf0c86
To: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 David Hildenbrand <david@kernel.org>, 
 James Houghton <jthoughton@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Yang Shi <shy828301@gmail.com>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, 
 Mike Kravetz <mike.kravetz@oracle.com>
Cc: hongfu.li@linux.dev, linux-mm@kvack.org, 
 Hongfu Li <lihongfu@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796720041; l=2522;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=ahmi9HCxV59EFIofZwNSHzFD+AgbZLKyVQN+wzafX3U=;
 b=a3zCrCltHg1tFKw+nzRvaOZZg560AtTWe+hJrGOPsk4HUSrqZkXpV5yfNuUScvdrFJ4GgAVBe
 bRyoUanzo84DWIwbflyHpsB60ubttvxg4c5a8ms4Q8EvmZlqjPN7wr0
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
X-Rspamd-Queue-Id: 710AA40004
X-Stat-Signature: xyizz8zdx3quhpzc5r58ke8tokbksddq
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796720049-973329
X-HE-Meta: U2FsdGVkX1+TxcWbJUh68yzUdXfVo/gYwXV/4j414enkIZlDMvcSM51+kJoA1e/KFauIfSW/80cLbjczHgYWqJVqsjtBhsUy9NHrbALcrg7UUzNQGwnRSsgBJubEEiHsIy9SM9lP4bMZ9Li4ABUzNdqfcRKmX4UBoq+nk/55PKtzixe+0G8eeYSA4qG+v4DIRh87cPVHabAhAnVNeFI9S01mcyPcRoW1NxnERIqWOaq3ujxP05twsNnf+BWmm2xSfzq6XssSWbAX6qtRYxKSCMXIW9dsixjjijTP73IPmhfIYYAD2qD+GBVpPF0CX4c/+WT5N9sr82sPP8ol9enC+t2JyQPQursCa6EBoxM6K53rs2HeR200sNEIL11DCggHx3HJ+Uxn/2W0kWEt0MnN22gVwZwcjeTA45AsY1NSqhuwjamhZpfYFoBy++bzMhUiIbms5tlRJeG3+DVAolf+zASeCursRQxwpBrkKZuiLdgMhhEGy9sHcX1AVsrIBxQmSvaOkqi+MxxTsVhRUM3ZiQXsZ3Qksskta8y94Qu7ZiCmFOkqybylDfobHP1g9Vq4yJE6aoKzPO6DB4TZc7pdJN1MMTA+Xw/nnVcbnZ4ITWaHvI9teLg+aezAK+5SmCss7zEN5ESWGbJaoAJpMurKC+n7k3FSQxEVv5jx11lrx5fQFSO5SprhlOAdZ6pdDri8v3GVUvocz8dcbK1qNscXHUNh1ULvtT4m3uJ1WkxLtCnFw4xwJHCqGkUnMqBgdfYqL3l4IQQrTMbY/box/NZ1Hou0fjVCN6XZBiho+3oMRoPWJT/nj5dDMJVqge5gPH6LdJkb6L9H49rpha9cN1UhPFETa/6N/jZnYdWWPoGvbhvIThNHaco8aomD3nOTvGl4Toj/aunvt+c4Lv77DtpZ1WyjfnzIJvjdgiC8L58OU3kwPMj2G3h5w3LtSyV5nv9OGeMxEoTzk+nAXXiPyA9
 TnyOe7+8
 uzzkCyndHOO9TpFaMBjJVFklyG/W3izEa43nbnJj9tnogLQHQFT85PBiCbORZLhT8OdQ/uVkOiW4sk8M4dH7XiSobKXdVfyJtKzU/fhVphxhmERCCsPCfLR41BVXogWzd9K7s/RKapCxtQR8Wq3q2VZqJWc6x1HXItCZGPfPzajlWS4Bz5PuuQC9GR9BLlP/2h+l/e2/sk8kcpUfIt37khU7Py4LgBmDmiK68Jq/KhUnJwQYf1LpVumvyl8qEW0FwUYfU4jQZg2oPsGKE83MKr+30X/lcshGNjgpuiiIa7RMci3hf1eG1jsRSSduDIaU2uaSs50S9FSG4kf1/i0jys2eqVqA1e4WtKY20vAQI/zBs+QNACjM+vauCaH1hmxIpZfmO0CATBp0qp1mUw2Ta4eaL78+/gGUrkSf2y2iXEQMsrlLQpBAB8CkH5D6+76dhq43WteOPKcygmFBmimbG/OQdO2/z3Sas9JmnFpHOf7nVnhXXv/H7jf2EJyMBeay9G/jioZMJt+b52HEgjaCzs60gVA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfu Li <lihongfu@kylinos.cn>

hugetlbfs_error_remove_folio() unconditionally returns 0 while the
truncation of a hugetlbfs folio is actually deferred: me_huge_page()
keeps the folio in the page cache and sets extra_pins unconditionally.

Returning 0 makes truncate_error_folio() believe the folio was removed.
It then calls filemap_release_folio(), which for hugetlb has nothing to
release and returns success, so it reports MF_RECOVERED. The memory
failure is therefore accounted, in the per-node statistics and the
kernel log, as immediately and completely recovered even though the
corrupted huge page is still around.

The "return 0" is a leftover from commit 8625147cafaa ("hugetlbfs:
don't delete error page from pagecache"), which stopped removing the
poisoned folio from the page cache: keeping it there is what makes a
later read() fail with -EIO and a later fault deliver SIGBUS, rather
than silently allocating a fresh folio and hiding the corruption.

hugetlbfs_error_remove_folio() should therefore return MF_DELAYED.
truncate_error_folio() already has a code path handling this value:
since commit 9d442b019b0f ("mm: memory_failure: Allow
truncate_error_folio to return MF_DELAYED"), it checks the callback's
return value for MF_DELAYED and passes it up unchanged instead of
treating it as an error. me_huge_page() is written for exactly this
situation, keeping the folio in the page cache and accounting for its
extra pin.

shmem and guest_memfd already report MF_DELAYED from their
error_remove_folio handlers; hugetlbfs is the remaining one that keeps
the folio but reports success.

Fixes: 8625147cafaa ("hugetlbfs: don't delete error page from pagecache")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 fs/hugetlbfs/inode.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 6d31af57b74e..cc633adcda8c 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -1078,7 +1078,11 @@ static int hugetlbfs_migrate_folio(struct address_space *mapping,
 static int hugetlbfs_error_remove_folio(struct address_space *mapping,
 				struct folio *folio)
 {
-	return 0;
+	/*
+	 * The huge page is kept in the page cache and cannot be released
+	 * here; the cleanup is deferred, so report MF_DELAYED.
+	 */
+	return MF_DELAYED;
 }
 
 /*

---
base-commit: 6855c02e7d65a8539dc3f8a24946c1ff9bd81361
change-id: 20261208-for-truncate_error-bb2021cf0c86

Best regards,
--  
Hongfu Li <lihongfu@kylinos.cn>


