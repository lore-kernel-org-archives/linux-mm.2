Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8EA42606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 07:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Loob1E5m
Received: by kanga.kvack.org (Postfix)
	id A3EFB6B05B2; Mon, 14 Dec 2026 02:32:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A168F6B05B3; Mon, 14 Dec 2026 02:32:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 905E56B05B4; Mon, 14 Dec 2026 02:32:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6EC056B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:32:37 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D63591C418F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:32:36 +0000 (UTC)
X-FDA: 85541771112.15.731F161
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 18A8E20009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:32:34 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Loob1E5m;
	spf=pass (imf31.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797233555;
	b=KXE/AthF5WZyDEGIcLt37HjgFrSqrytnivy37eRuw285IAvEH0AUxBnxbqLVXjHZ0uy2+p
	T0/33APmDW9z0PuAy9aaYpZjswXsAhCb6szx8/dRy4nSFDj1iKixTirMMkQUL1G+MAhlnG
	BuVRx/4fkYzZFA4FxUKss1IcOPTAAMQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797233555;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=La2nXZ2mhOcN2NHazrgpRhzMIsEbaiCcZX2raJL3vhk=;
	b=C7xL8WK2T+a6RPabQ3US9Qt4ZDWMZbbFkaHnItfsIs291+pTnfr+gvyBR4yZ0WJyktOjYK
	ovAYgpCf9JkaPpalVaNkZitSXcFIy/SHTQJptYhw7Bnz3CtiWjai9DnrjBf3Z6snos6Buc
	H/MJLez2j5KLsr2cnuasnMUZLh5Bo04=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Loob1E5m;
	spf=pass (imf31.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EE712440FA;
	Mon, 14 Dec 2026 07:32:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3971E1F01563;
	Mon, 14 Dec 2026 07:32:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233553;
	bh=La2nXZ2mhOcN2NHazrgpRhzMIsEbaiCcZX2raJL3vhk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Loob1E5mAr8PcVfCkfurAmXBBM706CYuopMIcdeDiSYXCg72KLBlRxMW9O5GF9QLa
	 RHar7SjnSkuZ2PlONF7148Fiwkm3MvF2LUipx1xPccsOhiM7N3V++/ISi2En/umPIO
	 8ssQBsDlQ37Ix5kvAN+DLMc54SDOkMQIDN5dDOzCH14bElU0VJb2fGyGMIz7uHhIXx
	 N1qHrz1P7YsqqNKFvqG1Cd0E9hJWkrVtEZKpdnXxPWbJDXPXaX/NO830dQxkseUJ6V
	 S96sE5XgPNraF2jvrRJ4/LELY7bvwQE3gzxR9J1pGhQ71bZaplI3cFrE7mBGYnHK1V
	 hqtkvyoWosueA==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: sashiko-bot@kernel.org
Cc: akpm@linux-foundation.org,
	axelrasmussen@google.com,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	david@kernel.org,
	hannes@cmpxchg.org,
	harry@kernel.org,
	kasong@tencent.com,
	kunwu.chan@gmail.com,
	liam@infradead.org,
	linux-mm@kvack.org,
	mason@kernel.org,
	mhocko@suse.com,
	mkoutny@suse.com,
	muchun.song@linux.dev,
	qi.zheng@linux.dev,
	ridong.chen@linux.dev,
	roman.gushchin@linux.dev,
	rppt@kernel.org,
	sashiko-reviews@lists.linux.dev,
	shakeel.butt@linux.dev,
	tj@kernel.org,
	vbabka@kernel.org,
	weixugc@google.com,
	yuanchu@google.com
Subject: Re: [PATCH v2] mm/mglru: reparent without aging the parent memcg
Date: Mon, 14 Dec 2026 15:32:23 +0800
Message-Id: <20261214073223.78788-1-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <sashiko-outbox-267925@kernel.org>
References: <sashiko-outbox-267925@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 18A8E20009
X-Rspam-User:
X-Stat-Signature: bybeqxxxs7pmnjqoiqrycjiz8i5xox4t
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797233554-119717
X-HE-Meta: U2FsdGVkX19E946xCRjTzrLCvjkV/w8IYlVOsTbXFu6RhrndG2pecgulLf/8d3JMEJXkeLix57HX9yuqnuTiXSmJZ551XER5hZjEviaE1g4HvXlzOobA/G8xU6eaA8ok+130HIayoCraM6VTfwg1TirLJUcKkzbJrDR/TsA1mcrlOxkqycE6DWkrS+GDbvKSdZiYvW6CPrSQJN1d3by5kOzf1pSJE9fVD363SqTLjSsF3rF3v7UPw5qu5Xbj0fUg1vXBNiYl2gPnKXeuGucZH32YNLpme+c+XUKK8/EoMEP9VIRAmpfL47Umi/bob0QpFuGT9X+nct3u2CPC53YJaZAhvHmDU9WelP9nDl7c03evXqzEIwwE4udw5CLEIKYjk6DGD8c+AnTY7qJR+Bd+XUDKADqUj8r2TdPHUn9n2jV+zEZ6FXTglC0nitB0ZOLb6xhy5e6FMYlaP+GaOt+Dh05LTUkA08k1hV3r6D8o+fZ8AKxwf/yOzcFMa6S/DdkSmQg19NSvt3SogTVXxteHs6qXJN4k/o1NVKhP2BtM3NTd0yEeqT8+n6sCxmbvSIof8YQv5/nTGo6bSWZ64IE394htvAx8qAemPqZtJZlWn2wPFl3/UEgTS0tvO8nV9WI7zFpMQw7HR3gnS9Uc9Hn4ZAGrsyauJQtTQIQDHJ3934xsPtTMoae8BljakYMG91NoCcGRP0EYN3V0eh+sVdhbocGiOcLb1FHGHHgFiaxOx06v5S6i6x3qPX8EWH7Aqi6ZnJ8HlgUNtenVHZLYOtQjobdLO0ErSW0wf9GMbtGG2eDxX6qKpKrCYgt/3gzP1gFQoEVcKV8QN6cHKLTkMAs53VCbEwjYs4LTs0nWrp47foxSQNUBX+WHJ5fzQ2d3PHedLLT3rj6Dr4o2yrNbCr1HscNR41+bSB7taZplLq9BjSJtq1VwO5MN23dfFPWVaWOJD/wq2rUQmZ1edbB5qnp
 ceFC4aaX
 99lB02uHfWlId+MdOiR2JTCJHlJyLtNxfMoD3+U1URGp1gApjP1FMUKnFA8tmRnz5FxKyjgqs+Hm5BGe7ZEu2uOy5GEzHDcdN++jtKDF060f6aKrU8iLxRnpzT8pBzws+cd46aKJbKT8wyYzkMZgp/W/kzJx+6xRtj8i6tiZq2Smz+RsHzkogTXvbg+Wc8sBqeUtaFOfflq0O8beij1o9Xn/MFPw5sVepUZ8ljhbWLai2+qdjzaSD1Mq3FTgII2FKjLK+z4Ywoc/he/xgTtAybzSBp2YCbGV/nM/k8xpaoFVNtAk+nJp4JmViYGYPiseBbxqhUh6BWZbyrhnCxer5mKq7ItEh/cvLprCb1iqLN2F2T60FTptwbpQhMd4NVVHSJcZuBEcBSB7A72dKC52cAY5Rf5i/Mc1W7tjHK+IOYPaQjxE26SSaG5nTn6PGSlQnuqq01nzd+dBUObwex6AJeuhwkeMbCcMmiOYOu6+TZuKpRsYDaUr3Rl2zPSByKbOw7P95LERRz5QJ2fPGUncu6R+b3EIMNCsG0EGdo0pMwqHJT0l4z2VKhLdNK4ehI+1etPrA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 2:44 PM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] mm: lru_gen_imbalanced() misses reparented folios at extreme
>   swappiness
> - [Medium] mm/mglru: reparented file folios beyond max_seq stranded in
>   GFP_NOIO reclaim

These two are rather extreme corner cases. I think we can address both
by squashing in the following change.
Andrew, could you please squash this in?

From 8b93f4a477c131bf1d8e768e1154aef4ed8fdf6a Mon Sep 17 00:00:00 2001
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
Date: Mon, 14 Dec 2026 14:35:48 +0800
Subject: [PATCH] mm/mglru: allow drained aging at extreme swappiness under
 higher pressure

Drained aging is currently disabled at extreme swappiness values to
avoid aging the unpreferred type unnecessarily. However, this can
prevent aging in some corner cases:

- At swappiness=0, a parent memcg with no file folios may receive file
  folios through reparenting.
- At swappiness=200, GFP_NOIO reclaim may still have a scan budget for
  file folios, but drained aging remains disabled.

Allow drained aging at extreme swappiness once reclaim priority drops
below AGING_PRIORITY. This preserves the existing behavior under low
reclaim pressure while allowing aging to make progress under higher
pressure.

Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
 mm/vmscan.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 78495ace6d74..cef6db0e3642 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -5507,12 +5507,12 @@ static bool try_to_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
 	bool need_rotate = false, should_age = false, retried = false;
 	int swappiness = get_swappiness(lruvec, sc);
 	struct mem_cgroup *memcg = lruvec_memcg(lruvec);
-	/*
-	 * Avoid aging the lagging, unpreferred type at extreme swappiness;
-	 * rely on imbalanced aging once priority reaches AGING_PRIORITY
-	 */
+	bool extreme_swappiness = swappiness <= MIN_SWAPPINESS + 1 ||
+				  swappiness >= MAX_SWAPPINESS;
+
+	/* Defer drained aging at extreme swappiness until pressure increases */
 	bool allow_drained_age = sc->priority < DEF_PRIORITY &&
-		swappiness > MIN_SWAPPINESS + 1 && swappiness < MAX_SWAPPINESS;
+		(!extreme_swappiness || sc->priority <= AGING_PRIORITY);
 
 	/*
 	 * Proactive reclaim initiated by userspace for anonymous memory only.
-- 
2.39.3 (Apple Git-146)

> - [Medium] mm/mglru: inc_max_seq() resets reparented gen timestamps,
>   risking min_ttl OOM
> --

As explained in v1, there is no straightforward way to preserve the
child's timestamps during reparenting without resorting to some rather
ugly hacks.
Moreover, the current min_ttl implementation does not provide such
strong guarantees, as it does not check each memcg's timestamps during
reclaim.

Thanks,
Barry

