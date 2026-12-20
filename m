Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57973606A32F
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 11:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VmiKqsX0
Received: by kanga.kvack.org (Postfix)
	id 375B56B00EF; Sun, 20 Dec 2026 06:48:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3264A6B05B0; Sun, 20 Dec 2026 06:48:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 23E486B05B1; Sun, 20 Dec 2026 06:48:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B71066B00EF
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 06:48:53 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3255D1C3DEB
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:48:53 +0000 (UTC)
X-FDA: 85564189746.13.839E647
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	by imf17.hostedemail.com (Postfix) with ESMTP id 987CD40002
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:48:50 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=VmiKqsX0;
	spf=pass (imf17.hostedemail.com: domain of sunjunchao@bytedance.com designates 209.85.210.182 as permitted sender) smtp.mailfrom=sunjunchao@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797767331;
	b=L02J4nYwOt9xd15XkCUMH1XsyFiSUIqzP0kcb2VTHaIn5QJy6U+TfrVpwbqZKu10f8CnfF
	pZF+6SNVVzP+vTMdprHLt+rj3y5lZcUju4duVRN3WyNLfC9OXjTIXTi20YvHF9Z2sxG8qO
	QpY2YsIWemGgFJQ9a6uOolz3rAS2as0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797767331;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=ZTXYyEIXMaNkraeiX/FOG4Q+VpnusvdMC1opNbFy5yE=;
	b=fijyFhS4MI345+PTrRIZwrWZ+cd4IDT2tk5GCAqTuxqZw3VNfdv1Grcaxc1rSPmMj46GPI
	VVk4L3BbHow5asskugcq6DrX/gHKAs4EFXA7AWRAxvHqIZYVAM6BAIyKbfeySpIU2cwaIw
	FE449F8c4BUHb6g9CGt1rgpr1sbich8=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=VmiKqsX0;
	spf=pass (imf17.hostedemail.com: domain of sunjunchao@bytedance.com designates 209.85.210.182 as permitted sender) smtp.mailfrom=sunjunchao@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so2249770b3a.3
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 03:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797767329; x=1798372129; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZTXYyEIXMaNkraeiX/FOG4Q+VpnusvdMC1opNbFy5yE=;
        b=VmiKqsX0hss3aCZqpq5xLplBW8hL86ko8uLwHB3eVECnC0yAo0ZIVOuwlSsTlH27mi
         DSd2wTA3XCX3WVNnJEK5NrY4L4AY/Xi7AalBBZDCxuvveBLht/MqJHKRBwXB+8U+XJDZ
         h0+oB/UDVtwoULRyibuT2eiiHOWv/Til3oEGAp2TMraGbTkYJREpjHtIC4sLevs7MGtC
         ai8R4lNMIQjduoVk25Tal8J2wPt1QU0OaBsDdx8DttrxxcwYUytv1HeqkgdWmOa02IgL
         FrHT25Z3vmpFbtVgzqfgl461pKfj/FIhUfy5vP3j36Ze9pmFSd/MWlKXZu69fLc/9gXy
         LCtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797767329; x=1798372129;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZTXYyEIXMaNkraeiX/FOG4Q+VpnusvdMC1opNbFy5yE=;
        b=AYEl78uhw8jXqdWU2xlu/YB4QmcTErCwID93KRd/XBXrH6yw9whsXpe5s+Mb1kCHh4
         ZxBqELhs188KEFvEwk6KMFpPwNNkwebKQeW/L8aYwZtWtwAMxQM1KSJLmMn9Ay5Lg7bZ
         Vgt82CkBb4xNQFc0W6yCMvZfor7tbTwFGYHaUolZSYZmS0gatgHCt6Ngn076ebelAxE0
         yjM618ppNfWjeNLXUIF0APyg84/Wafd0eVmrIBzs/DUOGDF7rNaHWNUEgxJkFjPZziDP
         zsgxRcw45e3xU4f6J76YaFgXFqadDA5zx9tLhAtpwEVzY9aEUPmhugRyg8gPPj48/jt6
         JBZQ==
