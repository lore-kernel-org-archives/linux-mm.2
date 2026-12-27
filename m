Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEA49606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 01:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BUCKGXwl
Received: by kanga.kvack.org (Postfix)
	id 9826B6B05B9; Sat, 26 Dec 2026 20:45:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E51B6B05BB; Sat, 26 Dec 2026 20:45:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 785A96B05BC; Sat, 26 Dec 2026 20:45:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2B1BC6B05B9
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 20:45:52 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 444CD1401D3
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 01:45:51 +0000 (UTC)
X-FDA: 85588071702.07.799C76F
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by imf17.hostedemail.com (Postfix) with ESMTP id 86DF840003
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 01:45:49 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BUCKGXwl;
	spf=pass (imf17.hostedemail.com: domain of 3y20wawYKCMg685s1pu22uzs.q20zw18B-00y9oqy.25u@flex--surenb.bounces.google.com designates 74.125.82.199 as permitted sender) smtp.mailfrom=3y20wawYKCMg685s1pu22uzs.q20zw18B-00y9oqy.25u@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798335949;
	b=qRnoG06X19rFeKQ9ybMQ/edrx+9dpT/B03OD0n3y/OuC2EOVg0PrAun4zN2C6heAhOylCR
	6ybWqW4gLch9xkCdiwqia6K9EIyev0DxkUJ8FlN0cyPyMMiFmfmySxYVXeNwVhgkZmgG5k
	M+ECObXSf3bDYDeCTIRG+Czt9I9MFZg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798335949;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iEJdETiMgaGIMJhuEj9eaZpZilUTMMt0qRHQ5uKYBNo=;
	b=ealnI7Z9Ebc4lGq5+FODetEPNsEsfDSDWFxCZMGVco1YwkaC8BEWW0vk8nprynEzgo44iR
	n5h6kGzR1wKaBQFWg/pOJIGFXj2uR2sbifBk3abu/wS2jTK7ScnLRk86E/9ynnv/fMEsLn
	zfCC2+sV5FHx6uOQ4LzZbAos9bExioc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BUCKGXwl;
	spf=pass (imf17.hostedemail.com: domain of 3y20wawYKCMg685s1pu22uzs.q20zw18B-00y9oqy.25u@flex--surenb.bounces.google.com designates 74.125.82.199 as permitted sender) smtp.mailfrom=3y20wawYKCMg685s1pu22uzs.q20zw18B-00y9oqy.25u@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso6399609eec.0
        for <linux-mm@kvack.org>; Sat, 26 Dec 2026 17:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798335948; x=1798940748; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iEJdETiMgaGIMJhuEj9eaZpZilUTMMt0qRHQ5uKYBNo=;
        b=BUCKGXwla4vqB+Q1bRX8olyowEYSNyVxv0CGwfBIaROlI8/75uwRSh1FUKcUqc/X5t
         nTIIrfTIPrTiMEzGo+LeFnWeRHjQhNrBpptUgVcAy/QbGffiNrZa2XBAgv4v3xEbhbDu
         Y2KAs8dF3qVpnqvz/a1LVOufj3yU5NyC8PDwNfiQ2x4kQERZ5qYr2dkpDcSShWeoK4Pt
         Vh5U3FDgBud2vPY6KAwvpCN7iz8mvX+sUJoDJk2Ll3kZ0FEJNtGFhIsIbXlRI6uysead
         LUoZw28Ruetu862GsmgH0bdy3ELFLNETAHBjoTrgcTMpWrhIn4j+Psc/+mUsLirB/80c
         EAaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335948; x=1798940748;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iEJdETiMgaGIMJhuEj9eaZpZilUTMMt0qRHQ5uKYBNo=;
        b=SxkWrLWQUx9pIyOi3bN71yBOwFN58vUf/KKgSrc5hWFsjKmEMqq++3GPjLRcSM9Mdv
         Csu4YHcR0KLFs4abH5F8ALuEIvbNxCi//beU0cqh7FODuJAoTg7bqN61Mp9NTQrdpj4T
         SwpzAU2RsnVhdJLGWOd396qLK41RegTlYKOlT+N2PK6dTJEGxBPyFw4qtQfqDm8vUwbK
         /ANRE1YzSAhyesC/lmm/ivzeLdMo6m/wqbbaWUJ2CGRzK1Rpf+RbzRNsMPNMmCD703HD
         N/bl1EuSvTfBlJDgnY9SK6j5NAiBvGMcZOE+XX2DsToNnIVGhIKmT8NwFbG3IInEIpSi
         f3XQ==
