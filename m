Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4A9F606A6AC
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hl9Xy5O0
Received: by kanga.kvack.org (Postfix)
	id 1D2936B05B0; Tue,  8 Dec 2026 15:24:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 10E226B05B1; Tue,  8 Dec 2026 15:24:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F182E6B05B2; Tue,  8 Dec 2026 15:24:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A64E06B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:24:45 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 76271A74E9
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:43 +0000 (UTC)
X-FDA: 85521944046.22.E78B5CC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 48A491C000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:41 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hl9Xy5O0;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf20.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796761481;
	b=wKxbgkSZqTiXureRkSfPCqNzATgT6SVDjLYHZvIdEaNMOwkyULJgHnsoaVRY6a24occOB2
	KIv1PrXL5deBBmz7FarK67JvGPB0QVEONnOEZQENbetV5EymczPe0Qioi2kye8LNuK0EeM
	/F3aUoL3dYSAr8OSkgTk95K7G4p0xig=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796761481;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sNrzk4+X72yomG7kECRfB+WxCsMNWTZU21m2Cxcbnqc=;
	b=rW6PS4Zl2lMYqPr6xCz/bvfQ/Difi0FHtNMVKe4Bghokqu+Vk8n6z5qPWCIEeb5JyAPS+Q
	IU2Z/FvNYJBnSFxzmJz2Ui6bozGrD0R0vsqT0R5XG9r4FZfvd6Uhtsxt7gd6K7OJ4OFMzr
	nRuu+L8kM32x+9PEbC8CJViRPlMnyys=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hl9Xy5O0;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf20.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AB868625C0;
	Tue,  8 Dec 2026 20:24:40 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761480;
	b=niNCFf+ik78G0e9RPW0U2NAXgelDHE5NzjkgVTovdDrADeSF3m8Yof5huirfxB/Q63Fm
	 TJaWXYdf1sol0/vwy7hIucsOOTp7gJsO5uqTRaQU44eJ30489JPV++JB275HbQmdLL+K8
	 t3tImYgrQnocmw4++nHJ+JzfSuuTkXtkA5fj+JnSM9UeqbnlulBFlcKOESKRxLZkNy9G/
	 wAiqmLuxnso1tDDz5RfZggEfstoWS/9egVi6XoUf/cVRUovrJurbHybA6zQ4EOBcajEU5
	 TsxDemQuNTCzZqJ4GZiZXY7XkoAj2cGlakT9mLCuVyBRWiZqDFsLYw77z49PovxvfiQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761480;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sNrzk4+X72yomG7kECRfB+WxCsMNWTZU21m2Cxcbnqc=;
	b=uhZHPiFUQg4soadhmE+6Wa0WrwuOddQOu+qXbyfwKXNUNq5l9QtEv79l+iz0ie3e0Q34
	 sQW6I5BZmXvqnmx0hYC3b9Xe65n70tGVNiRAah/9lSxQHO8xJfQ2VV+l7LmnGUs4H/jbW
	 0qK73t1p7tXhlJqU6oOWfePwRBKVAQg2r8spC5E9/0ONahTqx+gzqsgE/K2rEK8nt5cK1
	 Zz1lYpPiEykfYGCx1r3lYDdR3iohKnjIMOMEUuj5WLEO/VV4LxaWaXRHBG2NZNZKDnwOD
	 pFx7uLJ5G2S6olOsIcmb7+8t/N/K4+nhJVK2kWxjmnG4h8Kp7O1Z2PxhJzbkCmXghRw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0B9BD1F00A10;
	Tue,  8 Dec 2026 20:24:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761480;
	bh=sNrzk4+X72yomG7kECRfB+WxCsMNWTZU21m2Cxcbnqc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Hl9Xy5O0rUw8HuIQm+2NkOnvbtE/FqMXRgPOVTLMQ8HyFoHH3q+Sc9Tn1ibelGJ7L
	 bl9yhGED1E8Gq+qR2LHTiP2+EGrQUxrkqLoP8Mtkl84jm7KcHpahv0oXo8ervpQ9K0
	 bA9h98f+BaFq9tlnCl95ig18S6mY4Dbo/dbsKCeqJUlRG33H8Q6dSPhDZnk8L0wmN5
	 gk9eUHkN05Ja4v3l6LeW5xZREQsCjh+Mgp6l1GcrufbeLGdfHTBacS8UK6DrmCvOl9
	 cD3FAyoA5bd3F63LqrwGPy8Ap3/Z0NxVZApuuXRAeZe26fDJlKY+2WMQQkVZJWRNT4
	 uewXmvAzqIh6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8ADEB51550;
	Tue,  8 Dec 2026 20:24:38 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:32 +0800
