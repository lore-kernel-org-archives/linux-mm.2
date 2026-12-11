Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17078606A686
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 13:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IKfM0jFt
Received: by kanga.kvack.org (Postfix)
	id 3B4996B0710; Fri, 11 Dec 2026 08:56:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 365866B0727; Fri, 11 Dec 2026 08:56:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 27B0D6B0729; Fri, 11 Dec 2026 08:56:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E30D26B0710
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:56:26 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 717D5160A26
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:56:26 +0000 (UTC)
X-FDA: 85531851972.05.05F141B
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	by imf05.hostedemail.com (Postfix) with ESMTP id 7CB1410000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:56:24 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IKfM0jFt;
	spf=pass (imf05.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.128 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796997384;
	b=Ac9rlIKj2po+VWJ4zR98nWuv23N4PAyVNbPNMe4K3rS80erH9MiBQXahIlW1A1IlipEtTA
	UMABecNNW6UgnmXeh+2ftsSaaFQwqcVi47TykSsPimpSgWFAdboNu6plQkF536YeqZ/Vle
	G3UYklNqGjKzf5J+VHQo9o4UexlpxvA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796997384;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=kzSyh5U73d+flDTGwd7lqphr/pqW+z06y2Zsy9XpYB4=;
	b=xprHRwiW0Pyfun+0OqF9nJoXJSkmJ9Z4lbCKC6AKnfnk89SH/SwcLlD3EFzTiz3oNzYc/F
	mo1Y2bBXyY83yYrRrGCBcWEgCBV6UmE1uI1ScYxGeDDSwaU3XF/MkO/H4RdjZrdwwzIAKW
	Qh+H47D+vc1ztp1Qw0d51SNBOq/lkZY=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IKfM0jFt;
	spf=pass (imf05.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.128 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so178383a91.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997383; x=1797602183; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kzSyh5U73d+flDTGwd7lqphr/pqW+z06y2Zsy9XpYB4=;
        b=IKfM0jFt93jNWNCWwYwm3YyAH17+NWZP86QrIlDb3LL6a0TkgdVr1uKwdI4Y6gclxa
         Cil4afHhakzk8jwRPUDzDjKjz0a+76kc5zpLCgZpXr5/+CahagUPNNUDntD+O/61bE4r
         cmvv7R9Nvij9GDG7mgLOvNpczUca96nTNFxYw/wd9B+8zmsi2ExnitH9u27uqiy/xkiz
         pImPzg3HhHrIoCRZgYJ4Dmw9py5x9S62Dci6pLig0Tk6jXTMSl9J1Qyk2PC2Uo7vfWEW
         sO6oTMvPdDJr4QvdFZtQU9HYq0pIImtmmXTVZ61C952PXOodhWVRV4OFAH2OkNkOLSAQ
         4hEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997383; x=1797602183;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kzSyh5U73d+flDTGwd7lqphr/pqW+z06y2Zsy9XpYB4=;
        b=Y5fCQ0ixZkRhU2S5mQqk1wsBC+3lvBRf4h7xM0AWY/VupPB+P/e/ZMKeZGUxelpeD5
         iPA2795QMfkqDMBYOpJ/3adLkPUSpp3GOiojTCNABMnA3zf6tINaxrd9soiHz9HOfJtR
         yciasARvOj+7kdcRV//zuRSVhTm7t/Fdoqu2QDmcwYmUzt6g9yWvKh8l5siexZ1/OGc6
         L93pmthoZvALcS/E2yDjN9NTbZ8Vr84z/RnlPvyggexZj6T0pqVO3AIVfPrKe2ielarj
         Osjz5+hj4f6h5lChwLzp5AMd/j1e0PNZCVXC/3UMM+2vPWT8szLjFT+lhuoZTVpM9nYa
         t8rg==
X-Forwarded-Encrypted: i=1; AL+hErHgLDgSpHGFahXrIhS2KeNXAFLLLOD0xImcOO80CHAwfRrsaxPggMS9dp1eX81Nu8lvgkMFigIjwg==@kvack.org
X-Gm-Message-State: AB4q+uE3MP8bTuHak1lIUhVumAaCtcJ8jfM4bVZ1Zhb/w8AKQzp9Tzz4
	ENleCifx07C3GsY0I0PJKxCruBkH4obAZ2wYzT/tqZdnpLrB8W5lymZZ
X-Gm-Gg: AZFdTZfxAOlOvile4Lyuinx3z+J0KZElMQjmxnHKi8Ar7w3NvTJOacmlicz1Cx1NGWt
	t4QP+4B6N05Jvy89VuG8FJCChdDtV1zAFLzfLCPJqQmQwYmnBzP7sba13eKGQIw+N4Y/bLxTBsm
	tGaaEMqJTK8BqGvAq1MKpJkQQBOU4ZjYHFSfPwLlxmrRg4aqz3vpBe/xlfq1qNZW25J6lmguKhQ
	a4PlmbdqsrQHENI0R1Lycaqio8R3zPWfvEerBg87OSKzkp67YWLifTGRe7ZJC1mBIAnlX5DnJAs
	cu85UVrdksAJjLApGIa4GlBNpQP69Rs9UcAz6A1NwJrRXuobDCtnUz3J9FDTGE6+6K5MSrvnuI1
	fZtbHmz8Vr8Zisl4l+9hqSV6RZjCfyMBEuxt0iP8gCWyRYk+oR9oZ9Bht+AA/ZgOQmpsXClQLAm
	8iKphsBiWFOpyW+uRNrW0w208oWLwSdAsLGKs8JA3rZmJQidh8UVXWhlJirOOAuI2SlXkktgM9U
	Xh1991QNeH7Mwo67OQasWPrLGbZ/3ihBuv6VA5SpJA/+bFx78DOZIBRLfdRsouyX+fg+3SCSY74
	Bnjyw8+sCzN+MysEDPU/L/j4AieLO8BG9CL8gfVC1a243nHkt4O6omj9bhUaIwWAEnodHnR3wkU
	YEtTyK9lqdEDhwP+nwFeWpbb5w//WHeED06LKus/aZetKhETeKa9jjrR3ehCgTg==
X-Received: by 2002:a17:90b:35c7:b0:3b0:b35e:b373 with SMTP id 98e67ed59e1d1-3b8ba1c56bcmr2258673a91.4.1796997382962;
        Fri, 11 Dec 2026 05:56:22 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm3929780a91.5.2026.12.11.05.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:56:22 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 12 Dec 2026 00:49:44 +1100
Subject: [PATCH v2] mm: multi-gen LRU: migrate every mm owner on memcg
 attach
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-mglru-memcg-attach-fix-20261112-v2-1-7e96cdd85f8a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2NwQrCMBBEf6Xs2YUmFFv9FfGw2axNxERJ0iKU/
 ruJgsc3M7zZIEvykuHcbZBk9dk/YwV96IAdxVnQ28qge31USmkM8yMtGCTwjFQKscObf+O/Hy0
 PJzsNYz8xVMsrSe2/D5frj/Ni7sKladvCUBY0iSK7FgXKRRLs+wdn6QArnAAAAA==
X-Change-ID: 20261112-mglru-memcg-attach-fix-20261112-7dc49d84708c
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Yu Zhao <yuzhao@google.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Barry Song <baohua@kernel.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brian Geffon <bgeffon@google.com>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, cgroups@vger.kernel.org, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Xueyuan Chen <xueyuan.chen21@gmail.com>, 
 Ridong Chen <ridong.chen@linux.dev>, Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Miguel Ojeda <ojeda@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 llvm@lists.linux.dev, Ridong Chen <chenridong@xiaomi.com>, david@kernel.org, 
 rppt@kernel.org, vbabka@kernel.org
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7CB1410000C
X-Rspam-User:
X-Stat-Signature: p1opfery3g9bgou5ucufxhaqqdhfeoft
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796997384-308956
X-HE-Meta: U2FsdGVkX1/QnnVm47pIejgpmlrEbIiYPIhrqt/+8dSZXIl2qAmOQBev291bhJfzE64Xvm2B8mT1M1X3I0YttkNlj6DlYQKic0Z9FZJTSY6u1pUERuiBhcfUtHCN4SGab80FHbSNbzUSYYdHxisMsakbhfZJuCXX9GjBYF8FsInqw32iImgIlfKH9pwGBlh91R3w91ICLijFaAqKq7L9i4bvqizcFmVIpz1L5PdrbZPw6mmxzmHQDQ6xZFMEkotUv3A6yIoXL8Hs4S8rdZXmFhbFEkj3n9cKvoiQaCSXol+uQKfEfyni7DLZqy67AUCpt3PbPNznNd9caqU8O6Sh8n/aqezIWK/RdrqTZv7LVA4X3/G3pvRqWQ2YSmhoDqYnMRBqewL1/7pUjzcZjiOJuUUW/J7bDb8k34bFXXFQvdbE1GNKOt/SJ/0pjk/m/H8QgnlkMridCUEal+99Tndu7vnolg+iMFh7rtZALK5h6BoedJCOJltJb6gCNPL42Ek+G2HW65IA6pi/RMwiTf+DPEfjJfXcWwoAhYctnNctlMn/M2+cpKrohcjv1Z24MlsgfAlMt3VLIW23LHxSbs9bYUr3Jaynqzsi4/TGzHuuftTnk3irY5AJ8cXRmheT8ZipcvCQfKIA4PpjOYzSZecPpIEaY/oPd8XLMCt1fHM91KoAG7ZgAYtVR+temgwL2kGtzOLR2CaDTjuInwXSKiaM5YEuoH67SV/lN7t3dPVwISK2/YqYnd+k3UgbUzRrTXo6TtbEBRdYrmiB6f4G2FlmJ/17/6fJeP4qeHtHbxfXYFE8k5VF0pfzDJDDxa2Bzz/kBMhHbc1QqzOeBZbuZzfzOUmnBPCjeN6EtYIbJb5c4wJrujaxi7kqq0eGqvQB3kXbFfgVh0uezexUhrFdSI6rrslkvFAEM3c7/6TnaCqJkm496LFmcq1yed5j2jQHolsCufTbcq4cRWUdlyg+zEK
 bYYUbmde
 SaN3Vlf8aa0CJM1cKk57G9rHe4rEdiTe5MxxBsYLcuCkL6SPKUjJEvKnkcqLI92cOXJHz7trL9ZpZ9bICu4punQBhqk+tdU0ITGNUEY5NAS/Y7sfcgO5gA0no54yzKsNyph3MmSIBQFsEFMVzFh32cXOrjgnyrAIN3mrthepJnYv9iEHL3HiHwpnF4nMYJ05hChnYkRDi4H0YsmzGAOKkW93kMirI/wQbvVrtTRd86D+QX7sYgbvznNVDWC26jqLMGSXmVjXM2sKkUuNjAgb3FAo76A9aO32/AAXbFm3EK/C3I80K1WbWWJjh/kzL4x72nwKhDlK7NIhZcclk8dummzAUNzySLEBqAU4fbk9c1WHUds0Sr9a+WGSGVBz+PQ3yySdvh2HKrK4wKBtkMseaKObbxMUWKhc1qJkMacXpI2Ql6NVBCHqnUu3D7ZS3qryJahD/KbO3IvLDV1KWkFnysROt2OJWnVxd/bDkPhNAOrHuVGi3J8BaCkesUw8TspPlmqxfLHAzYFxHdoH9pUDQcahZodCnjXMHKdVNFhefN0F4SvYOk/9H8UCq3eoMGvEmRae2ZQXCYnlms8gABJiIISRX1ikc7gunfNGidZgOqTFwjLe1w1uyMgkrDitV/yk5cnhCOfOul7/MZ7BuDEi8JwW4MyUeGd4YsgTRt2/tp5GoEEYmk3yQPz9iTzykHCnRUp3v6Zi+5pTecAzvw+kx7VHCb8cDLQqqM2crJIXxhkcUHO9QSvtrDdP825NjMI/hONAvamj4hVzDdmT0CHCtNFp7tWZ/4OAAkzoD
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a task moves to another memcg, MGLRU should move the mm it owns to
the new memcg's mm list.  mem_cgroup_lru_gen_attach() only checks the
first thread-group leader in the taskset, though.  A taskset can have
several processes, e.g., when +memory is enabled on a parent, or no
leader at all if the leader has exited.  An mm missed this way stays on
the old list, so the new memcg's aging doesn't walk it, and it keeps the
old memcg alive after its memory controller is disabled.

Walk the whole taskset and migrate each mm on finding its owner.  As
Xueyuan suggested, cache the thread group of the last owner found so
that later tasks in that group can skip task_lock().  Compile the walk
only when MGLRU supports page table walks, since lru_gen_migrate_mm()
is empty otherwise.

Remove cgroup_taskset_for_each_leader(), which now has no callers.

In an x86_64 QEMU/KVM microbenchmark, moving a 256-thread process via
cgroup.procs took 27.36 us, up from 25.41 us on the unpatched kernel
(7.7%).  For a single thread the increase was about 52 ns (2.8%).

Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
Suggested-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
Suggested-by: Ridong Chen <ridong.chen@linux.dev>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Tests passed on x86_64 QEMU/KVM.

Changes in v2:
- Cache the thread group after finding the mm owner, as suggested by
  Xueyuan Chen. This reduced the 256-thread cgroup.procs write latency
  from 32.44 us in v1 to 27.36 us in the same run (15.7%).
- Drop the unused cgroup_taskset_for_each_leader() macro and its
  .clang-format entry, as suggested by Ridong Chen.

v1:
https://lore.kernel.org/linux-mm/20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com/
---
 .clang-format          |  1 -
 include/linux/cgroup.h | 17 -----------------
 mm/memcontrol.c        | 25 +++++++++++++------------
 3 files changed, 13 insertions(+), 30 deletions(-)

diff --git a/.clang-format b/.clang-format
index 395292ab2ac6..f468d47affe5 100644
--- a/.clang-format
+++ b/.clang-format
@@ -123,7 +123,6 @@ ForEachMacros:
   - 'btree_for_each_safel'
   - 'card_for_each_dev'
   - 'cgroup_taskset_for_each'
-  - 'cgroup_taskset_for_each_leader'
   - 'cpu_aggr_map__for_each_idx'
   - 'cpufreq_for_each_efficient_entry_idx'
   - 'cpufreq_for_each_entry'
diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index 2afb4cb2bb4f..a847ccf49422 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -364,23 +364,6 @@ void css_task_iter_end(struct css_task_iter *it);
 	     (task);							\
 	     (task) = cgroup_taskset_next((tset), &(dst_css)))
 
-/**
- * cgroup_taskset_for_each_leader - iterate group leaders in a cgroup_taskset
- * @leader: the loop cursor
- * @dst_css: the destination css
- * @tset: taskset to iterate
- *
- * Iterate threadgroup leaders of @tset.  For single-task migrations, @tset
- * may not contain any.
- */
-#define cgroup_taskset_for_each_leader(leader, dst_css, tset)		\
-	for ((leader) = cgroup_taskset_first((tset), &(dst_css));	\
-	     (leader);							\
-	     (leader) = cgroup_taskset_next((tset), &(dst_css)))	\
-		if ((leader) != (leader)->group_leader)			\
-			;						\
-		else
-
 /*
  * Inline functions.
  */
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 84f4a8fd4d16..6879dffa783a 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -4762,27 +4762,28 @@ static void mem_cgroup_exit(struct task_struct *task)
 	task->objcg = NULL;
 }
 
