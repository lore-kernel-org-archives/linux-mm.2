Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88D61606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=varPhsNK
Received: by kanga.kvack.org (Postfix)
	id 576B46B05B3; Wed,  9 Dec 2026 09:38:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5279F6B05B6; Wed,  9 Dec 2026 09:38:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4156E6B05BA; Wed,  9 Dec 2026 09:38:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 18DE36B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:38:11 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6C001A0415
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:38:10 +0000 (UTC)
X-FDA: 85524699540.11.5825B6B
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf08.hostedemail.com (Postfix) with ESMTP id 5FC66160006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:38:08 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=varPhsNK;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of bxrrosbusiness@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=bxrrosbusiness@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796827088;
	b=X4t6k+Xd9QD8xAZRewk1oDJrNFhP2ziXkOZafFTedNZjB8tVNqpAbjRHsaEd0cTRzh+27W
	KICPjXTrU565C0s3xb5pT3ijvcCS6hNC005h4ZA6YVaJTZ7Ru2vLWrIsm6Y+NePdt0B72U
	8QJQF6fxu3cibokeEu0uk+24VPj5FfU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796827088;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=+V7csZKQeQwtIt8GZzDKeqIVLrTtVvy6W+T6O6yXzdY=;
	b=PcN1NpcyWkev0Brh6Vi0mYrQlGH9GG9BIAfS5A4ZwSPQ8NRz/p9HfSGn3OjfbDq467LQJs
	y7eIzDHlRbwBkQVkC+4Tdo1C1sSCdLurlKnB1uRysS6BHyxrCyhrdZDlxJJx/2iee93tkf
	VD/s+HiBp+6bF8uTVwvIr7mlUIKYDag=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=varPhsNK;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of bxrrosbusiness@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=bxrrosbusiness@gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so7577295e9.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 06:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827087; x=1797431887; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+V7csZKQeQwtIt8GZzDKeqIVLrTtVvy6W+T6O6yXzdY=;
        b=varPhsNKuuNKZONUlqzeqn9/ppiKeX50ddWZafj5O17wLOQ+DAqJoI7wQr8NUV1e15
         VunAUtzZgV8m04l8pXwDHZKhNVbbX5E9c2oSguSb2GHl4TgATvL4ScJgxj+lgPPB6rUH
         OTCKwBdngoXnYyu0lAdRXbw7SgJt7KnZKVokgb1Ef/oKYHXzWd5jqp6vW67MPKZu7nJL
         HgbMkHX2IN/cxsyUpu2Rk+l0vEgExJEn2S6WRfoo1PfWan711kOcS0w3/ITMVtHlhbpb
         x8ftnxBkGFpxLidZeVZ6jngliNftpC3p8nIqtSFCSdKlq2dTArL00MR+VD4zKg/+/qbT
         8mYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827087; x=1797431887;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+V7csZKQeQwtIt8GZzDKeqIVLrTtVvy6W+T6O6yXzdY=;
        b=GHsC6CAdIVX/OI3OhQbSI34pF/CXXtP5lM11bFrVmpnxAWECbDAshc4gF01L8COm/y
         vKy8hzWMLw6hX7kRKSLF5zoOicmnAB7JxLErR8PtPp2FSm/7jli/mv06xSx9K5Z51gXl
         d4I5I1/kUO5evx7csMporn62yYJSn6j4sjJvTBo4lhFJ8PbsOfN3oivb1FLfqlx7/5pw
         EFw+Hg/+8kgc5tkejUsHegzAAx1c7CLCbIy7nhF+B6YN3nv9SpBEnQu7oqT08baDxQyg
         wSG3C68ozcnzf7Offm+xbfRd9Z8SBN02KHGSE5+LQt09r7c96j7hA6aCi5LuN3aGgftD
         nYrA==
X-Forwarded-Encrypted: i=1; AL+hErHguOX/U7Gqyg2XjR50QG1ref5TokuvsTCajWxKT4SYTKu+63TMaB92xBpmaxJEySo5uCMQ74O1AA==@kvack.org
X-Gm-Message-State: APuU4Z9j0BUpaqlZzrdl/hTg+I4WC0TwJtP2wUsqFC8T0G4eSul0fp/6
	vB45kVhCIHCJdPanbX+Ic8Y+HuxlGwPjdFfKzi73ac50oLXdqOgx3s2l
