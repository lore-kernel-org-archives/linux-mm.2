Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA5EB606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 17:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1ZSEJmT
Received: by kanga.kvack.org (Postfix)
	id B32F26B05B2; Sun, 13 Dec 2026 12:08:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B0ABA6B05B3; Sun, 13 Dec 2026 12:08:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F9BB6B05B4; Sun, 13 Dec 2026 12:08:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6FDAF6B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 12:08:03 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DCCF1C013E
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 17:08:02 +0000 (UTC)
X-FDA: 85539592404.12.58D93EC
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	by imf04.hostedemail.com (Postfix) with ESMTP id 08FE94000F
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 17:08:00 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=s1ZSEJmT;
	spf=pass (imf04.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.135 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797181681;
	b=x94IF/qbsi96DS/C8+eQT/0tQjqMudha9DpBN2bj8xmtepsWud2yR8KV0gY35lBCOUTsQQ
	oNPmDb356XkTuKYC3G36+gMNxtJ1OjUf4qsY1FUDztUEKuFgXw9Gtbf+5NJj6pc2/s5vYj
	KaYxJUwpL93aagldyXoAI6UFj3IUYmM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797181681;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zXlphSeiqS7xLeDu04nl4nAq+ghpQa8hd09rSROrg90=;
	b=T/IkwBhw5XRXj0xCrH4dAzAfo5Rmb+7ZnMkBs+24XDVbCbVKrDoUjW+SS4R2fxrsIi3Fm8
	XGwiyYlbP445m+xB42GYYGBaHgL3smS8Tpsve6n2gpbLq4+Vq4dyslYZidaEPpfJonR+hY
	fE78sdvo0S80KFg3c81i4pb+9ufzqE0=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=s1ZSEJmT;
	spf=pass (imf04.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.135 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0afso1237159a91.1
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181680; x=1797786480; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zXlphSeiqS7xLeDu04nl4nAq+ghpQa8hd09rSROrg90=;
        b=s1ZSEJmTztnI0Qv1RD49DcSh9rAETLl9IsdfGCvc1tlb46njsax5SW0d8nqvLrxlOF
         zyvHeXJujiXqfm1Est0vtqUMI1JfqPVvCJ0ZvpfW7nfj8OMRbRgzT/FSlVGz8lCsz92d
         wFYABiDdgsG6Ea4s6yA/sqVWD/yETB/cvfBKSquAe0xOyPSw3chZ47iXr57smTG9MNTT
         jKuCdfoF3XtTHLkp+CHi7/+mGoZjhQSX0kPnpe74BdohBfk09qvdLdpm5cXnakgTy1Ma
         eRFrLDC3C4+EYmQEA+8ykorCEMc9IQNTGQSUP8Gy9nlIb/6KLgWAJAE35NnkeW/hxeLz
         7Rxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181680; x=1797786480;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zXlphSeiqS7xLeDu04nl4nAq+ghpQa8hd09rSROrg90=;
        b=UWNcRk7mYgqpWOKrv1GrW7Uza/1rP+UDuP5XuMpLNCrwyg/cJZCg7KoU8wkKHecV2i
         DZfBzNMiWRYqYjE6/2lw+lcjg6RZNaNH8rpdN/WLZqvXAFImN4uc27M34tKuqlH/sr/i
         FIf3ka+7HUe+orP1DB/9X6P2AedV0gelzO6P69N3X/ZocGUanY3vkC+kvrGiqRbnwTQ2
         b3Nkrj7QshnBSL1SNwXqSMw2SD5FbMwm6jjtCoAtPbxp3R/ABTeem9ukNPJxEN8aAAl0
         qK/beuB/jbOGwCA39O4RTgjj1yWBsQKtORX3HM816cay+T+m1aSIzhEwjuc/XG5sYlfh
         PvUw==
X-Forwarded-Encrypted: i=1; AL+hErGGZCPP58lWOiXOYLm8sXCxsC8UPepifJT+ZzNqOUVmf+YwtsSJyv5q4tTpwQ+4Z20zw9G5KYp3uQ==@kvack.org
X-Gm-Message-State: AB4q+uFtahF90CNiYqljZgWcNnunV1l32jB51T7r2uuou6uPtiNvilm/
	oy7cCjXL6O0vEs9NAvaC1k7X3d1zm1YOH06bSbO/pmyZl4lBWLex98s7IEdkDa3qVAh5x+1K
X-Gm-Gg: AZFdTZel6v9RNqLn2A7eCzuptuIqV0xqJGBKedbByz45y5Cy6gLot7zJXEZnkoKC51k
	EGdj3zreuDnewZAFS+ZBq8CxnVwDa7ggiGcTAzM+t/0TrH/bfC2YtIbRoMVjCkBvl8ENcll+pf/
	3ntv9efUxEndFVDvm3zAIGjr00+znCZUxcp2hLGt4ODtSEBUgyzdu6uHLUJpKaMBlO7WuV5R7G9
	73LZUCTQ2GNc3nvu1suYJaIp5oj5HlE8tzwOhBZFtrgVSon29AqHc2DRTfsHnnJxDhBwQYC1AtA
	IVziKfwn+bRFzO3t2mbEzoLuN0GVVWemISsZsAKdPEESLxj7anzt8f+MgVfqukmwcHLiW1tzuDv
	ilyYSsgOJvfJImbDTe5E03O17cllbonj0x+qbg0aN1VmZhUO65I9zOKQaFBaTToOwNnyH+qSRkM
	LESBkerbxeAmhQh52jmXtOqlIUsFFMvjKPRroSzEJ4GbG3zytRAzyLHIZHZ3LNHxOu2BpvMGOGc
	UeuxTL47P6z0Wm/V++AJBPPQGh9j0WleVFRr2d0SdfXCX3/2Qz56aeqfPJqRlyKz2HtKkmwmPtm
	ilr1e22HPZT87DybHipP1ZxbzLhF3aTHIs4mKvyfIxBfokPAbinAKpZLpBuk+WBBQQvigmv1qdF
	+B75+mFCwiX+kovVJC6tplApe2p5rdnL/eRMO7PejXx3AOc8tCn33Wo3k0dQkFxk=
X-Received: by 2002:a17:90b:1d47:b0:3b3:bd07:665b with SMTP id 98e67ed59e1d1-3b8e067b0b3mr3423072a91.40.1797181679632;
        Sun, 13 Dec 2026 09:07:59 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422fef60sm1617391b3a.7.2026.12.13.09.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:07:59 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 14 Dec 2026 04:05:19 +1100
Subject: [PATCH v3 1/2] mm/hugetlb: exclude pending charges from the
 subpool minimum
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-mm-hugetlb-subpool-pending-v3-1-a44500af0852@gmail.com>
References: <20261214-mm-hugetlb-subpool-pending-v3-0-a44500af0852@gmail.com>
In-Reply-To: <20261214-mm-hugetlb-subpool-pending-v3-0-a44500af0852@gmail.com>
To: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Ackerley Tng <ackerleytng@google.com>, Zhao Li <enderaoelyther@gmail.com>, 
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 Wupeng Ma <mawupeng1@huawei.com>, Lance Yang <lance.yang@linux.dev>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, sashiko-reviews@lists.linux.dev
X-Mailer: b4 0.16.0
X-Stat-Signature: duasipueuf5gdu5pmnhao6wf1dqc4jjj
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 08FE94000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1797181680-35175
X-HE-Meta: U2FsdGVkX1+XIeIbdxVAeu58FdVVqlxGGiC1sDLu8d+XdDmEbdleXUS+g+kZ8Kjff1Ee1tNp9Q8gZW5RmPMfquZ/8PGd2u/D1c9IFOhGky1NoJUYGyRMOj8S4C9UuMmgi19dAGMm3XuhE4Z8MPql0NzarkyypKi7sx6BfxsGWGir02jwQAFy04+DVwPxyscN+QcE662LJZXTVErqsQ21AFVA9BWoc6gbapZIRIfqLgbZGq4ftf6ebNWsTgxKOSNjMpjcLIRHwFnr/FfVjizW9uFnRrHlAJSqT7xPAbA+o4ix509NePOtSXWpx4e0OyZtOASE+EFQuqRUelj2bsASamMWdbaZmCRVlvZQMKIcwMcQqmr0ea6zznhGhDCAq2CGxhQ6NsVeQknnMOT2c5/x4VY2Q+nF2ExehxWt9tCfQuI7aiQUdmGvzm+YesgygiL+Ie3BW1DW4pWdBIf3zbYz3bHgjct3vQybYvqDxsLrzsK2BiCVh44YmPRZGfNihEpdEHUdjJbcZpr1ZL3uA5PZ7zd+AGTycFvZNHiLohEVveTIiGz/67dn+AoIpjL3JtBG45SKUaJ8oyw+U3Uc8f1EKrodD7sJMvmI23RgDcvH5+x4fOXAZwFhkA6FqAAXKlvpdhCqIupHMXzU/AeafjZvHSEzixWbWulQscC+LXaFPJ2tKDe0hQKKRLA+sITDlELJqY3oLl5e2UNnaji+41UuGLIanr081DpbOET+x+maXWmo4nJozWyApBkBjl5QxJ+8j+Cz2iI4S2WRdy8ish3k5O35B09PxcSvKAZfGAy30jpcAf3A8lt+IJxQRGrvqcFamKSmvB4ToaJHQj9vOgvwJN7JqW266i67MetpwQgB3Ffj/6DLYWb/KDocxfLVtHnSntleJwOHm0lS4m0sh7XNXjZtzZRfl2FpspQ+MqabEnaC7lMREDJ1mw23DIuzFpZmKOichQuJM7z8yLnHbMm
 e9HaZQcG
 LvIeyKhkbbvxRA2FwRIP5HE9vY+78PT1H5ElF4CEP7pA8z20VMAF0+Ds3jLaaO7g/qyCaQ9b+hLp9wTiY7Z1P6wdihg/afo+HXdSezJRbHohezlovBu8oENeFuniVxltuRUgoLeJVsCeYEmy9Uxuqqeq8fdT+TK9N+Gnml7MJyvIhX29+Qd7q8+FdIpjiR5UpnOxpSWb1IoQrKGIVsuC7jozh7Im+Jm6utH5Umeu4muoalLJUQ61VrLnepmnsUCxh7RULctSKbhTBbFzQtxH4azixXn6wyTY6YO6utFy2GlexuhE1fssMQhXKYiVANnhgE3V9xcETi8JQFFVgkCWBS+Rp6m0BGiLdYiLMpvGS3Uof+Zix5uzrtpNNfWA5Pc93t8+tqwhAMKVbqoT9b4QBzDk0DjiS+dOEhthwdPsTRTp6XZx8bx8GKkBWLMUwGGa50J3hJSKZ3ajRsJHsj/kvcZ4JxpxYIVBGXlwah0L2DuwonS4H+YYS2FK0u0xiVCTdkiCB180qDo0OTMQjyqiPYgFIqHDINPRN2rFmsdtFZmi47haKovr5aRJnPapj9I+nokS2atcw+6/JcAbhR5b/EFRYBi/GEZcPxt02kX0cpOjKMrFScJewzuy4SRvr9LZhaZG/xuGaHhq7gb/a3JEnkxX6xYh9ccmsuqUcI0qIZDLsykXwNY0+MXzHeLQyZc7r39LEUErSxszXkyeLhTR0ch/5YxiQzwLCKO739mXfMWs5VIoRlX+eEzXhWRqIOj+ozmIbzqm9HxvjAuoxj0FM7PlrruzXboejo7xc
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
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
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

-- 
2.56.1


