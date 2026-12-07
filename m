Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99839606A6AA
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gbd2RQ+z
Received: by kanga.kvack.org (Postfix)
	id DB5396B05B4; Mon,  7 Dec 2026 09:19:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D8CBB6B05B5; Mon,  7 Dec 2026 09:19:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C7C036B05B7; Mon,  7 Dec 2026 09:19:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8864F6B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:19:49 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A80D1120984
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:19:48 +0000 (UTC)
X-FDA: 85517395656.30.09D817D
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	by imf14.hostedemail.com (Postfix) with ESMTP id D5B6C100017
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:19:46 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Gbd2RQ+z;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.47 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796653186;
	b=anz0l/thWrOj0rThNn9+ZHNoFEJihQ71HigzT4tLwlRBB/qfBSQNCY/Y2YUIHzE/C406V4
	yzf7pnNRGpbBzrJt5eRcsyRnJrQYc9gYYwu+6jrHhmwoTgnFD3W0OjeegvmOo5EBuzg77s
	2nf0B85+RUkd0OW31kllnYy8jYDEN8k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796653186;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oNcsiwe65f3+YsyCCGP0+6qnV7owMpHT/nGOqEhnM58=;
	b=qOXLpFLJgcqUFYa9Y4jbA6XudcoiDp+q4FFby9eWGeFeJTPLSVTXXcOliIYnoNNJW16PNx
	ykJXH5oIo7bd4NEeVvXRbB367AFL6hDSbng2B0Ph4NRqvoOqXSNMtx6SbTtkPx6SsM73mf
	qAAYaMBi9Eh/LnGu7No/xm+9Tal0BUI=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Gbd2RQ+z;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.47 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-716c0217635so3437711eaf.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 06:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653186; x=1797257986; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oNcsiwe65f3+YsyCCGP0+6qnV7owMpHT/nGOqEhnM58=;
        b=Gbd2RQ+zu8Jrc6uoPBi7LZVOhMhNVT+TYzw4InAnf4E2mBDRRiW2HH8Pir3u/DTcdj
         Dry/w6SNdZiSxBj0d9eN75kXmbUzneFL37dzFIzHhcHXKVqf0PY/c+niWOUguj7vNNXo
         wq9V8CvwuN5s5bEPiu17uuEeiM5Lr4A8rWy4KuL4gbTq/nIiZo1l7ah82U6EO6ULWwil
         SxV/SUr4kJYSw8YPHxltG1mdj0mcmAZvco5fq/Qcn//7KEWtsuuHQt8ImJS9IlEA7IUE
         ZyRiJq9kVIIu2fM2Vk8a/4ctKb53t6Jqq3qs0fQOYchP7f2lcm2Pjjjrq15IeuI9fXM7
         9MHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653186; x=1797257986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oNcsiwe65f3+YsyCCGP0+6qnV7owMpHT/nGOqEhnM58=;
        b=VzhWBTDVRZN3g9O9+DrVO7++ZiqukPBpD7IFpsveDrXCn2bmQpWiK/T/8QVIOQFgAP
         GuQq+yGCJaHGiIw38TrsO704SbcZ2WA8C6lUjBkZ7CpT+DEZ+WJoJPrRHSVkwsVT6LGk
         bb2qiMBp8laPHBraSlKQkJiuAN44qg0tMgLssf4EZdoNfPNq12X1cya9wG8L5meu9YFh
         1Axwnn+lVnxF/VtqAvANjKAlm1y0mzA41Tdia+i/kFP+Lh8xqesn0vl1QlNIefYbWil3
         8Jv3tezvFtKvk/cIzwDCS28lWNvUrSLZEUkJMn9HJcOCxAQn8FpdcvGsONHqV9N722+a
         FAQg==
X-Forwarded-Encrypted: i=1; AL+hErE17xeGApJJ94Wv4yyZCJzHlbwUbbF+uE2g0RKLZYJypCWc7QwNIRlfwDULIKX/6y21+UuayBr5rA==@kvack.org
X-Gm-Message-State: APuU4Z+0tMfxqMEg9sePaZhRgHPyWrWoC9HMjO5R0OWOk2cDP0yN0tbB
	3dHQK7hz1YC6NWf/p297SyLadaLBSv3e/aSzgr6GuZBkEoShmnijMGKg
X-Gm-Gg: AZFdTZeRgClK2lzOvARINMf2Sev2epzNqS1kbha7pSZHYxhHAABVuuvPvXUb4b3AGH9
	eacxg4zikYd33rRTh5+1n9sAeTYniYZS+0JhlBcPTq8LpCppeyv3jxzpb/PCGR3D5K6Y/6VKK/x
	FZhIobcEJNp4rEhkuCSmF2x+jXyOmXZSwYd0nn6xItuje3a2oLgPzu9RLJ3Cyz1IiMqvhP5Gdwf
	YIT5TyfKAvK8UfJVTOyW4ES+NhYSV667EosXgOL/I8SE1BUuvHvF4N1spsDKTeQ5RWS78iHCE/A
	m7qxpG1pgN3D+wLrF2352o2o8dmsdexR66gtyLrhHfTjBgknF7UY9HbWUv66kuHmcb3fk5if+dW
	IJL+RTjLuIaiXa+BzUKwNKUO4oaqrwssJW+CwxHi4vBIDE4VAIQMZEzNeIooN4fL/ZKJnbx8kV5
	5m+Y5cFuuwZNyguBQHGNGF1DIRwITs8AJnF3pSHHegfMswuXhcvD8uFVKan6Q1qJRHHrCOscdCv
	TtSdv1+WwsTw8/OX0JABKjg0ZCmpxI6yySvHVQKGrWmKyB4MkDc2NJMp+WlLlsOyO5ta0swkJ/p
	MZ5rGe8M09g+VT3DWN4f0BPfx6zeIkwoH2YAcX0J7drg7QqYNPMkijtq6HRV3Uz0MHL1fG+Z7Kv
	Gf2UTnw==