X-Gm-Gg: AZFdTZdkjuE67kRrwBJCRTcdXOiau4PlyXQ8qpX9UxxRhwJZIR6Vp5WVnyN2x0VJ1F0
	/rXH+/3TAMmyvru6CKiw7Z0DgERyL4OBE6VmUTWX59xksOKk8WJbv2Rr1wnbb9T6FBGrgd6zt69
	rjo2ADNGlYv291OZ8+7qaF2MkH/TB4TuDn/eQ9Oln6+ZIyg+V0ejID52cTtK+n7ImEM0giqRwSD
	/SpWLP1+8avr99VdsUzBK15aAdcue/tQRlMIFQ3RygSiyTMpN7yRUhAuqLkHhvIclT/NLxz6oHc
	b1n8NwlgTpOA1u1uRtXrOomBQiUCJ4UL/olvc9lp3ZfSUiRvRlru8WsDU219ynPtjrXyTmpcLmK
	RrcEXtcqP6fu1EL/fPEn0SrEEJcjPznICGBDAJPiVZGYn7UmXRm+wnPv9Gc2c5xdFO9w0b5+Wx/
	jWlYmMBLnD+qDw7nIM6ZUQmPNmUmHaAMUsSWum/2lVItAQyIo+kkTwUU1ZUvWFHBAxLGtNqvmQv
	DBRFn08Ny89Ptr108I4sFlQ4YmcWYsoOTDIy+K85pSZCuD4e2MSD9yUGzIyIH5UEC4J4gJu/fQ4
	JiQ54Cn6AhgjSvsigawvot4GIjEVhJOxaqaIXmelKpo=
X-Received: by 2002:a05:600c:474e:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bc0ed0c5f6mr54983285e9.11.1796827086681;
        Wed, 09 Dec 2026 06:38:06 -0800 (PST)
Received: from [192.168.1.85] ([2001:818:ea89:7900:b672:72b5:959d:7309])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11cf9aa0sm42319675e9.9.2026.12.09.06.38.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:38:05 -0800 (PST)
From: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Date: Wed, 09 Dec 2026 14:37:44 +0000
Subject: [PATCH] mm/damon/core: fix typo and grammar in
 damos_apply_target() comment
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-damon-typos-v1-1-af6579947c78@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3ZTE3Pw83ZLKgvxiXTNjU4vE1OSUFEsjcyWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgCvm+VfbwAAAA==
X-Change-ID: 20261209-damon-typos-6358aecdd927
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org, Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796827085; l=1895;
 i=bxrrosbusiness@gmail.com; s=20261208; h=from:subject:message-id;
 bh=qlRsAG9FK/D8wT4ro5+uwJGnI5M6pVVVhHJFN5tNqXE=;
 b=l/1eW5gZQoix0vK6KVX/eMeOZtdfQ2BF5+RtZGV5bhmoeQDwYD9vvzzv5ByUDtVeGDnLzIWgb
 666vs1M38HeAZ67ad8Z8hq9WFBJtJB8Oo+zTChpWxXp6R/T837yN/Nn
