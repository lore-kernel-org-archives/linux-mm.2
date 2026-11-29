Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92B78606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nikrta2l
Received: by kanga.kvack.org (Postfix)
	id E17EF6B05B9; Sun, 29 Nov 2026 14:14:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC9D76B05BB; Sun, 29 Nov 2026 14:14:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CB81D6B05BC; Sun, 29 Nov 2026 14:14:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 985E56B05B9
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:14:29 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 78D2AA08DC
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:14:28 +0000 (UTC)
X-FDA: 85489107816.21.D6D4404
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id E0F0A20007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:14:26 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Nikrta2l;
	spf=pass (imf31.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795979667;
	b=H+EGpd7zKew9wpPU7Vr5Cnx7ZgVHNQ0ap0chFkNDALoRnbxkHy8ziGcKUL5w8cKJMRBo9i
	uomNBD6UyDqKm7zA+7P24iwo6KXzbaaFgtopVYqVddyYrXmd4AZ/6Tcbo4GoHrBXBPF38R
	uSZabXBs6YzB6XMjhkwyJVDaiaK5ivA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795979667;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ACRfM9U2ztel2rfr1ksCVqjT/nvZz93T+KydwhCu9s8=;
	b=ozZ5d2YIAj4pFx+alJntFjNmq+PA1oWAxg5f4xsy4hPkNv/T5BWi5e25YExkK3dBvaK7gV
	Eh9/q+6R54H7hvRnUR32GcsZISOIhdSv1H0FfSQz+Im+GJNoM2zRQ1/uJSAepV+TenKOqk
	U/0HJtdgmr9HYaePMEcigcYrnvEHIC0=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Nikrta2l;
	spf=pass (imf31.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7D8CF61143;
	Sun, 29 Nov 2026 19:14:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFCF21F00897;
	Sun, 29 Nov 2026 19:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979665;
	bh=ACRfM9U2ztel2rfr1ksCVqjT/nvZz93T+KydwhCu9s8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nikrta2lv/OiS78AA/Neia2cRMp4iYxcKQbH1uYIYHf1t9EFheEehFqKn27OCm1mr
	 SzstaDcj7+GABbMtWjNvfDJEzSGIgBhegPqp5MH4U0QMqBoOKi9jnGjuPpz9L1Iqoa
	 m0bpcWZ73UJ91vQKdl78WdjAPUw99bB++0B9iYhUdS1FtqC9N0nIhOZVePctbvb+xK
	 lGlqDmN0aSBD7rGuWdQWUsTvoMRBpoMorLEUn4VOTUtnQPBO8hp7r0W0Z0KlHuKnpI
	 9PWDR05cGQXCd8IwsLwt3SaZXjXqUvtmn9f2o15xa+dtL66e4ClrdQyMyLA+cXm3IS
	 ysGQogqIH4SJw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH 4/7] mm/damon/sysfs-schemes: drop redundant and racy zero target_value check
Date: Sun, 29 Nov 2026 11:14:12 -0800
Message-ID: <20261129191416.92575-5-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129191416.92575-1-sj@kernel.org>
References: <20261129191416.92575-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: E0F0A20007
X-Stat-Signature: 7755pypoangtxi7rsuxeghgfps5sdx45
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795979666-672841
X-HE-Meta: U2FsdGVkX1/wZfm75NMxQgGyCa1AW6obQDOBtmbh9InISnXy0N0Mp3TQTFHkwSKia0qwcCJkMYzqCDiD6KbbXQcdOjEkfy2cwj8t+OyfdwCpR+QT3Izrrb4YhMPOMhvwIQCLQ+d283ueiAvHSqI7XF1ZUdxUPID+SwEwQLbCo0EaVTIeBHhWPzpejBJc8yU1w0S/WgNaHO8W5pEcv0pB9DCW/2lk7Fjru4dMxf1UMEFSzGoHxbGzfPBrRQstylBc6JMAy043VjHgPCEdpDZzilZW4y0o/yWgJSptBvb/HKTrvFbBMObUnNUzl9qkLhe/mzurdIsKbVdqbqwZa2z6w4Dd/jq56l4enUPLQrBVRAzP6S3I0EqtUm1zX4YjTx2hTxaBJa+5YYds3F8Bat9AzL8MQuRgc2Q4vjlSrzm8Gf/zbK7irbsT3k867nD42W0vnZ/U4KwQ6+I9OnkhOKDFjIHNX9gbg7nlelPVwhI+jg33OL+EacmnCBTQvmbaC4U8t+6g+wC39dghdP4+OhG3s28Ar9sKt2cG4DLiB0jeARYAOsJiVgVGIhK+6htVUo24jKabWkVbwlnIkFVhKDSmBw11ks/lmGEMtGpHTH9o8GUBf0BdCYfkmzWcE5Ut/huyXlsUyquNwAn4B59EzpOeVOr63DO4gIbwIeWAsMhdNZAZ6EmAUxeNi+T2s1uWLE2tspqP501vDxOOyNX0RGfxBsMTaDmJ7OtYAfEp294w3dR1ZdzRj8AEw7mdX7UsPvLmfOa/0a4aB5jzYL2Q/zqTCxalcTKI1geNkzbmncxwETELTs9pfBoWiteIZTta2py7JheUdXfmCI0zBhgevZt1qCVbGdzizNhT+1gziZ+5PUQft9XTtYT1WNn9/AbclAaBc7ra3r9vrdLhMVlwJIvjXsG+uBQQ0csQS48/EJmfsQW9I9t2fWE95EsNfiI3VubInaV1iX7ftJJ0bpK/hGt
 DWG+tO8e
 lRea/sFA0EvDDqLDK9+1Vlc4rP8lXxD7NsGPH7QTKhvnfIcKj2SdfD3DWRSIkEcNxxCpAXipcVJiBpnhUdqcULA4j+GhSZa8DVZTMo3YjunYs80n4i/PZ3uxO4x63pnxPQhJPOgs9oww5XukF8GqxO1zxOiUYP3kYK15t3BkckZg+BR5atKu363tA48u/RMnjk5Rlgd7DTggSEUm3voaQuaNozp90H51kSlsHgNnAreAzV1FFaqV7ipc+NENcMyB8JrhQpfiCf9RwGUnOjwqWv9RVL0v4XMu9so+LzVLLfworoOCTztcOGmrlt347WSileDGvRRI07+TxIvkItlmeDrqkqba5z/tBNHI3ftXMML+7s0cfYCHpgYVSE2AN8PUcSbnThVfLa7AQ7LK1t+l5tOXSx+8kBnQQsJLkpi9aJObtB055qk9FpQHmGAgomdnc+t4nmK24o8+fAx0A0p1FY5qBrYd5Y4XI78YBBYdu02ZlOBKsvlcHpqWO/EnaSDYpEh+1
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

