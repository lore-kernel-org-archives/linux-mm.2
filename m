Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18185606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 19:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NpoUtUQU
Received: by kanga.kvack.org (Postfix)
	id B10226B05B7; Sat, 28 Nov 2026 14:00:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE7A86B05BA; Sat, 28 Nov 2026 14:00:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A03196B05B7; Sat, 28 Nov 2026 14:00:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 676E16B05B7
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:00:45 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id DA40780757
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:44 +0000 (UTC)
X-FDA: 85485444408.29.9DE48A8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 2B77AA0013
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:43 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NpoUtUQU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795892443;
	b=Ow+GMbvknJ3RRrn7N8WfHK9SOTEfAMttIluIVMCmEJ0Y/CutEPyZoK3uN+U6yf6RUgwizw
	4ippKIIUtMVROa+Zfmfk4+vJGjMp46rrdCgifajgo65ZFwTQS2JmbsDnVWLHV5jPCNjKEt
	jxAI3Ddy04aX8ooKitkZS0WHbgbbUv4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795892443;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ACRfM9U2ztel2rfr1ksCVqjT/nvZz93T+KydwhCu9s8=;
	b=ll3nKl/QCfOtLG8NASlJ+/uSEWUK8brAAbXph1Q4c7cTD4dsh2f8Q2FlK+pOxHQ6HA1Ev+
	hUyJUpyDs+8hdXyj2gJyLavUHUos1UYJWlG/dG4TNOzhMwVtD9ZWZrtrJcEirf2sp6b1xD
	2uPGmxDiSi6WCnt5APSCuVXZu1+XyZw=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NpoUtUQU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1649C43B83;
	Sat, 28 Nov 2026 19:00:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFF1F1F00898;
	Sat, 28 Nov 2026 19:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795892442;
	bh=ACRfM9U2ztel2rfr1ksCVqjT/nvZz93T+KydwhCu9s8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NpoUtUQUtONK+0EqloPJhm0DOt7JDhjPzyu5bZElCzL/cc2rooz2HbeTebaazPcRO
	 w3zNyXKu6kqdHwj20sG0cXWX10qs+hL3hCZCGthhIxS5bP75LyzujHmyo8aMMRbMpj
	 4SLQPhxxtxkLPw7B2NpqOwWgGmz9+ZQ1AD1/sFMRaJb3S6cZkGJym7jVLgJjkxid2f
	 YQEYuNBf25H7iVSFRK3xm975aS+XSgIwQdlGHQBNjUwE1cgy7kx4OWQceBeUcan6Y7
	 dpLN+T/JPENlaWK4C4jEzu+ZFDFjKsv2q6X0txJbA10VEFUvC1gt3/XbfyiSmVrZ+1
	 Um/Alsh/vjH7A==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH v4 4/7] mm/damon/sysfs-schemes: drop redundant and racy zero target_value check
