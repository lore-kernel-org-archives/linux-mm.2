Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 86A7D606A337
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 12:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=hV1cb3vs
Received: by kanga.kvack.org (Postfix)
	id 99D506B05CA; Wed,  2 Dec 2026 07:16:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 974FC6B0637; Wed,  2 Dec 2026 07:16:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 88CAA6B0617; Wed,  2 Dec 2026 07:16:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5FF406B0637
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:16:16 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id DDC4B1402C8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:16:15 +0000 (UTC)
X-FDA: 85498940310.14.C5B10F8
Received: from mta-65-227.siemens.flowmailer.net (mta-65-227.siemens.flowmailer.net [185.136.65.227])
	by imf16.hostedemail.com (Postfix) with ESMTP id 80FD9180003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:16:13 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=siemens.com header.s=fm1 header.b=hV1cb3vs;
	dmarc=pass (policy=reject) header.from=siemens.com;
	spf=pass (imf16.hostedemail.com: domain of fm-456497-2026120212160811589e8903000207e4-sU9Gpu@rts-flowmailer.siemens.com designates 185.136.65.227 as permitted sender) smtp.mailfrom=fm-456497-2026120212160811589e8903000207e4-sU9Gpu@rts-flowmailer.siemens.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796213774;
	b=WHGvfXh/vI4Mm4laDLdZ332Fh79Pur41mnp60sjPjS6eHUKLUORSN5Ok1oPK+yYD64JbMP
	GaJTKPaHZLy0HXLqQ0wak/jJqE25qdKQgElDMXTCIlPNYSc8WINp+LKlDxn7SMrIDqh4SE
	jbOITNL0avO6hCEFbzKjjQ5fvguBQhs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796213774;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=XhDLLIu1M15RUOXegr2IxRDkDb7dSKkg69HxpYeu2GQ=;
	b=kkOk1WffsgOABeJODvmsqBvJPiYWc0dVGDQGmX2HTAJhctWu2IzMEYOsNzpxvv0kB/lkaT
	gq83xeAqb1UtVgdiE9LTDFGgcSajeVSV1NA7s1tDProh0PEYsmRtSYDQwG/zwuwELsmoIC
	8f1nKGOaMxdusNK9ZqGZuogpR+9xpmg=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=siemens.com header.s=fm1 header.b=hV1cb3vs;
	dmarc=pass (policy=reject) header.from=siemens.com;
	spf=pass (imf16.hostedemail.com: domain of fm-456497-2026120212160811589e8903000207e4-sU9Gpu@rts-flowmailer.siemens.com designates 185.136.65.227 as permitted sender) smtp.mailfrom=fm-456497-2026120212160811589e8903000207e4-sU9Gpu@rts-flowmailer.siemens.com
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id 2026120212160811589e8903000207e4
        for <linux-mm@kvack.org>;
        Wed, 02 Dec 2026 13:16:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=XhDLLIu1M15RUOXegr2IxRDkDb7dSKkg69HxpYeu2GQ=;
 b=hV1cb3vst/oT4hse+OxOBDagsZUpqgAe3c3zNaA2y2nwb5VeJB9osXIIFxu0qlF1AbN/Hd
 rFHWy3/gon3TtvEtd89oEZu3rY0BjDTn0mmok+MJy+nu63oubJQs5suggZKtWt2cw+L8pMnT
 UkpHkd6AImixr5zTBmk0Ce893C/Vl8ckWUg6pqk3BfW6pMNrM+5cETa5KBFpSm8BQtH1YsUd
 p/W7DjnH7yhwS55MVfblwRJFPHbcJzWFANN+LUSYWPt5Jh5YZJs5CMwd5dLm234IDXoE/gy0
 Hv7JtQd8AOcxrHYG2PWJOVjKCf5aSfUA05MhiaV5F93wqYhaXWPoNbbw==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: linux-mm@kvack.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	stable@vger.kernel.org
