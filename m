Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7429D606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 22:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=blgSakCW
Received: by kanga.kvack.org (Postfix)
	id 52BB06B05F9; Thu, 17 Dec 2026 17:31:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D9DC6B05FA; Thu, 17 Dec 2026 17:31:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C8DC6B05FB; Thu, 17 Dec 2026 17:31:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 18FF86B05F9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:31:47 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8A6FDC048B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:31:46 +0000 (UTC)
X-FDA: 85554923412.01.7238B32
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	by imf23.hostedemail.com (Postfix) with ESMTP id 9BA42140014
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:31:44 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=blgSakCW;
	spf=pass (imf23.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.175 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797546704;
	b=ag+7ERgNmCBJOBXwhKuS3v8uXZJ+I8q4vcNdys3Zk8V9qOy/wokLHC/Hiuye/zuPs9Uyo9
	o/uLW7bmGeUwYfiLjej/UQaMWfTkOj9SNAxpuataDmdzDKsCNnO309ePvLzI/jSOjukmvk
	HScxOZqv+venBwUhIgiR0ozid7p1LHc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797546704;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f6PzzVwvYvimD4S4sJgHrSxVEm5PcbMpMYWsmESTdmw=;
	b=ez+viw6NEUvLW47KyS0zzX+EGyL7Hoebdio/G8ZRwSH4B3oiuYeOQzAi/QIZ51e9bfKAS8
	Ekt7ZUP6zCgTGUeX/i1Ngm1dQBHabuDMJZrjFrmdMczoxfzVuXcwfGhpQOK2fziZLnBwcT
	WmQNgW5KZXDnHuaMPJxa0PWSPGblAQg=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=blgSakCW;
	spf=pass (imf23.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.175 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94a7abed56aso128053785a.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546704; x=1798151504; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f6PzzVwvYvimD4S4sJgHrSxVEm5PcbMpMYWsmESTdmw=;
        b=blgSakCW/6JAjkWp5+s7fTldDmFXN5V97hBlTxMoQfffG4Dy6/GHXwAgKfCaFjLddy
         Rn22x3LvvT6OZ7REX2nq7D1VMf8gQiLaYOyUJr+8cM90dqGvFcdO32lmZDb6YnJzQUtE
         EKNxygQbngNr6XCo4SZzj5F8jaA+zrK0ckRAXY01dXDcy0Qw4Gip+yZ7kTmIpd57efuX
         728sHVFpgGwjHl54yCc4+YjOWsmWVQcxQnbaK4ckzRytByaFRqOAUDG1RADNgVwOFCKS
         ZUubneTv5ET3FYqH3/SOw826wXd+r4tYvQWbE9FOT6ZeoxVlYBnKOxOCiN8hNXUYBTFv
         GllA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546704; x=1798151504;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f6PzzVwvYvimD4S4sJgHrSxVEm5PcbMpMYWsmESTdmw=;
        b=XghXRz4HZkDPHneyKPfyx2SCHeCvCMGOOYsfUWixH5qXyXdzzRrU0fxU3v0tsWnR6J
         9ODzDoBEgKaJMRr1aEXcpMHr7oWcYGOmQuzFrhZzb8ZcdKITATOPMIhi/MUTOsbP8P+O
         F1NZPs6LWHAZH8t9XnIJW/s0TPagPiemB8AOKh97SuoCmTbX6/Zznognwm35nDhdhVPm
         SxeotBZasHEqHMzwJyYeAGVanRywQdcWqk9KFqlfQXdfsXyuCxIGnbglYiG6qO2Qp1mD
         8Wb5koIq3x4TRJLMB/yQzoEm6o4X0Sf+13p5aaZ8ZNBLbGaZlJAoIMkYY1CY5I5jVhCW
         HcKA==
X-Forwarded-Encrypted: i=1; AL+hErG1aOl4BKbrY80t/ai0B7av7fxuIN9Y3MX3/42HeyDtSPd5MDzeIbzptDUfXROcg08JFVPHN4n8PQ==@kvack.org
X-Gm-Message-State: AB4q+uFwCea1Wu8uIyS3fG89WTTaIMn9avBeLDnNaniQFi3vXMeI4uby
	XSqtV6B+JLcwquXV5UknBEikx+3QiNs/SXr7HI6Je3Vk67my7APF4wMeHoaocXsH73M=
X-Gm-Gg: AZFdTZeAYiRYAi7Ut5eOe+KnKhZFaKz9eANRqeqjBiHfEuXgrDDYlhUn6ECVWUWff6e
	iMfMDa6XU+lz4iEiXAVaQ/SSa9xA9brWodm7Dig+mVxg43bwGfpYCEGYW4rpTwOR5bfp16aQwav
	zlsGRxOZdJX28wDVNtFt5UZ1uOvkB8if24GKOqG9xA1hSVUgNJNH8RApstdups3BasO0KkFXH/Z
	8TDLzKDzdD2N4W5M0WU0vFFqUIqmlFDNRc78qrJZ0g2gIhh/Ili6x5JtLaZvLEdCLO6sxzaBkEf
	d2avIIkFe+i1xh4bMP9hUyyQOP3AyrfcmjoxZkiaX/HWg7tuTBrNcrkPL39FL7RFmYyhagSwiUZ
	+Wdv/QCk8HbSew2GytdfUWDnz+y+eT7IXZLtmyo0JzBxMC6yFETbUkfV94XU1ICwPemugljYLXB
	HxxGaUFMYDCnikSnZl388RHjpjyE9CeQbP8SfCLQ2BwVwwM2zfN5AuRHe1cE4dXTiHeHdRVkXCN
	wUn6VSIsHj8peXj1N3BTtq7dqR4z5yroBfBC/5C9k4rVUZ1Gj8iZj+ZROQGifGA+WpXF1wC5ZNB
	1y+QkKq/8b7gPjaPc7RvFR395ci6i3buI/iJE/kubMUuElIFyPwFR4EnpGjM6r98JapD1XLaC/M
	HNQHwK4SvNJIhwLn+dg6z3+te0ono
X-Received: by 2002:a05:620a:a402:10b0:94a:d268:9d76 with SMTP id af79cd13be357-94f13943801mr461754885a.68.1797546703738;
        Thu, 17 Dec 2026 14:31:43 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:43 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Thu, 17 Dec 2026 17:31:24 -0500
Subject: [PATCH v7 9/9] mm: use VMA flag helpers in NUMA balancing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-9-73f0f321026d@gourry.net>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
In-Reply-To: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Gregory Price <gourry@gourry.net>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Yujie Liu <yujie.liu@intel.com>, 
 Chen Yu <yu.c.chen@intel.com>, Raghavendra K T <raghavendra.kt@amd.com>
Cc: Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, Chris Down <chris@chrisdown.name>
X-Mailer: b4 0.17-dev
X-Stat-Signature: 49oyeyk7ii7c7dqwb3ufjmrpywfauk47
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9BA42140014
X-Rspamd-Server: rspam01
X-HE-Tag: 1797546704-886554
X-HE-Meta: U2FsdGVkX1/cpdmAuEt9E+vOc7D0p0/EuHi+t0dgjVdbRVFZloI3RseVW0YCVeVysnYYiYcdzTfq8ycyZJ5HmPPF7Z2rmhQF0xjizdmZbbw13YQ/uDUcUy4A7nHdwFf9TLA/4IU9R2e6G+M6vpD7Kr9me+bX4FBiG0sGgCGTEd3WLV4WfQbFehJSsbrSIaIOU4jNneBQ7i90yQszgrHX+YytPBmwSF2vN6obI9cBJWLIvEMFrduKHoI+11tOb+aYS5s/xqWMLIqwwn8fleg34SgdHdyEuqf9VDt2MfWUlYCoboQDQoR1S82vNg7TjRKc+EZDW8kIiYcRDi1gWTxreSDG2uSl2XL7adX06UxORQGHOLHfjsyXQPr2LTe0mOb0ZGJ5O6fB0xdNgNHevJdHFfD96pBEHZS5V0KzRf2GwazUETNyirzSkd/egFUHEvWaT3iV+xQe3NxgoO4K9w8dA3SeSvPGLK2xCKO74plCEbwiioQlxfsbFcIYzu4v8Y1ZHgwl4gaMNMhFboesCj9tMtEnkcZgQUVontTnnKffaM6dhLDG658LrlLKplnSla3P5+I5RiHIjXt0x5YnJoYmxCpOT98qf8BZpHHtKors22c6cFizM83L+gqxangjAGyJPgkePb21+MBSvlDqSu2E1ZDI5vic8Md/4f1WE22hPyAcCUjhIwGcnG2BFax8VJmW970OLTSkKIIA9QXAMMQOfPjBHXSTu8OhlIkGjXgtAWCQAkxwKI1INp3rXKeDXENqDi2gYUysnUo4VKAwYbmmxtkhrc9xgn4ahUfxDXL0566gqtj//E7Z8de3pwkdgcxlbvqxydAgpPt+0dmwU/3Pi+hOd3Dxu+BwrnhIywAG4OE2SlwAS6O+txFAXshkl9gPQl7eQiIYeL+U4Lr/tdIhtM+f4ctGj9mZ1BdAnRdgF/CO1j/0VpgZIJKBXIoHWpnG8EEGNTgU3CGJ1B1oQuG
 8ahrlGlh
 R9sv1sM3s8Ray+5+6XfDYJP5JCitRSDo308+WWu4IOA+P5JpZZZJ5pT5hL+FJAVTPDEyLpZPpyMooYamIlZ9FCvDsRCvcyUdYzzhVKJwUnX4K3KYHjNxQzJY58ty/rSKGsubjngwDSnj5Z0IAtTcKxqCim2wSRJoLLSvkUAXOyyutYeL2MGCAVFLEzUPI3kXrPiPD0NkcG1pIkGsICjDL+WqikdL+TVnhsU7Ab042UyEzpJje64H2IIm3hgd5HyEDpDIgjpBON2Um/eej673oCpaUIbp87GFS1VuEo7w938Pvk9aI3ZYkDACUd+66wvgsNawj2HNxHWMzMvbD1BqkpdV7cyZgCVLtJ2EbcNSsAF/h3YTHxpLGxD+7wa56Ky5LcGbqqPOdFPor1rjFC4tNkCODBQWefvStIsxoLjj57eFYujQ8D8HMK4aFJVwAaNNH6NMdJL/x5khWljkvlK28C93pPSMvo5I7kv4+sBGzvbjcI+1aqaxzk9jn63OEzpi+QFGLKTHegTB2B24AWoihPnP5SptAgF1jEXoQR1ThIKYdYUSzGRr1bVCOG3U99p6JvVHJmyNtDsUoY0QDJ6gt9/LQtlwiR5xcgGcx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use vma_test() instead of accessing vm_flags directly in the NUMA
balancing code touched by the preceding fixes. Keep the existing flag
predicates unchanged.

No functional change intended.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Link: https://lore.kernel.org/r/aq1FDhy00epXXtgd@gremlin
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/fair.c | 2 +-
 mm/migrate.c        | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index de2de79003f0..42027c858017 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4390,7 +4390,7 @@ static void task_numa_work(struct callback_head *work)
 		 */
 		placement_scan = balancing;
 		if (placement_scan && vma->vm_file) {
-			if ((vma->vm_flags & (VM_READ | VM_WRITE)) == VM_READ)
+			if (vma_test(vma, VMA_READ_BIT) && !vma_test(vma, VMA_WRITE_BIT))
 				placement_scan = false;
 		}
 
diff --git a/mm/migrate.c b/mm/migrate.c
index 3b6ef8d81ea1..f738666526c2 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2785,7 +2785,7 @@ int migrate_misplaced_folio_prepare(struct folio *folio,
 		 * See folio_maybe_mapped_shared() on possible imprecision
 		 * when we cannot easily detect if a folio is shared.
 		 */
-		if ((vma->vm_flags & VM_EXEC) && folio_maybe_mapped_shared(folio) &&
+		if (vma_test(vma, VMA_EXEC_BIT) && folio_maybe_mapped_shared(folio) &&
 		    (!folio_numab_promotable(folio) || !node_is_toptier(node)))
 			return -EACCES;
 

-- 
2.56.1


