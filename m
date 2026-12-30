Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97EE1606A335
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 09:59:44 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 378B16B05B1; Wed, 30 Dec 2026 04:59:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 300826B05B2; Wed, 30 Dec 2026 04:59:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1C8BF6B05B3; Wed, 30 Dec 2026 04:59:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D84606B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:59:42 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C54E61C3D25
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:59:41 +0000 (UTC)
X-FDA: 85600202562.18.9D6CC5B
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	by imf05.hostedemail.com (Postfix) with ESMTP id E9111100009
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:59:39 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=none;
	spf=pass (imf05.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.221.50 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798624780;
	b=nJGKCkSVq/VtilzMbNQNBuoJDcfgLrQfL8VM/0sBL8OjGMh8k5WWEXTan0xp1qoTsJCluF
	ctrah0EazX7fEso3kTMaEPfb8h/hJP7KVZjy+ZSC7aPFxzZD5WaokmqLTKQWIJDRDbG1an
	zg7I+X8n80FtI0omqhJ/sjk/M9jpw+c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798624780;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SOjb5XVR+ZvdTZZ5ppTVF6UqPqMnA60NBkw35rPF+sw=;
	b=D+OCfx19n3ZvgEJ7on8OrpM0dhkqFblen3FTebOezGUIb74oBtkIHoIT8ob3lwAlw3o0Lp
	+fJ3+IMfN3KFutX6+YmUtFV1em2YGP6ysWA8KvYECExsHl1+OkXF6Gr6TbaBDQBl89kkTE
	I8x0LUrhvykAIxx83r/rh169R9RJK6k=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=none;
	spf=pass (imf05.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.221.50 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f1579078b9so3595596f8f.1
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 01:59:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624779; x=1799229579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SOjb5XVR+ZvdTZZ5ppTVF6UqPqMnA60NBkw35rPF+sw=;
        b=g7Pcao8GSOODH96de73o7GbKxhZbLHG/BYHGM4YVWkYS+ifqYNtx0EV4Ve1r/ZpVi3
         MyVjVa8yL70RsUgVoivNR82Sx6hULq5JdY05vWj5G7SzqcIAmwd7UfiG06JhTCSIw3nB
         QAz6H93NMmzUezp3nZ1QpbFaEVNWLymmsaw7g1OpSlotm2kKnQbVdIN7IJCSt40tLEAm
         A8yQ78BF663Ek1CrSdGY7f9eL3jJzj9eMLf6H+lVnICX5WWTh5bFP0Rkoqy4CbeKchYr
         azEc6l5VShs3H/zp9fQPJJm35329MUm96txXHKsjDOPXQ/SLiCj9ZlFZ0nMBzxYKGrMo
         y9IQ==
X-Gm-Message-State: AB4q+uG7gRJlXA5UrLoDNXaqsNvJgaQLfg40385AjAJqdDqTc/x5gTWf
	1K7WlTA8CT7fCHdrI/wMxpC6iJgGl+UrcHRROf+DRaFLC0deGuGVW8wCS+Glzg==
X-Gm-Gg: AZFdTZdWHP/3pgz4QohAO9NVbzm6tWzoazjsRpT6hmejonn4bX3o80mwB8u4bJHwgxd
	ldN178fXaWzftUGY5mZt/V9KC+hHCcP5SzJnqlZtxqJpNgBxrHrs06iA0aeCUVhfokmSvqwv3eh
	B/YttQHUChxrEwRKHzx8Ch2DOl1OE2SX/aViIzAqJB2Ng9tPtvaeL8C4Oh4JFFjnyTNT8U9ddcV
	sQNvmQOVA4AuJGleMkZs79aROWszvwDSideEZDnbyXgJkwOAhl3zTBDFr9RS41/AWpHh2JIet5O
	crSoRPQfsDms1Ylt7tNfICarQwaU2bcu6ceSQqDJxVw1bbBzhgjrgYr82JqGo1kjky//WRdudmX
	c47SQMyuHnghU1Umh4V5jcJx77Ba8J1INUNZdBFoze5p7ttQ+AXK8sWVqHp2sqoPZXkfsrCjlP5
	XazIpwCDmYWQWum/tByJTomh4jekyRi2IjpQffGHsi8B296VTqjy5Ll63U5N+5NKnltcvquIaQJ
	4UhAst/J+V1krdWx6fjG5RQ3tZjTj1svxHWrbSMQ/5z7rmOXDNFvSMbcgWOWXvYTz2vbxsSZl7a
	L/BE+dDFzoP6Lenrr8GJpd0T88ub9y2IVUOBVBIxmpn/3E5rcQ+AWNAj7e+X/M2+
X-Received: by 2002:a05:600c:4e08:b0:4bd:8168:edab with SMTP id 5b1f17b1804b1-4bdcf891506mr402291665e9.6.1798624778414;
        Wed, 30 Dec 2026 01:59:38 -0800 (PST)
Received: from tiehlicka (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm502784865e9.4.2026.12.30.01.59.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:59:38 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: <linux-mm@kvack.org>,
	Robert Kolchmeyer <rkolchmeyer@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	regressions@lists.linux.dev,
	LKML <linux-kernel@vger.kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: [PATCH 2/3] memcg: make memcg_wq WQ_MEM_RECLAIM
Date: Wed, 30 Dec 2026 10:59:26 +0100
Message-ID: <20261230095927.237372-2-mhocko@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230095927.237372-1-mhocko@kernel.org>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <20261230095927.237372-1-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: E9111100009
X-Stat-Signature: 659y1oqtgkt6z3tt8p6ji9mq97unsbzp
X-Rspam-User:
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-Rspam: Yes
X-HE-Tag: 1798624779-55409
X-HE-Meta: U2FsdGVkX19OBZ74fLy3WtUgk8FFvG47RcyRawWHdXWgjV+3PvihFrDlpH+/zKa6ebvG5+aVYg1Te9ncNar1Dr0u59BMo8iZArbntNRi54WBFmZOcRXXaNU1OW51kiaFUHk+V/8q99VTXlPF2rDoY74imIoryuPt6ABX/iB8bB7V5/PCt7VZ1QphF6zfgZesnZ0+k3R6Fg/uA700OtJKWtITCMVxiSv4ntgImTH/rqfR0OGv6+AOATQpI1XaW68hHkfKND+Q7tghbG7Ag35TJVv44/AweVpY2JPB1f/GjaGXakKsVJXk7KgKp//9VGnMypXz28k+2YhBKNA7/FUKY7S3igh9A13sLCBML5/+12MSIoYsRjmQrhUK1/5ROIWSWdQk8o5j9SCdGAube92STSbeYIDgbRxUFoAZoSKBOPnBlf1aMH9yP3llRvHyWYJc7m5xasJCtZYe8sLitRczWBPcV1l7QYKVUZOGcDiXtUvMUgmcULpD4LpNJPLfvPYcTxTht8GD4dYWmpjdSoEXaR8R0emf6NFU/MxVn+zvzWRB5+qrwUG/urWvV6DYQM0/fj0XNK3e58DZsLWgba8pbfLBC5Mr1CoZtOMmLy0l+H6dRab8UAAuEhD7l1n0a4WPsSOnedfskIyK/taPYlEbysVsPfpsv50ZtyJo7km6BNr68CFSfsf65rKDUI94DwGXwiwtfVh9MIW5t/0XKQM9EzThSE/rED1EA5PI2yC/WEp1CWbkb9v2u0iBLt+kFOHJTcYNsOPuoUhIue75gKT6fPRUllZEcPstSmb/2aKsqOd1Yl70LmDV2pPtmvA42MF48mAXQfwTMEeHKmuLzE43wMqV3rGgOfTZvOAGhqU+NAjcdogJqaIiF8BXQU7znELNvcBsCdWbczl9H20xeRSaohRisuv/EdqYJLoaxyc2U/YBuRCjbRuacCZntpm/4wqYPYIFj8KT8G7p/0lvQwn
 uvcHUs0f
 eTZ3dikLaG2Ua2Sro1PLESPbc11SqoJdDM6bhnRFyW4HYMHApDg823ThFZBtXnGB50kGWvclNicfRRpTgOcGjudX/Gt+Glm7Zny0Yd7m5ctJ2gpyYl/9Wn/wcR2YitmKOzwIIpUK1dFTK+HKbPACqRty9i4QZgK5vT+baozCM9bjJdmNrELAVQ/Kwcsqv5pTJv029AftwuXZttHyzc7DXP4gIiSPpRIDXohKvkWjphez2MThOU0Qht6O6US3WjJn75OncDxsAZP4/acM9O+eEVjvGVwDsHbqsGma3tF8aOj+2CKAd5dqQBMc8Xk1URaeozztRWhcYWScqsKdsRK+xDXSC6nnMB/XA6W7nEAFz1A+eTXEileuMcejkDufOTF+KalrDbSPHwkTrvvn2ntRBWfqJWmOufS89yByz7D7RAEhVPE9Mm4Ta62oH0A3eauyS1DJeYDIrwwoIxh7KrH9wF01Q9Tzl6VMylQLSSPAX0f8Rc0ejNzhCJntiAdpQerAs8B3a5Tzk08GnJ7unASQHj13Cm0J2lmGy5ac6scYITML9qV8RLi39gHqRW9QYxafjjCouNJmqsqhzSiezMahwwfsO4RizUZdom0Wlpot7ac5QnpjhUo0ucTrbXIcVC2YJt4rFG5vT3acZnc1Dl8NdLhlf5UXDk+TFo1v8iZ9nLj4RlL4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Hocko <mhocko@suse.com>

memcg_wq is used to drain pcp cache charges. This is called also from
the charge path which is a deep callpath of memory allocation and we
are going to wait that draining work so we shouldn't go through a system
wide WQ but rather use WQ_MEM_RECLAIM to avoid any dependencies.

Reported-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/memcontrol.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 7e6406805f3b..9b568475fc9c 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6028,7 +6028,7 @@ int __init mem_cgroup_init(void)
 	cpuhp_setup_state_nocalls(CPUHP_MM_MEMCQ_DEAD, "mm/memctrl:dead", NULL,
 				  memcg_hotplug_cpu_dead);
 
-	memcg_wq = alloc_workqueue("memcg", WQ_PERCPU, 0);
+	memcg_wq = alloc_workqueue("memcg", WQ_PERCPU|WQ_MEM_RECLAIM, 0);
 	WARN_ON(!memcg_wq);
 
 	for_each_possible_cpu(cpu) {
-- 
2.98.0