Subject: [PATCH] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER range_init stubs to inline
Date: Wed,  2 Dec 2026 13:15:59 +0100
Message-ID: <20261202121602.3159289-1-alexander.sverdlin@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-456497:519-21489:flowmailer
X-Rspamd-Queue-Id: 80FD9180003
X-Stat-Signature: tsqdfjtmcfu3wzt7mxx1yus13ia61u7z
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796213773-345534
X-HE-Meta: U2FsdGVkX18qCQ0rK6V+36kN4M8HY1tPmGoL8CyhXea/uQ6YYrWKggsrMK8Mj9zQ1MaBIBlLrZVeQZpq+Ig1iI6JC7WRw+RbJdST+N35bCVLAVo1UgnYl38sMp0btU8QoveApvP2iSI6f1nkyRvi+fp9aXXGKOY3pXj0WfyynUFDdoSA5fgBy693x32qbv9fqmIEQqW8WTqhCO85KbMbft3OvoUmqnS38owAnmHne+kL0rdQNh2mj7xDBTNU7HNYcicTcIfO+s47MR2MyIeXdHby8ycsFX2qNeeru/0KCZBeuhgYNFlg0a1xB1HumTXEZ8AUwRW8PjQdW+w/nrYuxl/j6wgiR0n9cb7ActLhCBe1ZrzpWJyMVAvfVbWzf4pxEVZ2p5fMVvj7lnnEYfRF18r1gWIPwvp7nFx2A6LWkH4VxDLGxFs56svLikW+8U9UJxuAM2MZcxuqLQXl7jjTu7nhKKC+HZZJYm9/SLWya3UROYD9Xa22DM0VPyF+4y+P6mt2iDxKPt+zACMIJm0ThQPp784znghyHN/zqT6lK5C6mnvdaBafaNTVEBdcecqigvwtzoVNmVOTSVcWGMn/+xsei2MyY9MR1DeXC9RI2Q76+m5DfrPZRmbhkIFg4EDEF8qdfj0wczqUF062N55B5fOJnqYGiAgPs7JNXhU/aw9WaYupEbbs9wXOoECAoRiiPBQ0gIkVc8dt4y5lYk6LQ7lgG1vmahVqSNAI8Hqq1D9M/ZWZ2QTrkjoneA9uPrX8HjKRAo4nOrdr3AiA4y/frWgaaFlbF5OC5h12fC6bMWKPCXyaD7ev+5SAD85yyGFPSFA19UvxsUGBB03yk2oRxS5HE26DLNVR1Tvtf6iMW0kC2EeuCB2VVhtoTTnMfS1kJhk2B/bm8iTWy+40ba6LOfRV2NPgqDPJW/5QOwZoy2tUYQvG4KPXfOFVzt2vDuqkoKB3qsxKr7Vq+9Hu5jf
 fo+sBmPX
 60cwv2lhfddGuAZvQfpIHlt2gR1SFS6dv1127kadWMNjQDJtq+GLpITo7o04gUPS5HpJQVLUU2eFqFLZ3pM50QSTOxTJN+XKrYCl4nFVQgdy1YAj+Yq47Y6MrBjOR4uHIuHqjAKa45fx06fHwZ0/XJTJYnq+RiAi0iJMjWxNPUEnQQcGEHuQY2Tn4rJdpQfsNTlyjiDMjAC3ChYR0Q5uzA5uT293BixEoxxKwNxiNQFXeMKBlAa+H9QJXCjoVfctJTzcBQSMMVknT0Ng/rYA66suRrwqBAUTb3cgqUgIYheuTdhHAd70MdHqkoIrbTxa8HBysczKMF884oDT4QD+XiB//0nnfyLXqf/7xe9TpmwzVOWi2UKrtyl/OvjyjuDtUEgxCvJpmvkZ/wh9kkNBLFsgfVhxyG55k5Fi0tCcSr3ltX0BjWmXpNqdAl5+rnvFxra4lkLZEuH0TKR6OkA/MQo6v28/Y+/JOa6znZnyHvVWhSQfPvq2ZVtDuncRYgWj0wxB77Cm9Z3A3bxrk/WYQaJBFFpKTctQOvhoGrPffPtcII37cUQ6Ow1Ga9uD0vfTbUQ+uukJlu+aasi8Ph5Ix3F++vox8AYVKDliUt7bpZyQQjgpb4JiFA3dEH1mTeYJJmnM8wHhpoZaeO3qgwprg78VDPlzaHM+AkGSpq/lEqJsgRaM8E9i6QL1msIR+WEQxT/ARN/KUBt/PVU8gLlr/F/h0vum1oZ1Ve/6fYaOJpMz4KJEh99Dy8gjOAgJ/zInV4v7fRCm5ptBGmi/798EiB9Bsy3myApW4ifYPsaj4efewXLzOSvVR3qAVbfZ4DlC6zThZAluzb7QfGyS5HJsYcz8+t7n60LNR3R+J5ANp0h30v6Gq1EBFBoVvZ07czl0Zbe7a0g0vn/d91nLY1s08wF0wRs9oQdky9vtNArMvHI5ryRB8ZR6QQs/EFXRA5JFYRiGKxiUCymsVZaxZDySD4jcuX8KH
 jaLbawSQ
 2n7L9ClCVx4jCjkgKehZVly4SA/X3JluxHcZr2xrUHyi0vRgKym6M9bv4WDXxpzu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

