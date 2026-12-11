Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3DF0606A334
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jjyJ3B+W
Received: by kanga.kvack.org (Postfix)
	id 9BA5D6B05B1; Thu, 10 Dec 2026 22:25:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 991846B05B2; Thu, 10 Dec 2026 22:25:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8CEB86B05B3; Thu, 10 Dec 2026 22:25:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1A7916B05B1
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:25:37 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 70A93A098D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:25:36 +0000 (UTC)
X-FDA: 85530262272.27.6747C43
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 8CB9A100008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:25:34 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=jjyJ3B+W;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796959534;
	b=lV4oxcLhYe8DNerFMwGW2hiAy/oW/POKpGMwC6Qk+3G8CHIM/hkMDlL5JMiMe/qLgiAUyI
	oGt7lRKVX7DJkvhCfNp7sqGOuBF9FL1ppVOKq6yPQgqneufI5DEeNZ55EhgI0PAzLBosum
	T1P/Rtbo3ECVM/Tjrk+BqQf3G6okvq0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796959534;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=785dvHWOSrDshhgaJQbDh96xk/xOp2RFuxMd5b/O46Q=;
	b=Tzf5XDj84oxQKLWFr7VWcPo2FjSUrtErKCyPN954PZi2MUrnwNkyfwUv1pX5X58N4f1TBn
	OYCUMLRQcAT4WvXE4ekykI/ULW5D1j1C0RhWIZDEArlJmJgSWF++zZaCDbsQ9CE9srLzmu
	VuoD5+3Fojub58MEXovgFe6H0jL0a1A=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=jjyJ3B+W;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E6A4444393;
	Fri, 11 Dec 2026 03:25:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4740F1F0092B;
	Fri, 11 Dec 2026 03:25:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796959532;
	bh=785dvHWOSrDshhgaJQbDh96xk/xOp2RFuxMd5b/O46Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jjyJ3B+W1VzsUOdx4l8NPxmmHfSnS2WuJ/2S0FSf2W7pdJYFcBUtpe+qNV8/o9SdQ
	 C2lZHf9yMGDZz69z0/+Ou20zub6p6x3Zs1gWtTc9QSXlbUk7Dfnj4heIO1YKidoOtO
	 QL1quYwcuZzXrIMmDtOFV6CEVXqzJw3l75NEwO18=
Date: Thu, 10 Dec 2026 19:25:31 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Muchun Song <muchun.song@linux.dev>
Cc: Hui Zhu <hui.zhu@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>,
 stable@vger.kernel.org
Subject: Re: [PATCH] Revert
 "mm: memcg: skip the RCU lock when the memcg is not dying"
