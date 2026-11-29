Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9C9B606A335
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUxNqiBz
Received: by kanga.kvack.org (Postfix)
	id CD2586B05B7; Sun, 29 Nov 2026 05:07:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA9CD6B05B8; Sun, 29 Nov 2026 05:07:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B99296B05B9; Sun, 29 Nov 2026 05:07:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4823B6B05B7
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:07:40 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B66E21405A2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:07:39 +0000 (UTC)
X-FDA: 85487729838.13.5C36E54
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id E41DF1C0004
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:07:37 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XUxNqiBz;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795946858;
	b=VAJ/lhv1t+FMvNS/lx+1CGS+cFVyWze30AOTcbrnxPG2lqJY/TgDtwjaDH5QSFkj2LddN5
	xq6TMjKOQjaAz06OlrG9kuRPiDTo1eUJuGnnYvcjGrNIXwSdk/HoRzWoAkNmzoqRc014t8
	l4qxO+pD/g/0ugiFMAdKNULDjz0c7AY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795946858;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Jm+Ol1bBa++QrSLg19j5zaV3MHS4aeLMJ17A+c+JM1I=;
	b=fzJdw87Z4mnPOPawV6ugQFfnl2BLXQR/HjJizxMMd/sUG8c/iedPkggUdr9x9HUF2HBYDD
	3u2eHEITmAmm3+9pP3PgkIRSYlWykkjjoKZBfeMWlr83I2t22L96PY1BA5FA0mwCtxgPlX
	qayelrRMHdD/LurfsfIz8nEjbzL+B/g=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XUxNqiBz;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B7D37400A7;
	Sun, 29 Nov 2026 10:07:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A75C1F00899;
	Sun, 29 Nov 2026 10:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946856;
	bh=Jm+Ol1bBa++QrSLg19j5zaV3MHS4aeLMJ17A+c+JM1I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XUxNqiBzBpx2U0hVL71vusvdKHun5LgM4sR5yRhu5O6b+mTZvcm66RUpeSl5PsQtq
	 9090M182QBLcwZnTWK+qtcrCHGvhTORe8NhHuZhOfnu91dnsZefw8B2rg4FeMeE0yK
	 5K3DRYAAZdcCQZ4KNG/HwelCczyX3M1tK22bhsGD7S/BgQJZ1SsNZWelTXdf3vktB2
	 IXVmsq0osI414pK0Xo4imqwapztI0ViTcl3leGm3I2LrXIxaBBuKOXJoBcLtuGHprt
	 aen0sOCY+es2QZx4uHykLZrKKuJYo/8ZK2fUSv5DGgjwK6mR9rCThbMrEX4rYoSMEi
	 fmuEgRs4fBzgw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:33 +0100
Subject: [PATCH 02/32] mm/shmem: don't skip parts of a split swap entry
 when punching holes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-2-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
To: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3735; i=david@kernel.org;
 h=from:subject:message-id; bh=bL0sU3NVfylGHblWAIivnvSTQG1e6ulxfwxrLvrgp5Y=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f2pPW7JiU+KhR81zhPqv15yVm7NlgVDytEzNA1w/j
 KITQgXyO0pZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZjIV0NGhtd2prfzDl2J4zwY
 nMt+xrdtmtBTRRsWq4ObuS9Kz1IVfsfw3/fn/WPbfn1K61jRclC0uOWAR2TdKdPDPMsLTDVVWzZ
 qsgMA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Queue-Id: E41DF1C0004
