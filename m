Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46668606A329
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 09:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=inH1ZKlD
Received: by kanga.kvack.org (Postfix)
	id 61CE66B05B4; Sat, 12 Dec 2026 04:31:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5CE986B05B5; Sat, 12 Dec 2026 04:31:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4BE1A6B05B6; Sat, 12 Dec 2026 04:31:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 119206B05B4
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 04:31:00 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7E4D5140915
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 09:30:59 +0000 (UTC)
X-FDA: 85534811838.19.06C8FC1
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	by imf09.hostedemail.com (Postfix) with ESMTP id 8E7B6140005
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 09:30:57 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=inH1ZKlD;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.139 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797067857;
	b=nCQX90UeSAHiiP/PyoQ1MIt2yRoYJbcxHHYMCipbUqZs+LorSBw1MD60BAPGhlyILbqE7k
	dXXtOCb1GWIj8IjVJtMkj2W/d2xf5RiXV2vPIDDJskMyXXZl2lrtlONAMLZhdHdrM0xB37
	C5b0JVYg3AGJJydKEIJCoC+/MKFblBw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797067857;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=CQ8ZrIxySG2akQhrTO5lZKX8rkskBWcKiKGy1fVKtKE=;
	b=iVM/MlVzE6+SbEx4wfXRY4HVlgUSOTMOpAqMwjH3tk/JcGZss1I15OpFL7OYsSCSb18ln+
	D9FHkBqtdr88/fLPUPoLA1QR9pQQzf9EEFiRA2C4zc6dWV208eoGDC+XryK1S2HMUnuKLs
	MFuDrgI3EKjBs9eG0mUI2m3gaWoTu1s=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=inH1ZKlD;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.139 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f138cc0a18so6895765ad.1
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797067856; x=1797672656; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CQ8ZrIxySG2akQhrTO5lZKX8rkskBWcKiKGy1fVKtKE=;
        b=inH1ZKlDDTt5bXxAXvR3RnrRafPPvDsrWMfmzobkqy23rE61U9lBdQqFzVEBrVIMch
         vxgxcPLTmYg6ow7EzFlX7t31gehU8hbbZO6LfUaNLf0GPV4051QQwph8jouJvNuiqAxH
         3KyNLxA9gXKW0HpYxAqd9+MfUqgOqEYVvdyGkUD3a/8z5vCIR/F7H2M9RWLZXHty8u/o
         KPLm7fmYftLWxI7nvNzS13pVhEouMCxeikwHG/kbphpoQNVtFbwFUhocmRTLo3ylgfrJ
         FIjUYScXBGCuL5lHq9eZo6c52qmJ3ibGezqWfwEC3eNUFy+aSs8XcZI9q5vD/vRZk2Od
         015A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797067856; x=1797672656;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CQ8ZrIxySG2akQhrTO5lZKX8rkskBWcKiKGy1fVKtKE=;
        b=Tl+qAKSDSzpKOHxs1V31Wamxa1OJpRXvISGbp5EP8EBoX+pZdTZOB3Q1GHgzNET8qh
         v6wWcMnhSt188GW3JudV+GDAs+BIFB93Qy2Mdxr7ZXIJiZpFAWJiTjl6b8lR5DIb2eRE
         qhghVTC/0FnmOk9w9wrdfDCus8Gmtxv3zXSRhtJ7/3IVOUi9Q+uCijqCyIHvNh8Aom6x
         BNHpPehJusH/Vt6Jv+ETWicFrn5rNSPbaGabyWwUMNTdnwUKnZdlv/tM3JLHWekQfqMt
         v/+OZqqDdpXurC7B2LRatbUx97SPbC0x77l9gx8QkVlGNZPM97rVUi+HVVEx/gO86LiB
         YhlQ==
X-Forwarded-Encrypted: i=1; AL+hErGr+9eCoOjTfuQiTURl+phFqTnO/OCgAL40GdDsp0h7hp7equoHWdxsI2YqKds0aphSFIbCnBZASw==@kvack.org
X-Gm-Message-State: AB4q+uGbNzhvuFrhSXFWlKXLgRn0CozDUX+bBlszuZGsjcDApDBENpSs
	O7owjKfGN4P3AHccRjn1gV2CyeI2Sfr2TYQ36q4hI1SbwjankG/jP2qY
