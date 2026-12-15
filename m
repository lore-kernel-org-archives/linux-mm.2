Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1DD0606A6A7
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9co2O0z
Received: by kanga.kvack.org (Postfix)
	id 775BC6B05B5; Tue, 15 Dec 2026 15:53:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7069D6B05B6; Tue, 15 Dec 2026 15:53:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C6ED6B05B7; Tue, 15 Dec 2026 15:53:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 301946B05B5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:53:50 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 926A0A82C9
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:53:49 +0000 (UTC)
X-FDA: 85547418978.13.F71E5AD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id EB6C04000A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:53:47 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U9co2O0z;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797368028;
	b=5ZsZFM2Pm0/iYpgduV/MZnZEKZg2gXHeHlyBMD9QpbkMUDx8/lPoN3GrRboJ66xH+Oy3wj
	VpCB3ngCSkxn3oVhEiU+VztJ+dOxpp+ohEy0Xj29hTY1AYnWhPYepDx1pPVkEkymGtz5SS
	T4FVbC5GtjhAFEoWt3TlVdU/AeuHPBI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797368028;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=98qx5/J0yzYQyh3xYxDF1+rnDMwzFPiwVshw9EBE9sg=;
	b=uGK9D43voONlMeR6kZeFrFmmM6YGPTkfGdeRsh8hYKOO3GT0taVMWSY79tlq/5v/Pz09sh
	wi29as4HLCRYFiw2gfIY+T8T7eppw+1b7T4huRYZGwGDuugTFq5iUoNUbv+Jy1VhnLGSqE
	BofyHISmHDViY1Ha2QuJPMvY83d2sL0=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U9co2O0z;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 87DD161D18;
	Tue, 15 Dec 2026 20:53:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 307D01F01569;
	Tue, 15 Dec 2026 20:53:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368027;
	bh=98qx5/J0yzYQyh3xYxDF1+rnDMwzFPiwVshw9EBE9sg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U9co2O0zHp6CtnM2EZx2zOb9hsSblrP5ORbKIwUvwnz3lJMDuhNF02+ZyV3N9zKaR
	 Yeh+0kmBX/djpwPHtFObw3RJdHtZTxvHVj6czHupTGFFD2KI/eKJ/4ae18JR8i05bj
	 nsgG3R1peJcYBJXybLy57rExpDkhcwbIncfChxBErzc+xdSQqF3kSg61sBgEThL6x6
	 LpXnkjgvS5wShhVVt1PWil8GSg4HBUEn7N2Wzqt4p3jkp0TjbQC/eceiLBacHvS1Nj
	 rA4BDcIN2k08KOjG90wA7dPVurYEyLStBLM38yMR8BqAJ58+aww//2dJoSYA6NO+WC
	 rC3ABaUQlinVg==
From: Tejun Heo <tj@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Oleg Nesterov <oleg@redhat.com>,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	Zhan Xusheng <zhanxusheng1024@gmail.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 04/13] cgroup: Add css_task_iter_clear_cur_cset()
Date: Tue, 15 Dec 2026 10:53:33 -1000
Message-ID: <20261215205342.1042564-5-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215205342.1042564-1-tj@kernel.org>
References: <20261215205342.1042564-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: EB6C04000A
X-Stat-Signature: aro583sccz77bxz4rcngaoxpm5udbrad
X-Rspam-User:
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797368027-704718
X-HE-Meta: U2FsdGVkX1+G6GBmbWfABjhzHdUl3RuZYzCsyOMjFDKXT4vsJbf2KYvCNkT+FskeIHNnTFkHG7kVtyCw3ZkV+Qwq/UJ4+x8oeP/NMjfVnZapY0p6RdRTawAzwvpL1ljEVOJDwvVrKZZA5MF4TjWTrhrDuZmucg339yd7UVPDt379xAkhErqOA/1QkP/nxqWh+lFj3b8a7q6b9Xu+Ha107TLhbpfzfamS+65GyoVS1cvCAq4NTK11w0b/c9uPOf+YLV2EJZtO/1M6Ygv3JEeLZyaz0R7UHzgY91AIted2lua9X/Vb7eD1I4zb32vIfIVN9LUCu8TReA86h4lC7KkJ1jush3InF0q6bYB/OW0wXAL4xK90N2j5XMEnun2Oc3kSwgI0MN+MxJS2+IbyEb/JYp5BSSDsvUJ3ENz+5HibEtFUzB/RDHjCMe3LsUfbqf9D1+dd3U8/NwZ/UhZKoyaP+1YnHSznLULUVQ8oMZgkLJkRTHkf9LT9kWTI2UHhXg9XRtt9m2DWZkHqHbGh3q5p8XTso8lUI0RTEv55OgYEoyRaaWrOskju+M9C789AVjhC01MOCvxVCmRdJwqPaq89yAeWst53wMYFZYkWnenAOYGM9Ja8snKQX/t0GUjbXAm8eCTe60keDeq/Gxkd6iSqZ6O64H/6nHHPUVWKy+X07bp0Xhzmc8OEUSgP6FMriq39aW74ZW5Bx5XeJJs523VFFBBl39sGJqaUVhkIOVncfchwNLjWgNEMeGnwG6OqiXKr/K+n42ZydyOCxuDSMm8wDr+zqE/kvo9pmhmT7GpP5FwMug8RNHs6zgJsDXPeuZgYmgR21SPqcCqIx6hGRx3QmsqIH7+oALLWPUEBQaQ3tJ7OQi51yUvisA/xQ1bMp22kxqh0VkJLfOoHA4DuvpRdGRUJY16ve4lopVNC4IW4+LoXmuankEZjUY558D5AUVFaYQLN94Vg5G1+/01p246
 V2nEI+gG
 +BSugPgvj4zJmSV0f7OYXrxvmqHa8kb4sp+x5sD9gesOfIbvqNWNrleU4j+vhKbhs2E8vMdRjjMujecf70pR6rkqX0gLI+/MCQ3lGgfHhS26EgG+D3x7K/dshF/r5RaG6cP/WRwQr7V9uTJkMj+zCJs7AVXMNVBHE020fcmVIKPCH5Ja+jf9L/4chUqKR7JwdcS7GOMeQIHYSFqXnstxbZ+mCU0PqWZM+GUYKOJp6wMcvwF2wZrC0zScUo4S3Sv4vg0b74Tq6u1nSFsr3lY45DUMzeRVNIVECXkcpAeifPaZkBp0wlpQeuGBzsqSIrS8b5SwYX2JL/w5pifA6kOTx+m7jYT61E3Q5+PrFqYFW8XL78iY+3hVTNqld/ksS9EJmUmBzDtFPuPVaIxf+EPvNMu+vo+A26gE3F9Yx0Yv6iSxdsiZV2laWqIypBPSb6I9o7f5Ns8RdAaYcAeHKwhuZF1X799IwzsxVRRQLz7nATOKYJNiZFHhxgU5mzuCRckVq+Ipw5ZGU4+h3A/FbD2p5pk40mQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

