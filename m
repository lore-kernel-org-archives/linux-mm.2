Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02CAA606A33B
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=QKAuY6OR;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Yv2s9RJm;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=QKAuY6OR;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Yv2s9RJm
Received: by kanga.kvack.org (Postfix)
	id 4E8D06B05CA; Tue,  1 Dec 2026 09:35:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4BF586B05CE; Tue,  1 Dec 2026 09:35:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 386866B05CD; Tue,  1 Dec 2026 09:35:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BD97E6B05CE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:35:39 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2481DA8B2F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:35:39 +0000 (UTC)
X-FDA: 85495662798.13.B9CD81D
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf11.hostedemail.com (Postfix) with ESMTP id 88ED240008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:35:36 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=QKAuY6OR;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=Yv2s9RJm;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=QKAuY6OR;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=Yv2s9RJm;
	dmarc=none;
	spf=pass (imf11.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796135736;
	b=O3ZmgBj++nN9rSgHY3ImJuuhIpiqgWJuHQN+2EvCUIm1w7s0VVDR7qClspMbhW5mI3vIhr
	iMWS2eH8EkVKqn2TvmsiHDoGZ+KFtyl7Bk63OdsRC+Ztz8U79+EUPJ68ciwdCMle0CVLg+
	yXsR+ZkCdPhSHy3x6CCnqWRrsXlw7Qk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796135736;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BirWYkTehAUqeERTOxeGbr/7Oy0d4FXIgyhMXDXyzb4=;
	b=2x4aTCwXxvZ8Rx0pUPBD4ZjctUJVR1ubPQU69BG/yqTvY0bb0R0FVh5ZRYwy7F490hTYNx
	TT/+txMDaU4VjMGbrDMjpiQLOvhZzdz7DzR6QrL4y8foGdENImQaK0fv422vEpyXw08GyJ
	Q2WeIoM4zZ9p26tkjBvpmyBT6ywKjw0=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=QKAuY6OR;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=Yv2s9RJm;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=QKAuY6OR;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=Yv2s9RJm;
	dmarc=none;
	spf=pass (imf11.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 4C8421F78D;
	Tue,  1 Dec 2026 14:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796135735; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BirWYkTehAUqeERTOxeGbr/7Oy0d4FXIgyhMXDXyzb4=;
	b=QKAuY6ORf+xgYLWOlVc+iAyJ1bohQmEROmexhT4IXvDiw130hJ74Jkz1qYidBYnE+vEzAw
	To1ka5ra09UE3Ckrsm89RBNdHT5hrrYqVn3oGpd7PL54LOZGFviA7gr4aOy9N+LDtckSDm
	oZu5aEx8KZupi4+VpLmfMrwnuQgne3w=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796135735;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BirWYkTehAUqeERTOxeGbr/7Oy0d4FXIgyhMXDXyzb4=;
	b=Yv2s9RJmxN8LzA62gIijSwSIGZFl/TkZDH0FHqMCQFrDnNsVRM6ZvvhxCGVSJ7QwHPFgk8
	HbwZ1ihfxurYaWAw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796135735; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BirWYkTehAUqeERTOxeGbr/7Oy0d4FXIgyhMXDXyzb4=;
	b=QKAuY6ORf+xgYLWOlVc+iAyJ1bohQmEROmexhT4IXvDiw130hJ74Jkz1qYidBYnE+vEzAw
	To1ka5ra09UE3Ckrsm89RBNdHT5hrrYqVn3oGpd7PL54LOZGFviA7gr4aOy9N+LDtckSDm
	oZu5aEx8KZupi4+VpLmfMrwnuQgne3w=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796135735;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BirWYkTehAUqeERTOxeGbr/7Oy0d4FXIgyhMXDXyzb4=;
	b=Yv2s9RJmxN8LzA62gIijSwSIGZFl/TkZDH0FHqMCQFrDnNsVRM6ZvvhxCGVSJ7QwHPFgk8
	HbwZ1ihfxurYaWAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 13D2D1375D;
	Tue,  1 Dec 2026 14:35:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id KmQYNzXbDmsFVQAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 14:35:34 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 28BBC51549; Tue, 01 Dec 2026 15:35:33 +0100 (CET)
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: <linux-fsdevel@vger.kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	<linux-mm@kvack.org>,
	Mikhail Rudenko <xyzzy@yandex-team.ru>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	Jan Kara <jack@suse.cz>
Subject: [PATCH v5 7/8] fs: Add throttling to deferred inode reclaim
Date: Tue,  1 Dec 2026 15:35:09 +0100
Message-ID: <20261201143522.483168-15-jack@suse.cz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201105733.18997-1-jack@suse.cz>
References: <20261201105733.18997-1-jack@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9859; i=jack@suse.cz; h=from:subject; bh=rkFGZhS8FcyppHz1mzzyWEAcFFGT8imYlGYhoRQxHi8=; b=owEBbQGS/pANAwAIAZydqgc/ZEDZAcsmYgBrDtsvPoTvAqb4PFfOa4h5hsdjQF9Hs0cIiNhL2 s5fe1mRyfaJATMEAAEIAB0WIQSrWdEr1p4yirVVKBycnaoHP2RA2QUCaw7bLwAKCRCcnaoHP2RA 2f84B/9CzAQ3mwdVmCYCnqq/8MXYi055RUr3OTUHh/p8V/Bo2j6Ep5AFce75etBaYkSBkQuFNWP PYX9ioC3+cSMhdKPRI+w87ndnoJ6roDKQU4ac8GX6ctBmjTfUlhuuFVmkHjr5Dagg73haaULnWZ 8424s6yDvEpKvVDTYsYJwTPb6hFOweum3/53oejTdE4YZj9ojDOhh+YFyws92DIenWAMKuiy5Z/ l839vqQ02LEFa25u0CYLxzZd3IyIAwV6RYaDLVVTeZSsCSpimVjWFpLJ8P/8XC12qRFyE5AjBDH fxESML4xVPepsaXBz5Oi9f86oSk8VMAUGXkuvW1XwyxEX8jD
X-Developer-Key: i=jack@suse.cz; a=openpgp; fpr=93C6099A142276A28BBE35D815BC833443038D8C
Content-Transfer-Encoding: 8bit
X-Spam-Level: 
X-Spam-Score: -15.80
X-Stat-Signature: 6cxzxk8q1cexzek8whx6nute6d9pfgiw
X-Rspamd-Queue-Id: 88ED240008
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796135736-349736
X-HE-Meta: U2FsdGVkX18Dx3pHh1aAiarDownDp287WCaO0jlvgscq1coAihJIcenf0hT3goJ0h/fx3km/HFvlqYeHt2kZp+iEVwnQXtrMAsFUgW068ejNHY7Z8Q2CNB/fpc+f6YelphwdHifhuGkBSRfYgGfJWI+J88Xm9hSgvJOvzd9j7suM1pnLyqu7kKQlsaYdjNm2Pg1Cx1qU8Ll+/Ru5F0lZiF8TN3qrALLolAJ+z/81GX8UyGfUo7046AtH+XzFDZKwCDbSXXl+B17aRKwfyWnm9s8LYW3lRBGYv9sWR5Pw+IgXuOZByRgcnbBiKAku/gWmi6Ysoxma4ON4bGa7OV8Nnvd9JTgpH6xfGOPfgbh+3N/y3E/YxhB7fcD/tdsJ5AGdRagXKcVP5tX2/WyVwaBxOd/8XoFJtVOmTqdISpz2uSis6x0hqRKeuWtGrRfoeVS+CxfHK3taqgZjXe25I+7R08RLVB9zcDe79zjJbpqtasGteTuV+NSmfYoTWbKIZ/IdVLKNezO0N5d9IgvanYYcOV87nUQW3wZZHeJL1xaKwbL5lPIm136HVfCxkAN2ebOhYdz12WTHZP/y42OSj0grWgVccTphl3jcz1Xr9oXwscfHuZM0CwNX3SXPr/gkHs6a8zBbJkf4j6AT54/nlPU+PiEf2nBsAPpFNePI2p7pP+6z02fNWv/kWdwBC9jJvMXNZYhggYZo8AmA9tmbHnYDMXVSlzaW6mtYzdC1bRF6ibU6m0taQKFZOdnNmXL2Xd9kpCRrzBZrR2OtD06uGhKSx2KBE+GyFpAY5MXHp6tG2P0piZQIp4D338XFTzIGN3guA47BpNnRM9XdpSs7eJyhqB6++EEAf3qAC3m3oTmsDNpMQZadAAiiF+q36nuybtioWrVdKNAmdmav7cHzfbPyu8v44G5K1eWMcJqQVbh2w904MSU8f3VeO3NLGZXl0+K+fih4m0ZUNm5esdm7oYP
 GgCe1LKc
 4WdtpEau+M6vVVOr9nbcgN4W334cZjgICH+eiSXVNfquyppA3Jw2O/7KKvtTsvBUtA75q3Xt27WGiD8ecvaVbojgKFrGT2wPNVclRj3w3hOTVLer3sX11otIMyQINmsATZudEqnHAJL6G9GDvcsuwN2o6BXahyqqz8wOlmWIoeSbo77TCWJrfGLQi/qZjC8QqN6xSTBMnqiOcqY+ejBQGtPFgkx2DpC3WitpYcg8OqQCyGfJRdao98TnhTpPqYeuVpg8G7BGuzf80NZu0XD2d9CfYzgaNw9zvYkKgZGsHV/htQYTjcoW291ujl82n9m+0cy1EtD+q8HrdwWFcvNPPeIcBmevvKDImX8V8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Deferring difficult inode reclaim from prune_icache_sb() to a workqueue
removes the natural feedback loop of blocking tasks in direct reclaim
until they make space for new allocations. This can result in the list
of deferred inodes to grow beyond any bounds and possibly push the
machine to a reclaim storm or OOM.

Add a throttling mechanism that makes tasks calling
mark_inode_reclaim_deferred() wait on exit to userspace if the number of
deferred inodes to reclaim for a superblock grows over limit. We measure
average time it takes to reclaim inode on deferred list for a superblock
and block tasks proportionally to that.

The mechanism to block tasks on exit to userspace is a bit simplistic
but I don't expect more than one inode to be deferred per syscall and I
expect throttling to be rare so it should be fine. If we wanted
something more advanced, we could store the delay in task_struct and
just wait for it when returning to userspace similarly as blkcg
throttling does it but so far I consider the space in task_struct a
waste for this purpose.

Signed-off-by: Jan Kara <jack@suse.cz>
---
 fs/inode.c                       | 150 ++++++++++++++++++++++++++++---
 include/linux/fs/super_types.h   |   2 +
 include/trace/events/writeback.h |  51 +++++++++++
 3 files changed, 189 insertions(+), 14 deletions(-)

diff --git a/fs/inode.c b/fs/inode.c
index 5cc36e3df2e8..6b9c63f21307 100644
--- a/fs/inode.c
+++ b/fs/inode.c
@@ -23,6 +23,7 @@
 #include <linux/rw_hint.h>
 #include <linux/seq_file.h>
 #include <linux/debugfs.h>
+#include <linux/task_work.h>
 #include <trace/events/writeback.h>
 #define CREATE_TRACE_POINTS
 #include <trace/events/timestamp.h>
@@ -1143,23 +1144,55 @@ static int get_inode_reclaim_batch(int *id, struct list_head *list)
 	return count;
 }
 
+static void inode_reclaim_update_stat(struct super_block *sb, unsigned int n,
+				      u64 start)
+{
+	u64 delay;
+
+	delay = div_u64(ktime_get_ns() - start, n);
+	/*
+	 * Smooth delay updates with exponential moving average. Updates can
+	 * get lost if workers race but we don't really care.
+	 */
+	WRITE_ONCE(sb->s_deferred_reclaim_delay,
+		   (63 * READ_ONCE(sb->s_deferred_reclaim_delay) + delay) / 64);
+
+	trace_inode_reclaim_update_stat(sb, n, delay,
+				READ_ONCE(sb->s_deferred_reclaim_delay));
+}
+
+static void sb_deferred_reclaim_put(struct super_block *sb, int n)
+{
+	/*
+	 * The elevated s_deferred_reclaim_count keeps sb alive until we drop
+	 * it. Use RCU to make sure sb isn't freed before the wakeup.
+	 */
+	rcu_read_lock();
+	if (!atomic_sub_return(n, &sb->s_deferred_reclaim_count))
+		wake_up_var(&sb->s_deferred_reclaim_count);
+	rcu_read_unlock();
+}
 
 static void inode_reclaim_deferred(struct work_struct *work)
 {
 	struct inode *inode;
 	LIST_HEAD(inode_batch);
+	u64 start;
+	int id, count;
+	struct super_block *sb;
+
 	/*
 	 * We start with the list corresponding to the work but rolling a dice
 	 * would work as well
 	 */
-	int id = work - deferred_reclaim.work;
+	id = work - deferred_reclaim.work;
 
 	while (1) {
 		if (!get_inode_reclaim_batch(&id, &inode_batch))
 			break;
-		while (!list_empty(&inode_batch)) {
-			struct super_block *sb;
+		sb = NULL;
 
+		while (!list_empty(&inode_batch)) {
 			/*
 			 * inode_batch list is private and I_FREEING flags
 			 * protect us from anybody else trying to remove the
@@ -1167,20 +1200,27 @@ static void inode_reclaim_deferred(struct work_struct *work)
 			 */
 			inode = list_first_entry(&inode_batch, struct inode,
 						 i_lru);
+			if (inode->i_sb != sb) {
+				if (sb) {
+					inode_reclaim_update_stat(sb, count,
+								  start);
+					sb_deferred_reclaim_put(sb, count);
+				}
+
+				sb = inode->i_sb;
+				count = 0;
+				start = ktime_get_ns();
+			}
+			count++;
 			list_del_init(&inode->i_lru);
-			sb = inode->i_sb;
 			evict(inode);
-			/*
-			 * The elevated s_deferred_reclaim_count keeps sb alive
-			 * until we drop it. Use RCU to keep sb alive until
-			 * the wakeup is done.
-			 */
-			rcu_read_lock();
-			if (atomic_dec_and_test(&sb->s_deferred_reclaim_count))
-				wake_up_var(&sb->s_deferred_reclaim_count);
-			rcu_read_unlock();
 			cond_resched();
 		}
+
+		if (sb) {
+			inode_reclaim_update_stat(sb, count, start);
+			sb_deferred_reclaim_put(sb, count);
+		}
 	}
 }
 
@@ -1216,6 +1256,80 @@ static void __init deferred_reclaim_init(void)
 	}
 }
 
