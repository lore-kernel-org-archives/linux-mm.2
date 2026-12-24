Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1331B606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 06:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjEFXpBv
Received: by kanga.kvack.org (Postfix)
	id 0E5926B05B3; Thu, 24 Dec 2026 01:31:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 096716B05B4; Thu, 24 Dec 2026 01:31:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF14E6B05B5; Thu, 24 Dec 2026 01:31:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D07B26B05B3
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 01:31:56 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 44B0F1405CE
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 06:31:56 +0000 (UTC)
X-FDA: 85577906232.12.379D4EA
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	by imf11.hostedemail.com (Postfix) with ESMTP id 87D3640010
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 06:31:54 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rjEFXpBv;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.214.170 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798093914;
	b=ImVCWV13znTawtWo5P5rPD1WanejKBlM8yI7aayV1QaW7BnR5h739sLvPeQ5Mdyhw9lga1
	DxjkKDp4YxJBjwPe+QHS2s5n6hdjq5H/J+pDZo8dhKFR/EwfQTX4hf6oi25bre/h5OJCLt
	azw63C3DcgVDagMpYzBYcuWvFX9tv1Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798093914;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=EVM22JPEEJZ9pJWswy0AUZMQOaROhY6LC2rsQ0hNd/4=;
	b=YnaRkmrL+VnJ6GCd5hxcOmTych4sWjpBLrmzuwTSiT+5+MS+APGD2tQOK2g/Em3at4QFHV
	p1NrS8cSsmMOYRXSFF0/o5Bn911IDUmO53MDcLiFjVtAM0ZI+evVdGrNxMdzcXMwr/QqNE
	vsDsYJRt0u/AHZaLLX5nYzopmUlZN4Y=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rjEFXpBv;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.214.170 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7763c26e0so10641875ad.0
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798093913; x=1798698713; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EVM22JPEEJZ9pJWswy0AUZMQOaROhY6LC2rsQ0hNd/4=;
        b=rjEFXpBvISSxdvNlINjenkWYB7C1nZq4U5tfZl1XPqSudNUddiP2UdcokLPPgggH0G
         COociICViTC8fXKte5ApRUW1M2dSbXQF3OW3w9clDPNUs1fFhs5W0fW12IgT0A0+Ko50
         ZXW2fm0rrMLJ43zZVORSzGec6SrkBf81u3CjvJQfuH42c54fQOu0cdsCj7cj3I2pMt9R
         gbWfLx2e5qyfAdyVktj9tEFAC0es3O4kpcPO1RHxouranE44iFZaMXTG/QVxgimCYTcL
         WOhqkaa0swHkG1wdn5pwlJAgXE7hYIrrfPwwuLnh+orjT6mchRas/NmXduE8n8xjBRan
         w6fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798093913; x=1798698713;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EVM22JPEEJZ9pJWswy0AUZMQOaROhY6LC2rsQ0hNd/4=;
        b=H+SKhWmLG4tsC/paFczJ6ttp6TKUjGFT8yAybXNpJOcJMVspYkm8cPKqeJXEBSGpsc
         6jDOFRydnLus8zMkc98gBfPpEvVP492+GmFixjEtOAxsNNel0aARTj8b6bLjIoIpdp6S
         BwNTOIwMrBzpJIS8jIsb2LpHES3+A1aUlk6a/Yl7PH5Q+YslIoorAFAUPUYCyZsztKdx
         mt9W5df7YQ5RSRUnG2Ix1a8cFdLNUnZ1j6jCegtdvzCwo+NEIVGpme4Mm4GC29t7ri4c
         OWBiwKWLhiemX7L1zEEyRrWCzk1eU87MYgxn/bm97ImHD6lwf1DOdvc1lqVXGVCQPOV7
         BEtQ==
