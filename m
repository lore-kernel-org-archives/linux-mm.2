Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56725606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ngnm2+jy
Received: by kanga.kvack.org (Postfix)
	id A73A26B05F5; Fri, 11 Dec 2026 11:35:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D5626B05F6; Fri, 11 Dec 2026 11:35:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8EBBB6B05F7; Fri, 11 Dec 2026 11:35:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5FE6F6B05F5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:35:05 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id ED65F160A4D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:35:04 +0000 (UTC)
X-FDA: 85532251728.30.70B31F7
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	by imf21.hostedemail.com (Postfix) with ESMTP id 069221C0014
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:35:02 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ngnm2+jy;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.46 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797006903;
	b=JDan13ihR8GF2sWDRxpDZmCtFUfvzWg3EoGzWa1VfCsKCiargTTSjjcc2ztBpdsaROWgDs
	3Xy4XvU8PhynXrnHVNR1vzxnpRL4C4zlNTsK+lUrDSdzJQBuba057aAJPTw/fDnheZiq2P
	6Qfnq+bP4pfAEZWVo15UvubH9e3AT38=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797006903;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V/nO54NHyPtv65lEXQUvdqyvQLM2d+O5N5O0njFMhgg=;
	b=TIMb7dGTD1s3xc9gTLwS2G0u7HsYYh+2M1Dq8AlHzQpDs0gAvZc6eRS77NPbabyF0jMKdz
	TP1R/1SnkDMBiL7Ye5EfETJINmVbAHXbMS8i9NxJi4msZTcmTqo6BzgY2FmfDkE7w09Pj2
	C6HjA0UlScbyNsVbR7SzQcE3VInur1c=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ngnm2+jy;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.46 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4a85c656c58so471038fac.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006902; x=1797611702; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V/nO54NHyPtv65lEXQUvdqyvQLM2d+O5N5O0njFMhgg=;
        b=Ngnm2+jyxFJ298cCvPdPVTsEOLhtJjlK9ExlMGwU8OzYLxR2RKW1Ihg9ReKL7W4Xfb
         W5nYnFidTKIbObcG+zF+83NUJKkjif2DWP4waLy22b/8SaoizGfVWDpnxb3VKVj9RYmO
         6tbzUpGCcFcYaRZr8o8uCJz9ufTFB8HrdeTbayFvVfLAUtrg8pPc6nlHHxYGSzbKdTCu
         Y2ktiVBw2DMc9gqHSzUnc4RJIngAEKz6Mb6DfoztPAXCaxNLfmueHlBlRbm3IxdW3iCd
         VYwebMzol7fZEctvzaQcLAswOXz50bQj6fCj59RRGovEjRfmUZxRDofswk/8RU28WjDA
         Ic0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006902; x=1797611702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V/nO54NHyPtv65lEXQUvdqyvQLM2d+O5N5O0njFMhgg=;
        b=2rmAxsASrniH7CKnwIIbla5amz/JlIPDPgggDeX1g97v0ghKmlAsiybQB4og/mQ/VM
         KWK/DJDNE818QHleiXw51vVlCG0N2YSJ3oIYZqy5ciJw4OmPhdntabQzp2BYT3yRUXLf
         52m2XjQfID/oSKUfp5rvwBdFPCLPFYDEHU4lZn8SEVEdHsrg43Zc6SrcdKkbSibk+xMv
         N/4PeBoCKzPQwnMXki7WgzJR7x/jj92EJfyGbo+w7u7DYQOtwdpQSDXDgLoydoyx760G
         gGUSTNJoUvEpwSjT/Ybxdpnf8J7eC81s1n8RCatTNQ4+wSHN4WImV/39xtOOorolqmib
         vNMw==
X-Forwarded-Encrypted: i=1; AL+hErE5NBtnkBJIEWuv5cz4FUivegqkres9LZgXeveIfuACfyNHnfCnDU9GQnwP4eL2Be0wEH0EtbpFMw==@kvack.org
X-Gm-Message-State: APuU4Z8WBc6b1sedOQXtvKrYbnKFTzQrNgFH+0wrNhlh8DZc2tW6NEfF
	XiBVJphaD+bwCzXsLDDdsKxsocW/aualBlZ5GinQtuoTCM4qZ4Gvl2uO
