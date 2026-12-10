Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B80C6606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=KDzKX5+E
Received: by kanga.kvack.org (Postfix)
	id 1EBCC6B0635; Wed,  9 Dec 2026 21:28:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 19E3B6B0637; Wed,  9 Dec 2026 21:28:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 015FD6B0638; Wed,  9 Dec 2026 21:28:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CCF056B0635
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:28:34 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 63347805BB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:28:34 +0000 (UTC)
X-FDA: 85526489748.03.4D1BE1E
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	by imf02.hostedemail.com (Postfix) with ESMTP id 7F4DE8000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:28:32 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=KDzKX5+E;
	spf=pass (imf02.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.45 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796869712;
	b=X/H6RzCAPD8ev+JzIDPpVUQfkMoyfj82WHhUjZW8DsTRo5U21hJWzTX5/iUXRj16ky4AOP
	Q5petRRzMJm9/YncmUoykxGNTHEfNxxmDMivOKgE+0hYzrnsDS5aw6cnWzHdoEv1+rPLEG
	QRzvLJMZdKAdfEsmFuCl0tNA4W8cTYI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796869712;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JSfKs1uTJ+JEBv0xNo7FveVph/qd/qYxTTVHV7b8lBo=;
	b=tCXLF5PPrRyyCOgqV/wp03b+Hf3hvA5W+dVpn+X1qFtHR758TxCGhVZt485+rHQBO8phmg
	40BdnR61/tV0U9rc3OlwvuFOjN9q+0/rNl6KQd7u81ja+R6jOL8zKZJUR6Rl8BQq3+sFui
	BCfSUngI3I1j29/5spomIDMom9EKK8U=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=KDzKX5+E;
	spf=pass (imf02.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.45 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9213fddb596so21136536d6.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 18:28:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869711; x=1797474511; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JSfKs1uTJ+JEBv0xNo7FveVph/qd/qYxTTVHV7b8lBo=;
        b=KDzKX5+EZ6FDK/3A0iNJeawS+yQ9nDO3iU9ibjQ/VcnHqtQ0zUpgBfR+NSUcFKBXcl
         YPRbyegwlIzHDDDQbuok5MetzGcpIUe+dgzRuCwqLqqlT1+Um8/DqjsL91f6+xA2c7w8
         PFNLxkRHnmBSV/lDVQc2x0Vy7U7YMNMlKrodTMMc2I1+OdgGazQM5mbvHDVx0+ptSGzw
         uEle7hXTqif9yL8UKwW9BPR0h8xi7Zw1vVAfbw+SPqWyr3ZZr0Jv8jKDe/1mgrO+hbFJ
         u1j7qVQ5EGPHZjgmbr4VJWSo1sW1glJzNXLW/0S4zeSSutAhPvegGmN8TpUvmZdGNRVh
         0KzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869711; x=1797474511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JSfKs1uTJ+JEBv0xNo7FveVph/qd/qYxTTVHV7b8lBo=;
        b=LzlcbgOoe4I2uyIs/fu6F0rF61mbR4eqCjVq6N2ASKv51cxzXhs81RzSoibOGSYX/q
         CJPJn6ZPSTP7pODLoawH8YcdzrpPMBqVj0ggi8xJts51yB39fGFHZ7GB6nrgCwB7YpTE
         LgNGFi9pIG7ofTdOFtXJaBQSVanck0DC4pN3qNFtwldSytCgWvJv/W9q2zVgrAR9MN2Z
         hI3ojITKjZqz9k5QePqWjc2l7RB6E5FFyjTebzBo6tf/ig2iDJl4Xto0sJvICaNIQROr
         gm0IaRrBDGpPQEuCMXl9GmAoGnm0DD69zp5X7Y6r68UnCHZwPPxWW3R+3mRLdoe/0Qx4
         1ZlQ==
X-Gm-Message-State: AB4q+uGI8bLba+XPG1ZgQ1kN4F+OjDXtQh8LcpC8cfIgL4a+vO/mS2Jt
	m8PssCk7s5H5NPfgQQyShKNtCyNIf2Ngo+ng/o3v596o0E429kdpmULqpNSSpJ5FuhYT5wUd7cN
	r8IMK
X-Gm-Gg: AZFdTZd12G2Js4TqdBSkrtJq5UNvfx+r2DjA+XOMBUxAZ4Ahdpu7M4H+qx7oViQiA1r
	9zFcDedGUIaJtcpwZBTeV28zFklrrUPd9qGCEhWqw+On/MsBafSdSx/aiXY9EQRGe52l54P9a9B
	iSC3y8kqZ6K0epBXujL8FWyy5bbNvuB/2+P5WAqB8/0LTHly738SWLiFoYjua479s2rXHIVe+Z/
	7Zj0tdvPQ6k19osJ/+janWNtrGqPc/vtQtWd6DNuoab5Lpd3vL6A1MOS0iUm4YeuunFxqJDBP/5
	kK5xsO128EwBx0n2T9khWqkPkpn3rKwRMfOEh9lL0eIBuf/xxvGecBtZFZ9CmoWgeZRjMpeUq63
	rNybKBi5Y50J1HRXR5R9n8sL50N6NhTFj2zFvIw2Xpz2Q4YiGydLziii9+2TmDNGYLWbkvqKHVS
	UYUadOO6QAb43syEiX58SZYgNPlg+1uExPU2P67f806AvnNZHJpNdQMWFcQ5d0WuNNkN1NsyUzZ
	/aO976RkgGHQ78XKDkJIO2AFBNBk0rb6/mRYwelFndBkbeXFfu0puU8Clw1bEy/qAJzlcgeOvrz
	pibTgsL4fupinzc4qUvGrbXxmG/uHh++T3JGiZzdUGF6lwReZ4uJb8kwTouspUtWyIt1++pxdU3
	1E6B3fbYfM8YeH3VL1wxopPrhgHMuz7XK9J5O+9fe3UrIOhunIg==
X-Received: by 2002:a05:6214:f25:b0:920:fb64:e76b with SMTP id 6a1803df08f44-923c36aa758mr77574406d6.28.1796869711485;
        Wed, 09 Dec 2026 18:28:31 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:31 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	ziy@nvidia.com,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	akpm@linux-foundation.org,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	rakie.kim@sk.com,
	ying.huang@linux.alibaba.com,
	matthew.brost@intel.com,
	byungchul@sk.com,
	apopple@nvidia.com,
	ljs@kernel.org,
	surenb@google.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	shy828301@gmail.com,
	hannes@cmpxchg.org,
	yu.c.chen@intel.com,
	yujie.liu@intel.com,
	raghavendra.kt@amd.com
Subject: [PATCH v6 8/8] mm: use VMA flag helpers in NUMA balancing
Date: Wed,  9 Dec 2026 21:28:05 -0500
Message-ID: <20261210022805.3519876-9-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210022805.3519876-1-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7F4DE8000F
X-Stat-Signature: epgbgwgabrweyryytpg4kt8rqjygcbna
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796869712-880011
X-HE-Meta: U2FsdGVkX18MuQ2ACh463zEIYlpE/GrFZG2pVHySsa/rDfrCsTjev3It3LOYez/SQxlVhFAxdCXr+vxn72bKRae/psZGHCGPKT7eYwSuseSVcsZG5caxbo6tuptDA/IopY+oOZW/e5oBDij1EKGweAfksweFIuxrIiPPGeOdEBoD5Gzf/6/M447E+5fLt9e83HungNGgRzjpVel9XcYoDlF9xbaTuFoWxGuNQueDX/hEhry3ofNPL/w4Q5O9zvw2yVz7cGE84rbkBWWmojONCq7VqSYyssEd9Brwv+omBCvgvJXmWbl9IiVtIWyK7Lic/fUVPzsEz99uzRBWHi4BC6F84rYzUa7sQIDSXWNcQ/14gjbNZvpIG3PUemu1U7RWT8uLBY6miVqNA9EnU3+2tHmLA3WzGmlNP4Z8UgKoyYJrQ3kb+Mn8OJKEzq7kzn6nNC4EOh3FGg5setFPT12aM635Hs6dSNmSO2b3YRs73wRczY8qvfLbpx8V2YMcyfgSdYrsx68LJ9L2vi5lZcxz0MsQoroGFNgIimkOJSawgMwJjCQwRm41Ha8aEw1emupjhUsjKFnTjlkaUJbqpyyEOVp0RyEGofBC3tzK9FTgzZ4Z+1nxOIn/m/0PgjnfjH0G8Fck1j2Lhm3gyFufoxetoPoHSkeVWmxLMPA0AUtkx0khc+OU0rUqFc3rQHIgbf9FWfNA8UFFp3sOK1ONjlif0pD9jxtavWTEXV0DPIi8Ht4eDT3HK8nupQNXkgdsEGIuo4KtpBE/MLoFR9ZxCYFfzaigGNFe71Svw0VJ5qxVRrl9D1czYdW7jHcgMdPvnV9gun9XLb62RQkgxieTJyjUhnB3sMASVwJiNYtmY4PUQd03NxiSJUYriCl2KBFq/WDOBt5xYAJGtQk2cqM2aFjFFgzZmIJoyreZXS3v2ee50eYDRG0Z8PXqdeULSxW4KHHyjigFJgm1sdgddqCU3Wc
 clC559J1
 mUaY4kdFZXz2DybwOL5fkO1QV1mkaBWo+lGRxIKvfLlYGXzhPI6holi5r7aG5+QW5oisaNnNBGkGVmuPtmGlcPYclpT3VSDPskO0Jk2vUpq3j7ZfOprYxrfKyr45D3ZCYHmA0+9u5Qng+4kqTxqUQLiqUJPiiY75PvJ8G0odfVbXIUP2PFqhTFocA0yzLVYiV1lE65gzbN8jG2FS512itZ0pGxkiaYCfi9QALxI0TY93xyr7+OskYzEdryqk1irU7pmsMpCfuya+2/rpyAtWtRC7vzlUFw1cvEUsanPF+XsO5aoe8bo5w08O48Mw2KPz0zl2fZgq7dzfdfj+mFofY6QrEqwNte08zZaa1X26PuTccsoAfP8triOKqX0+IcXCUoeRUXQMyUoDKZc5A7QzWLPy8fnTK2axQWr8GBkJhMJ3AJGTNr+s5PM7vPcUCetbFmJsTL990qxaD2p/VEinKnoHtSFbkXqejwn1fcYkkPtUTOtWFJt5CtH+GGqbnHBw02YJ/8WDsQ+MGMalHmmbR/hPd+qAxfVexZ2pfPlhusFu3mKju2Zxd70KK4rQFURpZXhPdZnucqUgs9Hk=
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
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/fair.c | 2 +-
 mm/migrate.c        | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 3e1faacca6c8..22ea7f0c6636 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4386,7 +4386,7 @@ static void task_numa_work(struct callback_head *work)
 		 */
 		placement_scan = balancing;
 		if (placement_scan && vma->vm_file) {
-			if ((vma->vm_flags & (VM_READ | VM_WRITE)) == VM_READ)
+			if (vma_test(vma, VMA_READ_BIT) && !vma_test(vma, VMA_WRITE_BIT))
 				placement_scan = false;
 		}
 
diff --git a/mm/migrate.c b/mm/migrate.c
index 1b54bfccb584..0996ab4c5e96 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2792,7 +2792,7 @@ int migrate_misplaced_folio_prepare(struct folio *folio,
 		 * See folio_maybe_mapped_shared() on possible imprecision
 		 * when we cannot easily detect if a folio is shared.
 		 */
-		if ((vma->vm_flags & VM_EXEC) && folio_maybe_mapped_shared(folio) &&
+		if (vma_test(vma, VMA_EXEC_BIT) && folio_maybe_mapped_shared(folio) &&
 		    (!folio_numab_promotable(folio) || !node_is_toptier(node)))
 			return -EACCES;
 
-- 
2.56.1


