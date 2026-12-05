Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 423DD606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SegeHtp0
Received: by kanga.kvack.org (Postfix)
	id A64A36B05B1; Fri,  4 Dec 2026 22:40:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A3BE06B05B4; Fri,  4 Dec 2026 22:40:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 951BC6B05B6; Fri,  4 Dec 2026 22:40:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 607BF6B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:40:25 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BF70D80371
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:40:24 +0000 (UTC)
X-FDA: 85508526768.07.9F5181E
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	by imf31.hostedemail.com (Postfix) with ESMTP id E8DE020007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:40:22 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SegeHtp0;
	spf=pass (imf31.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796442023;
	b=gx3ca+C8og9a3tzs0v+ux+zQxlOqLE9IRndcTcV2/5uiN1gWkewIb3XQxOaL0YAl3ybIJd
	ZQpQb2SiTl15kPQGYLp4ff8VggFMbf1SOQjNJfu5CIGQkzeR6yC0P4g1CjLabUFZbw3O5M
	SgyMOzTC4FUl1Fypoq3sPzIdQm4LhrY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796442023;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G3VYR6cFcRsMyes3FEA59VLOVG3zsyjGATLKISLcEIY=;
	b=VYKdnN75zsw2HNI+XKDXG3eJde37rREZR0ECzZTxMhSapobXA2mWZGJc+90wENN8fAq7oB
	8t7EhyTzkPxMH7r/2rDUUpKQlzsZCLJX2Xc9SJRBE7YjgvsDEKlf0jga85zP5nqJhEFYwT
	FmAMdo3M/BflEj94RIPhHm88ojhZpnU=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SegeHtp0;
	spf=pass (imf31.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b626b43b0cso14199a91.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 19:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442022; x=1797046822; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G3VYR6cFcRsMyes3FEA59VLOVG3zsyjGATLKISLcEIY=;
        b=SegeHtp0APs7j29LLQ5Tkojzvl2sFjIDE1e4fV5SKPTygqOKluKPtF6UxIf+svoM4M
         zrqjsKCu3Dm4LkoSygYq0kRLtk/iW+HysQyOuN4g2s+uxmuTC3BPduYAtxnlxDKayk3k
         b25R3yRa+dxPuLPpT5h07D25+Rr92i56hPGS7dg6+r4xt+H/Gvp+mT1O6oLYK+vtmmx6
         j50/J8yQtvk2qhp3r77qwsohrwSh4nT/bYeAxjx3DlVTv9rw5mWsWB51mcIGNahxOn1/
         3/8o0lV6Pk0/ECshHIJZijvj0W76fNtVtg15FdP9cn0MQMcAxCmop+aCETMrseFYPcgY
         yjAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442022; x=1797046822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G3VYR6cFcRsMyes3FEA59VLOVG3zsyjGATLKISLcEIY=;
        b=knek/1iiAHcBmyuXsY67BUm1IdPDYkv8FJ6uzi6XUzhI+ry20dzbpKhCJY4fIAs1GE
         Enki9o29jIFG4xN/0loKPuSzNiMInQX3N8qVB6dkuhiOYQdTRvHBQ6jbad4eTVH32s7Z
         1ItZ27hWSMf5hYiTfHZHUwtIamHEK7jkdU+4h9NXU9DAskwOu/1BAeanMVaMDEzWRygj
         TUOIwmzNr6HOqI0/ffHZA3xWf2k5jA8DnOrljufykmdRTDhhpsZWDBh1VImoQou5ISiK
         yavL196pmiC47QuzOX/LdiatQ5S78IzZ1tLr7b3gGigPQGsjYsUHrxYXKeMDL/NQyHWu
         3ClQ==
X-Forwarded-Encrypted: i=1; AL+hErHrVbe/8AbAy9VVkQ7QIOxOQ83aT/O5zuHnHQ5VtOoiWFS7OFQvCPJeeR6Tcp8GCiYlzu9X2/Irdw==@kvack.org
X-Gm-Message-State: AB4q+uEQNs53XPMslCsTKHNBezcVfXMViWoADt/8mUOwCEyp+Ly6NpAa
	WqMU+OhEbLkcGhBE+euJLq91vhW/T3zXEY2HNy3p00qNmEv2dYsk6XPh
X-Gm-Gg: AZFdTZdo828abASM9t7VmkBjg8ROcbzHQpeVMg5+2hUk/rHx4sDW+jn2zPTd9iotH/0
	+YIsMqd8f9JzFUbNr2DJL07HC66QLf4cNK0NjgPEYyEagag7G++VjCsu0BtEmhTwmK9rWSa0hSo
	qPexurkoXmU9ubyMG48L/OFaF4OeMH5jKaTs4u3DLOAimUsByK7rxAnwrcN9gNKk4DVCLQNdhhH
	q54yl7lb9oEwmTZhNJYl3REwPQQoHsj/fn/SztzViuHZMo9JfeES6XnrWSnZC3oTsND3i8IgIys
	dYZqw/mrSgEaHl8hahZS7ph4j6OOgA7I8KvnLLb+EK3Bf9nLE8GHTMmdIc4Aeg3h1gqADnGyyn3
	2OukQdHHLAlKiuEf868K8Yw7EWVxg0eu6H1JEpHNsKznv5P81ClZk9HFvOXwEnirWUZ0j5DL7Cp
	gahat4nnPTIJI2Whqf6UGiB5qLcBxhe7WDAUP/3g33sXBmHMMJnhCa88Y6wM/LxM5A1rH0M/jTZ
	ZnrfOr8IzdXauvMjau178iGmeoVFikpkDqcwcOUzqBwbQktjyIJHA0KY67+dLm3ArxPPtg5WDHe
	Q9OW/LnLNUKO5ypiAdjuzUt6ydW215gJJBdjhTlDQ7d6YhQjxtZM9zBFZHuF8Xg=
X-Received: by 2002:a17:903:2ce:b0:2f0:33d8:f88d with SMTP id d9443c01a7336-2f1e7fc1735mr23099045ad.0.1796442021717;
        Fri, 04 Dec 2026 19:40:21 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7941896sm21423225ad.52.2026.12.04.19.40.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:40:21 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
To: Suren Baghdasaryan <surenb@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Chuanhua Han <hanchuanhua@xiaomi.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Jann Horn <jannh@google.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Barry Song <baohua@kernel.org>,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/2] mm/mmap_lock: add try_lock_next_vma()
Date: Sat,  5 Dec 2026 11:39:50 +0800
Message-Id: <20261205033951.1811578-2-hanchuanhua802@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E8DE020007
X-Stat-Signature: ima9eid4y14b5as5b5wfirub9tow1krh
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796442022-307362
X-HE-Meta: U2FsdGVkX1+S4McUAaM2i8Fwjq3xTrtv1X/MQvnjLqWJ7WK7vnIKKs0Kbk44kYgvTFt05KEJTAU7kpDN0BTY4aFyTMYXDxU3mZDoJVwat34gKacoCP7nsiBWSzv8RR4E7ieIjOyAS+Q9at1fQG5p7e4HxiD8SeisbYDmWYNQ315+zEPVv4Q9/LkEp9HpL+uGc2RT4NaYE60wQ+Uc3ImL2bWlhekI47Qjwl0oHIbnMjlZumPGhNOSe30XDUrYMJaw+aX0OIKPCtcUT2rVzQoHLbckCzCTFR7GOkrizDZRUkL1OwNyLyf+VGHCZvSaVldczpk3r6SQxZWfZl57+QiHFfU/YLa2d4fLyg9av1vQIz4m/wlh8xaHgclwkCBw5TOICieZXYT8nrIuLIDoLpLEm+8zBpRxBahEsk4YVq6DzupeHgYOBoLP/3CWDBUfOZQdI/LFXycuHGWekVtAU1ATwaDV+ydGJBWjcSgKFBLDZcUGqGH9Ep3cXJf916awhXlVM+YVRk6jxpo/q57ELwmWAWi2xjD9ZfcT/quQ3dChvKHWDgbpma1rBnVD8AcJAv0ZToXBaaYLglJ47JWvNaGKyajyXyHPhQ4h9yriNDLIBPyzXo2xykiK1DI4UMsIvYAhVgAdC+q4ZVfcpdDlWH/JGiQrRPgGwW73xmlQsfOOraaeq+X3ca2nXJa8adyJvg5CdmFDuGOsNU9n7S6GGolnJmZs3B9EhctUKXa/bOpCSt7ShUo3hOqLYSgP7lDR4l6TJ0STXMW8MZXPbE4XrVcni/7xdwTpfVZ+/NBYma9cfK1Fr58tZWfpkmtl/ma66p3rYbm7f8l5aVG6PCaipYNMm4RDAIN7XQ7n09IfAHEHjnNYCHZhDPj3qD+Ijl4v20W89M4XAF4HxvjzziXmQeXD1xYUkSgIVxAg0wSEg/jNZMqG3XIq33I5UQ5dgpDweCe/6ibvQKDzkh/00KFLHlb
 Wys7HXpZ
 WJzTPRUDZOf7BoQMPuWv91qq0yXtpMV1Mo4U0+6/RlFTBQoJD8CLBcYEAkBfSyUwde2uoyaK+gu/jCRC3YuUqWz4s2wxYtgGrAM4G5qy2lxeoD1icwlVqfBL4EZkMCYou2II5VYJzdSer490uikrhpXE14DBoNX9a5bGNYt3UQ/JqUT0aYYPWwClB2w329y777A/1lj76xijuddYmjuNBHiQoeFXsbZcCp1WUHwWGnON6BAfMok4WSsTnQ4S65CoRFkWINkK8qAxKFbzZPCpyuxUb4+bWRGvqPwjnW1i+BtuILIRiuYAJUNwojCc/f5GYYv3DQ3of2t8sF0HdEYuKgtNM1OaGVrOCfPitUXIEZoKBXr7G7tj7f1/KmN2Zs0LQ48qyjRxxM8CNK0XZyvsLMLy/X7biZu1bBwwSDt2CYor+B7tp/jokwGvE/b5rk5jA6jInWZM8Z2KfJ/gRooVvTFcEgGQKT8YnV0dYW7SSyxzzDuKpITW1dKl1/hMpPKUsP+l6n9+1D02e65j+6vI1iZPjS/Ba44W3WnLaDzcp5sTWSe8nQcrfBY8ck500UFDAqRie1dpiHqMD4okh/vG9u8y2MloyWIZNuZJ03XemdVkV1tj+4yhHGtjbT0DWzeMX28XTLhk/jWJ7VAaDr8lR7nL3rVrsCUUhWG4S+w/Jusd2P4NI+ZnIcn3IeWvPkKale1mj2mEJxkyQVXZ8FdXtbaQgAUabzxZvomqQnlnDB9usFOQx+6Nldbmu4w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chuanhua Han <hanchuanhua@xiaomi.com>

lock_next_vma() iterates VMAs under RCU and read-locks each, falling
back to mmap_lock when a VMA cannot be locked or the tree may have
changed under the iterator, so that no VMA is missed. Some callers
cannot take mmap_lock, or would rather skip a VMA than wait for it:
the BPF task_vma iterator can run in contexts that cannot sleep, and
open-codes such a loop on top of lock_vma_under_rcu().

Add try_lock_next_vma(), a variant of lock_next_vma() that never takes
mmap_lock. It continues a VMA iterator up to an end address, and
skips a VMA whose lock cannot be taken. A VMA being modified
concurrently may therefore be missed.

It read-locks the VMA found by the iterator directly with
vma_start_read(), instead of looking it up again from the root of the
tree, as lock_vma_under_rcu() does. vma_start_read() leaves the RCU
read side critical section on failure, so take a nested one around it,
and the caller's stays held. If the VMA has been reused by another mm,
vma_start_read() drops that mm with mmdrop_async() since
commit 44926897b6c2 ("mm/vma: drop mm asynchronously in
vma_start_read()"), so its failure path no longer runs __mmdrop() and
takes no lock such as pgd_lock. try_lock_next_vma() can therefore be
called in the caller's RCU read side critical section, in which the
iterator stays valid across calls.

The VMA locked may have changed between the lookup and the lock. Once
locked, it is still in the tree, so if it still covers the lowest
address of interest in the range it was found in, nothing can be
mapped between that address and its start, and it is returned, with
the iterator moved to its end if that has moved. Otherwise, for
example if it was split and another VMA now maps its start, that
range is looked up again, as when the VMA was detached. Only a VMA
whose lock cannot be taken, or mapped into a range already searched,
is missed.

The next patch converts the BPF task_vma iterator, which makes its
lookup and locking about 40% faster.

Suggested-by: Suren Baghdasaryan <surenb@google.com>
Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 include/linux/mmap_lock.h |  4 +++
 mm/mmap_lock.c            | 62 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 66 insertions(+)

diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index bada7a03ddf4..792139aa4294 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -556,6 +556,10 @@ static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
  */
 struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 				     unsigned long from_addr);
+struct vm_area_struct *try_lock_next_vma(struct mm_struct *mm,
+					 struct vma_iterator *vmi,
+					 unsigned long from_addr,
+					 unsigned long end);
 
 static inline void vma_assert_can_modify(struct vm_area_struct *vma)
 {
diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index c7261f980cef..7d542f5d6d3f 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -522,6 +522,68 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	return vma;
 }
 
+/**
+ * try_lock_next_vma() - Try to read-lock the next VMA, without mmap_lock.
+ * @mm: the mm_struct of the address space to search
+ * @vmi: VMA iterator on @mm, at or before @from_addr, used under RCU
+ * @from_addr: the lowest address of interest
+ * @end: the end of the range searched (exclusive)
+ *
+ * Unlike lock_next_vma(), never take mmap_lock: a VMA whose lock cannot be
+ * taken is skipped, and the search continues after it. So a VMA being
+ * modified, or mapped into a gap already searched, concurrently may be
+ * missed.
+ *
+ * Context: RCU read side critical section, which stays held. Does not sleep.
+ * Return: a read-locked VMA overlapping [@from_addr, @end), with @vmi at its
+ * end, or NULL.
+ */
+struct vm_area_struct *try_lock_next_vma(struct mm_struct *mm,
+					 struct vma_iterator *vmi,
+					 unsigned long from_addr,
+					 unsigned long end)
+{
+	struct vm_area_struct *vma, *locked;
+	unsigned long found_from;
+
+	RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
+
+	while ((vma = vma_find(vmi, end))) {
+		/* the lowest address of interest where it was found */
+		found_from = max(from_addr, vma_iter_addr(vmi));
+
+		/* vma_start_read() leaves RCU on failure: keep the caller's */
+		rcu_read_lock();
+		locked = vma_start_read(mm, vma);
+		if (IS_ERR_OR_NULL(locked)) {
+			/* detached: look up what replaced it */
+			if (PTR_ERR(locked) == -EAGAIN)
+				vma_iter_set(vmi, found_from);
+			continue;
+		}
+		rcu_read_unlock();
+
+		/*
+		 * Stable now, and still in the tree, but it may have changed since
+		 * it was found. If it no longer covers @found_from, another VMA
+		 * may be there now: look it up again.
+		 */
+		if (unlikely(locked->vm_start > found_from ||
+			     locked->vm_end <= found_from)) {
+			vma_end_read(locked);
+			vma_iter_set(vmi, found_from);
+			continue;
+		}
+
+		/* it may have shrunk or grown at its end: resync @vmi */
+		if (unlikely(vma_iter_end(vmi) != locked->vm_end))
+			vma_iter_set(vmi, locked->vm_end);
+		return locked;
+	}
+
+	return NULL;
+}
+
 /*
  * Called with mmap write lock held after mm->mm_lock_seq just overflowed (and
  * therefore zero), with all VMA write locks now released.
-- 
2.34.1