X-Gm-Gg: AZFdTZcUsfimcshbOuy95m8od1ABoavB5ZKac+A+eVhW7BVpkRzJyX66nFWjYEoYk1V
	hn4sWQB7VEk4YBlN4om3GKPUJNkioFEvWPtdunSGI8Ap8w1R19Uvd1mUA64xkw9je242SIrQ0t6
	QVuHsTrsyJ1XoyFWCPWy/FmpawzwjiVQ2roBzIEZbITPCnKz/RmmINjwl08bvL8RnnwlE8weWvG
	cS5WxtaB/ceqxuXgFow7/sx2P2pomrNMYrcAyIoDnbOlJb/xbsxE9Q2MnJGXvv0PQfPBxseZ2LH
	n386KFVBUkWSeSUjVJTeCIlFrf1K9KrCTmFP8gZpUcdVXAsGJPH3puOQVf2EXw4Qhq/JQxVrn70
	yz6ScrLXjGLZudEOpWuxp+TVHsbbrWsVawU3lZxBNzwk/pbovYt7bS3lMXlQG2I0zSFNh5rHo6v
	WWE/Z5dhcjId3PU+fgqFpJy5jBDCRn8/gzPLDzJmerMzqmtaW72vI9oriVkWGcJMGVh2ZQy34LG
	YX3B7vqBxRaf9rTDONXNT1LynH6QtUiPtlcvA5OQOqAiQO1REq/e8xRuusbJDDWrpq4Psk83QJC
	V5/U7c0GmX/x8Yy89NFvQyxBAhzcxyx+Rg4TdDcDyZm9X/k3obpfNijuJ8jPThfnX5Ibf08mrxm
	gUtwgsuRw9AlOb2dAcuTt50rWe8GZrll0G0Q2p4hY2NAm9X0QGjC1JsooHwCkEvEQ
X-Received: by 2002:a17:90b:2e51:b0:3b7:e55d:1fc7 with SMTP id 98e67ed59e1d1-3b8e06a317emr916528a91.32.1797067856212;
        Sat, 12 Dec 2026 01:30:56 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d7b7dsm7884011a91.11.2026.12.12.01.30.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:30:55 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 12 Dec 2026 20:25:29 +1100
Subject: [PATCH v2] mm/hugetlb: exclude pending charges from the subpool
 minimum
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-hugetlb-subpool-pending-v2-1-1be9842c3842@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12Oyw6CMBREf4V07Y3QBQR/xbjo41Kugbb2QUwI/
 26rrFyeyczJ7CxiIIzs1uws4EaRnC3ALw1Ts7AGgXRhxlvedx3vYc4G0yIhZumdW8Cj1WQN8LF
 VoxLDMGnNytoHnOj9Nd8fPy6TJ6pUdbUhRUSQQVg112hdr//u2jhdAV+5nEun8Dg+EqhksroAA
 AA=
