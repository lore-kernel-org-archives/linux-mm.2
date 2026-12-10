Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 72644606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=paD/eoT6
Received: by kanga.kvack.org (Postfix)
	id DFC766B05FD; Wed,  9 Dec 2026 20:37:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DAD006B05FE; Wed,  9 Dec 2026 20:37:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C000B6B05FF; Wed,  9 Dec 2026 20:37:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9F91D6B05FD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:37:02 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 371021405C1
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:37:02 +0000 (UTC)
X-FDA: 85526359884.12.4D0C8CE
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	by imf11.hostedemail.com (Postfix) with ESMTP id 7D41E4000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:36:58 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="paD/eoT6";
	spf=pass (imf11.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.133 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796866619;
	b=KfD0qS0iZKU8yy/jTDXU2UEfmWv1PI3fnAV2xjIlByFuIPLcBTMBgecw9YrDROjz6vc9rh
	PiXTrkdRum2mru9tbc3cYbHzEu2clgebMOVUlaox3aDJdFyD2GrXf5cMmKJ7ec6MhBy15s
	C/k0u+8Ncl1fPsNXP+S0wejLiypX6TI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796866619;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AnVN7Abdj8MRJud5XkUQqcTUyF3XFKfwYcKz2ytpyT0=;
	b=cj76twZmED2QN7Rrw0+g/sRiD+VXtm3cbTv7ZlkcLR1iCvu5lq4kmlBYw7XAVHKw/rKfIp
	tCfSyv/NQtfkw7uuVA5Si5sye/vitwov7eq+7WCc+DXoA8loVOBYwT1PAFpv/oJHqqpPfq
	jIqj+brPHz03UdXHbBNtGG4ieicMF4s=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="paD/eoT6";
	spf=pass (imf11.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.133 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796866615; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=AnVN7Abdj8MRJud5XkUQqcTUyF3XFKfwYcKz2ytpyT0=;
	b=paD/eoT6vaD32dWECgPPkAW+DNLpKB0j54XPRtKl4gqHtFtO4zLUusZDO78tNfbXKL9K71vn8sT0GvL9Im8xd7tmSuw0IsDrPSsOLo0t5zNLRnhvHD93dVtWKRwZ3JcIB84Na/53cSXwrceYCeVtuhwxCVY0w+SFeBse0828lu0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGuxupp_1796866613;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGuxupp_1796866613 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 09:36:55 +0800
From: Baolin Wang <baolin.wang@linux.alibaba.com>
To: akpm@linux-foundation.org,
	david@kernel.org,
	hughd@google.com
Cc: chrisl@kernel.org,
	kasong@tencent.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	azpijr@gmail.com,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/4] mm: shmem: retry swapin when the swap slot disappears
Date: Thu, 10 Dec 2026 09:36:36 +0800
Message-ID: <1b57d2173d15c596d205b357d582165c20d27fdb.1796866196.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
References: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7D41E4000D
X-Stat-Signature: kohcmr6mhp4r8i958itpm3ictq5r16si
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796866618-939679
X-HE-Meta: U2FsdGVkX19m/OjcSDosHIztmTPWlATw7yvAhjrigtDhnW7Ks2ckmKsqQW3Za0kcMP4ujc8ZLPAj6kxzEcwAVDwgwcNronYTe29yXnVAOOCaWZJ1w4A8Qu+7eNSoUSxNrXmpg1q81EbBFFaTullJaixgKx6mjivLCLG2bPViHRJ9OZ2wLcDQxEvzLWkJ3s0SeZ/G3xOCbZn2pm04CDKjLpVC0nCbdxyI/R8Fgh6i3AH29QlsXOTAd3SMJYMpUllJwPJ2ehehwT0TgaRQ9arbMbFMcCwzGuv4HI1c/Uq8NSsqgDbimZlzUh10etTBI0tKPTEIPJ3U/a9foKToDc9S7fyY3P7nhWCkNaEs6C3d679faozHQDIiWFjqCNKCFKA5N+akdste3PINb0nznknCxeuTLhStHaxVd/rcRnU9ChyO9F7UQGVuXiNyh5w/4YJO1NnClBUhWAY2lPP36/v6J0TwjlbVs0UIQz/qvuXS8MbioHCPgUabhOBg/PXjdxwu1YO9o687Y+XEKlKuiQFaIpqOwccFzW1z+Xvg2D8Db2fpHUxEHCMJwAr24EiWcCtFJsY3hw0XfPpBEdv7ZYIjJ+ELjCR270gnZQwZBYdRrB6vahT2y6neo7adnvizL3UY04+DTwdlYaifWJ9UdEIVLpDmm9IlILVzaqNvpf3zE3fEqqYHzxwvxfEyJ9L1invgxu2vHacBNkwKVUKNhNdGjHObnMSzVZBq4WFnvkHC4IYPmqoRJPQT1CerlaBdxYG0u2EU00iU1yiw9L4hQydu6MWZGyHIQQKphqExNY/rNUJ83DvRgILScaTazU6Cq8Wdoaipxjt+PQE6jVljAHfP5t3MbVCE/kCEEC2s63WYmS5hGt+1vJCsDBydIZ3nFhN/sClQWg1A3IQmbt1VOvxaQu2B6wpqWLhUkcRgAKfRt76rw7Y26L5Oov0W45f31Z6cPWTRq7j9TnO9xvIXR7S
 QynbicQ4
 CWDGvWrtlSgfUQAq3WwIYLvLTXTqFeVsNFDIzuiwe6k7uiaaiiHkOkmAZvwzgzUtl5dcBl/X7HhVol67yHeL+GXA3AJc7u7kISyDduYc/1ncZ1gvw/v2C4J6mtystC4aRNu7k+WJOA69b+erID1IfZX5geqrbJQhdAQcymCbkquCG4S1Q+mhRzsUMB7yiYd73OkP6+Tm/yecKxRYA9PKCb+bkANM4I+miKdIOAH6qzOhLcElO8PWH4k1Yxryolc/Cixi5asBb4heq2sdgt+R/NfE7v5pIgYZLiMp7WISzGhtqjizlnyUEr+Gt7jeQ6I4Nf+5WCVPhYJCnUpi9t7XPv7yJPNKzfTd13MHgv4TtavUo2eobHeqfQrzVhCdrWYR4oddNlgZZzyVxJJ6r3HSWrZk2SbJIs9vp85eGt69W6xFDERaKVUx4d5nTJwwh2DiiXLq5M8MGYh4pWSVM25agiYjbE3TW+n0Xup1UnWpdhgV5BggC4H9pJlQXp7CHDH3yYzij
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On SWP_SYNCHRONOUS_IO devices, concurrent swapin can free a slot before
swap-cache allocation checks it, returning -ENOENT. Reclaim can reuse the
slot at the same shmem index before the final mapping check:

  CPU0                    CPU1                    CPU2
  shmem_swapin_folio()
    shmem_confirm_swap(..., S)
    shmem_swap_alloc_folio()
                          shmem_swapin_folio()
                            ...
                            folio_put_swap()
                            swap_cache_del_folio()
      ...
      __swap_cache_add_check()
        -> -ENOENT
                                                  shmem_writeout()
                                                    folio_alloc_swap()
                                                    ... (publish S)
    failed:
    shmem_confirm_swap(..., S)  <-- matches; error remains -ENOENT
    return -ENOENT

Callers retry only -EEXIST, so this causes spurious SIGBUS or skips
partial truncate/hole-punch zeroing. Convert -ENOENT to -EEXIST even when
the swap value matches again, forcing callers to reload the mapping.

Again, the race is hard to hit in practice, so it's not urgent.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-e239709d-95e2-4d9b-bd59-263488f32879
Fixes: 02d733a7ec1d ("mm, swap: unify large folio allocation")
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 50ebd49a0cc7..e469ead6f860 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2760,7 +2760,9 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	*foliop = folio;
 	return 0;
 failed:
-	if (shmem_confirm_swap(mapping, index, swap) < 0)
+	/* A freed swap slot may have been reused by the time we get here. */
+	if (error == -ENOENT ||
+	    shmem_confirm_swap(mapping, index, swap) < 0)
 		error = -EEXIST;
 	if (error == -EIO) {
 		int ret;
-- 
2.47.3