X-Forwarded-Encrypted: i=1; AL+hErEl4tYcqE5euPHo64ZO95mtblvyXAfLgaS3MLub28rCtIcuJZh7zjpXdok/B4tvnuyUc7AU7M/VlA==@kvack.org
X-Gm-Message-State: AB4q+uHKWHRzZhyxMuY3puSKIg+PAE2RJa0ndWF7MhJ4hlDmGZ6V7MDx
	NpMSZS5myRE6N2Pj/LRwfG+X5Pvnbm1rupwvBDmXQYUyvHddoer9Foja1VcIh2ZXzw0=
X-Gm-Gg: AZFdTZf2JhjUtaILu98vExaCMHA/saapyMLTcDXKwrGM4IlIqqr76ezjxTSSgU8P9kI
	uoAg17v9G+ytr2Om6iU+D/gKa75glUT5y1II3gqSM51aXaqFY9Tsez5tNENAxQu5Gm7Hza/ba6b
	ZHLE5VAwvFH1brDW4nunDQJC/I7iTaGUyfZY5XODtID4B+XijeXTCCDPdyc8sP12Oz2XJiOso6t
	p5jwa1WNPcfUvnWOTVmgAkGrTwZCFB2yg/w9s43pubU0nMFaClD+vFXlDZCek6aHyVO9ZUbkwAx
	B9xt9PRqOpsSFSh0IAsubfbFlIMyUYDasSOdSvwFr6SbN22N7X6MBrf7pNmzRGbVbKgkr7RZaNC
	QKnR19XIKTgk1IbFJNB2MON8xgvSZygEcqOkFaOZlkZ415gAxS/OBhqtQsj1X9cfmM6Ip/WNLf4
	SDkCt2uM2jnpDiWLZuNgcxHxEVNALz5nzLWmhYp/XJhIKPgE379JImzG3w5w6LsPZOBXbgt9QR5
	8a/TT4SvDQ2Puh9VUMRH7mM5Pf53sHZjcE2vTzmGkdG7I3OqWvrVOz4f4hGk37aABTr/OkfuwKl
	fUNUIOAUUpayeo1+gSN/L6XhpykxxfZKKSvxeENHNQFxO4IVt0AX3zv+xZx0z/Kfkn58vRaCZHD
	N
X-Received: by 2002:a17:902:fc4f:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f590d50c16mr34509735ad.28.1797767328907;
        Sun, 20 Dec 2026 03:48:48 -0800 (PST)