X-Change-ID: 20261126-hugetlb-subpool-pending-290c9ca77fdd
To: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Ackerley Tng <ackerleytng@google.com>, Zhao Li <enderaoelyther@gmail.com>, 
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, linux-mm@kvack.org
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 6kf7c1gpi97or3jga5w6qb38chcdnp1d
X-Rspamd-Queue-Id: 8E7B6140005
X-HE-Tag: 1797067857-595590
X-HE-Meta: U2FsdGVkX18kocg/kjf+oqRC/1CdCGe87EXK1lSs7GwCiaNFfmaIWVzrIfDrUeFfjPIGq9J5UdMiUZS+MF7CT2L8fOeoHiW/81Z+25R+uT+4PT/YBf9fo1bxxESTk0QSlA5Pogvino8nPuGNHKBToNa72TuaBySHhDj6bs2qT5/vjeNKNkrhaJldkNgGcIADgMy7mvd273U7nW1+B+yO8JTyvSYw1R9+gJYDUnm9Cda827p6hCtWvIs+MILa5Up9xKgh1nVYscWmQdevC9vT6bJnRH1g2n5ksowSKz1dQ7mmf/pdYdPRk7kEn7GpKw32hL/urZ2MnYEB/06bxfFguJ4OFmYrEDAFGEEi88JndxWWIluVr4MWX3sqSPYyfkNz/CmOSI8lpQn2zWvAg7mHSDzQRpSvC211FdcKL0f+/WUJpZ9Vy7dJhL6VdtrzgDgN9uzYuW1liWyeel3mHfl5Z/da36oBhBbwWtvkcfHZw3Cqco6yuQPaoY70knBdjQaB9qM0aKrscMC8xZcd1NUiAPRESqu7aNVR2xSfI7+OSLo12q2Xtkq54ofYkAlwSOBQ8ze5VG2VWq1d33uD5l1l6oDUDuz3/KTBpJ7v/t7LN4yFV6wtyHo4j7Sjza4QhuCX9xunRIrZtdXbyFnVjVvPaQdZo2RutuAqI/QAQPGuOKl0Og8BYCniRMpEDIiIH1CbglLJ2V7J3b9DWvBa6K+MpizNfXudGShUi7VJfuIZZkPkiKutwx/OHB2WSexBSaMvoktnUb/pGRKRjmNNGzVe7TsWdcsKeYxaOvjAA52KDW/FQvL8ZjpZkQx5peSuLAQFDdaAs/Nc7M5bScq1ZwCO8SrISz2jMlbFRAq02bvoR7YFnMcn7RMmGfrWBscktzgxH1T0pVe3Y7BPqSkahUWrENYIJ/UXOlI9Vb/quqmcTzg8uc2S0Y46o4suo8w0rgUKaeQUV0jn72J8mpfAxJI
 INK6nfkU
 fPlVqdKCLRX/LUkAZEuYV7oWMLLf6x/1lBbcXG/jOfpQlYAcgFV5iEIoN1m1QoKzxWHWH+tokQzHozEXUES+DatOIS+ejPaqjMDZ6/Qc/yODS+LzYw8PpX4oVc1mbbdCCBvZgQxUT9ImsO5T/RDPFtFc/OEV9NAG1PrXcKDHymRijFFt/lWe/81Qm/ig+Iz0L+pkJybE3Zl16pLZLq2S5oUZ/WvBwH6e31VcuBvfFpBMXdTpK/njpKyePD9ogswKdW/QAkL0SwFkZMMfL9HC9ricaNFX7p8iSKNi5umlelRrgFinX9UbcvTwG1woTb6vkui+ZUPsQfp+8/7/dnBT+hOotDjMwSvFLAnV4Cj78o6+fL+b0ZRN63ChD7EERIb2lRJM0pqohUfIDBFW4CT2QEdvLTzt31e+PuNFQ1hkpGjgFx6czJd5Sz36XV9vOkooBPCCyA36Z7prfUhT2Lxv6NfHHTYipU5YOEmEHdKeJwlmP3PRDCy/KC6LyMT/zFArfMWjbJbUl9ffE3zpo2PHvhcwjXjSTJ/Lc0yoUn98d+DztJ+poeYrZ55oEVT3RAqP7aNffyq/UxNY5/aFpn1Xsengiqb3zazPZcvbBSK9qgTXdk8EHEA63rFtADzpzURN0JdW+/ye3TgeJTFvQSg2qONuaiG62kLUQyOIEsbKfFGRcrVBRaeigPxue9ODJlzwhFmyMkUbCB0VMU8UpjeZFKp/FGKS3J/o0wjdOeKk7oIU1TEHtJ5VtmNhZ7whDpxRC5qqxb/8O1KQHHWpGP/xrWcW3O4lh0Vicg5r9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a hugetlbfs mount with size= and a positive min_size=, a reservation
that fails global accounting while another task releases pages on the
same mount can leave the subpool short of its minimum reservations. On
unmount the subpool then drops all min_hpages global reservations, more
than it still holds, so HugePages_Rsvd underflows or another mapping
silently loses its reservation.

This happens because hugepage_subpool_get_pages() counts the request
against the size limit before the caller obtains global backing. A
concurrent put that counts this unbacked charge toward the minimum can
release a global reservation that the mount still needs if the request
fails, and reacquiring that reservation during rollback can itself fail.

Keep the portion still waiting for global backing in pending_hpages when
both max_hpages and a positive min_hpages are set, as Karl suggested [1].
It still counts against the size limit and is visible to statfs, while a
put uses only used_hpages to refill the minimum. A request that overlaps
such a release now fails with -ENOMEM if the global pool has no free
page, as if it had run before the release.