-#ifdef CONFIG_LRU_GEN
+#ifdef CONFIG_LRU_GEN_WALKS_MMU
 static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset)
 {
 	struct task_struct *task;
 	struct cgroup_subsys_state *css;
+	struct signal_struct *last_signal = NULL;
 
-	/* find the first leader if there is any */
-	cgroup_taskset_for_each_leader(task, css, tset)
-		break;
-
-	if (!task)
-		return;
+	cgroup_taskset_for_each(task, css, tset) {
+		if (task->signal == last_signal)
+			continue;
 
-	task_lock(task);
-	if (task->mm && READ_ONCE(task->mm->owner) == task)
-		lru_gen_migrate_mm(task->mm);
-	task_unlock(task);
+		task_lock(task);
+		if (task->mm && READ_ONCE(task->mm->owner) == task) {
+			lru_gen_migrate_mm(task->mm);
+			last_signal = task->signal;
+		}
+		task_unlock(task);
+	}
 }
 #else
 static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset) {}
-#endif /* CONFIG_LRU_GEN */
+#endif /* CONFIG_LRU_GEN_WALKS_MMU */
 
 static void mem_cgroup_kmem_attach(struct cgroup_taskset *tset)
 {

---
base-commit: 067c5c24cef23d913b67eaaf71ae67e7169a6620
change-id: 20261112-mglru-memcg-attach-fix-20261112-7dc49d84708c

Best regards,
--  
Aveline Noir <jm5905938@gmail.com>