+struct deferred_reclaim_delay {
+	struct callback_head task_work;
+	u64 delay;
+};
+
+static void deferred_delay_work(struct callback_head *work)
+{
+	struct deferred_reclaim_delay *dd =
+		container_of(work, struct deferred_reclaim_delay, task_work);
+
+	schedule_timeout_killable(nsecs_to_jiffies(dd->delay));
+	kfree(dd);
+}
+
+/*
+ * Size of deferred reclaim list from which we start throttling tasks creating
+ * inodes marked for deferred reclaim.
+ */
+#define INODE_DEFERRED_RECLAIM_LIMIT 8192
+
+static void throttle_inode_deferred_reclaim(struct inode *inode)
+{
+	struct super_block *sb = inode->i_sb;
+	unsigned int len;
+
+	/*
+	 * Don't throttle kthreads. They are doing work for somebody else
+	 * anyway so throttling is counterproductive.
+	 */
+	if (current->flags & PF_KTHREAD)
+		return;
+
+	/*
+	 * If inodes with deferred reclaim are accumulating too much, slow down
+	 * tasks creating them. This doesn't provide any kind of guarantee on
+	 * the length of the deferred list since lots of inodes with
+	 * I_DEFER_RECLAIM can be already present in the inode cache and we
+	 * have no control when they reach the deferred list. But if the
+	 * pressure on the deferred list is sustained, the balance should
+	 * eventually be established.
+	 */
+	len = atomic_read(&sb->s_deferred_reclaim_count);
+	if (len > INODE_DEFERRED_RECLAIM_LIMIT) {
+		u64 delay = READ_ONCE(sb->s_deferred_reclaim_delay);
+		struct deferred_reclaim_delay *dd;
+
+		/*
+		 * Scale the delay based on how much we exceed the limit. Wait
+		 * at most 4x as long as estimated time to reclaim the inode.
+		 */
+		len = min(len, 5 * INODE_DEFERRED_RECLAIM_LIMIT);
+		delay = div_u64(delay * (len - INODE_DEFERRED_RECLAIM_LIMIT),
+				INODE_DEFERRED_RECLAIM_LIMIT);
+		if (!delay)
+			return;
+
+		dd = kmalloc_obj(*dd, GFP_NOFS | __GFP_NORETRY);
+		/*
+		 * If the allocation failed, don't bother. Throttling is
+		 * approximate anyway and next time we'll throttle more.
+		 */
+		if (!dd)
+			return;
+
+		trace_mark_inode_reclaim_deferred_throttle(inode, len, delay);
+
+		dd->delay = delay;
+		init_task_work(&dd->task_work, deferred_delay_work);
+		/* This shouldn't fail. If it does, just cleanly bail. */
+		if (task_work_add(current, &dd->task_work, TWA_RESUME) < 0)
+			kfree(dd);
+	}
+}
+
 /*
  * Mark inode for deferred reclaim. When slab reclaim path will be freeing the
  * inode, it will not call evict() directly but rather offload it to a worker
@@ -1232,12 +1346,20 @@ static void __init deferred_reclaim_init(void)
  */
 void mark_inode_reclaim_deferred(struct inode *inode)
 {
+	bool throttle = false;
+
 	if (inode_state_read_once(inode) & I_DEFER_RECLAIM)
 		return;
 
 	spin_lock(&inode->i_lock);
-	inode_state_set(inode, I_DEFER_RECLAIM);
+	if (!(inode_state_read(inode) & I_DEFER_RECLAIM)) {
+		inode_state_set(inode, I_DEFER_RECLAIM);
+		throttle = true;
+	}
 	spin_unlock(&inode->i_lock);
+
+	if (throttle)
+		throttle_inode_deferred_reclaim(inode);
 }
 EXPORT_SYMBOL_GPL(mark_inode_reclaim_deferred);
 
