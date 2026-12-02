Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5AA99606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:55:34 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 79D206B0659; Wed,  2 Dec 2026 04:55:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 774FA6B065A; Wed,  2 Dec 2026 04:55:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 663896B065B; Wed,  2 Dec 2026 04:55:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 486186B0659
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:55:05 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D99CD12023F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:55:04 +0000 (UTC)
X-FDA: 85498584528.01.165179D
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	by imf23.hostedemail.com (Postfix) with ESMTP id 03364140006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:55:02 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine);
	spf=pass (imf23.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205303;
	b=HIa96TyERzwO7W2Sy+dAHWPZUd+JmNVq9FfhhCA2LqqNVII0WxzPNfIUL+yeak9qx2d9mX
	8PDubfoC/ZDd5crjCvhLxt5h1BA/8TF3UuOvsYJrLlRXo0L72sZnj/FptGY8EntYzU1DmJ
	Dv16HgdJ1eQi4rErVsDIFHlvCTJS+WM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205303;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eIlMLH9shQgSedmW9l/2mS80Zarlcjk8IjNVFBTB3n0=;
	b=noFNXqG3FtQLbOnvHednJNpIuINgPtFdg1L4OF8PJn4epGd9MQAZsIvKu2+zRS+5rxllLF
	Z1UAfNo9j52Cjt5KzV3WCXS19m63sJlFEI3MKf0arlDoaOx81yIQ8adlRZ3u8a/bc/Sc7F
	NoyuKAdmwYsA0PklQZ6bhiMSL2hVcJo=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine);
	spf=pass (imf23.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so115039125e9.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:55:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205302; x=1796810102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eIlMLH9shQgSedmW9l/2mS80Zarlcjk8IjNVFBTB3n0=;
        b=OijO/7RMgvsNx83DNWlmRmkLH68W5kCv0DE4AbULNfazUHr7vBncmA35O09ISwUaCP
         0P3SdE5P+DYlL6wtP+ir429vMuglkaJHmXK52KJFpgByQ2tarCC9+2iI/9jOjUeE57V0
         mi+SnLbzDRn95KExnJ9vPvOPncWTnLZ0mme09t3uRGLS/oHo7v2ROkVeCXn/kP5I+mF3
         lqdgCjdRTZ/GXI72t3TaKS39cQfiYO8bgzUmWqfxyq2Twu7lOC3H2HcE6JER8dDe97EG
         jPp3KTo9zoPE84N4OqqqrWx3d1h7xSouD2YDMrWmckTYdstiu+l4osI4H0X6LiAvDkbW
         2ppA==
X-Forwarded-Encrypted: i=1; AL+hErEqTRxgPAWehNOljU66BUtkO3DxUEoEDrG0AAhIZr1JHsUysE1jtNmcpw5P4YRD2zcfZzDt8W7nCg==@kvack.org
X-Gm-Message-State: APuU4Z/gpgL99bBK0qyo2cPKQHvByFRXlGpPlDM5GhIlORHjIoi5LKAR
	VSlWXJRL2bytN/59qvUXJye7pUYK5IWmIcagWxjmco6cA+cLhpr5oUgn
X-Gm-Gg: AZFdTZfeyqaAr4ACuOmlN4KaKylNGmDVsvZ231DMyEId379qnE6ISHe60J2MHHGWgdM
	KOnwNL6wArF1fgCdn+G3t5sh7bdbTIpDxPiVLiN7KHHeNHC5lwxX4k7SjvKnHe9jZMhbJgW61PK
	C4QU1tzp1fFLE87vGhA8y6knX0daqIHuoVT0vG0E/a4eoUqVvm4ux5tbyeRVV1NoYlmqocdOZaS
	NNcRaTT9NXOzydp00d7AinO/UQ8KIHbiWKQTRmAPlR0YuDJDRbfLwcWzLfePqDLw3hgtPN58aXN
	r5nGwocE9Zgpl44/MTA4xmtSWSWYFj9wSBV9KxDk7K7D0no9VB7Tw5FBXIzINwuoY1HhR/wNRaI
	GSFiPh4tWIgvNONoEivwG06Mv5v8seuF6yzjlt5nBh13z+h29uwtOs8izl2+bjuRvccDB8AUPm/
	H6l+lBWTkeh5GcVTA6dgCvLv3YK08ZGXbTBFNrTqUelT7LVcolVjNncNgp8MhgWtLL3W1eZuXZ9
	bopmupS6RzZqDNByyYgxDaDUthg2pvw3e4vWOXM2Uz2eDzMNOKaFoQGcm4dwiAO7FAkzmQaAszn
	N5c0Hi4sAEhS1xgCwjMOpqVnTiaWhJxCKQZduzLM
X-Received: by 2002:a05:600d:82c5:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bb88822642mr905264965e9.31.1796205301666;
        Wed, 02 Dec 2026 01:55:01 -0800 (PST)
Received: from tiehlicka (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1148433885e9.12.2026.12.02.01.55.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:55:01 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: David Hildenbrand <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	mhocko@suse.com,
	Andrew Morton <akpm@linux-foundation.org>,
	<linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>
Subject: [PATCH 08/10] mm, oom: wait for rcu_call callbacks before retrying reclaim
Date: Wed,  2 Dec 2026 10:54:01 +0100
Message-ID: <20261202095450.296675-9-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202095450.296675-1-mhocko@kernel.org>
References: <20261202095450.296675-1-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 5a116wjqs81be7qtj4u7iaq73fqkbujp
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 03364140006
X-Rspamd-Server: rspam07
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Rspam: Yes
X-HE-Tag: 1796205302-39386
X-HE-Meta: U2FsdGVkX1+QBKZ5LAbdVILxUvK0A7qS71AtSyVwjV+IPsZDbtcPnPpqu15k66XGHsl0l0geDGLWrrxotfe+PTnUdxhpGeXvBAw8qJx7sRuS8XkiSX8ORSn+jIjdSaP+FrXZsPoJOqEkgCPsq6zW+xXUGkFaDaGheDatApTw6xt6m3bvTmvY3cKzvaOCq+0gQ49vJoKmzrz8h1MMrJvKV6wi0i6w9qt0wbsyrJJ5a8u90k4JkdDCQ18WRJuMX+XE+LHvDykYx8K7nWTjkWLlj+xeogVAVo1Ta9yVONGoTu+h9iG+JkREibXupES7IYcEZ6A29YTWk6Qx4euN7U69nbipyp8l/4/qJxi9NUj90rAxpMfC6RaE/UR2DUzlSvnYPWSaDPzTbYJys3xnGNztJ449j5kzL0MEpQgpW4A4eYLjVbnG0DzaSbafvhFVt/RM1T9BjY539M9fljQZXrPhtf/ySwl1Ffk83IpaOO/rYFuEoQ1yoCq9AU1PNNw+4nwBqcEhwmEYDDz4Hon7XMu6591a/b5xA2ppSVeIQbNKhTeQmkgUHE2VvQwtmCe5N92lowRUv+gp8m1gMN4dgpvieoJnFJOGmbNJ5u8oH8gnAAJQavxtmHGHSHU3uQaxzteMyVeahfRaWWUol3S4F8qGbUPDOlFD5gvekBb3fNraoAZ04alprRnT0ddsabYi0Uqcgr1z8cIlSEy5iknAxX12nKSXIyXJQZw8/Bc7O/Hkm2DnF0MXMSPuTqAWHmarYc84nfcD6TMwprnRPuFx4Q5zUtlt2ZZfEDafB1oY3rjz5uEDSZqQWAcFUcJthrd42rqkkG7TaTYObGAOaepGyrfQguBaZmxetddOrDvJDOO1K7oSpmmkJVEQCZs9dGnY6+JsQPShk1hwEigzkVV2QTnR2J8vcmavLDbVbRuWhfk051eh+mOXzUwW7u0c/d6unnX6UVCBp6fCLiRHvJVSUcN
 iVzpKFil
 kWBxLqYVe8Dnw7Q8WdBmMR0ywjTof7mgcuU49bv7OR5SmFuuU+Tn3OMvKz6sbbm7Au/nLdShN9/HMA7P4Kah09TkCalykdWA0clMxWlJnfU4635RH4a+ahwoHzO4i3jUPzO61WI6iwxSANCEu3jUoR4CmcLv/hjz0NvdwPPaxMrlmLudyknzHBmDaWmghItWaZk3igWzYF+55//katVUDNKP6RYVINpLW28TTBCMvw/rrIpoPPbbPaD3PzfvSI7eBst9G2dOWHHH4VoF7i3P2Zd6h32QrGAlXWWZDeGpX7RzA2cHo091vqV7jJI1erqV1+yKI27KTNonSNXnrYPkDz0p0KQoxCdK3bpoCJ8sddhyJtZ/FWwUZzzDNuLWTD97zq26GLTmsqyHvAzS6vPBugPtSR8U+btH48jQ6+xjI+JXPPexv2G25JKyfxEuPMIZlpuKYd0MndEiMod3bwqT4pvgTFG+t4rUAGfwd9J5G/NYjDeWPyHLhTSuhj/fcJb/vGk6uHBQING0VReb1q9rCUkKVNhSYy7RyGj0gIaY/P2jDYd+EF6FSpI315Gumw7zqgrmWPqsSikJFgA4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Hocko <mhocko@suse.com>

Memory reclaim can miss quite a lot of pages freed through call_rcu
because it itself doen't trigger RCU grace period. cond_resched() is not
sufficient for that. Call rcu_barrier to wait for those callbacks to
execute before retrying the reclaim loop again.

Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/page_alloc.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 6624293e4d78..399a7682b2c9 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -4701,6 +4701,9 @@ should_reclaim_retry(gfp_t gfp_mask, unsigned order,
 		schedule_timeout_uninterruptible(1);
 	else
 		cond_resched();
+
+	/* Wait for any potential call_rcu memory freers */
+	rcu_barrier();
 out:
 	/* Before OOM, exhaust highatomic_reserve */
 	if (!ret)
-- 
2.56.1


