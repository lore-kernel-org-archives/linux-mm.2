Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 507EA606A686
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 07:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xdHYY2ia
Received: by kanga.kvack.org (Postfix)
	id 703CE6B05B4; Wed,  9 Dec 2026 02:11:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6DB446B05B5; Wed,  9 Dec 2026 02:11:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F10D6B05B6; Wed,  9 Dec 2026 02:11:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2BB1C6B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:11:19 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6FE521202F4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:11:18 +0000 (UTC)
X-FDA: 85523573436.07.CA0249D
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	by imf06.hostedemail.com (Postfix) with ESMTP id 2DF17180005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:11:15 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=xdHYY2ia;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf06.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796800276;
	b=muuAqF9PvaW/XiFutETjamlVXh6kGyZVu+gF81ukh3E+7/oz3W1yAAPAHpYCeu4xH/i1xh
	0HoWeWeIrFLLDMtjOFEkx52x1t1X4ZZ83Y5dXCZvE1Wcy+t93SXwbexMAQ8Dw+FmBjqwVf
	mXhYnurM7WJKbUKEiMdX9Vubap6nItA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796800276;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XXllWJYWFWtk+Tl3CsOCl1xhH7BVeicrqy86ooa5E4M=;
	b=n+OwoFnpvBQizZ/bRFlfi4Kgk6PSTrmhUAXL4JICf0lO0pVVZVyltzZlkc71U8zbb8VR5C
	+5MvrWqjmxQOyVga3tlgY4QhtNGFQ/b4E7FhIWc4bYrx2kz+4375SNyC00CRQO3ezHzFJV
	F6TDCyMSi4OCMpxVT7x5qMJ+a/FiBEQ=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=xdHYY2ia;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf06.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796800272; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=XXllWJYWFWtk+Tl3CsOCl1xhH7BVeicrqy86ooa5E4M=;
	b=xdHYY2iaseOxWEMPgXAn4SkkwYfi+UgMJjGdBqEJpiiNyjzRUcln9bHyAhhr+ianpe3c+n3AIhESjq5MRhffhS9Hqe+9RfyW6Sp1JXOdkdqRAyC5O+6X3oncleqVP9boSZHFgWuLIbvWgyenBa+Ia3u1TQJU1LgN9pXSwInqW3Q=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGsNgN._1796800269;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGsNgN._1796800269 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 15:11:11 +0800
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
Subject: [PATCH v2 3/4] mm: shmem: retry swapin when the swap slot disappears
Date: Wed,  9 Dec 2026 15:10:49 +0800
Message-ID: <53059419f90f43fcf1a1a0380f89b53d7a071c13.1796799525.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
References: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: swch43ep1u8zexijcmejayqhfftki5jf
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2DF17180005
X-HE-Tag: 1796800275-373190
X-HE-Meta: U2FsdGVkX1+/LbOmI0nViNBen8w4TePxghQ4D2/KCXDC3Hhn/eKJMvVVK9o6yo7DNbVm5uK0E5HriYc5IZgO1XBQGrjy/skPF+SrTebPC+lpynSxZp83zWdmwTzqH4Gwh9/MLtrSnN8B3aELt6ylshWatuLyZigkK7qNjDbIMNuxF6p8HHTCBX6Y619VR+Gqewgs+6KQGk0twVLBWz3uEC8RZF5VdmpPNZPXCAPgxi+pWvBz+qVzmgWbZ6BvCe2GamlcF7aOfMjxfVepe+E3okcuEU+j0qwdwRxTmA01vLDL4AhpQlDva/w+PsckGv2KjBwO3sW131ZugwhWhNZAtl9fKkNy1GYIsCDsgiZLRyzYykd3+r4oOJ0oaiC1A3eJu9dxL3pUKgxSre/fXtwymUgwokYqf6b1ig69CQ6Cav95URkrEaXmvXCel2kxzIFIKg1Y4Ul/kRfGpS6nEdFoZbtk0MepMiUHlNSq6wvVgD8ebCmQngfvKdpjZxilDxU7Zi7cZcZe5eUvDEEC/dROPuSmV+zr3L0aACJdDOOe41NTcrtDLf3eMTu7II2m1w0BlGlqXWmZxpKcifTXLzNvHpEME2vXQMfYzdX88qdcxZBvzjCEc8+/9Y/TARlmj30Oko2RRj+7DCj8QssPYOjLXkC66pS2q7Ew8qrOw+5oA986SmrvpLXtoRp99pH/4w8gpPVhMvD6K4tCbE53SQz9FOwVNlrpXMAzfrixRJ+tjGoL2cxanW6hbSmh4sePPiZtNH47H5f0llkwiOkPaAk+LZET2EDtc3YynJungyuQ0VWEWErvtfh2PJoyv6A5CdboNUre6pMLAlk9D40pkkU8Q+nIkSYkXpuU6J7M+F8Rb2bUoeIvgdqcouljaEu0iNGmxsMyjJZCGokvdMjbm91ZvRosGleVadnklbllVaN3ED9JloZLBCN57krqPXk6ZqGhVUZwdAEw4LaS4zVRyK4
 3b89bfIZ
 37j9DjAC+QGOcGOimIEjPhLKH4UtiUYn7ZZGxli2WKF1+oCntLU/lzVpgvU8Q2rK+2Me9+uuNgQPKjMGTg4W0vMqr+iaAFMaHnbclEPOh8hp0Ciuts1OAtenX7BDxRXRYXpsnjLidXxoCQiP3H7ffwDPO32pyIqTosNfP4L+bujLQoI1sUhtqBMW9caTzWdSA5h6F/gohxdsb+O4pWahWQY1ghQkZWISt+cJHXSJ+TwlD0fbyQd1rm2eHUCiLaM0TkdZEf2CsycrpFhU+iGc5M9a5ieoVtAa/uDCoPW8JSHoUxJUj9pKEquk7mw6HDroYccJGbgRi4GaYumoWCkKXNm5BmSkA27yp45L4PJik8wSGP9rT2ayyPA+sgPJDV/h6kYUVWCPOgbTrOS4QrOzJ+UaOzjCWPyGcLacOfqQDVtM1PK3FmVtCKW9yZfWKeftZHesXmLqgTVwImT+lnMWzKY+uh+ZP7yg+xfflHKiAlEamIdlB8vuMV91lVm2kFEX6MwX8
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
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 69e77cbea3cd..7d12af659f62 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2752,7 +2752,9 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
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


