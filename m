Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20D82606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=xL0knkwm
Received: by kanga.kvack.org (Postfix)
	id CC1F46B064E; Thu, 17 Dec 2026 16:01:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C99AF6B064F; Thu, 17 Dec 2026 16:01:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B89686B0650; Thu, 17 Dec 2026 16:01:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 363EA6B064E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:01:32 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B4606120467
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:01:31 +0000 (UTC)
X-FDA: 85554695982.26.FC38EE2
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	by imf21.hostedemail.com (Postfix) with ESMTP id 5D8E71C0033
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:01:29 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=xL0knkwm;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf21.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.45 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541289;
	b=6h5Z86T7isX5Q/RGt6jMHIwfUObME5r1NxDjrfjazGeW6Qw9NEuHnty8GsDXzcJV3NlJxI
	nS0lfz38LzspfbV4rNWb0rW3Vx3pjThbCtfxqZUxBzO7U7sE8fw/nYt+h1DqeZ1DPM8ECX
	QG+tC2/PCSBctTG+xVL5sOE0t5WgFOo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541289;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CyyWRd4sGWAuUinqiFNn39lEQiiGIYDtouCFEeDp5vw=;
	b=BLpPJQSD5BMv39PtYHw8CRgJf8yGy2udG5qq+rueikDFHfm8yre+MbCQNPkvJe0dKd6u0k
	WiqpNqX7veyXwRlhJviuajLTz2Mma5D19BDaKcbCjZVdIhL6UfWWP21RadiLU13GiDv/wf
	tkWgeNixWSD4gpHvyp4JwNGmLbqJBEc=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=xL0knkwm;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf21.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.45 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so918427f8f.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797541288; x=1798146088; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CyyWRd4sGWAuUinqiFNn39lEQiiGIYDtouCFEeDp5vw=;
        b=xL0knkwmFJKnoJ7h69ZaeV4YyyOfoNlwbCf25SsF/O8+Pe6hMfosqpJzxn24VGBL/o
         z60t/HNFY8o3HxGYW7bfZhM9Y/z1id7hKFY8L+Ai7dGIhOnmQqE1hqhvHWDbHSLTAyUE
         Vy7I018Qcf3bq0ZrPs8uIHQAof51r+aJY5zEA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541288; x=1798146088;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CyyWRd4sGWAuUinqiFNn39lEQiiGIYDtouCFEeDp5vw=;
        b=GR5UQ20r5HDUB60eOzqxX8UXZWdrw9vFM1cRZDIuu0ssjzCIbAw77WLZ/pU0dlLklL
         nKQy2PIIXZRD1JrH9V6qtIGutggPy6jOtI44Yy1FO+zso8VBBaqphmcH1Yz9JerBjhUS
         Y61Wf+nZ435qNjzOnanlyH8Ee8MNzINdEORJn5Eho9WzdYbguaHIAwfI43EnxvoI51aO
         t/FVKDMYY97HThO0JKzPbgTm6lhYj2zKzSTLlDTcUTzpvNOE8aHP4TAKiH+WV5W1RwEl
         0KoIfE2WIputMBbHuP6405f2faIysq2x67FcC4oEftQJoovAdXTtskbZi5MjRn2TgKre
         hZlg==
X-Forwarded-Encrypted: i=1; AL+hErHI+gNo1sM/GyagUxqPPqfqfVSga1Sfx2Cc84n5+k6bfoVIZc9088VXXAoaL8gA9SAYORVVlqn2qg==@kvack.org
X-Gm-Message-State: AB4q+uFJ471d0YNl2jhQD0vQAqq6bNq76XtQBB7zYlZh8yhJWBHUpbdm
	e4M5uDNJJB/z4cxA9NC+6JP+COCgvUk8QcSCFYf5wM8XV1lO7nTOPsB4tBCocTTCROjogl6PuO4
	Nrm5m8dg/7D+f