X-Forwarded-Encrypted: i=1; AL+hErE5bYYke5KSrr0apNJpHuYnwhTSmSv0oCUAeRKNFJRd0CkRGjtHMqRkHlVfaJoSsTpFSDXX532j6Q==@kvack.org
X-Gm-Message-State: AB4q+uGYdDME6sJ/7Q+8dWSBr9V7uFCFiQleMBV6eynaPymt+3nQlI0z
	ZoAwQNdU6g+8LWApbRC7EybBpNELeDil+7hmQabNsD5bNw8D46EWs1AwdLoV/mUb3CC7by1RyLl
	ttT6yug==
X-Received: from dybmd47.prod.google.com ([2002:a05:7301:182f:b0:38a:cbf3:4d3b])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:4349:b0:386:636f:c25e
 with SMTP id 5a478bee46e88-38b278ce674mr21306403eec.12.1798335947822; Sat, 26
 Dec 2026 17:45:47 -0800 (PST)
Date: Sat, 26 Dec 2026 17:45:32 -0800
In-Reply-To: <20261227014533.2705394-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261227014533.2705394-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261227014533.2705394-6-surenb@google.com>
Subject: [PATCH v3 5/6] mm/vma: add end_addr parameter to trylock_next_vma()
 and lock_next_vma()
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, ljs@kernel.org, liam@infradead.org, vbabka@kernel.org, 
	shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, rppt@kernel.org, 
	mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, surenb@google.com, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 86DF840003
X-Stat-Signature: kibfb6nm9p7qmeazmc47714bzsomkb53
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798335949-802074
X-HE-Meta: U2FsdGVkX1/KieA0B7aaOpQRPApIDQgxERk1PAUsVOLAOpxQkQe/x5ZMMs7pE1DHdgLb7i8fmcq8BpFX7AUePwh0YFh/B8d5StxrE3g697iW3BmnG9H+ceMx1FtLLcKX10sXuehGMjl/szv1VCaKo5NoQMuJWKc8o1EYNQLse5XfVsq4QSt/TbmN0SkWfPiTua9u3jHBw5k2tW8pHSHoTP702E/sQcgJsIykxhsNuwOj87wjO9Vu9nKtTBj5/uTJdJzwc5fD+vCckPnb8lzJskvSD25WOtLqo97eP7oPRSwKrL4pQnPLAuJ8q/pdVm1CqPg3FG5O87TvV6yiay2nB62czwlXUvSIgss5HoFMdCqCmlVEsGbHHRXtrbaa/WS454PD5SKOtfaBsiWn8rR+EenEuIWR/shn55i4jjpXgYGl+PJkdZJv9s/ZOPhqMPcw+4FnTDsFgqk5404atCkkA5K2L5xSPlpcKU1xPewHAkfPbM9eB1kHrAUHfGLzWUtMJBXB4H9VrxxDku03v0CiwXWYJj82w4AEwS5bOiKa2CLKsyar7D26Bx/Ng6JIukg1b3jJ4Dbx3gglzmHJTpzsVvXw/pvq+lBCaYPZIONkM7Qmbw58QUWNP2SFCbFbwjXau+/rcOIrUIzPkgKjg8NrZ7/SlHvKKx1R78HCA2YyA6yXTFNvIu6d/oLJi2RTTQfg5cIS2H2tSkkEfjNNP30TtPSbDsUVxeXA6jg30W7O8br169RE63Ny8nHss0RBOWVoUuF0Et4pTr7ByCGTIzW0BUVv1dYZHyD3o/bAFDrqGUWVtjjs5UZdKFUj6UrNjLRorCHjsu4YDmxKjXUkNG1MQWnVXnqN1GS3Qbcp3bAnz0n4k4rl+zTryxdq3Hj6Fz3pbCESyFkG+pKmUCBrO2dZAOzcJSYt/VJbe0Ofs+HH1UCk3GK74JWUuCw08wcAq4CJ5l66FNZR4ExmtVgFQQS
 Ou09A/Fy
 E0rYAHmRJI2FxmVuBSE1FccC7OrN10lmhxj+cB3RBjskEkApp6OgicX+9fRgSuHzsBaxois6G7eA9Agcy2EOKi2/lvCU1sDpiPX+u5HpatOHKerKd0wkyIEPR1FfwifF19q7/51hflsdV2Fq7QJjIadTwSk11YROucy5ZiPJG8Fa6ZuEqMC3h8ox1TzEXnJiy09kYgh16xa+B8u8e1EUd5YLyrzD57XZ0cPncnEEFHPIiccPqzpy5l9YmHDR8ICiuSzZH9KMlviU2T2+EKjv62YBqkN2gMSbLd2vvToTGrep0wTUvj0DhS6XlBYI306Bsg40/qQh5EgV2oWmJryMsWjvuIO6j1rTE+QsC7Ky8QLK7er6lwAc6MnOg/w7Cy20BYyj2q6uh4xjo9IIXSCBkSVv9lLEmS7NvJ06IdmZyqOHKjMX2TaJq2Nc1CPGHS7yTQydlbBpnqFP7svDaM2Z5q4w67UFK7lxMeq3O6O8AXAkzRmjVrxFUt18FHD27/IJJxBWqsPrKtMVbll4g9cODZW+mH1o1ZDLGdBkgILdifz+zIiYahfbwx28TQakkZ2HZAVAlLzuxSpe5G1p58GQBgZ/BnX4hGrTC0AaSACjGuq8YVhY5ykH1t6s2R/apa3jpfRdmKhkhzZ5qcLolnuk8NnbS/mqlssdl3IQNNnGgzv8kyHCbVGu+6L0qrKGbTVpZvZ/Za8t/j4tTtrbzf2bq1qDnsGhns/LT/OK5elmZErB03xpxVxTutTdWut3cSrM8bLQbtBrTtKl4CfVTA80uBxLG955rgnq+HGS3crGX8kL6n3le9b+MlQ7Kfw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an exclusive end_addr parameter to trylock_next_vma() and
