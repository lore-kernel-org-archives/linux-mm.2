Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C692606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 11:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=Db/xINS3
Received: by kanga.kvack.org (Postfix)
	id 5B3E96B05B8; Wed, 30 Dec 2026 06:39:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 58B8F6B05B9; Wed, 30 Dec 2026 06:39:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C8886B05BA; Wed, 30 Dec 2026 06:39:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2E1E66B05B8
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 06:39:54 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9EB1EC0BAD
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:39:53 +0000 (UTC)
X-FDA: 85600455066.14.44D382F
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	by imf02.hostedemail.com (Postfix) with ESMTP id 8BC1E8000C
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:39:51 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=molgen.mpg.de header.s=20260906 header.b="Db/xINS3";
	dmarc=pass (policy=none) header.from=molgen.mpg.de;
	spf=pass (imf02.hostedemail.com: domain of pmenzel@molgen.mpg.de designates 141.14.17.11 as permitted sender) smtp.mailfrom=pmenzel@molgen.mpg.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798630792;
	b=inXQGNrvL325TJtd+NsNGkB3WaR8MoWU+3Fphv/S9SEZbMz+YuatzuRWjLHhCt+hxHu1Ow
	CNncdITd2iugXvXFCsLM2HCTP7AsA862Q0wBKRgfWV2AZFaRi5I7tvRVBJTwMHYqg6mMeH
	JLGL63W88TiFVHdcO0wyfNTLJkzyPxs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798630792;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=V+G49z+veDpYziCYzSAJQ893GZ+mZXDO85zSVSH9HR0=;
	b=43K4Ri0hH3vbnRpHWdZPhraD4MjTe4ig/r/wdvoxnc5fI2Y+s+8/J9tZa7hkKUMQZVC0uG
	tKBf20nH0SpfMf30ncPMrLPwmOR1YebylfApejCfwkZ+l6grL/49vlr5+X2XjPFfMeQRxE
	SFts6LhF2LQI4oYU5OPaUC59JbH0u1Y=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=molgen.mpg.de header.s=20260906 header.b="Db/xINS3";
	dmarc=pass (policy=none) header.from=molgen.mpg.de;
	spf=pass (imf02.hostedemail.com: domain of pmenzel@molgen.mpg.de designates 141.14.17.11 as permitted sender) smtp.mailfrom=pmenzel@molgen.mpg.de