X-Gm-Gg: AZFdTZefMkk9uCbNPr4KJwvTpk/p+EyGiSYk4e57riH9SMY2thygwUD+Dm6E6y1jWNc
	tY9FphE7sY0hkN9MNItstJyMYm5aI3WZDemex4orKlwfC18J7Qczde45FiNKuBfV3Jqob8y6ixR
	+jRhnG6avH4nSwbVb20LK83g97lBZ4YcwR+e2PRBSf0yiCe1Qki8EwB+MkzvzTOzzwT61X8YPGO
	np5cCGJ4+cW9tjKjJBdQidJ5wWkduJyOEdIpzKUTCoXvyAYFnj60al0Qi/yt557MRybn9+775Nx
	Q8XzqDoMSi+yKxurMfeaaDkCnTlaUUoFcFQ5RhBSs2aIJWvTxhwaXVvadl6Z+1z8YAF6ssBuWlp
	1sr51SNHta6Lv0YKEtgwI9c+uDv/IMgrcy4HKj+MWwrd+l1LBP6U5C8CYXZgnhMXbn6v4ysib5b
	u7ye1xrs/G9l80Z4MVn++Cw6zPDT8SOWa4/MF3dr/DSNjVD9/b4TwgXvDIAnN5b0agRMrMDndQu
	OagWmYtKhDZ9Fdrndp0XYEoWaEvZQt2qWFC9AeYKycilC1qNsdCPzQ+NGgQqb2ErNJG5+w2EoOj
	AbN1/h3bjnSzTiB2Xy9Q8kEHAGGy839VUD3cCLJEmNWAmzMfrxaUWFFIBiQTLHysR0Mxm2EqwLu
	JRFz+2C9flpTI7tc6xtTsllhEF4xFx/izJsN5OX1Fb7XVQqXRWWYkHg43AspJWYIg4rre0BIzWF
	/iw+dpElY2xasMbUowGynbpXNOd0lP0BzVyMgAbcFinOqm+N583jqsQl1y6kqDVTxQq5LeQclCC
	SYixPlajGE7i5TKXPQ+iLO8j9GJJKt2W9FYQZsPA5ToS3dKUsSXui9VFUkjfPAsE0PnAXc=
X-Received: by 2002:a05:6000:1787:b0:4e4:65d0:8e3 with SMTP id ffacd0b85a97d-4ec1efbd70fmr5598981f8f.49.1797541288046;
        Thu, 17 Dec 2026 13:01:28 -0800 (PST)
