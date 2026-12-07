Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 544EF606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FW15h6DW
Received: by kanga.kvack.org (Postfix)
	id 5A8CC6B05CA; Mon,  7 Dec 2026 15:59:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5324B6B05CB; Mon,  7 Dec 2026 15:59:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3ABFE6B05CC; Mon,  7 Dec 2026 15:59:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0DD986B05CA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:59:25 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7E2BE1A09E5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:20 +0000 (UTC)
X-FDA: 85518402480.25.B418EF3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id AFEDA16000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:18 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FW15h6DW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677158;
	b=CwZqZ0nieCXqYuETZC8x97zbEKgGslQEMMf6q6SItWeBVHi1id71BiJ4VH04+tQn4yKXB3
	bza9ioLIkR2np2r6iMlYWc+z/RZeKGddjVAUwuAIuXpcAg1G3X513RUbn9I4VFSN2a3OeE
	CI8YP3LyUU56QWMpqyMFGTRQWNkC/54=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677158;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KviIgMT8b6+ACKtQ+IyYKlfLj+iV17xtHvBUzJo2bf4=;
	b=Futtg1Hj3aQ6G1/1bgNBWXUvBpw4a3wFXrXMLxDisTvh0BLPVgmfA/OzU3XvQLF9ybfkhV
	q/j/sPYrrjZXUk/m0MSWjD56uuuUB9bO0IQrwQl4mgxUbnN8MliwgAs6cJpuI7nMjP9A6w
	HFtnPqeg8RxtvFELEb8OE3TxSzFRP2E=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FW15h6DW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ECE274071A;
	Mon,  7 Dec 2026 20:59:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDE9B1F00A04;
	Mon,  7 Dec 2026 20:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677157;
	bh=KviIgMT8b6+ACKtQ+IyYKlfLj+iV17xtHvBUzJo2bf4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FW15h6DWRAkwq4zeggnptOKi/eHxSEMeSKaS2eEkPtG0KQfWHRV4GNQ4RDuqrmrto
	 SlnKWcfDGQuwj+eUEzl4LSTn1xoYGkFr5Bzhy1A7JTL1W5NCWoH2b6Q7FzfpBMnSb5
	 4S3XnmYid+DH4T6BzMKavEuTGF1gOCwjtGi66J3ym4SPTYbpkPaZO3dk9WJJ/w/whY
	 GQoPnFgNyOBNVNhZ+k8nqFo1/aXimhUe1+IbUgCxGYK782kBc/eQ61NzwMkFKrHdhr
	 47LOBL4Hyneb6oEjC+IMm2Mh50pJ/c5skuzJ8vCdoG/1N/nZYgX/PCo804LyGingoW
	 OJbInJyV3YKkA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:20 +0100
Subject: [PATCH RFC v2 15/21] exec: switch time namespace after dropping
 exec_update_lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-exec-update_lock-v2-15-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1621; i=brauner@kernel.org;
 h=from:subject:message-id; bh=x4KPEsojf+FZ7GwFNmW/MYQbrSgEPCtmezgitlX3O90=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3TvOAFp8tXJZWk9JfjC+iXL097kUq7oLHD2
 ODRKx4kWoiJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcd0wAKCRCOsFbVPuyx
 LUktEACS1RfsmOL0T0qwvfWD9bMi24TdJ3UrRlCcGYcnz6wXo3xZfIoYqG7e36y+SsuNLxyxhlQ
 i/kvGvggTGlJfQSbjAhXlkjjmfW+XBlXv+6hS+7lj+WD+uRH9XQOeyb/ieeBpT5RYEVIBvg+ODO
 CKDekjbisW07gnv2S7xtiVMbiZCi+AyBHhDf5wMCM3frSpAhcHqB3MSxZmbcsYHoTLs4D4qVXMU
 usc7K5WMNq2dbzUCVdTHkRvR5WfwwMpztuF79bJWhDUTOpwDi80XHFHrAPNsw3xUKmuhoka7FLc
 M9MmF5UA5XY/338sR92rbxs/asPSXly67BhhfvqB7DaMLWQsVsxqHSSvZ49wt9L/cERLt/yIBBC
 5afXQCERqUMezZ2qWOCAamlCxq0cSp5E+kD1hr/Zj7HjzR4P1/oMhkYqcWHOGXnIkL6W5xDqE4X
 foXa7U04bCJMZFvsvf7REjp89IjdBFs7tC7ziv6kk8R/toFPvwc8rox3NPA4s+yfsOQ0a+jo15t
 UR9hFKrNKkBgGaBzkd5JRWwc1NIVpjkuOwX+UhJsfjxY1sZLoRoN0yL1KNs+FNUAdjmawiXvqjW
 GkfxhWneT8SpG+bLS6UbMiHmpmiyKbcjuB4Oy1iHQJ6ghDyQILCUzK3CqQoDSlSkUeytYTPHIUB
 DwbsAuMUMIIn5fA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: AFEDA16000E