diff --git a/include/linux/fs/super_types.h b/include/linux/fs/super_types.h
index fc8f7f2261e2..fe952ef02b96 100644
--- a/include/linux/fs/super_types.h
+++ b/include/linux/fs/super_types.h
@@ -241,6 +241,8 @@ struct super_block {
 
 	/* Number of inodes queued for deferred reclaim */
 	atomic_t				s_deferred_reclaim_count;
+	/* Average time to reclaim one deferred inode */
+	u64					s_deferred_reclaim_delay;
 
 	/* Number of inodes with nlink == 0 but still referenced */
 	atomic_long_t				s_remove_count;
diff --git a/include/trace/events/writeback.h b/include/trace/events/writeback.h
index c2a5b492a71a..d371d1112843 100644
--- a/include/trace/events/writeback.h
+++ b/include/trace/events/writeback.h
@@ -885,6 +885,57 @@ DEFINE_EVENT(writeback_inode_template, sb_clear_inode_writeback,
 	TP_ARGS(inode)
 );
 
+TRACE_EVENT(inode_reclaim_update_stat,
+	TP_PROTO(
+		struct super_block *sb,
+		unsigned int n,
+		u64 batch_delay,
+		u64 avg_delay
+	),
+	TP_ARGS(sb, n, batch_delay, avg_delay),
+
+	TP_STRUCT__entry(
+		__field(dev_t,		dev)
+		__field(unsigned int,	n)
+		__field(u64,		batch_delay)
+		__field(u64,		avg_delay)
+	),
+
+	TP_fast_assign(
+		__entry->dev = sb->s_dev;
+		__entry->n = n;
+		__entry->batch_delay = batch_delay;
+		__entry->avg_delay = avg_delay;
+	),
+
+	TP_printk("dev %d,%d batch size %u batch delay %llu ns avg delay %llu ns",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->n,
+		  __entry->batch_delay, __entry->avg_delay)
+);
+
+TRACE_EVENT(mark_inode_reclaim_deferred_throttle,
+	TP_PROTO(struct inode *inode, unsigned int len, u64 delay),
+	TP_ARGS(inode, len, delay),
+
+	TP_STRUCT__entry(
+		__field(u64,		ino)
+		__field(dev_t,		dev)
+		__field(unsigned int,	len)
+		__field(u64,		delay)
+	),
+
+	TP_fast_assign(
+		__entry->ino = inode->i_ino;
+		__entry->dev = inode->i_sb->s_dev;
+		__entry->len = len;
+		__entry->delay = delay;
+	),
+
+	TP_printk("dev %d,%d ino %llu deferred list len %u delay %llu ns",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->ino, __entry->len, __entry->delay)
+);
+
 #endif /* _TRACE_WRITEBACK_H */
 
 /* This part must be outside protection */
-- 
2.53.0