Message-Id: <20261210192531.eab18d91d2400ef411dde389@linux-foundation.org>
In-Reply-To: <5DB37449-98A0-4755-A3E9-0BA487BED23C@linux.dev>
References: <20261210083855.482119-1-hui.zhu@linux.dev>
	<20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
	<5DB37449-98A0-4755-A3E9-0BA487BED23C@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: a73s9xnsbqgzrdpbrfdqty7j94tyud3z
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8CB9A100008
X-Rspamd-Server: rspam07
X-HE-Tag: 1796959534-317915
X-HE-Meta: U2FsdGVkX19is8g9Ce9gkF3VufjoKUflclSusLps4G5uN0gL9WKrck0ZgeZECYT/4Xhx5VjrzLfrMeRBahMI0OVHcYTPDDOWUNbkrbc2+2hAGPWXvlD7rQ00csbyfuhv50NMEc0QdVOXIG0OHbeePvUIqcHArZ8Ozfxxgi4Egx7gAdBiCP8PEkww6c686CzW4eCGxJO0UDyL8B2/o0B7pg/QhuvbtZt5wvydLPUNKpaQZ08xAFxe1FY4DevWlH/O7hy2c+9PMA0ixz1hCADkF1RC51Emdlxs70U2iMpF+Fdddb0R9kmxrf1wOgUg0qgWrgie5rnad8CdfnWaYDS8MAAV7uPoo7AC0Ln8wEu96Sp9M4jHrW1z5Nfh9XZfJ9DNu4b4ms7fu3phHjbrRMXNn/HemgtKdhpCBEsOE9Lj3aSdrMLOqeSsreWRfd8p8CbdpvW65MRDhJTQF7sZ7HPOwWifdJ+sId6Sh8H0QgciP1WO59Yx0YBEZVx/8AEOpKYQ/dNP0KWg6FBRISAk8AjNT07TRO3Fo7u78z8wqQeyfrfZwzjTzac4ggctujW2j1nCB1FpeqtMI4UlNmdEIFHvk95No6QkTB63XJx2f3GVHlvL5duUzevTpT6mbbt3bAC+MkaMCjVEyz+JHmKkdLc+4sKkgCB3ZUgqWrS6V7NXEPvtFyi12DNyMNgh5r4IJq60O+BuFk8Yl5QH5tfDougJ5rN8hTmScxeTQ7aMhqkNAaqRDtkVkldLfT87XjqCjoJPv+Jp4IYs15uXxWeTfQQ2OC3VWjXVRuDpREDim4Fn++2faQa7EGaTj6jxPHZO+gIgtdWkmGIZLYo0Gz9AiMuqzShqmDYm/z3/wItw57DJz5yq9Sm02h7vZa4rPNNmb7YiO075d6aJEGgO/x7meTD0oCCplVI8tiUwssB/cUbnYZy9uDxtkxVXLOQtPWdCY+WhjpN7Ah98Rp8uH4py7gd
 lNn5pkED
 KpfCzZ717/yiHYtGcKIjQkKz0aQJj5CI2iw2P/zOA/zcjvnxlCp4kGLnJp6vym0usDzrkq4JUqlOuT1GkXx2z9JKXSJZaxmMhozbGwtVVqnnuz98d/mFMT4THLOb0GmPEOYpKYjRUGvgo6y/BtE+24kcoSkDGVTiOPvsSgAi/B7lYIU3AatzPN5IOntAnfwYWmeZZ/7xcKtaqUABiC/mhsHiTr3Of6ngAAmOOzCuMBhXoVKOQ/tt5nte7qrSTkfdY5sf0XcZBDeYwW6nEh3Id9AI1M9sKZn/Gu7TSrmTU2wBNJoAK0xok2UXV+xE8Pa4RP9ykQWoQwo8y0he9/LewgS0RusES4IviLd+gThyrg545bojnX8aWJ45aBa+GzxGsK7Nj4nAhfsKS0T7TS+Hr552jSZim+vWzHtM/+/V0Ndws3gDfW21vbXuwwV4VptOpcCrIjp77awx4N90P/DuXXojXXjjDJv/7UFpVAcczvslMDxErBkvBvjKpyyJGNDv/IYBxOoiJ/IBAW1bJNTTsG5KJygaMHVKCo52HiedTHcJ/YWpc7grTTIst7jkW19EHCx7oGMVxmBtIOlEAeX1HHcFe1aE+1ujrolpadmWLteSziLuG62rw8cR6DCbVowdHW/AAK08E9g74o0E3oVplfeZ8qVKkpRKTQEo8ZdtQgjOovN0N6V3PuhYCniP4vsjfMU1tmaDkM1p1HD14h3qxEJCFaaxusm+FT4HwvTUbna2CvkqDkW5IOcF2fw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 10:31:39 +0800 Muchun Song <muchun.song@linux.dev> wrote:

> 
> 
> > argh.
> > 
> > Please have that empathy thing.  Understand that your recipients are
> > humans who are buried in this llm-generated-etc.
> > 
> > The first thing we humans ask is "why should I care".  So tell us! 
> > Right there in the first paragraph in three lines or less!
> > 
> > Fortunately we recipients have LLMs too.  With some prodding, mine
> > produced this changelog:
> > 
> > : A memcg stat update which races with removal of that memcg can be lost
> > : on preemptible kernels, leaving the parent's cgroup v1 memory.stat and
> > : workingset shadow-node counts slightly off for good.  Found by Sashiko.
> > : 
> > : This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
> > : 
> > : That commit stopped taking rcu_read_lock() when the memcg is not dying.
> > : With CONFIG_PREEMPT_RCU the task can then be preempted between that
> > : check and the stat update.  The grace period which the css kill path
> > : waits for ends, reparent_state_local() moves the memcg's local stats to
> > : the parent and the update lands in the dead memcg.
> > : 
> > : Disabling preemption across the check and the update also fixes this,
> > : but it measured 0.5% slower than the revert.
> > 
> > What do we think of that replacement?
> 
> Great.