lock_next_vma() so callers scanning a bounded range [from_addr, end_addr)
do not acquire and immediately drop a VMA read lock on a VMA starting at
or past end_addr.

Return 0 with *locked_vma = NULL when from_addr >= end_addr, use
vma_find() instead of vma_next(), bound vma_rcu_iter_may_have_skipped()
to end_addr - 1, and return -EAGAIN if a concurrent modification leaves
the located slot or locked VMA starting at or past end_addr.

Update existing callers to pass ULONG_MAX for an unbounded search.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 fs/proc/task_mmu.c        |  4 +-
 include/linux/mmap_lock.h | 17 +++++----
 kernel/bpf/task_iter.c    |  2 +-
 mm/mmap_lock.c            | 80 +++++++++++++++++++++------------------
 4 files changed, 56 insertions(+), 47 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index f30b4835495e..43ee11e48e82 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -166,7 +166,7 @@ static struct vm_area_struct *get_next_vma(struct proc_maps_private *priv,
 		return vma_next(&priv->iter);
 
 	unlock_ctx_vma(lock_ctx);
-	err = lock_next_vma(&priv->rvmi, last_pos, &vma);
+	err = lock_next_vma(&priv->rvmi, last_pos, ULONG_MAX, &vma);
 	if (err)
 		return ERR_PTR(err);
 
@@ -534,7 +534,7 @@ static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ct
 	unlock_ctx_vma(lock_ctx);
 	rcu_read_lock();
 	vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
-	err = lock_next_vma(&rvmi, addr, &vma);
+	err = lock_next_vma(&rvmi, addr, ULONG_MAX, &vma);
 	rcu_read_unlock();
 
 	if (!err) {
diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index 7ec50d114505..efe8d9498771 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -545,19 +545,20 @@ static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
 }
 
 /*
- * Locks next vma pointed by the iterator. Confirms the locked vma has not
- * been modified and will retry under mmap_lock protection if modification
+ * Locks the first vma overlapping [from_addr, end_addr), where end_addr is
+ * exclusive (pass ULONG_MAX for no upper bound). Confirms the locked vma has
+ * not been modified and will retry under mmap_lock protection if modification
  * was detected. Should be called from read RCU section.
  * On success returns 0 and sets *locked_vma to the read-locked VMA, or NULL if
- * there are no more VMAs. On failure sets *locked_vma to NULL and returns
- * -EOPNOTSUPP on !CONFIG_MMU, -EINTR if the process was interrupted, or
- * -EOVERFLOW if the VMA has too many readers, in which case the caller may
- * fall back to using the mmap lock.
+ * there are no more VMAs in range (including when from_addr >= end_addr). On
+ * failure sets *locked_vma to NULL and returns -EOPNOTSUPP on !CONFIG_MMU,
+ * -EINTR if the process was interrupted, or -EOVERFLOW if the VMA has too many
+ * readers, in which case the caller may fall back to using the mmap lock.
  */
 int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
-		struct vm_area_struct **locked_vma);
+		unsigned long end_addr, struct vm_area_struct **locked_vma);
 int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