Received: from abreu (ip-095-090-245-133.vkd79.pools.vodafone-ip.de [95.90.245.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 953E94C5E4F559;
	Wed, 30 Dec 2026 12:39:09 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Andrew Morton <akpm@linux-foundation.org>,
	Anastasios Papagiannis <tasos.papagiannnis@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Alexei Starovoitov <ast@kernel.org>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] mm: Build remote string copy only with BPF_SYSCALL
Date: Wed, 30 Dec 2026 12:38:57 +0100
Message-ID: <20261230113900.536865-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798630751; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=V+G49z+veDpYziCYzSAJQ893GZ+mZXDO85zSVSH9HR0=; 
	b=Db/xINS3gV7Zzo+vc9+UxURHjrqUUBUDeEAGJFx5YdL4VSYAZXlIEJgNn2T2RFlqf8vRmCCDv96F
	Ms/h03WpcBgH/lVf3v8f8SJW+sf+2fKYqbmWPqtllwibuI810wqohTuksMqFz3ovocdhLYlVN4iDdB
	3jgvBeofiNcEWRf6Glt8j6amKksHl4u4wo1fHRzs2YF0jJ6BKtU2TUTuoqB36UTRvyM0pnFpjIajyk
	OCRGci+NonnIIPGT033dzD3r51f2kNF3bZ6QtmpsMF7NLAyj2uAziG9u0FoId8MghFZI6IN6iLFo1X
	3x72u6k0YN6fl+4kfuR0Mtkh1JpS/ClQ==
X-Stat-Signature: bea7ruxigekxesx3cwhwqtfxh8bx8wp4
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8BC1E8000C
X-HE-Tag: 1798630791-691935
X-HE-Meta: U2FsdGVkX1/3kSFX11faFVQSwdK5zwt/em8Fpp7zgn9w5qy6nWktsMjFfhipcL4/bYmrVS3cX3Dptf/5KBtw2qWTJ2qElvpjrdEoAEQyBWRLEL0dyBL+akqoeaHhQGqcXRfYOH2xoVQdllhhwusznvgaGvaI/bxzgYpPk66DUepmTqSt4HO4c2nX5WFyyXtNtGs444fhXEvUBxSJ8iUvc802RonIb7IUjAO7M2GK0VGL0+TPlwxK3s9s+4mHyX+X9HiLJmL5OjYHwqSt4TImIPlM7b6eHswvn81WmDOvEFliw6x70MIoxvDQZnJdKw+79x8mKBqdbIH3Dvh6p42G1ijeWzcK57VKjXl0XkxiLS1FAkXlDaNpMBFl5Kvs8KdiHr/Gn0KrJ5jgDYlan4DTyu8c20N+IV4P4rVwOVugQo+lzxFl6KNWx/jNUxjnaG5YbD2sr7x6BiHha5focKdl830RZEw346AoUZmhXnpMK2VO2fHNNDKUXWPJz4/cJx43AA2p8Spn6iClIYxBIo41WFTVQ5MsM2HbaCITnkr91KjOmZpOQSlC5cCUPlJiNpnOWsu0vkpN54im8raS9BrZOSr77+tSOk9SPDrcgUsqSq7QsmP9PI7FbIJlCqaFpXWsaJQ/gMq9dwsodjA3fpxjqylACwHfpa1Ns5I/DhERi1P5T3LUft8uyhtiMIdM67ET1j7v2KucaTBe7dbGoxTqcrqxtDJyP8sc90Ff9Tz54InO6HHSPCJ9yaf6KFK1c1jSzbQtPede3SPRgCwuXlOp9CF28I3c0YhavsxNMLiJ1SuUlh9yRPeWPv+H4UVQcJIN4UdO70I9i1ow5dsWkkR/UUBBCauUoYAMklTMmUv9NB16Ak5MAg+tmYrBtNJKh6qP9k302p3l/cPfMwMXdZw2t5MqaNOzG7g1eoRgDvY3Z00cNX2+MJZhUlzNxgUelQHsxfzwyvu+8AXsy4BOjgg
 eVrhQmZL
 cF2T7shKyWT8pEwtzWZZ72oWr1cgn5eqOC7Ng3OMCwtUBvmrM/B/Epz1cTmcB5nUd0hlj5zUiheMkn+yMt580aL94rnis+37553GykPilHuXmZqQJNNjqKXnfRCQ7EhOIc2gwUvHxeiaaO4JXiFAsO56z98WzH4hCNRhh4yj0nxHgCOQQUwPEnIGMP7k4j1B3n9+pGo2czBGJs7a8K1dmAb1OUfwnb+7PbdFkeZ4Y69ufvabWrz4i3p2/P2estrZhwGY+45hrCYrp/kdx/4yQEPM00niXAh2J7Q7ovHaRxlfYIUmqSpkANJPik6lNv9Qq+mXGOlh/vCCa9MzzOMHvJg5CWmlYt5A/fbaPsAjqh1cNJ+4Q/P9FztAqLKwcBjadMau0UtAwBugQOwXs9/jXMG/NgrJiJMLGKKrRZSmEcJBqD0l67ElKiLOfBfSmmkevSPFBi0PVYTsD2wI3MWeGvUe4rEA5kcn+CWXyHMKHzf/HSUfuzWWNKdB7c3V1wMRgoO3jrE7gIQQepBA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

copy_remote_mm_str() and copy_remote_vm_str() are only used by BPF
helpers, and copy_remote_vm_str() used to be built only with
CONFIG_BPF_SYSCALL. The commit adding copy_remote_mm_str() moved the
code and dropped the guard, so kernels without BPF got unused code.
There is no other effect.

Restore the guard, and cover the new function and the declarations with
it.

With GCC 12.5.0, this shrinks the text of tinyconfig by 400 bytes on
i386 and by 512 bytes on x86_64. For use cases like putting Linux in the
flash ROM chip, that is a win.

Fixes: 69d38c792c53 ("mm: Add copy_remote_mm_str()")
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Claude Code (claude-opus-5-6) found the size increase by comparing v7.3
    and linux-next tinyconfig builds, and wrote the patch and the commit
    message.
    
    i386 and x86_64 tinyconfig and defconfig build without new warnings, and
    an i386 kernel with a serial console and an initramfs boots in QEMU. For
    mm/nommu.c, RISC-V nommu_virt_defconfig builds with clang 23.1.3, with
    and without BPF_SYSCALL.
    
    copy_remote_vm_str() is exported, but has no modular user in the tree.

 include/linux/mm.h | 2 ++
 mm/memory.c        | 2 ++
 mm/nommu.c         | 2 ++
 mm/util.c          | 2 ++
 4 files changed, 8 insertions(+)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index f5c95195de03e..36fbea5da2360 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3585,10 +3585,12 @@ extern int access_process_vm(struct task_struct *tsk, unsigned long addr,
 extern int access_remote_vm(struct mm_struct *mm, unsigned long addr,
 		void *buf, int len, unsigned int gup_flags);
 
+#ifdef CONFIG_BPF_SYSCALL
 int copy_remote_mm_str(struct mm_struct *mm, unsigned long addr,
 		void *buf, int len, unsigned int gup_flags);
 int copy_remote_vm_str(struct task_struct *tsk, unsigned long addr,
 		void *buf, int len, unsigned int gup_flags);
+#endif
 
 long get_user_pages_remote(struct mm_struct *mm,
 			   unsigned long start, unsigned long nr_pages,
diff --git a/mm/memory.c b/mm/memory.c
index 642cc61cc496d..f6b970624132b 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -7590,6 +7590,7 @@ int access_process_vm(struct task_struct *tsk, unsigned long addr,
 }
 EXPORT_SYMBOL_GPL(access_process_vm);
 
+#ifdef CONFIG_BPF_SYSCALL
 /*
  * Copy a string from another process's address space as given in mm.
  * If there is any error return -EFAULT.
@@ -7670,6 +7671,7 @@ out:
 		return err;
 	return buf - old_buf;
 }
+#endif /* CONFIG_BPF_SYSCALL */
 
 /*
  * Print the name of a VMA.
diff --git a/mm/nommu.c b/mm/nommu.c
index a971c12f27321..7ac22d3d3af68 100644
--- a/mm/nommu.c
+++ b/mm/nommu.c
@@ -1741,6 +1741,7 @@ int access_process_vm(struct task_struct *tsk, unsigned long addr, void *buf, in
 }
 EXPORT_SYMBOL_GPL(access_process_vm);
 
+#ifdef CONFIG_BPF_SYSCALL
 /*
  * Copy a string from another process's address space as given in mm.
  * If there is any error return -EFAULT.
@@ -1780,6 +1781,7 @@ out:
 	mmap_read_unlock(mm);
 	return ret;
 }
+#endif /* CONFIG_BPF_SYSCALL */
 
 /**
  * nommu_shrink_inode_mappings - Shrink the shared mappings on an inode
diff --git a/mm/util.c b/mm/util.c
index 8073af6708fbc..4b521bd1823d8 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1073,6 +1073,7 @@ out:
 	return res;
 }
 
+#ifdef CONFIG_BPF_SYSCALL
 /**
  * copy_remote_mm_str - copy a string from a remote address space.
  * @mm:         the remote address space
@@ -1132,6 +1133,7 @@ int copy_remote_vm_str(struct task_struct *tsk, unsigned long addr,
 	return ret;
 }
 EXPORT_SYMBOL_GPL(copy_remote_vm_str);
+#endif /* CONFIG_BPF_SYSCALL */
 
 int __weak memcmp_pages(struct page *page1, struct page *page2)
 {

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.56.1


