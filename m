Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23ED5606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 20:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WXCEm0TD
Received: by kanga.kvack.org (Postfix)
	id 4636A6B05F1; Wed,  2 Dec 2026 15:01:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43B686B0611; Wed,  2 Dec 2026 15:01:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 378026B0638; Wed,  2 Dec 2026 15:01:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1776E6B05F1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:01:06 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 9F5E11A047D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:01:05 +0000 (UTC)
X-FDA: 85500111690.21.BC5988F
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by imf15.hostedemail.com (Postfix) with ESMTP id C163DA0005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:01:03 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WXCEm0TD;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf15.hostedemail.com: domain of 3_XgQawUKCJAy542708805y.w86527EH-664Fuw4.8B0@flex--elkin.bounces.google.com designates 74.125.82.72 as permitted sender) smtp.mailfrom=3_XgQawUKCJAy542708805y.w86527EH-664Fuw4.8B0@flex--elkin.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796241663;
	b=o8VQgli70J5zdn0KrgRYPq1Uh/IDjbQvztr80kr6GO7ygThyYxi2t5KWh93hIegE2f5+vk
	+IhgOFWFAk453CIlBitjXGzrL7DBKUHND3qE00wIXq/lXcV1KYrKldJ+Tod9uPkoNU6Vhr
	sOrle7dkCY0ruw+MsitSgrSzK9qMFsY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796241663;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=YiRvF1s0GCc1BgrAYAx8Qf65ajxChE7F/tmt/tg0EcA=;
	b=ewRFMEB5reUS2ELyMB5gLb33sc7q/WokL2invAXF8k0ybuQXAKF9AyL2l7n1mEqAEIjBB4
	vNp+XyFn+sXK7DT3hzKLVmU2QsAC0SFXW4kfHYhxbT03YtGrWV+9WNGVbTXwg7cGWP/hYy
	CXP7f18JrbRHP9uVekwdnxI82cfS8dg=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WXCEm0TD;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf15.hostedemail.com: domain of 3_XgQawUKCJAy542708805y.w86527EH-664Fuw4.8B0@flex--elkin.bounces.google.com designates 74.125.82.72 as permitted sender) smtp.mailfrom=3_XgQawUKCJAy542708805y.w86527EH-664Fuw4.8B0@flex--elkin.bounces.google.com
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b588e4bd7fso9531991c88.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 12:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796241662; x=1796846462; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YiRvF1s0GCc1BgrAYAx8Qf65ajxChE7F/tmt/tg0EcA=;
        b=WXCEm0TDvSVPUtRd1klbspgFJahMsfvI/tmBzdCZ2VJPiX9IaDydrMRGi9DY1H88w3
         gI4JbrLczE08dr3Md162pXQVCKPmVILuxqb/PCDsgKDXxUEP6GQrNaLVp9GF8cA7FFZy
         R5dQudOPAkhgWvFCrYcBInzkG9GPgZzr3ElwVvYA9GZSsB+BbtlYT9bhNllFDNP3EZ7F
         VlT+wTy99cCYI9Kjz3he+Y2eWZ0uedKH6Rg5ZW9HMl0DT/Gdmvde+xN42xcmU3Qd8qzs
         cd/2V41rIK351tWVi0W5mD2v0lR/Wl/FUX202bVmmBuidol2h4+ALylEW6JDdBAPakHN
         8dvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796241662; x=1796846462;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YiRvF1s0GCc1BgrAYAx8Qf65ajxChE7F/tmt/tg0EcA=;
        b=hqglnzUpYGlQ8Ve16jQGqh8nHj3Dp1e+N36vZ6zPbRRGYgNQMpSEoNrug/L2ndUEiD
         m/ymGqodYp7AIykcX9SEtt5tpMUw8LpzRif10apqSs2FAN/oH41voO1D5L4i93/TPoeL
         SYvJRiBocAjQ3sivtqHFMBALZzpGO7fYY6j82iZeeaj7ADazb4qlEaMJt6VW6RpFAONw
         tEQWj9+GhSNfrdQhCc0750T/RM0wTGtGV46+Z7JRg0ot9/J09zE1GlAsdF0HqA9FAfc6
         Y14Lt3kHGpGVgl3TqQPqnEMKfr9+gvvwUcDi31FjZbxtCs9rjXzN8aGVmJHtIvYaBqQh
         Dqbw==
