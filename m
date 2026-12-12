Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DFCA8606A335
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1K96Cbw
Received: by kanga.kvack.org (Postfix)
	id 1E0096B05B6; Fri, 11 Dec 2026 20:30:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 144D56B05B7; Fri, 11 Dec 2026 20:30:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED89A6B05B9; Fri, 11 Dec 2026 20:30:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C49226B05B8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:30:36 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 266AB1A0B75
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:36 +0000 (UTC)
X-FDA: 85533601272.01.E66A91F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 837B414000C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:34 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S1K96Cbw;
	spf=pass (imf09.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797039034;
	b=SztV/Uln3ddtw1qhbi6E0/6ErDvrSGKNnm1xohRHlmcHtGnJ5tPQhs6hIjNtkwBDkdQmb6
	/1/8DUKbhlZzlLGQUyTu6SPRHYUNeypa6+LKpjveTPPlEJ7v6sT21Ftz1OnjSnZkHv1HVU
	8Zqv7Mf3jOLoXcLtclGJbYZP1qPkXas=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797039034;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KnKfAH6NXS2a6D9B5QYCo1MNhee0dx88apUO/O7c7cQ=;
	b=c5j2IWwNaqHghBwSVQjaOO18/z4kuNlVX8awns8WcKMoVwq0GvjBLrZugD/gUyoT3basD7
	nwQzjlFPlcbUcHnxxWgPAxIwV2C/cLIORtnrpSebQI3nrKIiBGnL7hqub0tQGclLLSf41W
	bAAdi5YRBXZygJoaFi2z6Oqt0ul9YtI=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S1K96Cbw;
	spf=pass (imf09.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C73B643C8F;
	Sat, 12 Dec 2026 01:30:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F8831F01573;
	Sat, 12 Dec 2026 01:30:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039033;
	bh=KnKfAH6NXS2a6D9B5QYCo1MNhee0dx88apUO/O7c7cQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S1K96CbwYaVmE2+MXnh0SmHIdrASVPvPYr5p2ifaOLS7EMH+gBD06+EDIpRpu1orC
	 E4y+gd4atO4mclodMUhigIFumTIJvz1oOxz37XNjqQROIo6PVOrOEGPQRy1A+bdGU/
	 whOQgW8bcZnHh7kzY9mCJC1zeKIOQvu6E3MClvp/dXfXs8t2Jvm3FR8w6/U4mwP35S
	 pes7E7OztanG7wAehH1dE4LGTcmladkfc1tLhAlhPCOktfzNvDNkkGCYSAdsmmlUOO
	 a5IHwzv91g6mKef78pY9dPAlQi2yHgB32OZhgPo270ZPSLB1freM010re0CZDlg+rC
	 r0bZjvJ3YW6aA==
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
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 04/13] cgroup: Add css_task_iter_clear_cur_cset()
Date: Fri, 11 Dec 2026 15:30:19 -1000
Message-ID: <20261212013028.2105011-5-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212013028.2105011-1-tj@kernel.org>
References: <20261212013028.2105011-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 9114feoipwdsuf64dswfww47pxiepu7m
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 837B414000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1797039034-642055
X-HE-Meta: U2FsdGVkX180bIsSeMT0LR6Ij1Us/iM8RFSINzBdETs2AC6dcacvKM7fo3WRLcANe/iCkm7CU/ojQdHeT6CLNOhOTzdV0a4De5ghSDaSQmh/Q26nFAYjI4QG3eptxpGjE0Irj6aQjgd2dWmySmSH3rktkYGqAz1FdMBswuJ/K+XHXwgTvhqHod2ZlKgjP6d8/aJtFds9TkmwnmI65n4MH6i7CcmqIM1iNvRpVUYNOutrt4qto3eUaWwUFmh1ZXkNrwolan4atkedT/4hky4yqYyu8rvZu1fcY8V3TZ6hMyEAOJga1cAjo5Oe/TOYkaGrrwjytKCJrmCr/MQKdiebFaX5WVxfh1GeB8jwOSoohjWpiAs4Rw47I/vUXphnsmxOtTUr0q9ZOCdavevXUqZxNZn+KfZswoRA/Wsm3xWp+hwM5KeY5kOB4wDUzTCBdfT09oxlvv2K011UIiBvWMiK8+Vixp88KCuNmnb9tu//6qYpis8EzUaIdSkImNsNWDBKDwU2HOfxIuwHW52I2JdGU0J4cI+VbyHRXS/dt/PX9J/gJdJiFs4hTdvLbjlpKoPP0QqE57kqwpOQ3UCjGNpvNt5rltjRvhHPv2FS5MrNZwyvL8DEi8O9toTmAGoKbRJd1yz/orjjErkdTx6j35Jj+bzei6xDWYKjRnxeb0Y6qVqf98iyQWZH2jTc1yEWXekBhliISZWDsvJBZZ04LKIOGc0rRxXyWIHWmPjo9pDfbipdsIYxK4tjyzwgh1sAf5KaLWSfNtU8KzO6TWqYCQW3M881Vd/M/5SGMnVPlE/yF5WFBX5k++1zMe8yaHsa5Si/JASOMGd99v5O9MhRODbZgEvfBE3UTQ4TawJ4Cfp6x2OT+F9bsg8ao0XNO+SOGfiIB9LJEdJ6Y/bBiL5gS1KshSDq9PbcGR8WW4E8zaumwyKJ+e90qB1Y9tjacQkeEqbNTZzx9T3Feo69xYgKVDi
 0IKg1J6B
 6fTuj5ycvj+rY0a1PCfkvoCQRqS1fHHJgsWl4QtkeZOt54iUE9X89KfVPkE8ntsmbbe1tInsfbUcH9rRtvDh955Vv94cswW147B/AYDybg9z2nMPexYf6B9XVQJxwl6aEeRK+FWroluscYUY7Q8AUC50nDnhwSKpChkErjaMMTLrNimy1ksVQapOXlv4k70F5AAJQtsN9h9zy32tJY+z4skVrjpbo6TieaMFV0V/IhgF2Cf7LBHcBP0qSUv3WQyR2Im2wEk4nVPqYwfNGROfc1t6mXsgnxeRDBq8QE/o1ALcFqczklHe3+X6VNRYqMlfy5TOtml64zNmir6Iwlu2R4oy+WKgzbcoWyyu9vBsdUa97QNtcC/4Y+g4Q1eJ+0thNvAFTFd7G8FnYggC8h9AHF9jZMjvIg/SaaOxufoupBZ8bkbOxSbWBbbdHhOklQoqJVg84siuSzusG8vFsYWSvA2ce8SdyyeB+maGEfMmRtHDjJuPirYREqdllH+zOKqjEypiD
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


