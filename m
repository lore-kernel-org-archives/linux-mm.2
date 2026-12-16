Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A56A606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 22:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YasiMOQY
Received: by kanga.kvack.org (Postfix)
	id BC0546B05BB; Wed, 16 Dec 2026 17:48:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B4A576B05BC; Wed, 16 Dec 2026 17:48:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A119F6B05BD; Wed, 16 Dec 2026 17:48:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CD6DC6B05BB
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:48:54 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3AEA0160142
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:48:49 +0000 (UTC)
X-FDA: 85551337578.03.A03F284
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by imf21.hostedemail.com (Postfix) with ESMTP id 66C5B1C0010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:48:47 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YasiMOQY;
	spf=pass (imf21.hostedemail.com: domain of 3TRUjawgKCGQUVGXGPUFIQQING.EQONKPWZ-OOMXCEM.QTI@flex--stevensd.bounces.google.com designates 74.125.82.71 as permitted sender) smtp.mailfrom=3TRUjawgKCGQUVGXGPUFIQQING.EQONKPWZ-OOMXCEM.QTI@flex--stevensd.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797461327;
	b=ZjDUfV0ZY8/r3Q/P61I6cKCbFyBjz+4WA2TG4nQ6DlzdKQWnrdgjttvYz97ZyoDENUOcoR
	YLVAjCxYzAnAH1GrwvlvaB20xRpzvJDZHE8DowR0rfKDBkXbc+J7spHhRJgAAlog45ohlj
	sPHrrJMqiGwl35MliEWCjEUyvMgHcMw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797461327;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t55oVZ57eMo1QA+g+d/Y78S+bEcy7/plzehfikdT5JI=;
	b=X3kgePbV0XcH5El7lwIB7tONA8uoud3Dy7idbJ5oAlnwU9qIQFnRFwdSrZT4iQZwgiDLxl
	MCg5uuFJUfPSrG+8hETlJQaZ+tA61NlpaJSHx32l8VlPMLSoJkoxnR968MDiaUSbtR7p9w
	dlNBD7/rgyAkbt27NMR7V+eD+h13Mbk=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YasiMOQY;
	spf=pass (imf21.hostedemail.com: domain of 3TRUjawgKCGQUVGXGPUFIQQING.EQONKPWZ-OOMXCEM.QTI@flex--stevensd.bounces.google.com designates 74.125.82.71 as permitted sender) smtp.mailfrom=3TRUjawgKCGQUVGXGPUFIQQING.EQONKPWZ-OOMXCEM.QTI@flex--stevensd.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f27b91so62067c88.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:48:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797461326; x=1798066126; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t55oVZ57eMo1QA+g+d/Y78S+bEcy7/plzehfikdT5JI=;
        b=YasiMOQYVLS33EmBvz/uakckHZZ+iilYDwO+V01FvP81OKedpU8sIGh+TPQxVpOHdU
         e823ejq4aCQNx+0M61qdrMrEPwiVmu6zeMLD3AFbrN2FFnIlpgAP9dAtiwUjvtHJRumz
         5riQWAjm7ptyBqkQ9S74QyRW0k/VnufoC1O60n2ERU3hBL37tKtxC0QwAQ5XOBUc7EZZ
         GbrYIHI1YfGQLHXGmcStri777QGoYS0+OEGE52CiIUIlOVOpopeBGzw+SClIJ3yPDDYR
         Xzk36bf4kPvy/5FWVXJJFnxn0PpRGfBIGZ/afp/LoBfutA4yYa5j/bq/LtmxwHHJIfqs
         f1hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461326; x=1798066126;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t55oVZ57eMo1QA+g+d/Y78S+bEcy7/plzehfikdT5JI=;
        b=sdd6vptBBVin9TTj+rNSIKcjfbbQI9tAuHZDFhIRafr7siHIygmLrzlR5KRG6tqxUA
         Ixw2Bg3VhxWGwNs2mdudHYFDb0F9imk4Q2HkKYTMqnOcDwF7VOBVvkQvNp0Tyf43frgd
         uZdI1++YmLTZqJqlpM3Z9rZxRo4WoGF/ntOpymZXikKtszC36GoDLXJTGEkGSKEU0wxH
         H/glNdXGihUpqA1KA+HtTR02KzBCDwV7MXygqEv1bMp8UvEuVWCARZx3puh0/fLHAHgK
         gQF2li1EtzH1CizRnvqa30WNWWIsVe+eFwZJfOKnLacak8rfbNQi1tSq4jesTYbGoEb1
         kkRg==