X-Gm-Gg: AZFdTZdmepfj2Zuwx6LjAtNfFqGt4WUUUhxCcC7exgBZ+PfNIkrsZfr8rb9qcW3IOzr
	Ucr07RV3pplC15/mUCCEijnHxcq8S3R6i3K67mkNlGdzzLKuReINJ0g7MrR0TwQVy9NB81bDlmt
	Va6K1OjqMLGpxFwo8tVW8M2SBGoVKOfZT+UXPQ76Ay6Rf7/lrgTCOUFsZfYwdqKPp759j7Yg81u
	v/dHqqt17EosF3PVdeTgk6lU/Pg0x6+8NOEqLF2LVifwLQEnnxilj/bHBcpWh4tyA8r3+mesp4g
	JRh92/eAwpEOVT9ZpW3Yqv6Ch/C/yMSKFtDOZOjNz75WmKAiURRYo6CfLvGrkW6p4J6PP82zkdL
	F1mSvAqCdsJ2lYb0nNXWgKpe6C/AqjNPI9H5OATJUXRTsQfzkKrY7IwFCgFzzTVRUbI53oAt+1h
	Yg/3WBLPHM11kequELsv+3UfHUS36taycEY0RwuRsVLOPRpa6bYKF82o85Q01UOYsw8ihpPvPsU
	48CeKEGnZ7wBvJlC/DI/UfbaFuIp2c4vrCv2wwkJ9999mdt8JOrHkNhsK69u+gFVC2A8ymifv+m
	c9kQfZCe9xNV8KHqcM8kio7tHfQLsCzaTYBJdx0UtdDLhn/UTevRZzmq9hk2
X-Received: by 2002:a05:6870:5489:b0:4a7:d2ee:7eb7 with SMTP id 586e51a60fabf-4fac4d2b56dmr2311787fac.39.1797006901092;
        Fri, 11 Dec 2026 08:35:01 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:42::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4faddfc9738sm2381371fac.10.2026.12.11.08.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:35:00 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Harry Yoo <harry@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Maarten Lankhorst <dev@lankhorst.se>,
	Maxime Ripard <mripard@kernel.org>,
	Natalie Vock <nat@pixelcluster.dev>,
	Tejun Heo <tj@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Balbir Singh <balbirs@nvidia.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v10 4/7] mm/memcontrol: check PF_MEMALLOC after trying the limits
Date: Fri, 11 Dec 2026 08:34:51 -0800
Message-ID: <20261211163455.2088401-5-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
References: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: bj1wrhs3yhf5ko748ypwmmcaoyim15ab
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 069221C0014
X-Rspamd-Server: rspam07
X-HE-Tag: 1797006902-882298
X-HE-Meta: U2FsdGVkX1/9PIpbZkJZ8Olux76VsadiuuBXLcnPdk/CLXJuIydvwF1EDpy5YiMrCl4ZaZw9IErS5Y0z/zZRT5LjorOoMYjs1eDZu2Ht3FK8UuaOVhNdbVQZvIyciw1y/IcuVk1QznhmXw1ucWWEVL6JZNeUJg7kUKPdLChQ5O4CEGtGxoURAPX6syP3M8BCf/8yWOSSO614KhtNr/OEV23rqA+ASNY0HEtirmDS5lf5wSjtZZUZsvbv5lRPPHy0QJ7py5lv8j5Yl2fdDa4tsYTh6iRlPOn131DYcP1fDkpkYune01yvL2qNpKteUSDezwOMAuse6cyvwxAHgklF7JdM1O/bdKFH1VP0SV9lbpsddNJf80o3wyscB7PbqFbF6HkWhdfKGwYoHP3EEmsZMACL4CZJlPGhkEvmt0bLI8SU4M7a4+rO4dTocITUDLDcW3biLSR3fjTF2t1Cj/fQOpy1pl3nQ0Kj+PYXxuJjC9qMJT5PGTdUNZJOIi/Tx/sKbClmIP3fPrJtMGbkPNllqGAZC6Fmwlq8m45FLJhHhQMrX7fXuESlDAWsFkiyInhId+rZ7T1+gsBTMGCh6ZhaQnQFwr6/+Ig/3mV0SPFS7P/+X2RTQi5cQRAzMhpTbVLsWJyvDVHSOX8YpTtAJ3jqP0x9H7lmJ0/ClL7CugP60PdTH8sS3rIVtRclrUK75y7CnWi2doW55Ndr5NCKqaT4H6jZF0h0qVPJXAJGKyKT8dAzxpFO077LyD0MtfBthrTnve4gqXvmf/ZlHffpxUkUsmQW1mznTtxAf1eQpE4JAmouIO9F2I2zV2PsmhI3cyCfP19pKitMSFhbTTuSqpGKvgomuFALfh9RzHRr6N4ntoREpeX5BAoP+juRvTPzcS1XG+xbCENmB4tyZ7VhN6HbDoQnwysOqDV798wSZo00smUW6jP6kB6tRUMK6iYm/M2KzkUPEaGAausOJ/VK5ye
 mzslsSbc
 yssv19AsYF8c1CxFp0QZ2n8vvDSze+/4XLoqntHC5EK+A3IvQBLHKii0sIdxybkGLAMjVMTfaj8q1QUXNxzK2yK4d9BtObgCPFcYvMpX9OTK5NJhQuaRJMEHhuTuIqdl+IF8TV6DNIn5i1MIljv7jBTD7eyeK839WlrDvJRESEi04vW6fVc91jnOeYjpaMMi8VO/hxvt4cagJ6frBRFwtzX+52hGN+5B6oUImsIrdynvooxqLNfo5qaCULr7hxCxNyO7c+9g+4C3vvFyyBP17BAtih2I5WHs0MB6e4BRUFHBCTqdlLY+w8P8kOQp1soJfPfMPxTL+Tf13UzbydDvSB401zdg6W0CC4v6FQnqZQreBxD1MiEMgOEcE40DXJ+YKAfhph259BQsTy8QHMGPDInMUQloLR9HRd5xLALqIXntFRFlP7HFGE12+5gUhkyn1WePKHY4L9TKZya5QN0cglj5+taSgXWfgDLBWuKfsMVWuaxZTK9+Y7BAWr36s4EzMsmyYqUOGMDjw3Ff0uWcRshw536kiwoF17y4OZiSxQssxmeFD/POsgnJLeYDYboySMjFRH9i9x6AhKwtDxIK4OBBes5yjCQEF30tXlL0h/SHCy7fB8skzAGQBUqMrxOxBhxeeWXzIiHkvkBcF/L66TP+UBCmTO0Wid4pIkynRLLOLL1v+veCiIRmpWHJtf1fwjdI0r0inZkIaN2soFpNHJd7iJpGK2yU7kTgNvWVJf+bWlgb8yHY6xng6wdal0ej1wVZBcRRaRd5Z+r2SYKpasi7C/NeROirOvVEra9cS1ZZT/Q956qWME89qcw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PF_MEMALLOC charges are currently forced right after consume_stock(),