Date: Sat, 28 Nov 2026 11:00:29 -0800
Message-ID: <20261128190033.164440-5-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128190033.164440-1-sj@kernel.org>
References: <20261128190033.164440-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 2B77AA0013
X-Stat-Signature: oh44ijam7t15aasa6dgpk5mgeuzzgy7f
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795892443-61615
X-HE-Meta: U2FsdGVkX18+CqRawekwXrzNMJciIlJAusfpd8lJqkTQ1XVRdUaOZbP6ufd4ahykL9zkltMSRQZ9SBUJZ7eI11hrPdxYc8t67kYYPzPrTWhHSAr7y6CeNw3Pwl/qrgAhHjwc+8Gf0g2XKiXTP/Zv4/bUtzsrShKnNtpQaxXSodAv+7blR4CDhBei9v8QBF1i3FD8ebB30Rw0OEmZr9azImYEsS394CuPRnxNMvErbp3bY4A5hiqI0BYOumXAVNO39OaIUr6QfL1L6H+8Esg1FvgKELh7mLYG+6PxtJkdb36yAjwBdwF+9nBjlKAdklTZzASh7qEvc8BR5s1Y/YS8tY/CrYq7cryqvIPo4zn6XJj6J7OT891dDBB75iH4RmGTPdBmY/U3P0sKulHYsIDQFFzkYI8/4tqSPfHppNtJVVja19dLBIfWzOmQ11zXfiV4x6yV1ww/E5T8htfEA6J8ACAVE9WzDzsooQj1RWOFH9ZvD+1nns2MyqzFRpZ+t4ARq8qQhZcwQptl9GP/JtbZ10WsAXEUdNgae78INIz65nL3vR8fuuHWxlu9aY+X5jsaXR8VGDvCy7A5A+ix/uv3GDw6/9pTGHu9zM5vHa0/lCMq/SIKfw5wZ4yK4YinMYOljamM4+UWeoaq0/baV/gXsbarlP4pCxYNFtzWWi88OCzfjwpuuSQlwvfwcvf6hK7SB79H4pDVLR2zzZtWPxedjarlouou3pHvZwVbbZUKqdHc+qQoM0UfNDQsBb/DMWG6FfhOimbQxOZ/Dmxo6Ek0IDus3dnlJHe2T10nrVy+pl8fasBkkjbnmNy/yMttsOCw+e16bI8PhFMwxqYFTD9mFy5jCUif++qkqf8EykDrn5nhIzOwLIKjvHDhRuvZ3qfofq+seYkm9h6JxQzfS1uugU3FzICuK9LRi7B7lM/txJJVXyAeCCdeLywamqtOrYML60qRFAdelCbwSg/m3Il
 7L240MDv
 bad17B+WMnBXgC3bPO4++KgKecK14sirWkD6xFEm0cCKEvKbAx5ls1VKwEfr5K6XP7JlgXAZ47oW/y1C6j6Z9jGMPqLqYl2/ri74ibT17fjxkt4szamlh4hYaW70maAbwsykzQP2jqX2GpfXsBP+nrJngyJhQ8/8ABTHCaA5gjUxl2WwemxR9y5Fb1EZ+Wb5Q5vddjYwK1lJrnNsRsRzC3Emc+/q1MgiLC7TmJqUjt9F7vF03BbWXUmrtzaupXkaSkK13aKfJDRLq9kvBgmBoLvFD2RH7R+IZ0AKaZg8mHzvFXsqnoKObkMuUghqn4OyUmBK/axhPXUTkXSY/5AslVOeJDVKGw0Ae6cAE+WXhEbBlStOg9bEEdAbVgKUZI2UBEfI6tVpacbijWTdOVPVoYxbZpcNZENJda0Xh9vbxkzou8H1pfPMCTrPekr5YsOe8VVRf4pKLleHUWhsOW9fHnegwAeo6zX2dUaEA+/CeeQUMngVJtlWQBo9htu4P2dNqRD9A
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMON sysfs interface disallowed zero target_value because it could
result in divide-by-zero in damos_quota_store().  Because similar checks
were duplicated to other DAMON API callers, a patch series that starts
with commit 610c4438fb66 ("mm/damon/core: error
damos_commit_quota_goal() for zero target_value") added a same check in
the core layer central parameters, and dropped redundant checks in
DAMON_LRU_SORT and DAMON_SAMPLIE_MTIER.  It forgot to drop that in the
DAMON sysfs interface.

Now the zero target_value check in DAMON sysfs interface is only
redundant.  Further, it has a time-of-check to time-of-use (toctou) race
with target_value_store().  It can confuse readers to believe [1] the
division-by-zero can still happen.  Drop the redundant and racy check.

[1] https://lore.kernel.org/20261021005234.94107-1-sj@kernel.org

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/sysfs-schemes.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/mm/damon/sysfs-schemes.c b/mm/damon/sysfs-schemes.c
index 750f70f0c31b..b0d07994f6c0 100644
--- a/mm/damon/sysfs-schemes.c
+++ b/mm/damon/sysfs-schemes.c
@@ -2917,9 +2917,6 @@ static int damos_sysfs_add_quota_score(
 		struct damos_sysfs_quota_goal *sysfs_goal =
 			sysfs_goals->goals_arr[i];
 
-		if (!sysfs_goal->target_value)
-			continue;
-
 		goal = damos_new_quota_goal(sysfs_goal->metric,
 				sysfs_goal->complement,
 				sysfs_goal->target_value);
-- 
2.47.3

