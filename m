Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD798606A680
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bi5sKu32
Received: by kanga.kvack.org (Postfix)
	id 459C16B05F1; Fri, 11 Dec 2026 11:35:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 42EF66B05F3; Fri, 11 Dec 2026 11:35:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31B7D6B05F1; Fri, 11 Dec 2026 11:35:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 021E86B05F1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:35:00 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 90D42A0B38
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:35:00 +0000 (UTC)
X-FDA: 85532251560.29.8F0CA02
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	by imf20.hostedemail.com (Postfix) with ESMTP id BD60B1C0013
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:34:58 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bi5sKu32;
	spf=pass (imf20.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.50 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797006898;
	b=kZUNRcm5bZPlAhJNVvb/fmEj/pX9XtoUVjzWTj56GgOgYK/vY4tlQu27RsFPm3LFxDBDc3
	erLDhgYAEfAaVS89YkdkKjgS22w8B/i9OYs6u+vxAClcAZQXF9IQw1KvPY6sAHbNBHi68m
	5eruGxJo7hDOeQDo/DNNioHyJHCiktQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797006898;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Pg6tM2G9LPHCjNjtsbETqe/hzn0tKUO1kuCkuuladLI=;
	b=l9Lio8V+6lcs6gnN59HFsYeCiq8a6o2x6LaUiWx83diP+N0UONCjswSaLboxJS45cCzxIT
	4+virRfc2Jw/Ea3vx07qs/JIivW99K0XX4BVMgCmeZ4zU9fGozf+D5N99slqXZWtuY+VLe
	X9x2tns6h3vQaiyfhgypclmBSTlCt5w=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bi5sKu32;
	spf=pass (imf20.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.50 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-716c0217635so1238399eaf.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006898; x=1797611698; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pg6tM2G9LPHCjNjtsbETqe/hzn0tKUO1kuCkuuladLI=;
        b=bi5sKu327bEnJW4kEybZJTt5AQNC4kqpo6G+j1qchPoh6h6UwTPIAcp6DXbrhKs11F
         eRWcvutPpdAOoRZXBKjzL1LpaWn8PcWnTwDdg9kJLAbz7iDQLoMK2jBOVchDlktBmAzs
         Fd2uOevPpcAYqnohxcJh4KNSKyYu5ZO7imlJEFfA0rKLFkyYYILsEpMmGHnJyMjTXNAC
         ypkljT6U3uWwKV8+WiUv2sFaj0m3RPw0xyGNpodmDMEBxSJQhGqe11gQTdn6fERK/pvi
         9MdcB3aGlcXVca4XF40FbQpIX+dKm5sDc5DCjalg9cM1y5jo5ybRg4FttzXsylFlBiMF
         haaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006898; x=1797611698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pg6tM2G9LPHCjNjtsbETqe/hzn0tKUO1kuCkuuladLI=;
        b=wR11oS5Df7/y+d10+L2t6tDb8druU/yJxq02+l4BaftfhyQw2bHSbPaCEQ+NY0I5fS
         Rs35/apbBzMJO1js7sfwv9UhuhXBZ0ZsLL0y/Q27+6LkqFSfNeLLnisiXf5KhqwqWrgS
         h4VjMwQq6dO1XjxWcRBeLZ+LqBNCcm+FNmPwpW5jID6d6fC0Osa+h552Q6Rr39+q3UOD
         gNY2S1eC3TmchJ5R/9c4skHex5Nbtemp1cyo4L3VNu95oNVsNoLCBw5C5gC3/izTqjeC
         VTvYhpKl0juv6Ea7rwq/vXb5JKLkxPiRrGtXW/1Rhu9WrFuhtoKqvWCemek9a3phB9V7
         WfSA==
X-Forwarded-Encrypted: i=1; AL+hErHEZtYaGPjXvmnKXRsEtDFjF8G5Xl21aqUn6gNepcyoBDNYL5yRVhjIvK65UlRWjWEmq/Jljikmcw==@kvack.org
X-Gm-Message-State: APuU4Z+SMOhvJKvHW7KnaI1eeHJV7ORSjmI+kDkHLb1jQ3TCQsKRj7c1
	unyD9+2p4OsBZff9JDpsVra8/Z9FOr3Vg+SDNI2cbDULU+KAXZNd6Suk
X-Gm-Gg: AZFdTZeFgflnyDXWGRvY4DWFvE+uEIkaQPuc1ZR/u7TFcLs+RuITMXDnVtTLP2hwmP5
	yp/zqpa6qBDcYl4PDcUziG0fAiQhFbEa1/IUPFvQyoUKjwYab7gAmk4JZ+GUNpndjKmU94iU7WL
	Ah05GWQ2l2U20gIgBV9s4qt3BzazD8In36+6K0rbY+rdVW/zTxlmFdTjrRWUcpXpqyokqehgJE9
	SDkBywy6cxt6VDblfP+VFAVKdGykvO8E6QoKnM4ms02SlQqUAcspjB/kEBNjYMvTgBxcu6Oa/zB
	yU7vXyWaza/IK5c55EoI56n3FP+CYkpC8PrRZ5j3OW/BNd/mmhjsGDGJS01yWyR8Jtz2xQa5cmN
	C2VcteO8jGPC40MypWjkxWigl0rN+hTfjbyjmjcF0JdOre//ZdJKNoc52LfNdIHtF0jsqhhDOma
	CkNKTNUcI31EbLh/9F2v2Vsez+WgZRXZ1+9g4VT2+4feyZVJthONtl5OuOd/M3RA8YFpkQlNGJE
	zw3wDohUncZG8eLnsraDDpuABKfoEyDehoCRjSuoUCQXu96zfnr1qg0R3GIggAIf02XklhutseO
	vW/G4S13YISCVxR8FcgGceijJd0ZAZYmiNNGp9AlmrYVPlgKpFCoacAjJIXsOhpF/BAcvzO8CV8
	e1G8Gfg==
X-Received: by 2002:a4a:ee12:0:b0:71a:f65d:315f with SMTP id 006d021491bc7-71c517505ccmr1101468eaf.21.1797006897822;
        Fri, 11 Dec 2026 08:34:57 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:41::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d0f995sm1766700a34.12.2026.12.11.08.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:34:57 -0800 (PST)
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
Subject: [PATCH v10 1/7] mm/memcontrol: flatten try_charge_memcg control flow
Date: Fri, 11 Dec 2026 08:34:48 -0800
Message-ID: <20261211163455.2088401-2-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
References: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BD60B1C0013
X-Rspam-User:
X-Stat-Signature: kks9tyz1f1qt394mkjrc5jy94n77u8jt
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797006898-595012
X-HE-Meta: U2FsdGVkX1+lWOJBCf2wTId7vYfccvJRZsqGo69nhGEf5XdFozbDAcFvBh/11v9sG4O+iRo9KsUXwXqJe4ZbZBHR2yfByz+2WoEoBEHiTLazhsSOZesL5JHcNj3MhGPhLtvt3pCPYWESzRs7UmLy57mwszhl54j8de1yx3YWdZibHnYMIC3T00QRrimHF9Z6RkH8Q1a0Vclk1I7c4wJwifpg2ihFUHL+ZywweoVDU9bN3FHJGFtFYyEA58hoVGVE3vcq1y1xWB/jiB2ul9++3yiuf2BJwlVAqWNhtclBGRfRSneL0CbCZmJJiw15d/T4UVx+GSB5q3LDIP+nEVTREeP8+F69WOcFoZ1G13Tir7wC3f4GInDtQ77fo0NwcG4ewUgxJ7jDS59dCVNSsWn+RCvYkuEyCLMajAen7Yrb3CV2wO1Fme5041n9oAB8jW/Z27grnPGl1wrX8KnrjIgRNBA3mIiGGjrTRk6Rw0gg2VTt135Uzc192rzbero1nqio6fpfXUaaLIAjOp75nVUM3rLfdyFa9e18UfeVKzwO2from8pBB/0N/HHKeu9puyQcnLgS87Ua6a2g6fxp763VkZHzKyizXO0i1aHi1vHSapJwIQDrIQnmIWt84NFU5W7QYEla6MO17Fczuw2LjwRp/oDSHf1Ctc1jlsw4bbVqGcUV1eaGXO2MMpQffep1+KuU8gpVaE6FImUgkzj9sl1IcGFIs76brg2h5KduNrWu2XYL8lXtyFKvPqTrgFA8PGBa4v1TR46To7C6bGgDOuZV17BaEGXuWMQyCjL95nZoRoe76H9w7VWrrevkF9g36/k1k7qJmi09cnDS7RXSzdlB4dF/3Jp1IyTbXcj5EOmAhEHF1nPdh7XuAodUiNSIx7IAsPsJ/3X/JclPuXpLMRLhlO8qcgCs/HMuG4+KzsQ/7g2HHTU+UUBK75oGBo3JcqD2RxeARS0J7BTZO5o5en+
 M4kW2uIp
 sc2LFfHxppxqwqmggRJi+jW2DSwVMAPLkLQoViGVCM3JltM38IqbrKtreQ4uLGNbIZb35PpRo5MT0UBqJfv0cDJwCpR0ktCCWSDSvn1cVhnksBJMbpZkT0mOWTWtZWjdrown8DJZP/Rv3VKJBWzIzWAQPpO+DBOP5v2bnt8t4yqQYE6hAhwaNv4p7HO77UYaz9LY6PbwE5uctxs+C04E5chK86JTtG2sVb7PsIuS/DNllXE9vfAv5jggKHR5NEsO+Eitlm5wHsLqhJypLcV+4k01xetNeilJB+9O3r+fytQRp3PFcyrvFFpZKdUcqB1JYKedUQno1vQ4vJ0x7cAwm79QFq62Mhww/2je95PZXXftybkhyjNnYaPxg3zvn/qgxmOCPC+tKH+96TPApIpJysZg+ivxgDucoh+kUUNWoVwcoEHJwoiMrXLn8oCerRnlEmA4t0lr1W/HYu4YfL4ElwBKtqDiWlB1nKiYiwrBKsaUCNv1S13ItUpyj379og4dWGZPEombg31T+Ou4etrMQ2TtqMID96CGz7mxgmjkIAGQHGZn/T2e/P4Y2nY37jfPb39Age2epqRqiUPZPuL7y9d+deFrIMPtB3OetnwUQ9JxBq6q51RxImVhe4QaZARDyAItcQMcutkcB9ICEHPJ5W+mubIPcdHCPc9zzzlw/hgJliKD2hioPmf4+7fir9PgnQ/AiLGFVYw0zhF4rYQ8RnIEa92nrLHoNX9p30h2/cPcSnvH5tsEefc4hzrlh3JaQbyFje37U/X7TYj/ndsFayqF3k+Y8k6z06PZQmZyP5ukjEWGMP6ltAPQ+BEaHNy44xs5T
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Refactor try_charge_memcg by flattening the nested memsw/memory
page_counter operations to separate the logic between the two.

When page_counter_try_charge is made stock-aware, this flattening makes
the control flow easier to follow since each page counter now has its
own success/failure paths.

No functional changes intended.

Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Acked-by: Balbir Singh <balbirs@nvidia.com>
Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/memcontrol.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 51bbe2ab2ee6c..926511a664130 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2861,18 +2861,21 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 		batch = nr_pages;
 
 	reclaim_options = MEMCG_RECLAIM_MAY_SWAP;
-	if (!do_memsw_account() ||
-	    page_counter_try_charge(&memcg->memsw, batch, &counter)) {
-		if (page_counter_try_charge(&memcg->memory, batch, &counter))
-			goto done_restock;
-		if (do_memsw_account())
-			page_counter_uncharge(&memcg->memsw, batch);
-		mem_over_limit = mem_cgroup_from_counter(counter, memory);
-	} else {
+	if (do_memsw_account() &&
+	    !page_counter_try_charge(&memcg->memsw, batch, &counter)) {
 		mem_over_limit = mem_cgroup_from_counter(counter, memsw);
 		reclaim_options &= ~MEMCG_RECLAIM_MAY_SWAP;
+		goto reclaim;
 	}
 
+	if (page_counter_try_charge(&memcg->memory, batch, &counter))
+		goto done_restock;
+
+	if (do_memsw_account())
+		page_counter_uncharge(&memcg->memsw, batch);
+	mem_over_limit = mem_cgroup_from_counter(counter, memory);
+
+reclaim:
 	if (batch > nr_pages) {
 		batch = nr_pages;
 		goto retry;
-- 
2.53.1-Meta