-		struct vm_area_struct **locked_vma);
+		unsigned long end_addr, struct vm_area_struct **locked_vma);
 
 /**
  * vma_rcu_iter_last_end() - End address of the VMA the iterator looked at last.
diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 111740bd4cfb..0ce830653b31 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -988,7 +988,7 @@ bpf_iter_task_vma_find_next(struct bpf_iter_task_vma_kern_data *data)
 retry:
 	rcu_read_lock();
 	vma_rcu_iter_init(&rvmi, data->mm, &vmi, data->next_addr);
-	err = trylock_next_vma(&rvmi, data->next_addr, &vma);
+	err = trylock_next_vma(&rvmi, data->next_addr, ULONG_MAX, &vma);
 	rcu_read_unlock();
 
 	if (err) {
diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index ccf6b7c83986..8b50c7bdcdad 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -414,7 +414,7 @@ struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
 
 static int lock_next_vma_under_mmap_lock(struct mm_struct *mm,
 		struct vma_iterator *vmi, unsigned long from_addr,
-		struct vm_area_struct **locked_vma)
+		unsigned long end_addr, struct vm_area_struct **locked_vma)
 {
 	struct vm_area_struct *vma;
 	int ret;
@@ -426,7 +426,7 @@ static int lock_next_vma_under_mmap_lock(struct mm_struct *mm,
 
 	/* Lookup the vma at the last position again under mmap_read_lock */
 	vma_iter_set(vmi, from_addr);
-	vma = vma_next(vmi);
+	vma = vma_find(vmi, end_addr);
 	if (vma) {
 		/* Very unlikely vma->vm_refcnt overflow case */
 		if (unlikely(!vma_start_read_locked(vma)))
@@ -465,11 +465,11 @@ static bool vma_rcu_iter_may_have_skipped(const struct vma_rcu_iter *rvmi,
 }
 
 static bool vma_outside_or_skipped(const struct vma_rcu_iter *rvmi,
-		unsigned long from_addr, unsigned long vma_start,
-		unsigned long vma_end)
+		unsigned long from_addr, unsigned long end_addr,
+		unsigned long vma_start, unsigned long vma_end)
 {
-	/* Verify the vma is not behind the last search position. */
-	if (unlikely(from_addr >= vma_end))
+	/* Verify the vma overlaps [from_addr, end_addr). */
+	if (unlikely(from_addr >= vma_end || vma_start >= end_addr))
 		return true;
 
 	/*
@@ -489,14 +489,17 @@ static bool vma_outside_or_skipped(const struct vma_rcu_iter *rvmi,
  * trylock_next_vma() - Read-lock the next VMA without falling back to
  * the mmap lock.
  * @rvmi: the RCU VMA iterator, see vma_rcu_iter_init()
- * @from_addr: the address to continue from, normally the end of the previously
- *             returned VMA
+ * @from_addr: the address to continue from (inclusive), normally the end of the
+ *             previously returned VMA
+ * @end_addr: upper bound of the search range (exclusive); pass %ULONG_MAX for
+ *            no upper bound
  * @locked_vma: output pointer for the read-locked VMA, or NULL if there are no
- *              more VMAs or on error
+ *              more VMAs in range or on error
  *
- * Finds the first VMA which ends above @from_addr and read-locks it, confirming
- * that no VMA between @from_addr and the returned one could have been missed
- * due to concurrent modification of the address space.
+ * Finds the first VMA overlapping [@from_addr, @end_addr) (ending above
+ * @from_addr and starting below @end_addr) and read-locks it, confirming that
+ * no VMA between @from_addr and the returned one could have been missed due to
+ * concurrent modification of the address space.
  *
  * Never sleeps and never takes the mmap lock, so it is usable where
  * lock_next_vma() is not. In exchange the caller has to deal with the
@@ -505,20 +508,21 @@ static bool vma_outside_or_skipped(const struct vma_rcu_iter *rvmi,
  * Context: The RCU read lock must be held.
  *
  * Return:
- * * %0 - On success; the read-locked VMA (or %NULL if there are no more VMAs)
- *   is stored via @locked_vma.
- * * %-EBUSY / %-EOVERFLOW - The next VMA is write-locked or has too many
- *   readers; %NULL is stored via @locked_vma and the iterator is left at that
- *   VMA, so the caller may skip it by continuing from vma_rcu_iter_last_end()
- *   (guaranteed to be greater than @from_addr).
- * * %-EAGAIN - The address space changed during the lookup (which could
- *   have missed a VMA or left the lookup at or behind @from_addr); %NULL
- *   is stored via @locked_vma and the caller should repeat the call.
+ * * %0 - On success; the read-locked VMA (or %NULL if there are no more VMAs
+ *   in [@from_addr, @end_addr), including when @from_addr >= @end_addr) is
+ *   stored via @locked_vma.
+ * * %-EBUSY / %-EOVERFLOW - The next VMA in range is write-locked or has too
+ *   many readers; %NULL is stored via @locked_vma and the iterator is left at
+ *   that VMA, so the caller may skip it by continuing from
+ *   vma_rcu_iter_last_end() (guaranteed to be greater than @from_addr).
+ * * %-EAGAIN - The address space changed during the lookup (which could have
+ *   missed a VMA or left the lookup outside [@from_addr, @end_addr)); %NULL is
+ *   stored via @locked_vma and the caller should repeat the call.
  * * %-EOPNOTSUPP - VMA locks are not available (!CONFIG_MMU); %NULL is stored
  *   via @locked_vma.
  */
 int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
-		struct vm_area_struct **locked_vma)
+		unsigned long end_addr, struct vm_area_struct **locked_vma)
 {
 	struct mm_struct *mm = rvmi->mm;
 	struct vma_iterator *vmi = rvmi->vmi;
@@ -529,16 +533,19 @@ int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
 	*locked_vma = NULL;
 	if (!IS_ENABLED(CONFIG_MMU))
 		return -EOPNOTSUPP;
+	if (unlikely(from_addr >= end_addr))
+		return 0;
 retry:
 	/* Only trust the iterator's position if the tree cannot have changed. */
 	if (vma_rcu_iter_maybe_changed(rvmi)) {
 		vma_iter_set(vmi, from_addr);
 		mmap_lock_speculate_try_begin(mm, &rvmi->mm_wr_seq);
 	}
-	vma = vma_next(vmi);
+	vma = vma_find(vmi, end_addr);
 	if (!vma) {
 		/* We are done if there is nothing left in the range. */
-		if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr, ULONG_MAX))
+		if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr,
+						   end_addr - 1))
 			return 0;
 
 		return -EAGAIN;