Received: from localhost ([116.132.239.98])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72a544826sm2677455ad.29.2026.12.20.03.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:48:48 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: Tejun Heo <tj@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] backing-dev: convert cgwb_release_mutex to rw_semaphore
Date: Sun, 20 Dec 2026 19:48:42 +0800
Message-Id: <20261220114842.3175722-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 987CD40002
X-Stat-Signature: mujfubkbckce5e3fkibo1wdu4bzhqju9
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797767330-243533
X-HE-Meta: U2FsdGVkX1+gJI6J5TdvIRrg6dqobl4ojDUgGKyXcIe7gJMf1eYVbAX6p82VgqzE+yhyFPtir/FoiI5GjbO46/Zggoah8Sea1sVJklkOj5hIveIxvSZXYz74SouTnUVfjRTdj6Z+hk6orySYJsc0aFQC8snTp+QbWQxfcHMU8MqlzMZVYHx7/BSceRshzRMki7tGqTs08pczVLrY5dkWOahtYUJhINnaO5a6Y3BMeMIr7BrU5a14Oq0bexxK4iVDWjpxLvadAFW2bE7nl58WkBqKAiEY2lW7NYYmkfDRBoVpRNYWH07WJgwIwHfz62S7y6Nqoj8c03PRY+oC1MDyIO8fL8XqREmkj3mjOEgJ3dixt9YX7Ijmns9Y6HkIP6HRJJbrm6saiUw492HNuP0UHbcIO3TiTXJth07rxg3YGo4k4T429FiMs2IFYkUa++4LYC7Q+cQ5h+QKbeXe8TOAMqwVYbT4cRujJQmA0EYeb8LFytTQ5AjOVFvENSkPHqKd9dR2WkSrJJGfxqd3uMKhaGi6gU6Zd4q4H1+jiWp5YrAKt9B5o8PbSB6FrYYik40j6BOksmMbBp6gEKVvfmn8Fh2SfUx6goAoonCsRKBMTNAFRTfJoqSk9mSqV3UdUTQ0KbIanpU6iHBHEcp2SboVgikOlxBxSMsd0iqIPpN4SR5G6qVIvdoXcLlyANkWoxNQLOdE3BF8Wgv3EM5TMlS5eC59ZsE/0uCEPksZz5aKpNfXVIvbQs/kitRXj4ytvslv8VPtFWu38D+AsKOlj2+Qv9OQxYTStbZaXDnjHWeAX4auBtCtZryZa6NRSdFkMEA1k1N6qpIizOpdZgwWOmE6SVMFCV5Olj82vb/MpNEMUZKsAMGuVH7jPw4kEOdXy2/Lx4nsBabv4vQUls9Rokc+5uNyrlTTAQljTM9PRjsMvYukWx7qQzIGWyanclMEPk8mdMBWb24XKAkOhHLz9yV
 0F2apbvZ
 3LPYl/TqAXABpAXw9WOvHiHrkO9iT396hqywVsrZ2cVP+Db1EADdWADxqt3e5vXAJebTQN9XzhchEgUf8mcvANWUY3Vmk5pL5mqoBs7aXEUsB83YrxsZTSF3DDeyzaWNkfYYKv4GuqxQAj0saHScmuDGPpiPlEsjUGovPqG948NQi/v7tDSZ1SjRdN1q4XGqvf4EugFY14zZ6Dhlr9sIQFcbDGYkQCqbX6j3+3YvMdEMt7uWo5FOjbJsAOwIyYmQJuZcVAkBTrS0m7EaziUT68+DX4YP1AbRhyI3yR9SwjdWSpsd7gATmD/oidfz9GjYP4oBWllAS9W1Qe6zY8VCeaCj0PLj0/UnDN3l7cLGNpojE3dddCTNAnQ1P4kMkb4I2cdsCwc4oyHiT3cFnpvSHsKN1dPuHJK/Y0t5nJWd1BJmWUt2BiNqR3K6fOFbfUhY5ZC0HheR8wGGmSsPsVNgIQ1N3ZKm+osTeRkcyg18cBc/kgQX0HfnivYnkg0FLbPSJnMgcloWcdHbxx4lbJkhrQSbA3e98cFxYh+M2ToeiLehJIJSuvFSE0e6kxUY66SvUXBUZXtkjWzD8C0zKFAgEXz29eYSIOX9OzwG8UeBi9iXnQdA+b8C82FvOxT0o2cShmvpx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 3ee7e8697d58 ("bdi: Fix another oops in wb_workfn()") introduced
bdi->cgwb_release_mutex to synchronize cgwb_bdi_unregister() with
concurrent cgwb_release_workfn() executions.

Because cgwb_release_wq is a WQ_PERCPU workqueue (max_active = 1 per
CPU), multiple cgwb_release_workfn() workers for distinct dying cgroup
writeback structures on the same bdi can execute concurrently across
CPUs.  Using a mutex serializes all of them: if one worker stalls in
wb_shutdown() -> flush_delayed_work(&wb->dwork), all other
cgwb_release_workfn() workers on that bdi block behind it, delaying
memcg/blkcg teardown across the host.  We have observed this in
production, with multiple cgwb_release_workfn() workers blocked in
D state waiting on cgwb_release_mutex behind a stalled wb_shutdown().

