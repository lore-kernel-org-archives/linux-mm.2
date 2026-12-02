Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 528CE606A32A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n5RwoxTg
Received: by kanga.kvack.org (Postfix)
	id 238136B0604; Wed,  2 Dec 2026 08:51:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 210216B0634; Wed,  2 Dec 2026 08:51:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0FE9C6B0638; Wed,  2 Dec 2026 08:51:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 688306B0604
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:51:09 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 05C3B40315
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:51:09 +0000 (UTC)
X-FDA: 85499179458.30.F1437C3
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	by imf03.hostedemail.com (Postfix) with ESMTP id 3A4BB20012
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:51:07 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=n5RwoxTg;
	spf=pass (imf03.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.214.182 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796219467;
	b=478/stLuTAuAwiGBQR8jF1CWCZIRt4ozghfQCQG72C3rc2OiSTYXuOl5NtZogv4jmW3HQX
	fGzOkS1lbjjZRD2td4vIksky6nGEjamEVBm7/hiJ7cWQ3YUVl65Sgr05Vtu8uiBXsQkLtr
	2i8lVuWDh2alJubUTrFLcKXeTf3AytE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796219467;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=wbR1b2/iqpzz6waX3vTUgYipKUu5hXOA9aVnZNckWkQ=;
	b=KcKh9hLdLn1MbMhZHiBbRROBRPZxXoz8qzw8iRau6+7x4TYn1alugGJ6KLeBCoEI1iErus
	ZKZZH3Vw0NdofYwZPswfrrIsz83q5J8RHlYrbc/IwBFPsSILvC6JDy8RbIZqh2r66XwEzu
	Vf6AlMFTLl1MywR0rPXaQegHs/1+gn8=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=n5RwoxTg;
	spf=pass (imf03.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.214.182 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f05e191b2fso8130575ad.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 05:51:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796219466; x=1796824266; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wbR1b2/iqpzz6waX3vTUgYipKUu5hXOA9aVnZNckWkQ=;
        b=n5RwoxTggi0CAdPDDW49q0c8WFh/J8OlnqyuJGFs8W8VOM/zCLpO1AI8iytiihs/aX
         OgIfBzL/C5Fca869pFXomoXkO6LKJeQb+gg1CcZp4JN+etzsgMakzal7ZMpSCDHBtOEQ
         I6MT8gWUXhu5JUuBQa97PAXhOew9QBzUiWHLC+lk4n7vKAsFwUJxobtgTlgy2z5KSJNY
         2z46+Ad3XNDROwc7L9qWsCQ6/SGbDR9Z/3oNj+vVU/TgLMZC4qB4OGd6G7Vv0rgAUTyP
         K5/uHobJ9ZaTJGZNVDxGqqRcmEZAVXEN5kmo5l0QBCI+5WVv9MpBWVBUahl7A7tBZQhp
         RvyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219466; x=1796824266;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wbR1b2/iqpzz6waX3vTUgYipKUu5hXOA9aVnZNckWkQ=;
        b=SDEuTN5NwDRjuWdngQoHaVfnLiaNUO+4vmow2UDiyuBG30JjNElGcJzSnB9naPkdOx
         2WmzmKBKoshA3llnBGuXWRRaGZZoefvQZVm6WKZmLEkjUb/AwiznXCZ94xZonvEX9ZqI
         fMg78gUG4gYU+jB4lYWNonBSHTNWK5u72M4Bcy2gxH/TDmGBeBpr1ISJtU7N6Pfmmlax
         zuxMBpVj36YsV5ed7QlSUFJo6xUl9KzCP7b/VKOh855hO61T21lw2wDwJKRki+vFWkQM
         1Da0W0h1mYIIUQvhpNd5x8F6VrfLnVBZm65wuoGctKb1QJMb4PjaOm/iD7QZ+z7KBCJ+
         9ZSg==
X-Forwarded-Encrypted: i=1; AL+hErF+xqiI02NgEgepzazjyS3tEink3x6hF50y3H8LiS3DugokuMNzZWL+QiO3A3VzZiefDxbV5i+Syw==@kvack.org
X-Gm-Message-State: APuU4Z9P5rt0jHVhjSPk5Im10c35N6mjJiejaqQiXjun1DmO7RAOH9YF
	mTjxchcgtFKlURqkzWQ2QHZD1h2l7NSqVKPVYHdq0jTchf7PFJyGDPgP
X-Gm-Gg: AZFdTZc3CQVBYoqPhV4AjV1QifnL9/7dlq+/3S8+tLLS+Zg8zrVFGjiX1p3kWhfQVbk
	bltUvCpgKb1f/E+XIHrSIZkyUBE3NDHgI4IBYdvA4NSmzKu1/T+6dvcEutWLetmB0xF+ZGe0feM
	BhLaE0xvbLpVkjC/zsl8x9YifRH/3D1oBAlI7WQrDEnUY5P9HeAuu6lBMFCKBfCO69ylMeygJGh
	4bz1ICQUGmF+ri0QjsOh6mVauaN1yWci3XaesZtcZ3xIANu6GD+eW9hvLSCHsVQXKlTSg2DN8dX
	oZG3Y+TCtUtv7ripQ/DSVhvEXM0VtJaf+pKbFEbT5F/UlK1bMDpfVbhEZ0G0OkuI0o9HtLXyQJK
	IFHSa1zMB7KTr9SS1vWI2VMuWrDzEePN3ZJMyBct3vpDbEs8Dg0z9QaORxZZGK7ZnXYCphxYz/t
	3DVzpxZpZwt0DIhc6me+pg92u56APpRtY+oVGfvCXTQl5C+ubZC8Lv6lE175DxH9yOdlqNWpTiw
	L9+jTn9bU+xTuwODwugXtwudzGDD8FOdEJ7DPZ1gMDJGRub+gTSp9Hov6cnhZeqo4G/5U7iuSGM
	qifLh+ginYfXQgJAIGwCNPNBUitKOs6GuJNK+j5ZK/d9ADCFteishWSG0g9F2P/iITxI
X-Received: by 2002:a17:902:da48:b0:2ed:29a5:782d with SMTP id d9443c01a7336-2f03f1903b3mr673975525ad.2.1796219465958;
        Wed, 02 Dec 2026 05:51:05 -0800 (PST)
Received: from localhost.localdomain ([129.126.148.254])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d0332bfsm22406461a12.22.2026.12.02.05.50.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:51:05 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
X-Google-Original-From: Chuanhua Han <hanchuanhua@xiaomi.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Kairui Song <kasong@tencent.com>
Cc: Axel Rasmussen <axelrasmussen@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Wei Xu <weixugc@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: [PATCH] mm/mglru: remove the unused scan_control argument of isolate_folio()
Date: Wed,  2 Dec 2026 21:50:55 +0800
Message-Id: <20261202135055.5703-1-hanchuanhua@xiaomi.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3A4BB20012
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 616rtqri6m4usm9ygkrp7nsnrfwwrrzx
X-HE-Tag: 1796219467-712862
X-HE-Meta: U2FsdGVkX1/LMaWqW/qxvGipqHgE9LG+p5UzTsVUGJ9Pq520ZgZyHbc9dHorQRggnCdIewBhHLofIDkhMR2BVLozTkL8qVtsD2+ypyGFk70pBGqrQkjrHbZlrd7A09XM+ZHDQuaauXTWKAGbTzIfoFOYmDj0peFKe/KR36MnwEdpR8Gv3Jmv+pmMaQHXL0okiT4wB9K/nH04cQ9J6XB/Ly8j+5+DnaZa3wJgG6ET/Oz4WtJikqM0MN22l+BTORq2n/tvLmqVLX0AnhTwFBMRgvCm2fHI/blxVjMGjD3CzAVc0BZELKt4LI+YO/lYB9E5c4SihoNiS/FHK/kwbJL7esHL6N/wyjtCuOwEVLCwgYu4mq3WKpG2+RXfipS376aHObI8GMsb3yPhTF5eznNmSZPifWmLf6qJZgiFhTOE6n+hphXy11SV+SUiIMtAw6Dsog1by8+2pzUu1sZyqSSx8waNdi1Avj9n+ktQKa7qexM+bS2cu0O+LqFtzq9ybpHEoA/E320+PY/IhK7hNtvrGRp25Pp7CbsNN5mJsdvz09Bxpyc2TuIxz0ox3sVcqFG0Gpb+cUPe3VirwAwNrsgxKaiwYSZhSZq12rjJzf8erptM/+ZCyNY0xb0yQNUCvABwoe2BmctHBsQCr+YyqJ4yebRxQLrjtE6VB5joAdc9fRYWFLW+k2v5tUDHZ0lZsX0NqfG8XMR6evKQ5LRsP5azGDTzWlV/kYQW4TrUWfMMFd2Zz/W7np3dU4FzWTdw12G2jtJJ6BlnmwtTWJHLfmD8DMFk6PjJ+dwdeI0Gfr3SmdXcpewWRqDqvD6UhH7G2ChJZbN1/VDVDn10K+j7DTq8W4FjlqLbSv5f+7OINeugoxSqLs8HAMGQ9sX7NDrYA87XWYVqZhfQEH26yJ8Z9lMCSniMGi0G4c2bbAgWUJmuduMcYBPQm8Y2u1LHeh+I09drx2aHCMvQiueE6L/cIwJ
 y93XfWxp
 ZslaK6ePajDaYGJILVJtVE735/Zqw4mCpn7N7D9J5IxkvgLc9AiobDd1sL8G/5/KlOh9cudWpS6UqMElbuIVKpiRIQ5uuhAkdiBJLLR9B0nDCMQ+0eZWZpB8F/fGZ4XD1Hj574gcJOZrx11M6/JyF5QtcMp4JNrGqyPl4M0RTT7IuGwTFnB9/7NNNrJzcRIlrdpxJYJ15ouHUco/oBfry5Rf32Nd/ze8hzE2mwqvPiliM8cUrZQ3OFtwxCbiog9VC8b9Bz8Zo3lYFFeqWr+dnB1ZDxo7FVcohdPObuMOQVyDAt8uPTxNwASYNHb3VBpeCZUlZsgLyICi8PGk/l66u6PvioDc1SMEtRpgd+tAByuNCgqMmZgqoDfyP/Jil1V1Fo+QVK0fujOqIQWVzuxj9nosb5qpatAKnso/o8vXpRstHJNqF9ikFIyHigXNQGVgjeEfb0UWoNjXVtvhNBJhf8RBzTwwz6j9sfTrFeuz/WurEO9LpoHKCLSw4RNrUBrRPIyEQuWQPAgZQd4dAkpYX9o92oJsRSNFyW5lYwlJgghSnVmrUINRcI+yezgQ17+SpRwYEAIt9CeSoviKbLTxfj/s2LNRaAFkPHAbtM7YAJAiMjwPLeqcIip8l6bLjcS/O9c/KsNYEJ8O1MyvVFqvLUuNcQx6RlwG3rOqL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit acd22fbb9f47 ("mm/mglru: remove redundant swap constrained
check upon isolation") removed the sc->gfp_mask check, isolate_folio()
no longer uses its scan_control argument. Remove it.

No functional change.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 mm/vmscan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 99cb209797b4..1bb6bcfb041d 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4798,7 +4798,7 @@ static bool sort_folio(struct lruvec *lruvec, struct folio *folio, struct scan_c
 	return false;
 }
 
-static bool isolate_folio(struct lruvec *lruvec, struct folio *folio, struct scan_control *sc)
+static bool isolate_folio(struct lruvec *lruvec, struct folio *folio)
 {
 	bool success;
 
@@ -4894,7 +4894,7 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
 			scanned += delta;
 			if (sort_folio(lruvec, folio, sc, gen, max_gen, tier))
 				sorted += delta;
-			else if (isolate_folio(lruvec, folio, sc)) {
+			else if (isolate_folio(lruvec, folio)) {
 				list_add(&folio->lru, list);
 				isolated += delta;
 			} else {
-- 
2.34.1


