Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31367606A6A2
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 14:55:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=eeE9WMrb
Received: by kanga.kvack.org (Postfix)
	id DB42A6B05B2; Fri, 11 Dec 2026 09:55:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D3E3A6B05B3; Fri, 11 Dec 2026 09:55:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C04D76B05B4; Fri, 11 Dec 2026 09:55:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3445D6B05B2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:55:55 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A9B4D809CE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:55:54 +0000 (UTC)
X-FDA: 85532001828.27.D567689
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	by imf05.hostedemail.com (Postfix) with ESMTP id C5700100007
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:55:52 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=virtuozzo.com header.s=relay header.b=eeE9WMrb;
	dmarc=pass (policy=quarantine) header.from=virtuozzo.com;
	spf=pass (imf05.hostedemail.com: domain of khorenko@virtuozzo.com designates 130.117.225.111 as permitted sender) smtp.mailfrom=khorenko@virtuozzo.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797000953;
	b=nCkEAxUqPx2/BBjSqnLC6bQTX0J+PzhPo/7LZvzhQwBcnz5EZ4bWJEl/Cu3vblFPTEVTVW
	BdlGTDYVmEYwJOhiacT4FZqWm6Z/x2NKnwdCH1jUr2JuwkFXSIoqdckzoozn3VNHNHcrMx
	mMsXGjeje4PzFlFscr+4oKBx+kw1fuY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797000953;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8JosRlRBK+K3QnVPPESGcQBlMBt0HOXSkhtnPjmjGYc=;
	b=dmLHVai+SglbMYhTqflE8Av4ibwoMjh2XDJFIbz43qPbD34DacYl7Es06cVFd94g4IMw6I
	BHIONUkgzmF2hSb0EeYEk3P7XRUrpyKE1tvAqQy90XhZVAENTStQ0ny9vD6a3i+VCeJwNL
	gbrLVUHueiz8u61VDORaPB94tzbxiWs=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=virtuozzo.com header.s=relay header.b=eeE9WMrb;
	dmarc=pass (policy=quarantine) header.from=virtuozzo.com;
	spf=pass (imf05.hostedemail.com: domain of khorenko@virtuozzo.com designates 130.117.225.111 as permitted sender) smtp.mailfrom=khorenko@virtuozzo.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=Message-Id:Content-Type:MIME-Version:Subject:Date
	:From; bh=8JosRlRBK+K3QnVPPESGcQBlMBt0HOXSkhtnPjmjGYc=; b=eeE9WMrbGxcoyKG36j8
	EMPOGOD9tOzZ1aAy29cvWKij+6A8k0QMdioXVoefBOqUE/DeSzG6KSvNRYJD3uPxH7JuJY1Izrj9k
	FAeQgeH4Oqb94nV+oKKiEDhYAurdAI6RFJzDNw4kwdqn3oppc1VcTKxggoXYg4CHqWaotI8cm7o2l
	CP7SipcbzqXEV+XgjBzsRTZEDTKKzBC2BzAEH+5oeBFnCu9DmtAn9e+rfseyegJk1mHxxhFgPok9A
	WVsCxfSgQ/8212C36X6zM2TBVE1enhBojQkYiXMaZkLZtg66ylQjQpDLR9ddXFquyGIu1eoEX8oR9
	CvRBT2okazu3YZw==;
Received: from ch-demo-asa.virtuozzo.com ([130.117.225.8] helo=f0.sw.ru)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <khorenko@virtuozzo.com>)
	id 1xc21Z-00Guy7-2L;
	Fri, 11 Dec 2026 15:55:37 +0100