@@ -559,22 +566,23 @@ int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
 
 		/*
 		 * Concurrent in-place maple tree updates can shift leaf pivots
-		 * downward without marking the node dead, so vma_next() may
-		 * land on a slot ending at or behind from_addr, and other
-		 * concurrent modifications can cause it to skip an earlier VMA.
-		 * Callers rely on vma_rcu_iter_last_end() to skip a VMA, so
-		 * returning err here could cause them to stall, rewind, or skip
-		 * an earlier VMA. Return -EAGAIN to have the caller retry from
-		 * from_addr.
+		 * without marking the node dead, so vma_find() may land on a
+		 * slot outside [from_addr, end_addr), and other concurrent
+		 * modifications can cause it to skip an earlier VMA. Callers
+		 * rely on vma_rcu_iter_last_end() to skip a VMA, so returning
+		 * err here could cause them to stall, rewind, skip an earlier
+		 * VMA, or report one past end_addr. Return -EAGAIN to have the
+		 * caller retry from from_addr.
 		 */
-		if (vma_outside_or_skipped(rvmi, from_addr, vma_iter_addr(vmi),
+		if (vma_outside_or_skipped(rvmi, from_addr, end_addr,
+					   vma_iter_addr(vmi),
 					   vma_rcu_iter_last_end(rvmi)))
 			return -EAGAIN;
 
 		return err;
 	}
 
-	if (vma_outside_or_skipped(rvmi, from_addr,
+	if (vma_outside_or_skipped(rvmi, from_addr, end_addr,
 				   vma->vm_start, vma->vm_end)) {
 		vma_end_read(vma);
 		return -EAGAIN;
@@ -585,19 +593,19 @@ int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
 }
 
 int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
-		struct vm_area_struct **locked_vma)
+		unsigned long end_addr, struct vm_area_struct **locked_vma)
 {
 	struct vma_iterator *vmi = rvmi->vmi;
 	int err;
 
-	err = trylock_next_vma(rvmi, from_addr, locked_vma);
+	err = trylock_next_vma(rvmi, from_addr, end_addr, locked_vma);
 	if (!err || err == -EOPNOTSUPP)
 		return err;
 
 	/* Wait for the writers to finish by taking the mmap lock. */
 	rcu_read_unlock();
 	err = lock_next_vma_under_mmap_lock(rvmi->mm, vmi, from_addr,
-					    locked_vma);
+					    end_addr, locked_vma);
 	rcu_read_lock();
 	/* Reinitialize the iterator after re-entering rcu read section */
 	vma_iter_set(vmi, *locked_vma ? (*locked_vma)->vm_end : from_addr);
-- 
2.98.0.rc2.307.g244b56dba8-goog