css_task_iter pins the css_set it is walking and links itself on the
css_set's ->task_iters so that a leaving task can be skipped. This is undone
in three places: where the iterator moves on to the next css_set, at the end
of the walk and in css_task_iter_end().

Gather them into css_task_iter_clear_cur_cset(), which also clears
->task_pos as it points into the css_set. This will make it easier to
separate the walking of css_sets from css_task_iter. No functional change.

Signed-off-by: Tejun Heo <tj@kernel.org>
Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
 kernel/cgroup/cgroup.c | 33 +++++++++++++++++++++------------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 7d2f08887118..5268f430bf37 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -5326,6 +5326,24 @@ bool css_has_online_children(struct cgroup_subsys_state *css)
 	return ret;
 }
 
+/**
+ * css_task_iter_clear_cur_cset - Drop the css_set a task iterator is walking
+ * @it: the iterator of interest
+ *
+ * Unregister @it from the css_set it is walking, if any, and unpin the css_set.
+ */
+static void css_task_iter_clear_cur_cset(struct css_task_iter *it)
+{
+	lockdep_assert_held(&css_set_lock);
+
+	if (it->cur_cset) {
+		list_del(&it->iters_node);
+		put_css_set_locked(it->cur_cset);
+		it->cur_cset = NULL;
+	}
+	it->task_pos = NULL;
+}
+
 static struct css_set *css_task_iter_next_css_set(struct css_task_iter *it)
 {
 	struct list_head *l;
@@ -5392,18 +5410,13 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
 
 	cset = css_task_iter_next_css_set(it);
 	if (!cset) {
-		it->task_pos = NULL;
 		/*
 		 * The walk is over. Drop the css_sets now as the iterator may
 		 * stay around for long, e.g. in an open cgroup.procs file
 		 * which was read to the end, and would keep them from being
 		 * freed.
 		 */
-		if (it->cur_cset) {
-			list_del(&it->iters_node);
-			put_css_set_locked(it->cur_cset);
-			it->cur_cset = NULL;
-		}
+		css_task_iter_clear_cur_cset(it);
 		if (it->cur_dcset) {
 			put_css_set_locked(it->cur_dcset);
 			it->cur_dcset = NULL;
@@ -5426,10 +5439,7 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
 	 * walked and making css_set_move_task() advance iterators whose
 	 * next task is leaving.
 	 */
-	if (it->cur_cset) {
-		list_del(&it->iters_node);
-		put_css_set_locked(it->cur_cset);
-	}
+	css_task_iter_clear_cur_cset(it);
 	get_css_set(cset);
 	it->cur_cset = cset;
 	list_add(&it->iters_node, &cset->task_iters);
@@ -5600,8 +5610,7 @@ void css_task_iter_end(struct css_task_iter *it)
 
 	if (it->cur_cset) {
 		spin_lock_irqsave(&css_set_lock, irqflags);
-		list_del(&it->iters_node);
-		put_css_set_locked(it->cur_cset);
+		css_task_iter_clear_cur_cset(it);
 		spin_unlock_irqrestore(&css_set_lock, irqflags);
 	}
 
-- 
2.56.1