X-Forwarded-Encrypted: i=1; AL+hErEGpL6698CZZIOsgSNwjnE8zNnCf/Kg2JB8aHrv0VTF2XjIyg3F0PwKKKfDQqg8Go7I+s+6NjDebA==@kvack.org
X-Gm-Message-State: AB4q+uF2j+ZhBjwoBt3IZSG3/voya7xvobd57kVY9DDUgTEfM/jPad17
	sPcjRbwxDhx2kOkIs3hQTVpAXNXxr36krk43lj7yYWyDTPN29k7jI9se
X-Gm-Gg: AZFdTZf1dzv6dzBBSw5m5Z4dK/RIt5p+35q6Qvjzz2U6YsbEDvjQmQOs/ll2RckwTiS
	n68dyfhlygp6IZojLpMkD7HMoxnsl4mkPZikb1wRPvgggcyX8bZPru9nva3o8gN2qV0zpNlsxyb
	CUWTXQremQ40C4dejadLn6lI/fm8LCva6n6aBV5LrZPHTOWfMYd4cBS8w986+5G2y3KXdwYzkYA
	4fTDog5LPAjXnfQBpBIIvdoLQAjRyt2LEv6e5CbpfPLFx8dqVkcy3dQpAQY/4NjjRhfHf2DGbdr
	9EUtVfCTsuvdaOhorAufySIH01Q6MUJYFGWQ/fvdh6PTre7fRDdKmDZLS9yd4wdmKWjFpCdo+0U
	1svAsX5ZgUIJVbaRU7RZSC54L39nWO56tsH/sE+/nKWFuoUqLXRhpZ1Reb37ojrf+2Ol2lU0wTQ
	5Mtmxp9HSlzGuPGc32zNpz0LUsVYPedND2GwAHH0vXq59zsWR3jIZMVkMk6pUdXM7n0t8186X19
	kl//vGGN24OiRJ3CPaSdEwVupcwKQz/Xk7k0fZ0Cg4GqAga0PviCo2pjlTTR2X1SCFUWs6fcN1t
	yCdaVJcgepYraXn+cp32IKikBz+xcGpFLam4OBTm+ASSQYMv+uL2MfV2ubqJ+W3zIw==
X-Received: by 2002:a17:903:41c3:b0:2f5:9ff9:5c53 with SMTP id d9443c01a7336-2f7722fed95mr67446295ad.31.1798093912880;
        Wed, 23 Dec 2026 22:31:52 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f722b71a38sm91821625ad.48.2026.12.23.22.31.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:31:52 -0800 (PST)
From: Vernon Yang <vernon2gm@gmail.com>
To: akpm@linux-foundation.org,
	kasong@tencent.com,
	baohua@kernel.org
Cc: hannes@cmpxchg.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	axelrasmussen@google.com,
	baoquan.he@linux.dev,
	yuzhao@google.com,
	heftig@archlinux.org,
	steven@liquorix.net,
	suleiman@google.com,
	oleksandr@natalenko.name,
	linux-mm@kvack.org,
	Vernon Yang <yanglincheng@kylinos.cn>
