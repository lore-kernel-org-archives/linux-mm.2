Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5E01606AB8A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHcXx8Px
Received: by kanga.kvack.org (Postfix)
	id 9E0916B05D8; Wed,  9 Dec 2026 09:54:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 969876B05D9; Wed,  9 Dec 2026 09:54:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E4176B05DA; Wed,  9 Dec 2026 09:54:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 61D6D6B05D8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:54:18 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E6A5EC0436
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:54:17 +0000 (UTC)
X-FDA: 85524740154.16.A70E24E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 1297A40008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:54:15 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QHcXx8Px;
	spf=pass (imf01.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796828056;
	b=gJ8Sc7h6vKSAkMwCMpYmM3YYgImdplfyVfZXOq+g7rolvv+Tf/5LGo5AsrITpi4XzT5DUy
	e4WMqEYEDiT0IcMCd/McM8ohTvfTbge1JzBp1ldpBLiUyK4OfpefqdNIfqvqrc/Fs/nyeE
	vzbDehw3IZLXWAP88UUSrgoUmbtuMKk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796828056;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VjNCwAqHiBFw4YWv8S6+/wyLt7baqULohNzLBp3cl0Y=;
	b=N4rXfChLUux/sWWqH5Psprcj2zgXNlMvSuq/GLED/8VQ5jVFfOWOhQLL9JwICv28ELb0xU
	utW+HTrlKDgvZON8BQmwdpbAZ5010GSPHuRPgaUfzaz3BJ4OUUKoxP56yAs/KcbMujsepn
	6Os5LatlqqUrA/pCmzSEuNE/IjHnKy4=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QHcXx8Px;
	spf=pass (imf01.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 650BC42200;
	Wed,  9 Dec 2026 14:54:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ECFC1F00A04;
	Wed,  9 Dec 2026 14:54:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828055;
	bh=VjNCwAqHiBFw4YWv8S6+/wyLt7baqULohNzLBp3cl0Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QHcXx8Px6VfQxecys+S+pl6HYA6MlGXcdZPWF4IuozWqzISpFaqgduIlrt8ig4ptp
	 dQdtZLI0IzZI58s0m22TZAzXNsnj1XjEsh/VB4vx+vQGFAH5Jg/asECsxpk8p3YRqT
	 fxW2DYKBTVytooHjm/MymswLcfCkyMP6dSmiP7MYMzc83LEl2PaF87FDaiundiKb8g
	 yRRwW9qve/dXz4okPlfefIjwHoz7RzFfiX8dd/AKcObi/sgdtJ/WPqg8BOWEuPY7xF
	 2JpwVagzi6qYEW4ZzVF/Q0rAwTBeXQk4Hf8U4XaKjI0f4P49mG28Hmjn+cPXCMLJeh
	 hRB1HCgAb8w2Q==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:52:07 +0100
Subject: [PATCH RFC v3 24/26] proc: call task_vsize() without
 exec_update_lock held
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-24-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2873; i=brauner@kernel.org;
 h=from:subject:message-id; bh=W6cabiVmnNgcHu/SSxOkpzsSzsdhAZwxvNC7iU6S9ZI=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWs5kWU/aRJerrsZ98mw7ZJD22rLFYWJqQhp4
 NHrikb6mLKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrOQAKCRCOsFbVPuyx
 LekYEACHBHSZBCmYIg5FrInQIo+tIJBHXokfitVIiL0QcBOnZixiH8XovNJzB47emftfdd8Vptv
 6X8lFCjnTlXbhWifgdC9oveMtWL8skgYjk/fjUi8JV+n6jDD9VdZ6kBKU0CWomwUjQzukoCI5ho
 do5IHil3a+EAdjwWE3t1K4jyYJ4Lf7/mSRzXUrT4Slmsbk1EruVXJOo1TRjRfqPKWvnK7IFsbRM
 pJpkCwFityE1vqmX2fJm1SwgOnP1UYaNm6g2YU9SCyVQR9oAG8CbfSj+LAT05ydyqw724RGiS21
 AbpD1no2O/RiRe8qCOyAbLce036rrq0YXzjsDpDzYEE8B4AipfA6eXyHf+Bg1k9e1o7IJfwjqa1
 674WK5a1wKEpNn5966qVGSQZ5F8yJtyrsVhFVOlbhwEXYIDTNnucxSELO/ANlg/ntZIv7cXLC6f
 dRG7BXfUEDxnSZYiNthdoLo+EfOlrDz+KQaq0obL8CdR3jDeltXF0KbI1YICCDO3Rt+fdCPzoZC
 bqVjGtkv7YiK0M92onBg6iHgAV3rsBjeXrGluo716IlIrvqIV0rGfoVfAmFC4QrsINvGbHjowWv
 M5O5veg8TQtSAXsEdWSvUWTqI/5z0zzTUrV+w0pFu0rSoP/r5+mm9xMzU5OH3+pXLV/sO5uT2PP
 jTHCoaHyZnw+6vw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Queue-Id: 1297A40008
X-Rspamd-Server: rspam03
X-Stat-Signature: mym11iztk5zksfy4h9w4g7k36f6mq85o
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796828055-645935
X-HE-Meta: U2FsdGVkX1/UaQrOsKx4bg4V6OJKo4u+xKlImfn7iNHw/gvP06dVJPotKPu/V3/b21bCwBYhTSuYyi+BoYMb0AnpZe9Fko5dkf8TueN+fUVkE78mlVQHn4ClmiokRszHlo+eb8gyT+NVhm4+yHN90pnJNvgW/LwcVd1ndwz6ulZIpnqUEw+PHGCkKegqjX/nU12/46NFSBhDWjWR3RKbC+o3GxPWXvk2Oxy/j0luOEXq6FSJY7WFIenz0jreD9x06evCN96gdLKzHtio3kBHo4CqzII3wP76qbQw5mVX9wUUT6rEXBIKekZhRDP+m7CWKRNQtpNFezZLATK4Zhj1U7qBkyQ1on42XGjdnnHUkVrTFVsHl6ScUxhbu8xHONAixnxrkoyjwJMwBOdf5rVbwjNdpzEovdPThXz8wbMaRkdb2PfbwwQwq2NzmiAkazIcwI2lkmSshm8pioNZcmwtGeaZkMTwGWShPekppfoOXs+OrVXlkHmoa5NxMi1pAktGopsWMW3aUeiCrS3JqxayazDMEhsZ+SAmWe/YltON1QfVhxeTwkTQ7Ny4/7wyd2vjS8Qis0zHiKMcUKMJA0FhjejgNaiYIUaqTxEJ+B4k0XmTrgmWWvhrRUQw4Bh/VDoeaAURzbCJDazitDaiNX+Ck6GUZ0IHH2cHmCFAIGz1nh82h3FLqw97jN6VuBCRGkQErI8BeG7YR9YYMcKGcHzQyLldMSAQWaP3tIrNPMNNyCpA8lcL9NfZ1Awij8y/KOTtCsuEEIafA7LnGCUjJUrugQmaICLt5DwYYPPzngEBZcADcpqm+16zfwjLeQEehukJbNNGJSFTC+Y40CujPdNL4UP163uoaBJUX8RbQ8H54HWK+m+dUf1tHKCMU6POHsdNoPm+WXPEHzgKu8964W3qZqAOOMxB7WINuuBeIq+2k2lx23t1NM786qE1BoTCwKOwuPZ1ju/u1DB9mM/czBR
 KkYrtYqj
 fz+/UUjDHLncEPywF0wCMbOzq/H3qe3qhRJEgGo7K7GMuPzxGnvL4/TeV5yJtigtgROru3D2wBv6pGQayssrKDIT31eeNz4p0VqODkiCEGB7/UJRr6doucvG7V0Lyl81j9AVPxw2DOFNtDaXM1kqmco0dR4tQTRRjfJq5y2uW44w2ws5zEf4DFrD5sGpDaVZmLQ4HL9M2gm+7FNySPZiSsaCHVkHYFofitCgS9UK7FyJ6XcWGpAdsEEcTZPN6lgxjXEdIuTrXfvxLSBYt3X2fKsSLis30P91ub9sNtbRwQPlqvYC3XQ9C4Eq8G7jwEeZdRNV/UzJqW1pDO4Wuxl6zP6AN4LpL2l/XVwPaQkaEnGyRwuK4cl7iPxFbO1naQm2CzGG1E9o67rcxnV7hFDoaq6fFjSSmkwQS7q0U9oN4wf6regF5uAHwVMvOs8wRo1Fa8FvF/A05MLFF5YRZHEPvV9WVyQFvvJ2Jzg0eTFmdfce3BFqbmyNnYDAljWZujHbjwkhq/va/2Usnbl8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 6650527444da ("proc: protect ptrace_may_access() with
exec_update_lock (part 1)") do_task_stat() holds the exec_update_lock of
the task from the access check until the last field is printed. In
between it calls task_vsize() and without an MMU that takes the mmap
lock to add up the vmas:

  locks held by stat-reader/46:
   #0: (&p->lock){+.+.}-{4:4}, at: seq_read_iter+0x38/0x32a
   #1: (&sig->exec_update_lock){++++}-{4:4}, at: do_task_stat+0x50/0xd04
   #2: (&mm->mmap_lock){++++}-{4:4}, at: task_vsize+0x5e/0xd2

So a read of /proc/<pid>/stat waits for the mmap lock with
exec_update_lock held. And without an MMU the mmap lock can be held for
a long time. A private mapping of a file is read into memory with it
held for writing:

  locks held by holder/47:
   #0: (&mm->mmap_lock){++++}-{4:4}, at: vm_mmap_pgoff+0x56/0x136
   #1: (nommu_region_sem){+.+.}-{4:4}, at: do_mmap+0x21e/0xb02
   #2: (&sb->s_type->i_mutex_key#7){.+.+}-{4:4}, at: blkdev_read_iter+0xa6/0x1c0

The lock is only needed for the access check and for what is read from
the task depending on it. The mm is pinned and everything else is shown
to everyone anyway. So drop the lock once that is done and call
task_vsize() afterwards.

Fixes: 6650527444da ("proc: protect ptrace_may_access() with exec_update_lock (part 1)")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/proc/array.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/fs/proc/array.c b/fs/proc/array.c
index f6f75d206762..3ff6f2455e5e 100644
--- a/fs/proc/array.c
+++ b/fs/proc/array.c
@@ -493,7 +493,6 @@ static int do_task_stat(struct seq_file *m, struct pid_namespace *ns,
 	permitted = ptrace_may_access(task, PTRACE_MODE_READ_FSCREDS | PTRACE_MODE_NOAUDIT);
 	mm = get_task_mm(task);
 	if (mm) {
-		vsize = task_vsize(mm);
 		/*
 		 * esp and eip are intentionally zeroed out.  There is no
 		 * non-racy way to read them without freezing the task.
@@ -543,6 +542,17 @@ static int do_task_stat(struct seq_file *m, struct pid_namespace *ns,
 	if (permitted && (!whole || num_threads < 2))
 		wchan = !task_is_running(task);
 
+	/*
+	 * What depends on the access check has been read from the task or
+	 * comes from the mm that was pinned along with it. Don't hold
+	 * exec_update_lock for the rest, task_vsize() takes the mmap lock
+	 * without an MMU.
+	 */
+	up_read(&task->signal->exec_update_lock);
+
+	if (mm)
+		vsize = task_vsize(mm);
+
 	scoped_guard(rcu) {
 		scoped_seqlock_read (&sig->stats_lock, ss_lock_irqsave) {
 			cmin_flt = sig->cmin_flt;
@@ -662,7 +672,6 @@ static int do_task_stat(struct seq_file *m, struct pid_namespace *ns,
 		seq_puts(m, " 0");
 
 	seq_putc(m, '\n');
-	up_read(&task->signal->exec_update_lock);
 	if (mm)
 		mmput(mm);
 	return 0;

-- 
2.53.0


