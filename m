Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1ED3F606A334
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 13:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=BFye/N0d
Received: by kanga.kvack.org (Postfix)
	id 29FB76B05B1; Sun, 20 Dec 2026 08:39:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2500A6B05B2; Sun, 20 Dec 2026 08:39:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F1ED6B05B3; Sun, 20 Dec 2026 08:39:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D4AD76B05B1
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 08:39:05 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3D53BC11B3
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:39:05 +0000 (UTC)
X-FDA: 85564467450.02.F318699
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	by imf31.hostedemail.com (Postfix) with ESMTP id C60F12000B
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:39:02 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="BFye/N0d";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf31.hostedemail.com: domain of sunjunchao@bytedance.com designates 209.85.214.169 as permitted sender) smtp.mailfrom=sunjunchao@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797773943;
	b=FemFO//jdzTLBLVMdJcmg4DKtmG5DOTxo/h+ZPqnEZ+SG2bTiqNi7ZU3lPwBl+3ZJnOkm+
	ffIgdqOchPHmX66/gnUowHNZl+bVmEdjSy0Pcm2lWT7CFJdlQVFvsAh5ap5Lkh4kEE/c8O
	PIq6OQSs0TYi2awlyzt3RULXpEnRr2Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797773943;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=7rV8Q2N9G0pQ5101pdpRtGGyIvGocOZTgHNyZhmaCgk=;
	b=Y9BYXCIM49ldhQM/a5a6hZjPZigrcwJLwt9KH1gFOZY/9PwAU3m8NaF7YjOKn8wDYnC7Xp
	R3YA7hdA0iBwMHXLBXPVbN3dBkYn5P9NCK8QJgljxbvnQVZHewgZlWHrWO936LuLTSyprm
	vHLjwHBqr9zS7gP3XWyEDLXHEXdc7sk=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="BFye/N0d";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf31.hostedemail.com: domain of sunjunchao@bytedance.com designates 209.85.214.169 as permitted sender) smtp.mailfrom=sunjunchao@bytedance.com
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f066274caeso19141745ad.2
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 05:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797773941; x=1798378741; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7rV8Q2N9G0pQ5101pdpRtGGyIvGocOZTgHNyZhmaCgk=;
        b=BFye/N0dfxQ5lcAHXWWLdizabevkDFxz6mn8l6Rw+63q0JT4iCm0IXb4Ihrps8tqub
         tG6sy5YXV+K/qk5QDb3RYafpIV3s3o+CFMKhectcl0bE+y+5YVXt0/csdkKPEATL3a87
         Ftctd5gt7qTEAM0TBOqqrVnhz7ZffnMWgnxxyIRGj5BuPHtsVdh4qPtfLlvqljN+Qc2/
         Ef2L1cydP0UDkIngW1OevzPW8Y/a2+0FrNOwssziNQn5DmEfKJA0ygmaQ6hlDGiQVtRm
         J+q6oFYez956pomWRlOcgDpMrc9tgnBRE3BMo02u8IXgVfP1H4dtUWG5ToZXeyiYWoEQ
         97HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773941; x=1798378741;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7rV8Q2N9G0pQ5101pdpRtGGyIvGocOZTgHNyZhmaCgk=;
        b=ZxEkxa2CY/57+kX1MGhR5dBL1F93new4gsR6qsjJukMagkiJY3hFd0KxSthYq5gWG5
         2aCkKPHahifCkjO9/Bb4IodcaxCaiHp58mQ5/kUEaR3UA14FOT5+gwKTcb9w3M/XeD8t
         bN4SPYY5rvTUmb6YLO6/OhQmSJ1MF109n2NElBEhcxojq8ug2vU8oVOwOsxkYP7WSxJE
         PPwzFM7m/gMueUF1UbY+G84gd+3Ce7gARVtXWplWr/ft+Nh7Qo6tjqfy23s0eW0snZ/M
         wnfSGRgpjl8QotzmcgGHmJ5DzHRVnAs1JYcgjUgxHLIfhV/1C8QYxKFOC1tyoxXXaaIC
         /Ojw==
X-Forwarded-Encrypted: i=1; AL+hErFCok/ohBGwzKkNinW+UkCQOhPw4YrQeImqRcVbPulAeEYCXdigx5PBXQyS/UNmd0GyufJgylZsbQ==@kvack.org
X-Gm-Message-State: AB4q+uE8vMuzQ9b8Tqqr6J9eN25uwxWfplgKx1cMExwtRrz2QM28IO2x
	MykSXnmZQIHvSmhpusfNWdGkKr8wc5NasbFi+2vmBeWAmcX6MLJla1ZUwQFLkHlI5qU=