Subject: [PATCH v9 02/19] mm/memcontrol: avoid potential counter leak when
 reparenting local stats
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-mglru-fg-v9-2-9a20fce0c70d@tencent.com>
References: <20261209-mglru-fg-v9-0-9a20fce0c70d@tencent.com>
In-Reply-To: <20261209-mglru-fg-v9-0-9a20fce0c70d@tencent.com>
To: linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
 Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
 Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
 SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
 Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
 Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
 Kairui Song <ryncsn@gmail.com>, Xiang Liu <liuxiang.277@bytedance.com>, 
 Ehab Ababneh <ehab.ababneh@intel.com>, 
 Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 Aveline Noir <jm5905938@gmail.com>, linux-kernel@vger.kernel.org, 
 cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=3588;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=30OiqWlfcVeAp+Oin/rm1ktiYI9VpCMteIsJBA/cLUE=;
 b=1WbKhUEgpukT5ZFHmcv29OuqWcPXbBPHdCYuf3D4VT3UMM0hLYeDfxaRzaXA0sUjbZHORJNnW
 FKvNN1gJbOKADDYDo6hQHGOwqhhQRonZUUfahVBlYUIcRApe+FA7CCh
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 48A491C000F
X-Rspam-User:
X-Stat-Signature: k4atd8dh1jdqa3gnw7bkzrhu9eejtxms
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796761481-647086
X-HE-Meta: U2FsdGVkX19MCNcVUnJtZn2nXwZAS9ku4kZnY7gKhKYiHE15GT/9E7CHnHsRb3xCE8VwPKRTJhqMAUOLOumkYPGrJAlTaocRlzWb49+JXw33P+1rfRQTsPRmg+FP2BJ86V9qSS9dZ5H7TswEtCIGPJFf35KSIWZvAiZqC9kdDyW4ZvkJTjnHbbE/ZQ0FPkJA9DnKBDG3vLUD6NWSBLO8TvuiHtsd5ciKHOlDnCHuJemhvmYVvFE7EQg7RCdp78YEm9a0hbT+kHQqqaPanltq26mlWTTx9jixmJbrre6xWTOlWuMUc+JZWNB5LX8zdrrBUKhwmld1CVA+BYKktmosjlDfUfdn/PUc4uK9V4C9SW1ssfoJPvRFqI3Ajo/3e04yMy50g4Pim4wuDQdaO7UmWlNCg3ZTJ3v47UiU0zCwX5sAo6ArFdHsPUkU2j9bLyDMuKaDwffiPqwn1FlLVFvcu47odHR83jJrzIh2RiH8oDE045CDTkUOX5QZg5QfZ8LYfmRAFentCfgTI82rwyWGTzr2x4nVAXxzYJxk7ABacOczAOreUBIgCLjBSQOyaETbjk4XZVX1/pjR6bpdXbbSollbPfoQoHzQrD1hQx0OJFu2sq/vSesq6HNGEDVqWYsLWfTkvHLO4xLet2glaAJl6DiB16gyov9LFlCLKCP/o+YPV373DwLD6ksgYzpf0EraFgrBdCFnCJsA7vgV50G7JpoJa58zuuTwC7w1DglA8y3q1ok74Vgs33M2UDFvoWdTmGLZJXteLGYfghEJ1GLvz/VfNbQagCe/g9YvhvislYwZE71OYmGYu9mvAtzmmQZPdz7hP36LFE5fw2DJ3TWAvBe226wpwwJ2rtqT5p09nXY2r4/yKAQH7H/2aP0zK4W3/EmsiNtIbGHuJblkQzsN1YfGdyUOVo9z+/2NN0KbOmU4+iYiLEfJTa72HpNLO3jI5O6BDpYaTLBW7Y5XM/l
 rQrwtyTg
 d1zoQkuUE6i8HpSPa0gjfTLT6RqjqLchZAL7ZLORrEpeDtW5tLX8y/9S4QX/7Z+uXn72HeCFbWgzZeJXSsXh8Uy8ZxmY2TZgzj+QGi+aei1jKa3SxVHeGZPnqtI5UJKMRY62XVx1onkq+TzU/BOqtuYJCtBSpUOwEd1+/RGlugM9IA1X1MbHcq6rT2q6UPTe19DDSbhtDhrsiWHPZqUmXwmucpdZHU/0Wr4xcJUVI0fBzH5UXva7qJUX6wDG/2fE2X2SMPz2WzQ2I+387lU61GmZMsuZQ26V8lv5VFqMTOplnm11cScXtQju0VMt/PI+XG72WuOw7fDKWFm5QueuTd2PFe0EmdAcTdp5YhfErRUTn2dseIwgtuRoyAr/LDEEwuCfQu4w1Ah+DnioO8zawZZXx07W5deklbyF6HjI3uyfCLeeSW0LKA+1sPYfKcGZnhIjXCDkBNW/8kGbn8rY2SCFs7qowgjHa7r+/DYsVYfbTQfIgt/siOOY11aQvdil6Iq5MIEwEAOq3jBMJuiM4rtPLeH9BitWiBffRp8yDjP6tMqhoaOSxDw8xfiO9AQMw+ljhI2gOH7lljgPHUMrteqSnq4pdA4d34ZuHIrPi9jHEK3mRQn/Ih5UQnZsbh1yTP4XjfXVqRZgizwa73ntBZTFOSKtNZR/sVXCyQREH+A4dKBpEnTaBwdGA7Vi2IIY08hT8uVJtyMAEkeogLFyg8yJDYSOZA75DbeLGxY/2N72VSo5wXRdGdPrj/KzdOmo29fUHqsxREA2hHfu9o0pjW3ZGeg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