X-Stat-Signature: tdam1zdh54izeci3hu7p6xd18cjq8tu9
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795946857-341055
X-HE-Meta: U2FsdGVkX19EQEepD60vazxmQ4cWbERtHaYlCchMiaCsrT3/CYffbFZiiAmKngl4WNd1C5lF0lupI4opM/wViiqwBscACysN1CEbGFT0dPj/GmPd6mhrMx5BWbn1f+jh4KYlcpO/B+E2iHQHksZrcy74GvirfhbSfKsF1O5QECKMu3l1fcxyx5+vZvEQAN3IWWSk5Mxi0iHbNEScqDRrt8Q8IS0j7YXoOhxvXvmXpomlVg776j3ubw4Q/fRQcKlZoJotQvKqy2uGJ7kYubIzdDNFIDjn8LjU84NR/mGVFWtklmxzSE5Ger0p3MdioNXbDvYXfC0HRrFhel1Vw4jzUmHJ/+2ZT85xwqE5jdf3Wprsx24KmU6NWUS27RNwz3Mj7WJTxXU7syY8IcoOoKCe/I4y9iYA46fAm38rp9rRGUDXbw8VlXfAydKRmVKWsKNWoiT59DAULHqEFynupXh+YKYtVU0wg1K4RCEIZyjSD9PC6LyRnJ0gVbpJU5ZPxKiuLkzFGEa/kAK0uj7EYBX3Bg2CS6T3+/KjB/QGf4zc8NdrqmMBn5kt/vMkgkDNUo+zb5nJhjQK9kpP3AZRbZYfo/SHA/mD5udWb5mjlAEi/rxvWUAMIig8cHeFqZQGWQDOGuh72atN16YjDe5eck/I0tzySVUI2xx75IawxKoKMTMtZKZA5V/cGkWOOVt9fjR2MEQ4jUPWNH6X2znNR4qrD9hpyWvj+AHJIF7C1h1PIWVLuhyW2XRWocjQ+Ye1vgXu3IBnFjJHUmVTlUl6Puj+kxzWDiYQWEQdgU8+sYrsrdWkLkLAhv2nZESHjQmpxoj44QFUQzWdTjE1m7XIX7v/bh39eWIuEF74HGxCLKQYm6hdzsXLD6VUZhzFWa0Bkbk6pBOGaQUJMRl+pO/Ca+aP1N7KzTeI/08hZRt2oxhvUOk1ymIrnCCJ+HXN+RD9wmEVNKhjZmZ3IzkqSQG8qKd
 uPBNMalC
 J/JjQJuTZZsmZ/u8KuqsEOTVKwBRn4RytKjzvKsZUS5P+3NaePoCg9MNp7fvOjttvVKmISje/mJPQxzh+58PK2mulft+0YTNy/ZUfItHt/7KCZ5xYPtvc0Hhy/piJSgE6hx8P312pz5Qr9gRSj4Pcqea77N9eDRNd2zA7yKo1PA9goPnRIVdG/YcMwEdbHEG7T0nsy8aAf4AXUwkeD3u3YacdyJt3sZCraEgkYqK1W0EBV4/9DNrwBIm3HbH3iP7+kl2dbeDQs8yji84Qy1iqOfcEQVaxbcKX2/c1sYF+Gxk5cXlZOWln7eP0sSx0ckI3S+Ob0CiY9yE9QidmTr2kE7rBWrDcQLsRkKz5CNqJzbNNPXIbZXPWC5QEbmkm50G44oSGg5dMw96hqjeha1yZ3xLrRkc4c7h71QWPHKzo/sVzG7G9m8U1+O6jIcLz46V4Ydt65geNhEBar9NvaFiD96C750A0a0KWpKr/L+HG1l5XGrkYaFb20gC9RK2kLzw6tQYhZZ3iDFFhGk1cXX05qYa6aB/P96xiIG8A5nC5k8EyDCw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The final loop in shmem_undo_range() looks up a batch of entries and
calls shmem_free_swap() for each swap entry. Concurrently swapping in a
folio that is smaller than the swap entry splits the entry. The first
piece keeps the value of the original entry, so shmem_free_swap() only
frees that piece and reports success. The loop then continues with the
next entry of the batch, skipping the remaining pieces:

    hole punch                        read()
    ==========                        ======
    find_get_entries()
      index 192: swap, order 6
      index 256: swap, order 6
                                      shmem_swapin_folio(), index 200
                                        shmem_split_large_entry()
    shmem_free_swap(), index 192
      order 0 by now: frees 1 page
    shmem_free_swap(), index 256
      /* 193 to 255 are left behind */

While truncate scans again until nothing is left, a hole punch only
makes a single pass and does not revisit these entries.

Consequently, punching a hole into a shmem/tmpfs file with large swap
entries can leave old data behind if it races with a read of that range:
fallocate() succeeds, but later reads return the old data instead of
zeroes, and the swap space stays in use.

Let's fix it by letting shmem_free_swap() return the number of pages the
swap entry covered, and looking up the remaining entries again starting
at the first index that was not freed.

As the first loop in shmem_undo_range() already frees all swap entries
within the range, these additional lookups are rare.

This has low urgency, as the race is hard to hit.

Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/shmem.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index fca7c1f6c8574..afe6c80b6f48c 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -1206,9 +1206,11 @@ static void shmem_delete_from_page_cache(struct folio *folio, void *radswap)
 
 /*
  * Remove a swap entry or swapin-error marker wholly within [index, end].
- * Return whether it was removed, counting freed swap pages in nr_swaps_freed.
+ * Return the number of pages the entry covered, or 0 if it was not removed.
+ * Only a swap entry holds swap slots: their number is added to
+ * nr_swaps_freed.
  */
-static bool shmem_free_swap(struct address_space *mapping,
+static unsigned int shmem_free_swap(struct address_space *mapping,
 		pgoff_t index, pgoff_t end, void *radswap, long *nr_swaps_freed)
 {
 	XA_STATE(xas, &mapping->i_pages, index);
@@ -1473,12 +1475,15 @@ static void shmem_undo_range(struct inode *inode, loff_t lstart, uoff_t lend,
 			folio = fbatch.folios[i];
 
 			if (xa_is_value(folio)) {
+				unsigned int nr_pages;
 				int order;
 
 				if (unfalloc)
 					continue;
-				if (!shmem_free_swap(mapping, indices[i], end - 1,
-						     folio, &nr_swaps_freed)) {
+				nr_pages = shmem_free_swap(mapping, indices[i],
+							   end - 1, folio,
+							   &nr_swaps_freed);
+				if (!nr_pages) {
 					pgoff_t base = indices[i];
 
 					order = shmem_confirm_swap(mapping, indices[i],
@@ -1499,7 +1504,13 @@ static void shmem_undo_range(struct inode *inode, loff_t lstart, uoff_t lend,
 					index = base;
 					break;
 				}
-				continue;
+				/*
+				 * A swapin may have split the entry after the
+				 * lookup, so only a part of it might have been
+				 * removed. Look up the rest.
+				 */
+				index = indices[i] + nr_pages;
+				break;
 			}
 
 			folio_lock(folio);

-- 
2.56.1