X-Gm-Gg: AZFdTZeBNkOkCFotCM/MPBL0dQHfsvNraOXug0Qd81LzponQS5hEogHx0HeD0VEq1qD
	7aU8DqilvSNzFlcxIF5HwoPlEJWslYnzK4uJVU7mg8MeS/wjwpMBHjCl3ngW/BzoWJn+KpjWqBP
	Oqt4R02JOyoM0ZPDcAk1MGGRVbF/IhUEVBH5LECSTJscDuCoFVcEOMy+IjF1W/cAHk/ldpRl7f4
	quNMDVK/Rv8SFvZMctbdtj7i/crJKOgsrbDkDR24FzNAh3eMtuglmxXbxaI//eCbGU1fisT8U6g
	eFDBPB0M/GxJSu3vSc7Bx235Efrzg/7TkFK2BX6pHhAwTmxfScumQV3AUTkqn5tzBzNzrgFmC1y
	Vb3WTVNPrg7UEuP3SvFMmJ4WJK6RO1kGfgPTOYqIucfyx9+qLgimS4pY6SblUuP1tWgoiYdz+MU
	rcPiJ4hjltTwzX9xi8nQ0hgwRKxR5/3S6jmhlKAtilVCqdDE0fARRn4m4acnwdHzAemjp3Allhw
	yX9Cg28H5oVChEgAfEg2zwOJA2ZT+VgdwGsQcWKSO+EB6yYyEHMrPXjJAxGLO7llxIKXv6dvp5a
	r6PlCl8su5iYX8zT/s7iEcfwnDEZ3uHRFzPOCdshfBqWMABc/wnh3rr2qA==
X-Received: by 2002:a17:902:ecca:b0:2f5:96ef:d09 with SMTP id d9443c01a7336-2f596ef0e16mr34718705ad.4.1797773941374;
        Sun, 20 Dec 2026 05:39:01 -0800 (PST)
Received: from localhost ([116.132.239.218])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f722b71a38sm7703565ad.48.2026.12.20.05.38.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:39:00 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>,
	Matthew Wilcox <willy@infradead.org>,
	Douglas Anderson <dianders@chromium.org>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Matthew Brost <matthew.brost@intel.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mm: migrate: avoid blocking in buffer_migrate_lock_buffers() for MIGRATE_SYNC_LIGHT