lruvec_page_state_local() clamps negative values to zero on SMP.  That
is right for readers reporting page counts, but can be wrong for
reparenting once MGLRU updates the counters without the lruvec lock.

Reparenting runs after the forced stats flush, so a negative is a real
balance that has to move to the parent, not be discarded. We will
introduce lockless MGLRU promotion which may cause following problem:

 1. A refs CAS on a folio on the child's lruvec moves it from
    inactive to active, and its active/inactive counter update follows
    as a separate step.

 2. A concurrent isolation of the folio reads the folio as active,
    debits the child's NR_ACTIVE_* by delta before CSS_DYING is visible
    to it.

 3. The child is killed, and the two __update_lru_size() calls from
    step 1 land on the parent: NR_INACTIVE_* -delta, then NR_ACTIVE_*
    +delta.

The child is left with NR_ACTIVE_* -delta while the parent holds the
matching +delta, and reparenting the child's raw value is what cancels
the parent's credit.  However, if the child happens to hold few enough
folios for that counter to be negative, lruvec_page_state_local() clamps
the child's negative to zero, which drops the debit instead, so the
parent keeps NR_ACTIVE_* overcounted by delta, and its active + inactive
total overcounted as well, permanently: the child's local counters are
gone once reparenting is done.

So use a raw signed helper and reparent with that.  Ordinary readers
still keep the clamp.

Reported-by: Kunwu Chan <kunwu.chan@gmail.com>
Closes: https://lore.kernel.org/linux-mm/CAN_Opa-+nb0vxQ+HsENCG2fEEMZoxG9Sy_DBC4CLkWjNLzDWKw@mail.gmail.com/
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Reviewed-by: Barry Song <baohua@kernel.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/memcontrol.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 18582b3c674e..1c2ef5af1599 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -572,11 +572,10 @@ unsigned long lruvec_page_state_monotonic(const struct lruvec *lruvec,
 	return (unsigned long)READ_ONCE(pn->lruvec_stats->state[i]);
 }
 
-unsigned long lruvec_page_state_local(const struct lruvec *lruvec,
+static long __lruvec_page_state_local(const struct lruvec *lruvec,
 				      enum node_stat_item idx)
 {
 	const struct mem_cgroup_per_node *pn;
-	long x;
 	int i;
 
 	if (mem_cgroup_disabled())
@@ -587,7 +586,14 @@ unsigned long lruvec_page_state_local(const struct lruvec *lruvec,
 		return 0;
 
 	pn = container_of_const(lruvec, struct mem_cgroup_per_node, lruvec);
-	x = READ_ONCE(pn->lruvec_stats->state_local[i]);
+	return READ_ONCE(pn->lruvec_stats->state_local[i]);
+}
+
+unsigned long lruvec_page_state_local(const struct lruvec *lruvec,
+				      enum node_stat_item idx)
+{
+	long x = __lruvec_page_state_local(lruvec, idx);
+
 #ifdef CONFIG_SMP
 	if (x < 0)
 		x = 0;
@@ -605,7 +611,8 @@ void reparent_memcg_lruvec_state_local(struct mem_cgroup *memcg,
 
 	for_each_node(nid) {
 		struct lruvec *lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
-		unsigned long value = lruvec_page_state_local(lruvec, idx);
+		/* Reparent the raw value: the clamp drops the child's debit. */
+		long value = __lruvec_page_state_local(lruvec, idx);
 
 		__mod_memcg_lruvec_state(memcg, nid, idx, -value);
 		__mod_memcg_lruvec_state(parent, nid, idx, value);

-- 
2.56.1