Once backing is available, hugepage_subpool_commit_pages() moves the
charge from pending_hpages to used_hpages and returns any refill above
the minimum for the caller to drop globally. In hugetlb_reserve_pages(),
commit before publishing reserve map entries and clear gbl_reserve so a
later region_add_limited() failure returns fully backed pages through
the normal put path. If hugetlb_fix_reserve_counts() cannot get a global
reservation, it uses one of the refilled reservations instead.

Fixes: 1d3f9bb4c8af ("mm/hugetlb: restore failed global reservations to subpool")
Link: https://lore.kernel.org/20260927170103.2381-1-kmehltretter@gmail.com [1]
Suggested-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
This depends on 92328f692775 ("mm/hugetlb: serialize subpool release
with folio reserve restoration") in the mm tree, so please don't
backport it to stable without that commit.

Changes in v2 (thanks Jose):
- Commit the charge once after hugetlb_acct_memory() and keep the
  existing max_hpages check, cutting the diff from +85/-18 to +61/-5.
- Rebase on mm-unstable.
- v1: https://lore.kernel.org/linux-mm/20261126-hugetlb-subpool-pending-v1-1-e1831a48f19c@gmail.com/

The alloc_hugetlb_folio() failure unwind is still open; on these mounts
it needs to drop pending_hpages rather than use the normal put.

Tests passed in x86_64 QEMU with KASAN, PROVE_LOCKING, DEBUG_VM and
DEBUG_ATOMIC_SLEEP.
---
 fs/hugetlbfs/inode.c    |  3 ++-
 include/linux/hugetlb.h |  1 +
 mm/hugetlb.c            | 62 +++++++++++++++++++++++++++++++++++++++++++++----
 3 files changed, 61 insertions(+), 5 deletions(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 1c61fe65e121..e971edad2b8b 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -1142,7 +1142,8 @@ static int hugetlbfs_statfs(struct dentry *dentry, struct kstatfs *buf)
 			spin_lock_irq(&sbinfo->spool->lock);
 			buf->f_blocks = sbinfo->spool->max_hpages;
 			free_pages = sbinfo->spool->max_hpages
-				- sbinfo->spool->used_hpages;
+				- sbinfo->spool->used_hpages
+				- sbinfo->spool->pending_hpages;
 			buf->f_bavail = buf->f_bfree = free_pages;
 			spin_unlock_irq(&sbinfo->spool->lock);
 		}
diff --git a/include/linux/hugetlb.h b/include/linux/hugetlb.h
index 2d06d648b2f6..683bafdb7f15 100644
--- a/include/linux/hugetlb.h
+++ b/include/linux/hugetlb.h
@@ -41,6 +41,7 @@ struct hugepage_subpool {
 	long max_hpages;	/* Maximum huge pages or -1 if no maximum. */
 	long used_hpages;	/* Used count against maximum, includes */
 				/* both allocated and reserved pages. */
+	long pending_hpages;	/* Unbacked charges (size= + min_size > 0). */
 	struct hstate *hstate;
 	long min_hpages;	/* Minimum huge pages or -1 if no minimum. */
 	long rsv_hpages;	/* Pages reserved against global pool to */
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 0c9e6a255ae4..2e43cd09be2c 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -153,7 +153,7 @@ static inline bool subpool_is_free(struct hugepage_subpool *spool)
 	if (spool->count)
 		return false;
 	if (spool->max_hpages != -1)
-		return spool->used_hpages == 0;
+		return !spool->used_hpages && !spool->pending_hpages;
 	if (spool->min_hpages != -1)
 		return spool->rsv_hpages == spool->min_hpages;
 
@@ -215,6 +215,11 @@ void hugepage_put_subpool(struct hugepage_subpool *spool)
 	unlock_or_release_subpool(spool, flags);
 }
 
+static bool subpool_tracks_pending(struct hugepage_subpool *spool)
+{
+	return spool && spool->min_hpages > 0 && spool->max_hpages != -1;
+}
+
 /*
  * Subpool accounting for allocating and reserving pages.
  * Return -ENOMEM if there are not enough resources to satisfy the
@@ -234,7 +239,8 @@ static long hugepage_subpool_get_pages(struct hugepage_subpool *spool,
 	spin_lock_irq(&spool->lock);
 
 	if (spool->max_hpages != -1) {		/* maximum size accounting */
-		if ((spool->used_hpages + delta) <= spool->max_hpages)
+		if (delta <= spool->max_hpages - spool->used_hpages -
+		    spool->pending_hpages)
 			spool->used_hpages += delta;
 		else {
 			ret = -ENOMEM;
@@ -257,11 +263,39 @@ static long hugepage_subpool_get_pages(struct hugepage_subpool *spool,
 		}
 	}
 
+	/* Keep unbacked charges out of minimum-size accounting. */
+	if (subpool_tracks_pending(spool)) {
+		spool->used_hpages -= ret;
+		spool->pending_hpages += ret;
+	}
+
 unlock_ret:
 	spin_unlock_irq(&spool->lock);
 	return ret;
 }
 