before trying the limits, so that they skip memory.high and the
high_work worker can't queue itself from its own reclaim.

A later patch in this series moves the memory stock into the page
counter, so that the stock is consumed inside page_counter_try_charge().
That leaves no place between consuming the stock and trying the limits
for the PF_MEMALLOC check.

Prepare for this by checking PF_MEMALLOC on both outcomes of the page
counter charge instead: skip memory.high on success, and force the
charge on failure. These charges still do not batch, so the resulting
usage is the same. The differences are that a PF_MEMALLOC charge that
hits a limit is counted in the cgroup-v1 failcnt again, and its
MEMCG_MAX event goes to the cgroup whose counter failed, as for any
other charge.

Suggested-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/memcontrol.c | 37 ++++++++++++++++++-------------------
 1 file changed, 18 insertions(+), 19 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index cef6cc06d48aa..ebc340a30fbe4 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2841,23 +2841,8 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 	if (consume_stock(memcg, nr_pages))
 		return ret;
 
-	/*
-	 * Reclaim may need memory to free memory. Let it go over the
-	 * limits for a while rather than fail or OOM kill. Doing this
-	 * before trying the limits also skips memory.high, so the
-	 * high_work worker can't queue itself from its own reclaim.
-	 */
-	if (unlikely(current->flags & PF_MEMALLOC)) {
-		/* Find the cgroup this charge puts over its limit, if any. */
-		for (mem_over_limit = memcg; mem_over_limit;
-		     mem_over_limit = parent_mem_cgroup(mem_over_limit))
-			if (mem_cgroup_margin(mem_over_limit) < nr_pages)
-				break;
-		goto force;
-	}
-
-	if (!allow_spinning)
-		/* Avoid the refill and flush of the older stock */
+	/* Charges from reclaim or non-spinning contexts don't batch. */
+	if (!allow_spinning || (current->flags & PF_MEMALLOC))
 		batch = nr_pages;
 
 	reclaim_options = MEMCG_RECLAIM_MAY_SWAP;
@@ -2882,6 +2867,13 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 		goto retry;
 	}
 
+	/*
+	 * Reclaim may need memory to free memory. Let it go over the
+	 * limits for a while rather than fail or OOM kill.
+	 */
+	if (unlikely(current->flags & PF_MEMALLOC))
+		goto force;
+
 	if (unlikely(task_in_memcg_oom(current)))
 		goto nomem;
 
@@ -2977,9 +2969,9 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 out:
 	/*
 	 * Don't forget to raise a MEMCG_MAX event for forced or rejected
-	 * requests. mem_over_limit is NULL if a PF_MEMALLOC charge fits.
+	 * requests.
 	 */
-	if (!raised_max_event && mem_over_limit)
+	if (!raised_max_event)
 		__memcg_memory_event(mem_over_limit, MEMCG_MAX, allow_spinning);
 
 	return ret;
@@ -2988,6 +2980,13 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 	if (batch > nr_pages)
 		refill_stock(memcg, batch - nr_pages);
 
+	/*
+	 * Skip memory.high for charges from reclaim, so the high_work
+	 * worker can't queue itself from its own reclaim.
+	 */
+	if (unlikely(current->flags & PF_MEMALLOC))
+		return ret;
+
 	memcg_enforce_high(memcg, batch, gfp_mask);
 	return ret;
 }
-- 
2.53.1-Meta