Subject: [PATCH] mm/mglru: update vma->vm_mm's memcg Bloom filter in lru_gen_look_around
Date: Thu, 24 Dec 2026 14:31:33 +0800
Message-ID: <20261224063133.2723749-1-vernon2gm@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 87D3640010
X-Stat-Signature: k1dougyo5pwd469okokpjzo3px9ebpu4
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798093914-923676
X-HE-Meta: U2FsdGVkX1+j/9Oj+taqjauXr2DunvVqJzpiLFs2ux4kchTlXza4sehAd0FEwKmEodmlVFQsEVeTpsXJP00LGACKfQOgeIG2homV19WhGk7nc/9tZLY8gd5a5HGjlEXRFYg1PWCmw8jjk1fbZrkBo/ptma+53a4oo9iWSIvKLuIL2t8p4YfsqjC4ceKqIIOhxKHOmMh7pQ911SSzVMVliHf/S2ozam8mhNjx58EP1S0osqmG++FgxIzvLQI+5EDsmL+Yq5+O+NzVkkkbSJdeg71Levv90BEL84wxoiDUSO4O9QduDHnyYerRiwVv7DT38pXcYUFhD8rOM5eFzo+gKq08i8i4s9nxkK7mYTyspNfl66x4EMDrBXmQeannBsl7TsICFJ4d1gEwkfoJ2Z18u3cwWHaKxjtCV09RYWFw6cfq42Ul6OfHSJ2NbeC58Rue+qSfU7daAJI+ZMfKNfB6p8baXr8kYpTHk9cG6ycTQomaEEPgSfXI649Vknng3zXoRoLsKznK962JeOXEMRQlehE8s2kNJBZH74xhwqxZ3YOdIHqCOglQ0/wRAwwjjilwBCd8KoMHndjtNA76xPqV8EAaZOiMUOPUIzaEPz7jwfz1RkofZq4aeJtrqactP8dh/Kn9GcvoeaN/P0i393l807LSCTTrKVaVsqBkGqoVg8kZDFhzSVqykM9FSHSL8rQILiKT4kTGeTMEGrlwF8imUaCdSj8pceJaXbFkna7Bxh51Eu3u4tq2YajT+osXcS2NZbGMGvcPDDyMBdMjI1GUhsCJ7xlK9Shcgr05E8pjni294RTF55LtCLg+LTm5uUC/R1LwfIlTAIVTCiXNDMtGqa9PP3WzKyJ4xJHXmo+yQ2B0sKAjbxQgitySNT5f7uI76zARDJRZA/YW8DZTkF4fVTGRTpfDf8yynIr5BG3zz22MporFoJWFz5h2UMJK+KcNUwOsmBTw+pNYRYuSad2
 Cpq/bFLU
 6rxZJpERhRvXvBkmftThYLmR0LY3Kj08GIHxLPH9XfqmvKqVP+p2J0o/9PRK4zPUju3+iImThFwN3lBH9scbmi77v9HJUjD4566ZUPeCvtvjXCtL99LkS87P3fGX0J0mCMw2GKH6bq9/pacUPDMx/YQ72F7sNoI2PsGk9v2hFvqcps5Cu9oT8bUsyXPAgG67zRehN4Hq0itb/iBaqhnQsNiLbT90mOH0bzzZ841ZTunKr0H8ouZaeEiH4C/KsEOwNRQfLw+QchsAnj5BHaNwUSHiHch+7G4gmmW87Hm/IFAWAmF6MSJlRkKFYsRu6dEQ6XS6OUK2yBfTyQ5ACACrJ/FQmJldmNooHlJxw/E92IHSen/tO+sOcPHDrV8NgRI42b7aBLdYOGrv94VobnRgs2HV5rMn3LjQvuhRE3c/shy0y0Hp5CzOZBedz/0hzN+sWNkswnnuDsKF0kaJbHxlZzs0RS/kwJkB+OMSfyQ4ZXgxMpKXoKY1sMWKRGn42Uedpi5I5q1HF/nqW4vfVXJhjMJrtZd+BWz9ZQeGC4PI1MIqWsLRFWwzB8Hya1YkaNPHojbNNvrwMwArOe4Xxjoo9NnI5gGn1EQ+PWGBKkKH2JoufHCxsilZ0aFvpnP1iuGmwCwNTunuWRxDqK9EdshnxU0JARthm414blRve34zuqhbM/SpCOxHMscD3g16lvFiMOIR+EeSYpSI1u5ELXbtfuU3s2AfpWdE8mKKK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Vernon Yang <yanglincheng@kylinos.cn>

lru_gen_look_around() currently updates the Bloom filter of the
triggering folio's memcg. However, during global reclaim or hierarchical
memcg reclaim, invalid_folio_referenced_vma() allows rmap walks to reach
VMAs belonging to a different memcg than the triggering folio (e.g.
shared file mappings across memcgs or folios left behind after task
migration).