Date: Sun, 20 Dec 2026 21:38:56 +0800
Message-Id: <20261220133856.3478257-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 1dmwezh5o4gxy8tygh9qc3dpaizgu3ad
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C60F12000B
X-HE-Tag: 1797773942-900205
X-HE-Meta: U2FsdGVkX1+WNI9lLuB5kW0clgz9qSqR4NCADRKZoPWR+JS3SUPI53a9dR/ItGyL4gPgxuWQS74N38GZpze0coh1hK6mBhQAUGr4jPTyCaD3ACLMp9PppdjFRLccLshPfpGm5CtkGs04nsVwXcoP+kHMUsNUXmMBkR3j5P92fYV2jAnONZGZPt5cFfJo4hXd4eA9NLRvaH/KbjxPGE6n2DDMGjcAwCRW5sLCOzPpRPtrAnGEk5khR3Df5IPj5A0q+JLrh35pJbrrOJddrHF4sh6gbktCZlWnjHOnLDVLHSUJkWiW7zxJNm+EeU4TYs/UBGfPWidKZP9DAEeavry/Ci9R/RQVZTXS79avTPkxRU4eHBaZENFwBzwK2x3G1K5zHFuPBldKLho1oMgELKEh0zizPfA5OzFUmLg9WPzKxvzrodzZuA5op+ZItytgeTbC57sJL5zyzVruu1ALp6X6+8cI5yz+Yb8J2LNsNWc5bn62Okl8HPa2TAyz6rVxONfEwVAnNRuI3REw9+wgHy2XbU0CUBniVzj5oAZgFmUb7bLG40nRkIcfE9OvAQ8ccf+0pd82SkJ5PedUkYZJmjDzIyIN3zb0dF+U++zZ9DU9jRJ+xe1D8KI8JmFJ3vnAYSunv0QAYyxogQ8LzMxp9FfaAltCbLWYjZA1tHMIsC2zP4a7tOnNgMrZ24J9y5+BTOiNHd9HDgzBj8Ry1g8uS9mtzqyf9rHK9QWsu96Sp/EwOD0AsALUC3PSQCON7t9Y5h2iDzG8rSQjdWRmW6+nRzwLCQWV1ko0Ug/kn6hGBqXbgqucJj+y+OO+QSIqkWYdFgnJFaTRsNA58Q+lzdHR1tGs0G2apUeKoQHXVMrmP/gEw6AQ+OFgQjLllF3R1PndAmDk/vQWaYYAhJSBqIx7M++CdwRnU2FuZu0B/23aBQ6+GCDYqweIutjA7dm4aG4rOR1a8XssmHXmCBdQbqw2WzH
 05OND4A9
 nf2+dW4JP/GJC9zdOQtpBOPk/0fGKSoCd3hKw3cpxVj79wAHZhmKXXG15scsIkI9hzD9Jtv2WxqPQnVu7T3yXCXiARWW5znWr6M1B+8s7nIuljopzUShOVAiCrZ58TwxXjq9mq/cb8UziqG5RAkzP7pt9BntSDcfMPNLY29yuNFvrpM8HR9YqRqhP+6mTSqbEGnMshdTinPRp/nOsw/Xoih/woV8pUB/0s+fje5oaWocsWh/Gj3/P34MgizAoDdIm6K8nvV6No76/A61CkuWIzdLt9rRgfr0yuttJqXEkmwFuATluf3DDrlwQEH5eFsUgew3HO0vQGH3Yq9tpvK69MUT16nV9jTwAkTxaXBItLMbaH9cR2nqLX5M+pFdVlyBXIzdcBtwyvqBxSGxgB1a1Zr1ySLQ5Gn2r/iuOirKhC0U36Uq6k4RYYy0a5jAxjlr8oqzlMLhbUDFChXdaQlbjEBqXL2UeaDiEqvJ+hljXf5w/g12ml9eUXqEDVbaVQ/VIbLdCcXzBATe5pazagJ3M0SndId1SaETrEwtG6PpzbWueKL8B8mTRfzbfx0aWWeGO3/NL0kRIRZ2femZcCD7ZjnvuU+3G9XDrH6TYahe6XlEI5GyLW7MITo4QEURjoRRsy164p35QPOKctzdpMrzrVjl0y2RwwbOzb9Kc8pwTcCa39dUUEwf66WbMQITlnLjI/LQlmQOI1hrPPeM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 4bb6dc79d987 ("migrate_pages: avoid blocking for IO in
MIGRATE_SYNC_LIGHT") made buffer_migrate_lock_buffers() skip blocking
on !buffer_uptodate(bh) buffers in MIGRATE_SYNC_LIGHT mode to avoid
stalling on read I/O.

However, dirty buffers undergoing writeback or journal commit still
have BH_Uptodate set, and buffer_head has no separate writeback flag
(BH_Lock itself is held across write I/O).  As a result,
MIGRATE_SYNC_LIGHT callers such as kcompactd can still block
indefinitely in lock_buffer(bh) when writeback or jbd2 commit stalls on
slow storage.

In production, we have observed over 100 hosts where kcompactd
(proactive compaction and kcompactd_do_work) triggered hung task
warnings waiting in buffer_migrate_lock_buffers() -> lock_buffer(bh)
(median >600s, with stalls exceeding 24 hours), overwhelmingly
co-occurring with slow writeback or jbd2 commit stalls.

Only fall back to blocking lock_buffer(bh) when mode == MIGRATE_SYNC.
While this also avoids waiting on brief transient BH_Lock holders
because buffer_head has no separate flag for in-flight write I/O, the
caller already holds the folio lock, and transient contention returns
-EAGAIN to be retried in migrate_pages().

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 mm/migrate.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index 7841968dd1f5..79edc1945533 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -942,9 +942,7 @@ static bool buffer_migrate_lock_buffers(struct buffer_head *head,
 
 	do {
 		if (!trylock_buffer(bh)) {
-			if (mode == MIGRATE_ASYNC)
-				goto unlock;
-			if (mode == MIGRATE_SYNC_LIGHT && !buffer_uptodate(bh))
+			if (mode != MIGRATE_SYNC)
 				goto unlock;
 			lock_buffer(bh);
 		}
-- 
2.39.5