Without CONFIG_MMU_NOTIFIER, mmu_notifier_range_init() and
mmu_notifier_range_init_owner() are macros which discard all arguments
except range, start and end. A local variable which is only passed to
them is therefore reported as unused, but only in !CONFIG_MMU_NOTIFIER
builds.

Callers must not care whether these are macros. Turn them into static
inline functions with the same prototypes as in the CONFIG_MMU_NOTIFIER=y
case, so that all arguments are consumed and type-checked. No change in
generated code.

Cc: stable@vger.kernel.org # 6.1.x
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---

On 6.1.y, the backport of commit 92daa8652f88 ("mm/hugetlb: fix mremap
deadlock when PMD sharing is possible") left such a variable in
__unmap_hugepage_range(), breaking -Werror builds. Mainline and newer
stable trees are not affected.

Build failure on v6.1.193 with CONFIG_MMU_NOTIFIER=n:

  mm/hugetlb.c: In function '__unmap_hugepage_range':
  mm/hugetlb.c:5509:27: error: unused variable 'mm' [-Werror=unused-variable]
         struct mm_struct *mm = vma->vm_mm;
                           ^~

6.1.y still has the vma argument removed by commit 7d4a8be0c4b2
("mm/mmu_notifier: remove unused mmu_notifier_range_update_to_read_only
export"), so this will need an adapted backport.

 include/linux/mmu_notifier.h | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/include/linux/mmu_notifier.h b/include/linux/mmu_notifier.h
index 5db78e5761c5c..e5c57af2bc181 100644
--- a/include/linux/mmu_notifier.h
+++ b/include/linux/mmu_notifier.h
@@ -570,11 +570,24 @@ static inline void _mmu_notifier_range_init(struct mmu_notifier_range *range,
 	range->end = end;
 }
 
-#define mmu_notifier_range_init(range,event,flags,mm,start,end)  \
-	_mmu_notifier_range_init(range, start, end)
-#define mmu_notifier_range_init_owner(range, event, flags, mm, start, \
-					end, owner) \
-	_mmu_notifier_range_init(range, start, end)
+static inline void mmu_notifier_range_init(struct mmu_notifier_range *range,
+					   enum mmu_notifier_event event,
+					   unsigned int flags,
+					   struct mm_struct *mm,
+					   unsigned long start,
+					   unsigned long end)
+{
+	_mmu_notifier_range_init(range, start, end);
+}
+
+static inline void
+mmu_notifier_range_init_owner(struct mmu_notifier_range *range,
+			      enum mmu_notifier_event event, unsigned int flags,
+			      struct mm_struct *mm, unsigned long start,
+			      unsigned long end, void *owner)
+{
+	_mmu_notifier_range_init(range, start, end);
+}
 
 static inline bool
 mmu_notifier_range_blockable(const struct mmu_notifier_range *range)
-- 
2.56.1