X-Stat-Signature: 9e17notneitn1do1adhmy8cpkph41ujy
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796677158-364155
X-HE-Meta: U2FsdGVkX19LXb6IPKZxqbZsfBpcR/HZ1m5Yy+z/kK+DWA9WnSt0EIepR7cJrXCpq0qwaNKFLt55/6+3ripzgf5/pmUaohFHTL0GeG77QaqiC3/jxU1G5Tt2RNfJB+7e/AqFIWxtAND6KbcARf1BWj1WkvhFJBiQEwAmZk59Dpv550yyubS54GnjgO3HndNRBLcPJLD9XvBps8g5CmxMu8s9uYUhDaW6woyybE1MvURyuWkzyvCVoNvQchrK7bSTw1v6J8qTfSf5z3bDCF1x0pUm9N6dunbZdExWnjxRERaf1PD0mJkSoIfEjSeoy/KyZBRL06p9kCk55b1Ueo9MT7JTYvJ6kInJKZ8Ofz5/I0FwYHA05eMdqdk6W1GYtPNpzuiZ9TxdPs1gxRzmQ9FF4WVFTrMcTtmgORJ75DV396F5ger6gdfw+Nq2GOt6K+vAXNMA/M+pXYhid35W5VgI91gaRWwPZJH0JocSjUbJFFsCAp1Mga45v2A05oMtpw93YOIsVgwUUcIJIEb8gdC9mtD8rZGowxmuEP6HJ+wER5I6lP3p7FDZMhUGc6ke2OM+lA6SDnjQAuo0uWEAo3p5jEoDuJJ2Bx/slnzFn59hmOiFXhTzAPt26mgffLRj9SnQAuPRLCTb9vKlCWrD+soDO8zuhm3OXOaUa5HjpcqI/Lq3SVyyNjgAku1/LDiaTQjX1HCXw93tAzN9W8CS5GQFvPIohyjGZ0jAK4mdoFaP/cw/e0FrqBcO91xxqUavTkDCAjgllxNMaJuJ9c3oXBDvttEoNMYANGzEIImcxU0CC4NqT8iGToH3bM68MjBwoamSnZn4XUdDuwHSev45vBrIlez6vibpoKPoSmmZcF3I5S+GG8VhpwPUQFZFVbvhPgmJybuRC5Ou8Bx3KeB6G9KnO7KOlDFYNgw99N1vQBbS2B+oaHd1JDRnJn7TudYzGkT2v/Wl0TDKszFIn/qeL1o
 GZS0m9Xi
 jhD/z/B2Til3wLDDkN013Xgd04RrCQVstUrGQEO1X8Rgpq3Czby7WVJlJ7qbZ2yl7mPS9k4F5eS3D6miBcnDcsQSYASQBbZNrNXQYQPP9o0ihuJIm/qzs+Z43ft7I7Gv4sXrdAeV5O5c2Fh+kwZbFL6X6nQ2g7O2MsiLlshoeLNupy+oaSP6GAr4HvX0uR51STDg2qk+flusZr2hSmqJuhpbf41TU9VWyagLR0LUJSLRo5Y8WDaYamLY045d8qmAfwQdxtCUVa6SiQJbhMeFVcV1kEvME7s9n5aPKN7mDzX9DL2RLvUtuRklUjtGbDjwxIpJEB8n23SCC1IOROaEUedOaBVrHPRIk4PtNTPANMDqBs+KEGACs02/Gj6J5IVZboqSvmDVDnHRvk6qgdvsq63ac584178cp0mkXJprNbWMkNN+p7zHfHKVfaA72Z8383fmMeGZhhGlo1T2D8k3rVfdSncGqKKcEKX9AN5lD4lpza10a2dpDKqxbf1TsEYotOvfHyU0gribJlrcvs64Esia58MpKuP3+WTka
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If the task has unshared its time namespace then exec moves it into the
new time namespace as it's getting a new mm. That allocates a new
nsproxy, may take the timens offset mutex and the mmap lock of the new
mm to switch the vdso data and may drop the last reference to the old
nsproxy. Currently, all of that happens with exec_update_lock held.

The time namespace switch isn't tied to the credentials changing. So do
it after exec_update_lock has been dropped. It still happens before the
vdso is mapped. Call it after security_bprm_committed_creds() so there's
no failure between committing the credentials and telling the LSMs about
it.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/exec.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index e039313cefee..0771d98434a4 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -1272,10 +1272,6 @@ int begin_new_exec(struct linux_binprm * bprm)
 
 	bprm->mm = NULL;
 
-	retval = exec_task_namespaces();
-	if (retval)
-		goto out_unlock_exec_update;
-
 	me->flags &= ~(PF_RANDOMIZE | PF_FORKNOEXEC |
 					PF_NOFREEZE | PF_NO_SETAFFINITY);
 	flush_thread();
@@ -1353,6 +1349,11 @@ int begin_new_exec(struct linux_binprm * bprm)
 	 */
 	security_bprm_committed_creds(bprm);
 
+	/* Switch time namespace now that the task has a new mm. */
+	retval = exec_task_namespaces();
+	if (retval)
+		goto out_unlock_cred_guard;
+
 	/* Pass the opened binary to the interpreter. */
 	if (bprm->have_execfd) {
 		struct file *executable = bprm->executable;

-- 
2.53.0