All operations performed by cgwb_release_workfn() under the lock act on
per-wb state or are already synchronized internally (wb->work_lock is
per-wb, cgwb_remove_from_bdi_list() acquires cgwb_lock, and css_put()
and blkcg_unpin_online() are atomic).  Only cgwb_bdi_unregister() needs
exclusive synchronization against in-flight cgwb_release_workfn()
workers.

Convert cgwb_release_mutex to a rw_semaphore (cgwb_release_rwsem): take
the read lock in cgwb_release_workfn() and the write lock in
cgwb_bdi_unregister().

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
Changes in v2:
- Fix bogus From: header left over from a temporary git repo.

 include/linux/backing-dev-defs.h |  2 +-
 mm/backing-dev.c                 | 10 +++++-----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/include/linux/backing-dev-defs.h b/include/linux/backing-dev-defs.h
index 4f1084937315..0fc4f15a3e14 100644
--- a/include/linux/backing-dev-defs.h
+++ b/include/linux/backing-dev-defs.h
@@ -197,7 +197,7 @@ struct backing_dev_info {
 	struct list_head wb_list; /* list of all wbs */
 #ifdef CONFIG_CGROUP_WRITEBACK
 	struct radix_tree_root cgwb_tree; /* radix tree of active cgroup wbs */
-	struct mutex cgwb_release_mutex;  /* protect shutdown of wb structs */
+	struct rw_semaphore cgwb_release_rwsem; /* protect shutdown of wb structs */
 	struct rw_semaphore wb_switch_rwsem; /* no cgwb switch while syncing */
 #endif
 	wait_queue_head_t wb_waitq;
diff --git a/mm/backing-dev.c b/mm/backing-dev.c
index fad1495d3b20..7e413483ff7c 100644
--- a/mm/backing-dev.c
+++ b/mm/backing-dev.c
@@ -614,7 +614,7 @@ static void cgwb_release_workfn(struct work_struct *work)
 						release_work);
 	struct backing_dev_info *bdi = wb->bdi;
 
-	mutex_lock(&wb->bdi->cgwb_release_mutex);
+	down_read(&wb->bdi->cgwb_release_rwsem);
 	wb_shutdown(wb);
 
 	css_put(wb->memcg_css);
@@ -623,7 +623,7 @@ static void cgwb_release_workfn(struct work_struct *work)
 	blkcg_unpin_online(wb->blkcg_css);
 
 	css_put(wb->blkcg_css);
-	mutex_unlock(&wb->bdi->cgwb_release_mutex);
+	up_read(&wb->bdi->cgwb_release_rwsem);
 
 	fprop_local_destroy_percpu(&wb->memcg_completions);
 
@@ -836,7 +836,7 @@ static int cgwb_bdi_init(struct backing_dev_info *bdi)
 	int ret;
 
 	INIT_RADIX_TREE(&bdi->cgwb_tree, GFP_ATOMIC);
-	mutex_init(&bdi->cgwb_release_mutex);
+	init_rwsem(&bdi->cgwb_release_rwsem);
 	init_rwsem(&bdi->wb_switch_rwsem);
 
 	ret = wb_init(&bdi->wb, bdi, GFP_KERNEL);
@@ -862,7 +862,7 @@ static void cgwb_bdi_unregister(struct backing_dev_info *bdi)
 		cgwb_kill(*slot);
 	spin_unlock_irq(&cgwb_lock);
 
-	mutex_lock(&bdi->cgwb_release_mutex);
+	down_write(&bdi->cgwb_release_rwsem);
 	spin_lock_irq(&cgwb_lock);
 	while (!list_empty(&bdi->wb_list)) {
 		wb = list_first_entry(&bdi->wb_list, struct bdi_writeback,
@@ -872,7 +872,7 @@ static void cgwb_bdi_unregister(struct backing_dev_info *bdi)
 		spin_lock_irq(&cgwb_lock);
 	}
 	spin_unlock_irq(&cgwb_lock);
-	mutex_unlock(&bdi->cgwb_release_mutex);
+	up_write(&bdi->cgwb_release_rwsem);
 }
 
 /*
-- 
2.39.5