X-Forwarded-Encrypted: i=1; AL+hErEPjW1SojwjAkY1y3JO62JDAK69/2lSpvNVmJ2IeV4kuLdeb3UZKc+3eoTTLX6j7gzsTSOila5aiA==@kvack.org
X-Gm-Message-State: AB4q+uGx52uzP41DDDBMxKAVePHqNtG7lEhvUAIx5hEoBkUVEeYeoPCA
	TAHvDF9RaZ8s68cvWkMj69hQ9oc1We/0qYJrBlNqq/yd9FxrcG16PG2QqoAv1gvDNN3n+NOFvs1
	NEyCKOqUDFkUJoA==
X-Received: from dlgx8-n2.prod.google.com ([2002:a05:701a:ccc8:20b0:1b7:847a:7076])
 (user=stevensd job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:ccd4:20b0:1ba:5489:6067 with SMTP id a92af1059eb24-1ba548960femr1981316c88.31.1797461325825;
 Wed, 16 Dec 2026 14:48:45 -0800 (PST)
Date: Wed, 16 Dec 2026 14:46:57 -0800
In-Reply-To: <20261216-fix-kswapd-v2-0-0e72f8810727@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216-fix-kswapd-v2-0-0e72f8810727@google.com>
X-Developer-Key: i=stevensd@google.com; a=ed25519; pk=a6x5WAonWPYzUFEOtRWCtq5iW7ebZCyVY1OVYcdJ9K8=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797461310; l=2718;
 i=stevensd@google.com; s=20261208; h=from:subject:message-id;
 bh=E11OKcVExZCC849YoFbKWsrb2NDOHQR0EdPo4WvOI5E=; b=o9CqW98Z/d3pdWg2MmOPSjrsAG0EyPVtX8X63UNuMMruEZCkZnr3B2AM6t6kUxjWf3REth+ws
 2SDbWYlOVRiAmq9AmOlTo+00i1Tqd5YcdCVUCDgAIT21AJaMTBzdsjY
X-Mailer: b4 0.15.2
Message-ID: <20261216-fix-kswapd-v2-3-0e72f8810727@google.com>
Subject: [PATCH v2 3/4] mm/vmscan: reset kswapd hopeless in root reclaim
From: David Stevens <stevensd@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Michal Hocko <mhocko@kernel.org>, Harry Yoo <harry@kernel.org>, Gregory Price <gourry@gourry.net>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, David Stevens <stevensd@google.com>
Content-Type: text/plain; charset="utf-8"
X-Stat-Signature: t6ikh8cidq7rzmpkhhkd3zrn3fxaipng
X-Rspam-User:
X-Rspamd-Queue-Id: 66C5B1C0010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797461327-500729
X-HE-Meta: U2FsdGVkX1+VsMcW+bydjXvXDUIVeHX+QwD1OTS+eDze4/nf+GIOuuitbrCrbARNIJaQd81C0j0cxn8xxcr9A/Pg3jwqzmzJ/f+MB72QEXM/LXtWqoF+JSeW8Ydjje1GLq816f1Lcu/R5EZQsSBTtOROAzbm69ovByxmOIcreVJegRP2ycCnMCtnuI/mtFxdKfmBJaNNfwCmRYjUCWAvfUnUUz0nD7PvrOF6qTawPJKEE5zEJg7/WwQUr1iIqr8Hpag/C3hV0MSVnDiWI0UUe7wlN+EsgdpIziKYGeM+Ez2CAvXupa9JtSSx+s2rdxmKshSQyjHc+bkGSwhlKMhZF7oYUESk2EVjpQrdreUBys/d0LO9LENtqiOXeOOFI4RVsx0RmmMZW7qEW5VqvKHq5Tu65996VFXtVu/2pBRrXQPz0fzMuLOZ9QfJdORYTIb79M6nXEDjHQfHy8xQJ81jcxegvwTrm1nUwPvIcmt98+fzq6MqO9j9LuX6AiGTNpYIxTUZVI2i5Sxap9wGTntyjSvWAuTt/jqLwjYahNd2iBnETBznxZrTuZ3ZU2UoMQXRh73+uXL8BKrsv4L23491ZYB0UNgd27UEvKQ1FO4oIq8YIr6tHCoCmH3anyLXxFTvTGkQYyXckg+ep9k0nsRYfOsG/+O9FjtLN3njHHnYzWA/dw6rE5A1GIPEPdP5i5CwnmM8+GOTDXWbz3ZkfBzdYIJfaqQCpSyJ/+Jizhu/pNec9sHefcf3rcasYLYMI56VuaAH5v/GiDK87BnFqd64oHxemZa5qZTKr1ralxoqc3TdFTtOwhFzeJPmhsLEfWrv00krlCOe8yMcGsU8iEQAlEFU+D2QRU5Nwv0TYRCaax1ZingFaR2OngY3fi9u/gadNwh7tmBKG978ddAerEP3xDoObqaNhG6MMH/Uvt9/mdy4BaJQ9b+WxYjWt8MIGwxC2LaUB3TImr1X3cEGvyq
 m67SmWYR
 exaTjWMfkUq0KP+w6gc/WxjT3B7Z28eSqU7JrOPw3VAcNyyn0Sat3kVEcgXJNu71+ms/LOjN2jfHudFiGC1DXQMgrHsKUYmgO2POcBsrrYcWyjNiey5Lr2bhJgscCvjFqyV43pOQjn4MXWHZ2e0Q0TRI8f44rBPLlGVOMzB6xV3ZeCftoc9jHM4YceKctCJPEbWx5zs9rQo+XSZ2rSypzGTaRiaRoPyuRrTgtoovaok9rTvFC0wbI/t1M6ZA1bGfM0w08qqSo6ZgFmwmB6Hi7mac9YZOl78YuMtw44VvIoayUZGUJfdHzhDf0MjGMSo6a9iaiIdB/HRQkaxrJN9dezYq6iljipbjZGD0FtuEoo3lpkDn+G0998WeljOSmw5FjBhwPmLt5urSc/8KAmlgF7gRw9dNpG1042ebRBVY7MPzSse/Z++OJmbnh+4mju0dt185ELbFlA1Hgmzd7kjZ2DkiGnCgzGDfqH1+TT3CHsU3UBiYA4zjGGZC1t+4jkCsz8CRDZ49wMPFA9hE+SVysubqCt4oN/eBmYNHdxvO37iHiD2CBeEvNEb2Omu2qX271F8WVcK3xMJBUmV1uohUHGkxrXz8d/uEbq8szq/GTrfZ/PVPeIFBIQ6yHFlFiXfyneHDS7Lq+bjkk4JUOONd09IIblypi5IXAxAgnmAE15a3z+14Id40qHcnleAv+r4m+XqNqMbl6Z9f5Fnko2G4RfOdmwPvv/9Y267Rb9vSY5GdKi5vzVeFpQKJKs/Vrae9y6qSDsCnsEVt3+ps+muw18ImaqMD8gfKJCjOCWNV5NCH2IWM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit dc9fe9b7056a ("mm/vmscan: mitigate spurious kswapd_failures reset
from direct reclaim") made it so that reclaim does not reset kswapd
failures unless the node is balanced. For a workload where the working
set exceeds available memory, this may not happen while the workload is
active. Sporadic reclaim failures can accumulate over time until kswapd
stops, after which system performance will suffer due to needing to fall
back to higher overhead direct reclaim.

Reset the kswapd failure count on successful reclaim in the root
context. However, gate this on !memcg_low_reclaim (since kswapd cannot
breach memory.low) and !proactive (since proactive reclaim can be
performed with different swappiness parameters from global reclaim).
This preserves the earlier patch's goal of preventing memcg driven
direct reclaim from waking up kswapd while still allowing it to wake up
on an unbalanced node when global reclaim is making progress.

Fixes: dc9fe9b7056a ("mm/vmscan: mitigate spurious kswapd_failures reset from direct reclaim")
Cc: <stable@vger.kernel.org>
Signed-off-by: David Stevens <stevensd@google.com>
---
 mm/vmscan.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index b3c2c9203793..23621f8bd14a 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -8144,10 +8144,11 @@ void kswapd_clear_hopeless(pg_data_t *pgdat, enum kswapd_clear_hopeless_reason r
 }
 
 /*
- * Reset kswapd_failures only when the node is balanced. Without this
- * check, successful direct reclaim (e.g., from cgroup memory.high
- * throttling) can keep resetting kswapd_failures even when the node
- * cannot be balanced, causing kswapd to run endlessly.
+ * Reset kswapd_failures only if the node is balanced, if kswapd itself made
+ * progress, or if global direct reclaim made progress without breaching
+ * memory.low. Don't reset it for memory.high driven reclaim and proactive
+ * reclaim, since those can target different memory than global reclaim and
+ * thus make progress even when kswapd is hopeless.
  */
 static void kswapd_try_clear_hopeless(struct pglist_data *pgdat,
 				      struct scan_control *sc)
@@ -8155,7 +8156,8 @@ static void kswapd_try_clear_hopeless(struct pglist_data *pgdat,
 	if (likely(!atomic_read(&pgdat->kswapd_failures)))
 		return;
 
-	if (pgdat_balanced(pgdat, sc->order, sc->reclaim_idx))
+	if ((root_reclaim(sc) && !sc->memcg_low_reclaim && !sc->proactive) ||
+	    pgdat_balanced(pgdat, sc->order, sc->reclaim_idx))
 		kswapd_clear_hopeless(pgdat, current_is_kswapd() ?
 			KSWAPD_CLEAR_HOPELESS_KSWAPD : KSWAPD_CLEAR_HOPELESS_DIRECT);
 }

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