X-Developer-Key: i=bxrrosbusiness@gmail.com; a=ed25519;
 pk=KM1QkBkYvA3nQnry8mB1NdkNa6LYq1rcCFck9zuD41M=
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: eq9zg183rwps4mdiimqsioimauqdy39c
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5FC66160006
X-HE-Tag: 1796827088-776780
X-HE-Meta: U2FsdGVkX1+Ph/ZRVC1qr5KFF79L5vGIZaga7KUKAKhFujf0Pl6kwztOqkDsMHQbMkHbLqfqnKC1qE41PatlADKwIaELP5daNfNX2oBQam9fN0pfpoREWnkhM+lmIMz/9A/AgiSSYHPfkBFk4SMkVNIDFvZBkh/s1sQAcbNFVbdzJb2agfnqxIbtOxpKjgX6s6jDoDbiJB71g2yRo2sZfJ1JvCHigRl+y+AbfYl7GvvtMcGljS3aQR3JWaMobzkjfCZQqFVc8YW7bsG1GOqiX5ga7cqR9DSmtgMFoAxiuVdJXhvyLlXDGthhvw64H2kW+mHSEfzgQ3qHgSrJ57dtlmfO5aBjCzgvSynlxT98J2sNyr6jySC2yY9slEGBAGBRY4Mxwb068zqIKwOERfZPNKGSs0G912WJLxrwp+wg4hlpGfYAfSQcQcKdUenR3IvBndh6J3l3On5H/Ui411em3HH1qNzwVJEPVE4GDvAm2jvMgPg+uMun37slZwd6OkjsiOdGSgQ3NsGLgGYenbkVadXEGt1EFNlIDo96cJq2ND7931BWUzEpQ+N4KCGFVbWa8VjtqxyEX7JzSHtW1aBEGYGkM3c+FUeQxHOt5Q7yoSHJFD7QfaSneuV3tJxAjCtE59GI67JRziQgR5bRVh+UHbziUog87OfsuhTpFtRo0mlA0f0kJyQ9w9iMcmc9SnjQV7gO08AjwEe30f4XDoZFnibbhnAwOGX+kEF2wMYttXVyvy4JsBHljlVH6j2Xirs9/IDiQHSMSHZcMslzEmVCbj3KUg0EfvDiv3DJmeURkyvC0bfGPK0nsh2PeETvMifgJ/VucXAqAeiDPw2yHOCeqkouBTFbgiGa9sSALTz2dd3WfW6rMZM31yLl3yVncd3UpnJrGoxXvC5li8qVldcO2p6JNcXyk8yU6PXE4cHb6zA1Pp5iUYjssZN0RRN8VyB8pHQxZqLsLb1K1jaRI28
 p2/n9oSq
 lIGgI7wlmSXqP7YjchcFkFHb+v+CZmezaNhP7Lt7njlb2GflA0t+kHCtqigLRgPLPZq8wFfB0fEUvH6dR68X6SBs74fxfLXsg9Kjm+EkxbmaO1Zokq2OsyNfyj1yjZ4by67h6zJndhuiiMexsYL/ikjr1r/FHYrZl9rPzUltwXqQI3KqJGNnQTbxNHqs3dJMnWU+zJx4K+ULw9XJYg8Rb6Bz4e9DuewKdrRgYi5shrmswUgzSiI3fsv68tJghFgCxBB4bFUA2XtevgGgYmDGeNkEZT/UNAl0uFttFgfEePqXzzxFCEo7yWnCsm1pK8Wmhez7jpxD4tuNdZA11v5CALsewyMGF5LlrAcKcDqulW1Y2xb6BdzKJ0pUkHALZkBr9H3jzY6Tq42nrPmVMbT0EXIF4OTJ/Y6W3x4+7Hk2UyhogAJz5y5noJSoAQh3C+obyUFft/TERAh1WeE/Y6HiTLin4JFQ9RZ9aleG246IoiYBH60xPN4QxgnCVAXJrAdPomxIj5yFQLzR7Ar18Z0xkpPY+E9MQgUpHqzjUtG3Tsr4B+Qp7RAB6i5XYcFEsMOgv02o4VIf0C7celsu2JwWTzmWPGm3uqkhhgtUfQyJgSXG2jQoh2YmICnnwTNJE7v2Db/YeHT0o5VTufItDViHCmoV3EvraaCuxAvCR/XRHSG9ya6yn41+9hhym3mrI6idNUmq0UuLWaqx1eq0WGNnE6Ltoyw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The comment in damos_apply_target() that follows the
damon_do_apply_schemes() call misspells the function name as
"damon_do_apply_scheems()". Fix the spelling.

The same comment also reads "and not violating", which does not match
the preceding "doesn't lose". Reword it to "and doesn't violate".

No functional change.

Signed-off-by: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
---
This is a comment-only change, based on damon/for-next
(1ae6517ac9f7).

The "scheems" typo in this comment was already pointed out by sashiko in
its review of the RFC v5.1 of the original series, and SJ replied that
it would be fixed in the next spin:
https://lore.kernel.org/damon/20260411180333.79709-1-sj@kernel.org/

The merged commit 2423bb5fbe81 still has the typo, so I am sending the
fix.  While reading the comment I also noticed the "and not violating"
wording and fixed it in the same patch.
---
 mm/damon/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 948029ec65cd..090f18cf9961 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2984,10 +2984,10 @@ static void damos_apply_target(struct damon_ctx *c, struct damon_target *t,
 
 		damon_do_apply_schemes(c, t, r);
 		/*
-		 * damon_do_apply_scheems() could split the region for the
+		 * damon_do_apply_schemes() could split the region for the
 		 * quota.  Keeping the new slices is an overhead.  Merge back
 		 * the slices into the previous region if it doesn't lose any
-		 * information and not violating the max_region_sz.
+		 * information and doesn't violate the max_region_sz.
 		 */
 		if (damon_first_region(t) == r)
 			continue;

---
base-commit: 1ae6517ac9f77b72f0ba72ac4850a2f707c9e1c6
change-id: 20261209-damon-typos-6358aecdd927

Best regards,
--  
Guilherme Pinto Barros <bxrrosbusiness@gmail.com>