Because pvmw->pmd belongs to vma->vm_mm, only page table walkers of
vma->vm_mm's owning memcg will walk that mm and query its Bloom filter.
For cross-memcg mappings, recording pvmw->pmd in the triggering folio's
memcg only pollutes its Bloom filter with an unreachable PMD entry while
failing to provide feedback to vma->vm_mm's owning memcg.

So add update_mm_bloom_filter() to record pvmw->pmd in the Bloom filter
of vma->vm_mm's owning memcg under RCU via mm->owner, skipping the
update when mm->owner has been cleared for an exiting mm to avoid
polluting root_mem_cgroup.

Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>
---
As discussed [1], this is a pre-existing bug, and it also serves as a
prerequisite dependency patch for the patchset "allow cross-memcg aging
and look-around."

Here in advance, Merry Christmas.

[1] https://lore.kernel.org/linux-mm/ayqir7OxbYQfKgR1@KASONG-MC4/T/#m46edf052efa53798358a9294189b0c687ba617d6

 mm/vmscan.c | 41 ++++++++++++++++++++++++++++++++++++-----
 1 file changed, 36 insertions(+), 5 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index ca2b39ccb1f3..d8e2930420fc 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4585,6 +4585,40 @@ static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
  *                          rmap/PT walk feedback
  ******************************************************************************/

+/*
+ * Record the PMD entry in the Bloom filter of the memcg owning @mm, since only
+ * page table walkers of @mm's memcg will walk @mm and query that filter.
+ */
+static void update_mm_bloom_filter(struct mm_struct *mm,
+				   struct pglist_data *pgdat, pmd_t *pmd)
+{
+	struct mem_cgroup *memcg = NULL;
+	struct lru_gen_mm_state *mm_state;
+	struct lruvec *lruvec;
+
+	if (!IS_ENABLED(CONFIG_LRU_GEN_WALKS_MMU))
+		return;
+
+	rcu_read_lock();
+#ifdef CONFIG_MEMCG
+	if (!mem_cgroup_disabled()) {
+		memcg = mem_cgroup_from_task(rcu_dereference(mm->owner));
+		/*
+		 * mm_update_next_owner() clears mm->owner when the mm is
+		 * exiting, skip updating to avoid polluting root_mem_cgroup.
+		 */
+		if (unlikely(!memcg)) {
+			rcu_read_unlock();
+			return;
+		}
+	}
+#endif
+	lruvec = mem_cgroup_lruvec(memcg, pgdat);
+	mm_state = get_mm_state(lruvec);
+	update_bloom_filter(mm_state, READ_ONCE(lruvec->lrugen.max_seq), pmd);
+	rcu_read_unlock();
+}
+
 /*
  * This function exploits spatial locality when shrink_folio_list() walks the
  * rmap. It scans the adjacent PTEs of a young PTE and promotes hot pages. If
@@ -4608,7 +4642,6 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
 	struct mem_cgroup *memcg;
 	struct pglist_data *pgdat = folio_pgdat(folio);
 	struct lruvec *lruvec;
-	struct lru_gen_mm_state *mm_state;

 	lockdep_assert_held(pvmw->ptl);
 	VM_WARN_ON_ONCE_FOLIO(folio_test_lru(folio), folio);
@@ -4645,7 +4678,6 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)

 	memcg = get_mem_cgroup_from_folio(folio);
 	lruvec = mem_cgroup_lruvec(memcg, pgdat);
-	mm_state = get_mm_state(lruvec);

 	lazy_mmu_mode_enable();

@@ -4693,9 +4725,8 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
 	lazy_mmu_mode_disable();

 	/* feedback from rmap walkers to page table walkers */
-	if (mm_state && suitable_to_scan(i, young))
-		update_bloom_filter(mm_state, READ_ONCE(lruvec->lrugen.max_seq),
-				    pvmw->pmd);
+	if (suitable_to_scan(i, young))
+		update_mm_bloom_filter(vma->vm_mm, pgdat, pvmw->pmd);

 	mem_cgroup_put(memcg);

--
2.56.0