From: Konstantin Khorenko <khorenko@virtuozzo.com>
Date: Fri, 11 Dec 2026 15:55:37 +0100
Subject: [PATCH v3 3/4] mm/shrinker: move struct shrinker_info_unit into
 mm/shrinker.c
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-3-3681ba9901b2@virtuozzo.com>
References: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
In-Reply-To: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Dave Chinner <david@fromorbit.com>, Qi Zheng <qi.zheng@linux.dev>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
 Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Harry Yoo <harry@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 cgroups@vger.kernel.org, Konstantin Khorenko <khorenko@virtuozzo.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1859;
 i=khorenko@virtuozzo.com; h=from:subject:message-id;
 bh=0A79JvxRrYUW7lhKgXkhcko/u+jpnLFQh8QrsXyqQ6I=;
 b=owEBbQKS/ZANAwAKAVGWCkf5YVwqAcsmYgBrHA7quZV1kaFqLDmv2w0yD/LlmPaBB+9QMgSZY
 6GUbcWfq06JAjMEAAEKAB0WIQRWD23IPcXT0GO9CCxRlgpH+WFcKgUCaxwO6gAKCRBRlgpH+WFc
 Kq0ZEACMSWySjb3Y+uqgTVqNxgqykNys1s7qxUMEYvLlOmcKhhPRPtcOe5JDRL6M94pNgsJzKEC
 Y1/leSY5MMFR8RsXVvCprxF8NjbfPGAKTy1mmThnA9NB4ZtYsVduVaw3ovf0ywmzb6Y64maASxa
 iAyJ7IyVvstDO8DjXrbSPZYZSOJmfwUCkrpuVLzqqqdAJjHlNTbgwE36ZCE2Z8Dq5jjUjdGDVAU
 sJJQxGmMWCxKBK9JUlWTuZyXqKGBcJp3Uvqalvqz1y+93VbpI9JKcWtwWOVbnP/62d1TOdUas/Q
 wG3V6U5IuRV+y785hBXeIe+Ggv9b62tSBtdofCpb1BpOcLeElu5hOG//+kLetyS32lVHd5RZ+6R
 Gt43WSy1WybojQU8AMZuFr0VEQl3Q+dZp0xVn2OdDLxRBIdM780cZq3V0fY11SbC9uOJRkjvOQN
 ZsbmE8E+wTK3FnYDz34GeCCnNfS0DUmJPUi/Gu/xRojfQ9zsPv2YpNNUpWdLLSzNIZMEdtKl3wC
 M1+m+tOXWjxgvnsjq0Jp1LS9l7voQBtPBuQkUBgBSfWXjiCyHQu4iuNfc0C6MXYHEbDz0yP9pSY
 Y/2TsTFg6Vm0ZTqz0UvFPQk6Pm2UCuuGHPrLYnGsxfhNcgDQ7xkJzUVpFDwr6wRWsVul4qElmMc
 cuTKdWlqgVc2pag==