Received: from localhost (host-79-32-238-46.retail.telecomitalia.it. [79.32.238.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm15243882f8f.58.2026.12.17.13.01.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:01:27 -0800 (PST)
Date: Thu, 17 Dec 2026 21:01:24 +0000
Message-ID: <325c292375541c019afee13668cac90529c5cc1c.1797540904.git.chris@chrisdown.name>
In-Reply-To: <cover.1797540904.git.chris@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] mm/mglru: fix memory.low under MGLRU
To: Andrew Morton <akpm@linux-foundation.org>,
    "David Hildenbrand (Arm)" <david@kernel.org>,
    Kairui Song <kasong@tencent.com>,
    Johannes Weiner <hannes@cmpxchg.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>,
    "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
    Mike Rapoport <rppt@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    Barry Song <baohua@kernel.org>,
    Qi Zheng <qi.zheng@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Axel Rasmussen <axelrasmussen@google.com>,
    Baoquan He <baoquan.he@linux.dev>,
    Baolin Wang <baolin.wang@linux.alibaba.com>,
    Michal Hocko <mhocko@kernel.org>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    David Stevens <stevensd@google.com>,
    Ridong Chen <ridong.chen@linux.dev>,
    Thomas Andersson <thomas.andersson@gmail.com>,
    Yuanchu Xie <yuanchu@google.com>,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: f174zjppmjamqa7roiya1yzcqyjn1wn6
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 5D8E71C0033
X-Rspamd-Server: rspam07
X-HE-Tag: 1797541289-298397
X-HE-Meta: U2FsdGVkX1+C5BBQIx2OKLhuRCAAhb6xrk5Epg0iCfeUrd/Fc/K0yP+KCeu7+pciXili468f0liYjwvPzlajXBz607DRk96kngZSoSVHCQ6Y9Q32KYB5wwivQHYB9yHdaCiPmAiaKIFrrYmZKqWmAcmikfyHHiDIaeKRNffYb0W3Pr0X9t+OHZHL0WijxSRcfFb6NC1SUNscD5eqFTv1OWDVycUWPZayd+Lfto1BBFV50nVExuZoSfxYOLJ3f0ib+CTWU5HBuFCUOTN3o+LzY9ynXtdQXxK00fPEZT9EqmAARQLRST1PJPh6/jX2Ye20DkIsvn89gdIHF6l1QiBaMHyikX9klBVzIu4weH1fUPkpXhkKLpLwnN0ewy6a+p4I6GjCptcipeIr8oSKj3ejyeUdIVxiZBuZ6h2SGunv6a2xGXYRY2uhW9YKWOig7C5jq7spDILZ3DgeT82VCxFPeg/phmnrO+5+FK6CUfDPuZmEpPZlkokHw50iY6N72gS4/XGJqY8pazT+O285Be1Kq112YA9eGgD7RnaFImy+Qx+Lx+4qmX/zr66qRO47BtlBdHM4CV6udFuhehzOfNJ4kloJMseZ4uDzB0j530B4tB35AZCbED4FzegeDVs2ksv8OKiqPsxEnHqamL9lN7Ko/ghrZIQzYj40II5GAZBrHX41SEMNn84hxbcf8M+oQaSiepzRI+b45PJhNuGiA//o9FHd+2JfMY6BF2vaOqCXLNj9YGqEWXGJgGAT4VOVN9CWkJpj6G6o30z4ZJwG7YSXgfmZZxOgrxqYc0NWlsaOpJjyUUMbejl/AAyW79ZYENHxkl9xDU1dv97gHdnLgKSPFjEENH6ZL2ZlVK/W2qBPgK5fbhIs27jmhfpb3zL3pj+mPPdoi6Lc4XadTBe3pANJv8ltwJYwTG7gEc4+db+FYU06Arbg9M/aaV51LflA7c8w1RPirpb9mjPoTGP6E2J
 IiYSsPp1
 wXCJeJboRbO4XTjsEl0wQAquloWzDE00EkuAdOw0IhaODn/DYQSXauJQRRRiLYkP5KD5CtDg0tMDjdXj50Wq4rcpYv60c+WwKUgyIcsQt/N5KFl6IyjB7/QujmqYHonRhudc6DUQEJdieMZk2EgLqko1dl8JgWw1VlD99woRCxsdHLJXhJGUT8LFmYPxetwZuDt7tGXCiX/6GOAKJVpnhaaFWOhErKUoYmgvaBq/VJ9YN+W84fsZUSjeQ5T5wk+aOevUiCwEJOQ/5FHvyQQq81az2JmT1oSwICc8lCiWfBdpznPRVKWVKrBn6D6fZwQOScmcKz63ShGXGsAaI0pjCMDKlC6/lDMBC3kN2NwnVCn/kKfuO5nyhyIYCA/6wxv919vtrdUI7uF3Wt6Brf6vMvt9QiIBOKWihbHzOTodR1ThYBXh6f39gImEbM+srBsa9iX9CAoEjKKUPPHCsOafB0zZzlOeCHlMLZyCAw9oL7GhJU01ka/EiPpggc1aFNgVlCD7LCAaRkUumEQx2H7+nbrTjB98ml18yzeFFLcvrsxI9BwwBeJC7Tdw/RzMXG21n9L7L/4CZfTFFH+yG65dkLtnXX7d5WkLzECPD/Gj4OD/E9ZQX8mENKatxcV4DuktyR41FF/sIVzTjjhJx72EivSD52xB9s3QYyQhxpImzyl0FuBwN3jCB01MGXs2cyGENg/5RNDNSiAUvDntHk21LBmKwz1wM+euPUk9O14L9y4e2AEgKizj8mLEsjQ/KP+Ciusnshr9Pr0vI4N6Xdq4i0pwtOb+0EjN8Cq4W
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memory.low is supposed to be respected unless reclaim has failed without
breaching it. But that's not what happens in MGLRU today -- memory.low
is basically not functional there right now and we are misleading users
into believing it works.

For example, in my tests with a cgroup with memory.low set to 300M and
holding 200M of page cache while a task in an unprotected cgroup reads a
6G file twice, this is what ends up happening:

                                    THP              no THP
                              left  low events  left  low events
    classic LRU               200M           0  200M           0
    MGLRU                     0.6M         508   17M       10919
    MGLRU with this patch     200M           0  200M           0

Let's fix this and have memcg properly follow memory.low's stated
semantics.

When every memcg of any size is below low, kswapd has nothing left that
it may reclaim and the work falls to the last attempt of direct reclaim,
as it does on the classic LRU.

Reclaim for a memcg other than the root is not affected, since
shrink_node_memcgs() makes this decision before it calls into MGLRU.

Fixes: e4dde56cd208 ("mm: multi-gen LRU: per-node lru_gen_folio lists")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 include/linux/mmzone.h | 4 ++--
 mm/vmscan.c            | 6 ++++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index e78a95096e1d..f85fc380adf3 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -692,8 +692,8 @@ struct lru_gen_mm_walk {
  *    "default".
  *
  * The events that trigger the above operations are:
- * 1. The first attempt to reclaim a memcg below low, which triggers
- *    MEMCG_LRU_TAIL;
+ * 1. Attempting to reclaim a memcg below low while memcg_low_reclaim isn't set,
+ *    which triggers MEMCG_LRU_YOUNG;
  * 2. The first attempt to reclaim a memcg below reclaimable size threshold,
  *    which triggers MEMCG_LRU_TAIL;
  * 3. The second attempt to reclaim a memcg below reclaimable size threshold,
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 5bf826741bde..3804cbd37b0e 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -5590,8 +5590,10 @@ static int shrink_one(struct lruvec *lruvec, struct scan_control *sc)
 
 	if (mem_cgroup_below_low(NULL, memcg)) {
 		/* see the comment on MEMCG_NR_GENS */
-		if (READ_ONCE(lruvec->lrugen.seg) != MEMCG_LRU_TAIL)
-			return MEMCG_LRU_TAIL;
+		if (!sc->memcg_low_reclaim) {
+			sc->memcg_low_skipped = 1;
+			return MEMCG_LRU_YOUNG;
+		}
 
 		memcg_memory_event(memcg, MEMCG_LOW);
 	}
-- 
2.56.1