X-Forwarded-Encrypted: i=1; AL+hErGcFySdhN1CAMtSeveqz+AORtYMNV/wJzTxgRerNICB8yfysZ8O/ZYacoR67UUV1scY7Fevn1kEhA==@kvack.org
X-Gm-Message-State: APuU4Z9tJoDMnL/ZvUqbBbm39ZsMs72Yz/JuTUtCACuCMaVeviQupOlX
	CANXg3OdjkDj9brnW4EAFxAhyb4tRO/mjINgVNVpjMO1YZyzQIkXoJXvNs4kbKG6nTYS3pJSrRf
	dZQ==
X-Received: from dlbpt5.prod.google.com ([2002:a05:7022:e805:b0:1b5:9bda:4c97])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:f8c:b0:1b3:a89c:c456
 with SMTP id a92af1059eb24-1b55689eab5mr51516173c88.6.1796241661968; Wed, 02
 Dec 2026 12:01:01 -0800 (PST)
Date: Wed,  2 Dec 2026 20:00:56 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202200056.3555477-1-elkin@google.com>
Subject: [PATCH v2] mm/huge_memory: check VMA end bounds in insert_pmd() and insert_pud()
From: Elkin Cruz <elkin@google.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: C163DA0005
X-Rspam-User:
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: kode3r898osk9irspxskex1q48sgomnu
X-HE-Tag: 1796241663-241786
X-HE-Meta: U2FsdGVkX18FOiY4UikdE3mI3NauuEhX1G8/AHh0n1PNo0X45j7myW8t0UFfL8KjKI/t+vM5z4KSG7481h65fUPnSDGwY3zZSWikZf4ouqKv7EuEPvHKKciylsV7hgTOxtLavM91mQdzS4RV7ioBMTyVGXImFTFxVUtPz2WdCAjv+oGRDUjpdiJeRp29q7cr75RNJ3MD8dtgm9Ue/5YzJaX6nLgDZNLw6xxWmaI/flEvl8IBpO2VruO8tTZxU8xPsNGbNcLjqkQg8ZjIE3I9tp5uRaFHzmW5LzeZKJPPIcByWRrKN6WKP6eNMMx4j4H00JyfQaTlsl1d2O/Raac/LgwoDgRxLJ5F0mplZk+phLHW/UCzFm9W5o/70/LXX9373uSVWsr0ivkEiOqZnZkE3qFnevhbY1UGdrTKdWt12KU+yBNlGBzGEwg+Zw8GyfV25t/TNpe8zPr3F9R5yomrER05W49xDlTScUNlVOP4XUfZ5/mVtmbcIBJqITv+i6givqHJXfmM5eYL4XFvzCSpuDmRyHiwOF01uXk6lG1hdaDXiZLVb2NA/Qcdk2KowPNsoHfbsYXdKuZTTc6+hGHM8s7gsR3HoAq+0vmHp75gyLv4wHi+zX9Kd9OJfgkTBbnCIOFdUskvr306cYreCuKy+RyR6X4yZxZRgLAkfy/QL1GtCWh8KhhnYQJ8oFC6aiUFu0wsfyr7R1ZzvYHVDLEwdotWJICehQf+W/1RcB5ikegG/mYfhCeoQ1FYhV26JZBR3sZXS6et0OyBQH7GXvFrp1/JalAza8dfwXM2RSQseFG3tGqUbxs0pl+QvbVPBdt6WxmP/M/X+hXMpSptpQaXlEQdRMh5kYADrhz8S3tcW0qiip89Nu8MyPFKRabqAaNCcl7TNOn/5oB4kM4BhCAv36NDWTWgvzxGFRfps83Ox14cUxYqPAcHqp/8R344Bs3ptPoIuC/HiVyzlICCDvR
 a+Bbn31v
 MNegjlVvMLFmuu3VMegM8CtDt46gETdJxmxPNRWr4DyocvnJFOc/pfI9XOUaT4EBayCVZ8KZxjh8tbNVFZA+S2VDVnLIZCdcdb9LBEX7ig26MrHKeiAgr5SgjioR4LBc+HTO2siVvQEZrXeHCa2/k4PruARN70YydZK1PZu+vUAStvUP5xSEKbp3eTmcM2VEjx8aBHhjHoz6bS9mSHRNgDcd571L+2LnsneRpnBNSDOKdKF/umjXQkruNzVZAs0Jtgna4LfZZqS8ziS2h+hwH/F8sKbHaDf9UUxXdiNtvHG9I9ov+CRtoFgc3UzZVMiCI4y77YfaK7zJ8gxVg/eQ1plXIM6tNWX/iWnXcOVfFJlAiKb690pEB4mrbse5pk22h9+cJMHn8x+rIT3MTwkmPhPIttgZE0bH23JS1yZFC0d42HJZDY5qNOTpYz9PVMKbdfEW/rEz7rMLR809Jmq3md5ef1Bjbd9MiWzaFbqXZKeKNng9+MBtgQYoxDWRmLidjYU/4IHTPJuYKEKkorMK/fqbKRt15Z8EuDbi9ZW1A5oZXayooJW/0KamT4GTYcljZpzgxkmFTXZiK9Y6YVFUrkzCW/43u+GPRXloo5ITl+J5qRxP0890bgzeLYykG247FLQs82tMw8X45dvCiZJQYQlFja4eHX1R3/3DXNnTbMpkb4Oiikg6Z8ZNiT2PlZqaakkGTdmw30/XiNlGiKu7v8JaDAF12qy9h/WlteYLxMu40mZnP0Z6tUGFnbjj9qXB6dKCmpDweSJAJ/e4aY1NDATlytqudWKlDa+rFAr9KNiwwhQ7BOgy0xJOUGUllf0C9nlaa
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