X-Developer-Key: i=khorenko@virtuozzo.com; a=openpgp;
 fpr=560F6DC83DC5D3D063BD082C51960A47F9615C2A
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: C5700100007
X-Stat-Signature: bg9owqnisf9bzftsyf5ndsxq3cp4sfgt
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797000952-627857
X-HE-Meta: U2FsdGVkX19f9dmIPARW9crlvIS30YWSu+xVaT19Sh4Mk9sTzebhxPqhipt5DoQ07s/1keLllTFYCgGUO5/OOnLV1NjoNM/5BwU2MB7yT0us1XqFhovAmQ25xIR7JqkccLkEbnY6VvrId3ngECx5VO/FFExU7roXzvAROGaCAR6uGXQ+ZpvAUa+kdbyWMV4BZKK3u2WcUuJsPMD79Tzf/efmO7PMU56nFquCKb2Oa01koWBpqK2dd3PhDNyfxeu7bVoxatm6Ypp8M5ZuhuQO6nBgtqvsLYHqcxeT+ANWPppnriSuxIYHntnbRvrOJik4gWHSZ8cOVLPvtXPcOBQA5VIlhPGBnoShkta03sIEyKUyYOByT59uQdB2bnSXZ0E6gkXPbM/opcoDt4/nuT5Vkrn2izvSALrOttWBOgg5RkLvjC+3Aqn6OTVrWETrchtUTXQ+8IogiSOm03vOk8AL9jdNxjW7UgArpqO3iKYRoj0yVureaKM47yK+oyKTCDsJfOsHsh42Fpin3Cy3RaEK5eAKADPOfWb0oDTpMVKEgog/H0YZha6rmPhg/nJhSbQy2aMuXmi4ob8ekeOxGrAY9PXbfeUmJgADUNVviUM6np3ZcHPV4aSyew49LMRhZibIzUcKlytr6FnKdNq+v1ZFhlGRLUyvx5Igd35HW/q2QZrMo8lu2ZyL2y5Lgr9WNfWMrW3I5txnXEIRw7ayXcgERRiyXmTX5axzAlSzi9Y8/0pRrXHA6KG4FccM+XehaliY61nDRlBXIlMNA0h0dusVQAPOtU93iAc8DJccOiIQtmCiYMybl6zZq/aAnVFO9zPtaAIlm9b/WgkViN1gG2xq41iWirpeMZIlK7sm1UkwXSJkgg2PMBZNUJFluGiUJ71UrJooHjALKzJ7S0iwd1gSoX4fA6QOExn3AUYVeC62zmqjweMqrdXLXVnaHWYmnjAB2pnF2Y4bnpX8R50AFOy
 aWNrbENG
 FtG6VFOvoC/qYzhJq3sWM2kzHF6llOTetjDymQ4bTlY90RnyymeEVyQn2J9fChXn2gtCYYhsvvZfsUri2dYHN2pog4clEaRdfffDMBgV5//JIBL24riCEXIbq4IOw8sf02A6cKDZyzPUZIb/jvQIYN1g71CMro2QNhooLNzsdFp9YZRwE53Gnmc5kvHtTUcWn/QzNXsPRsAOLseIIGRH0bCWrNPP2THExnn+7t+6+XweM+SG4rNFUZjJ2tz02d81t2zptuJs23Oo456v1grcAPxfE6cbOx0nZafg+J7Se2qNiec7f9M1EWOVoRi6ZMRhTr7TwaZa4vHA/AwxpEfGTlAwemjKFHCRytOXV5NekpKTb4CnHJNgMtog2gAD/voYT1rmzXW+FlZ9+pooTJ+mhNQ7SGobNTQsNjKSNO93KSmcjQn20yigM3JORjKKsfbRfYvl4hjlf5P7uZPfPq6Uw5SZhzpZwQobyWBMhmIjTE82S2XA5F5lXBT5Zmf86OQ5wdNeatnc+7kV028A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

struct shrinker_info_unit and SHRINKER_UNIT_BITS are used only in
mm/shrinker.c, but include/linux/shrinker.h defines them for every user
of the shrinker API. Keep them next to their only user.

No functional change.

Suggested-by: Muchun Song <muchun.song@linux.dev>
Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>
---
 include/linux/shrinker.h | 11 -----------
 mm/shrinker.c            | 11 +++++++++++
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/include/linux/shrinker.h b/include/linux/shrinker.h
index 2eae68a7ff6c5..4e1857b44088d 100644
--- a/include/linux/shrinker.h
+++ b/include/linux/shrinker.h
@@ -7,17 +7,6 @@
 #include <linux/refcount.h>
 #include <linux/completion.h>
 
-#define SHRINKER_UNIT_BITS	BITS_PER_LONG
-
-/*
- * Bitmap and deferred work of shrinker::id corresponding to memcg-aware
- * shrinkers, which have elements charged to the memcg.
- */
-struct shrinker_info_unit {
-	atomic_long_t nr_deferred[SHRINKER_UNIT_BITS];
-	DECLARE_BITMAP(map, SHRINKER_UNIT_BITS);
-};
-
 /*
  * This struct is used to pass information from page reclaim to the shrinkers.
  * We consolidate the values for easier extension later.
diff --git a/mm/shrinker.c b/mm/shrinker.c
index 175e6b4230032..9f0133c147839 100644
--- a/mm/shrinker.c
+++ b/mm/shrinker.c
@@ -11,6 +11,17 @@ LIST_HEAD(shrinker_list);
 DEFINE_MUTEX(shrinker_mutex);
 
 #ifdef CONFIG_MEMCG
+#define SHRINKER_UNIT_BITS	BITS_PER_LONG
+
+/*
+ * Bitmap and deferred work of shrinker::id corresponding to memcg-aware
+ * shrinkers, which have elements charged to the memcg.
+ */
+struct shrinker_info_unit {
+	atomic_long_t nr_deferred[SHRINKER_UNIT_BITS];
+	DECLARE_BITMAP(map, SHRINKER_UNIT_BITS);
+};
+
 static int shrinker_nr_max;
 static struct kmem_cache *shrinker_unit_cachep;
 

-- 
2.43.0