+/*
+ * A put may have refilled the minimum while the caller obtained backing.
+ * Use those reservations first and return the redundant global charge.
+ */
+static long hugepage_subpool_commit_pages(struct hugepage_subpool *spool,
+					  long delta)
+{
+	long needed, excess;
+
+	if (!delta || !subpool_tracks_pending(spool))
+		return 0;
+
+	spin_lock_irq(&spool->lock);
+	spool->pending_hpages -= delta;
+	spool->used_hpages += delta;
+	needed = max(0L, spool->min_hpages - spool->used_hpages);
+	excess = max(0L, spool->rsv_hpages - needed);
+	spool->rsv_hpages -= excess;
+	spin_unlock_irq(&spool->lock);
+	return excess;
+}
+
 /*
  * Subpool accounting for freeing and unreserving pages.
  * Return the number of global page reservations that must be dropped.
@@ -1040,8 +1074,15 @@ void hugetlb_fix_reserve_counts(struct inode *inode)
 	if (rsv_adjust > 0) {
 		struct hstate *h = hstate_inode(inode);
 
-		if (!hugetlb_acct_memory(h, 1))
+		reserved = !hugetlb_acct_memory(h, 1);
+		rsv_adjust = hugepage_subpool_commit_pages(spool, 1);
+		if (!reserved && rsv_adjust) {
+			/* A refilled reservation can back the map entry. */
+			rsv_adjust--;
 			reserved = true;
+		}
+		if (rsv_adjust)
+			hugetlb_acct_memory(h, -rsv_adjust);
 	} else if (!rsv_adjust) {
 		reserved = true;
 	}
@@ -3285,6 +3326,10 @@ static struct folio *__alloc_hugetlb_folio(struct vm_area_struct *vma,
 		goto out_subpool_put;
 	}
 
+	gbl_reserve = hugepage_subpool_commit_pages(spool, gbl_chg);
+	if (gbl_reserve)
+		hugetlb_acct_memory(h, -gbl_reserve);
+
 	hugetlb_set_folio_subpool(folio, spool);
 
 	/*
@@ -7098,6 +7143,13 @@ long hugetlb_reserve_pages(struct inode *inode,
 	err = hugetlb_acct_memory(h, gbl_reserve);
 	if (err < 0)
 		goto out_put_pages;
+	if (gbl_reserve && subpool_tracks_pending(spool)) {
+		gbl_resv = hugepage_subpool_commit_pages(spool, gbl_reserve);
+		if (gbl_resv)
+			hugetlb_acct_memory(h, -gbl_resv);
+		/* A later region_add failure returns fully backed pages. */
+		gbl_reserve = 0;
+	}
 
 	/*
 	 * Account for the reservations made. Shared mappings record regions
@@ -7163,7 +7215,9 @@ long hugetlb_reserve_pages(struct inode *inode,
 		unsigned long flags;
 
 		spin_lock_irqsave(&spool->lock, flags);
-		if (spool->max_hpages != -1)
+		if (subpool_tracks_pending(spool))
+			spool->pending_hpages -= gbl_reserve;
+		else if (spool->max_hpages != -1)
 			spool->used_hpages -= gbl_reserve;
 		unlock_or_release_subpool(spool, flags);
 	}

---
base-commit: 596355856fa1c93be4a1f962f1a51e8de3b2f4be
change-id: 20261126-hugetlb-subpool-pending-290c9ca77fdd
-- 
Aveline Noir <jm5905938@gmail.com>