insert_pmd() and insert_pud() currently check only that addr lies within
[vma->vm_start, vma->vm_end), without verifying that the full PMD or PUD
mapping fits below vma->vm_end.

All current in-tree callers already validate VMA end alignment/bounds,
so no existing user triggers this. Harden both helpers defensively by
requiring addr + HPAGE_PMD_SIZE <= vma->vm_end in insert_pmd() and
addr + HPAGE_PUD_SIZE <= vma->vm_end in insert_pud().

Signed-off-by: Elkin Cruz <elkin@google.com>
---

Changes in v2:
- Simplify checks to addr + HPAGE_{PMD,PUD}_SIZE > vma->vm_end
  (per David Hildenbrand).

v1: https://lore.kernel.org/r/20261125221911.1425213-1-elkin@google.com

This came up from a new Clang static analysis check for kernel bug
classes. The fix is entirely a hardenning change :).

Thanks,
Elkin

 mm/huge_memory.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index e167c9ea4609..bea537e9c7c3 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1630,7 +1630,7 @@ static vm_fault_t insert_pmd(struct vm_area_struct *vma, unsigned long addr,
 	spinlock_t *ptl;
 	pmd_t entry;
 
-	if (addr < vma->vm_start || addr >= vma->vm_end)
+	if (addr < vma->vm_start || addr + HPAGE_PMD_SIZE > vma->vm_end)
 		return VM_FAULT_SIGBUS;
 
 	if (arch_needs_pgtable_deposit()) {
@@ -1771,7 +1771,7 @@ static vm_fault_t insert_pud(struct vm_area_struct *vma, unsigned long addr,
 	spinlock_t *ptl;
 	pud_t entry;
 
-	if (addr < vma->vm_start || addr >= vma->vm_end)
+	if (addr < vma->vm_start || addr + HPAGE_PUD_SIZE > vma->vm_end)
 		return VM_FAULT_SIGBUS;
 
 	ptl = pud_lock(mm, pud);
-- 
2.56.1.911.g883d8bcb20-goog