X-Received: by 2002:a05:6820:16a0:b0:6d3:abd1:9b87 with SMTP id 006d021491bc7-71bdf6ffe12mr9276879eaf.45.1796653185783;
        Mon, 07 Dec 2026 06:19:45 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:72::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8350fc2sm10602515a34.24.2026.12.07.06.19.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:19:45 -0800 (PST)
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
Subject: [PATCH v9 RESEND 1/7] mm/memcontrol: flatten try_charge_memcg control flow
Date: Mon,  7 Dec 2026 06:19:34 -0800
Message-ID: <20261207141943.3506310-2-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: i4kaqcmojqccs87aixt6349uhg9tf1jw
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: D5B6C100017
X-Rspamd-Server: rspam07
X-HE-Tag: 1796653186-404155
X-HE-Meta: U2FsdGVkX19fKS7+lfulP53Tlp+n3grYXbAur2RPi7O1QMTNY6bgvXmXRXiyMfCEZU1eJo9d5aRjiGsSmSEt3RvUL98DXV2tvb5r445Mjwzi1bTrwkPG6llsm3CZC0qVCZyQ8bqk+LtWRkHWfDUXwIGdnjO+aDFe9UTZlna0Qw8mjAp36e0hWVouS+pEzTFPE1asju4V9kLkMI32E0NsXA2X+vugBqcYy/6TbYM26bI9ES8k4sd/DfyvVWsTU9BfWH3iw7UZ+aciFErts2yt0Pgvis+wL7X6JImm/Bgfr58CuT6cQ/hjyy1TzA+7CWQsyLIwb7ZsqlF+acQyJfJ5KdpoHVANVruvsI8gOaz4pfr3/fCZmjsjV5RsbvWEfS/UXSYia5cF/Z/L2g9T7TiRFrHSPr/+Mz5VSHsI9f2zdf0HrvsDcJmyyT4HFshqmedHuCQjIQcizyfN54CezFDMekurpkiGEPLvRySMOd4jId+58xqy/NfJDYrHN2V+O5D6b7qhbmGIPvEnTBQOrP5HpzgLWgq2CmqTpEswSX9jlwM4Co85Cx+bIRgRKjQs66Psnt20eTk/2GIM2iuXdWO3PLfLjh5mWl42stoAsDHWmUEQ+rUBmGilou1We4tyexTUoR2fJIVVET+O+Nz8mx2w5br5C+ylSI+nBFiaq8NhPmY1OjyOaZb6GImztZInFmeBClMlrFCiCCFofh3BlTSrd4AuGaquBCoHib7oVA9ct3jKaY+rZ1asEHPYlIDvh2eFUFyzLVQWpmNarKPDFdVKElzVk9C74eVpnljXyEhpD5tKwQXQ/fLl5ET9QbWZHNfo0VNptpuQf04CA+5ERn9Bv8Q30W3P0uFDDmAD4DOA2+4TVgS3s2wYotXZxCIc0UKUHiC8mBSWVrqWOsQWz8QUXb++5kfg8pq/KuZcObMdx8AHQTvRILFCiPu2XaDw071OkMuh6JtpEmvdoTKmwG6
 9g1kQ5DG
 CAOAa58io3s4Z2/SVWJkCWFWb9kt/ymga21YlNbfZ9TvBDc8RKlgST9Fol2o/nMKn6fqiQV2uCgQ9Y755Nzj6n87YWpc2rsRocUlS5YkvyNGTilj+aNpZx+8lP7RiThn2TvMicOCzukKHWpwkQivAJ+TR5t18ZJ0GVWVIAewc89T2nVFMaV2P0PWW9Hns3ZJbe8zqg3KoumZMk+u4mD2MlhEcpGD7Q2g3XvffAcax3gBStBjR2wm2n7yI68naWp1yfM2ycw3bPEpchzoP1NORghd3W8pIA5cKv6Lg/XHyNCkPj0LQVUtq+xcffiY2i0F2iEBFnSXhPnuccbLv+hlWTcc5XwRojY7ZIPVoLblGaDMS5usCO96OLdse213SiRtbGrVDrPARsxoAr15oFdM/8TrT2PMYCvlqX3aqQ6XJez2U0o+ZM2/o35zSOAMpgYTxUtCzDnVl/ArvmS+nEMIg9fHCGwBMi768KWl7Dd/z9pBDaoK7QTGJ3ViqxGYi9BZ5gbFegVkpk8SbNTw0kxMm9zxldPMjlORxHJXEceGLMjqNOOGhbuVmn9lqBl3KAsSFGRNVxwNizzBr4IfTE/eeweTuYc399C4qvI3qhXAJYmFdpeAgIQGklLfiLDW76AojLG8OH0qFOawAn80sGsuPCa84b75BENbqwhJ49V/YG2LPw/Y5O/iwdOaSikq3jrsr3/y1HbRZ5ZGYmEgG8cH27zwSkOgr6hh1z/Kg9pbrjnZzQc+OvMho27rN9AU4l63K6zSvM0HxX9RGnt8yPmoMHG1NG9sm287VNDb3Gfyj5yVyzzBK+Bp+o9GmRI7cNysFroqy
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
index 3d040fea074ac..47747e3c96610 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2859,18 +2859,21 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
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