Right.  I pasted in Harry's version instead :)

> Ever since AI came along, people's commit messages seem to carry way
> more information, making them really hard to read.

In some ways.  It used to be the case that a large part of my life was
trying to turn non-English-speaking people's changelogs into something
which I (and hopefully others) could understand.  No longer a problem!

I think the LLM-generated wall-of-words is potentially useful, but only
to other LLMs.  So a happy compromise would be for us to put
human-compatible text in the changelog and place the LLM stuff below
the "---".  So recipients can then paste the whole thing into their own
LLM and prod, poke, ask questions, seek alternatives, check prior
mailing list discussions, etc.


Here's what I queued:

From: Hui Zhu <zhuhui@kylinos.cn>
Subject: Revert "mm: memcg: skip the RCU lock when the memcg is not dying"
Date: Thu, 10 Dec 2026 16:38:55 +0800

This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.

Commit 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is
not dying") assumed that the RCU read lock is only needed for the walk
from a dying memcg up to a non-dying ancestor, and skipped the RCU read
lock when the memcg is not dying.

The commit overlooked that the RCU read lock is required to guarantee
that non-hierarchical stats are reparented and do not get lost. As a
result, it broke the ordering between stat updates and reparenting.

The sequence of memcg offlining is as follows:

  1. Set CSS_DYING
  2. Wait for RCU grace period
  3. Do reparenting via mem_cgroup_css_offline()

Paired with rcu_read_lock()/rcu_read_unlock() in the stat update path,
this guarantees that either:

  1) the updater sees CSS_DYING flag and redirects it to the first
     non-dying ancestor, or

  2) the update is applied to a memcg that may be dying, but if the
     memcg dies in the meantime, RCU guarantees that the update
     completes before reparenting, so it is reparented correctly.

Without RCU, reparenting can complete between the dying check and the
stat update, and the update is then lost in the dying memcg because its
stats have already been moved to the parent.

Revert the commit to ensure non-hierarchical stats do not get lost.

[harry@kernel.org: redo changelog]
Link: https://patch.msgid.link/20261210083855.482119-1-hui.zhu@linux.dev
Fixes: 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is not dying")
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Muchun Song <muchun.song@linux.dev>
Closes: https://sashiko.dev/#/bug/linux-af13cf54-9e88-4cbe-98b0-9232cb232a7a
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: <stable@vger.kernel.org>

 mm/memcontrol.c |   14 --------------
 1 file changed, 14 deletions(-)

--- a/mm/memcontrol.c~revert-mm-memcg-skip-the-rcu-lock-when-the-memcg-is-not-dying
+++ a/mm/memcontrol.c
@@ -915,17 +915,6 @@ static long memcg_state_val_in_pages(int
 static inline struct mem_cgroup *
 get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked)
 {
-	/*
-	 * Fast path: the caller holds a reference to @memcg, so reading
-	 * its CSS_DYING flag without the RCU lock is safe.  The RCU lock
-	 * is only needed to walk up to a non-dying ancestor, which
-	 * happens only while a memcg is actually being offlined.
-	 */
-	if (!memcg_is_dying(memcg)) {
-		*rcu_locked = false;
-		return memcg;
-	}
-
 	rcu_read_lock();
 	*rcu_locked = true;
 
@@ -937,9 +926,6 @@ get_non_dying_memcg_start(struct mem_cgr
 
 static inline void get_non_dying_memcg_end(bool rcu_locked)
 {
-	if (!rcu_locked)
-		return;
-
 	rcu_read_unlock();
 }
 
_


