Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05AFA606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pTb8ArSY
Received: by kanga.kvack.org (Postfix)
	id 972326B05CF; Wed,  9 Dec 2026 04:27:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 921E66B05D0; Wed,  9 Dec 2026 04:27:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 837F76B05D1; Wed,  9 Dec 2026 04:27:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6AF766B05CF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:27:00 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E9186C0379
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:26:59 +0000 (UTC)
X-FDA: 85523915358.05.B4FF94D
Received: from mta0.migadu.com (out-251.mta0.migadu.com [91.218.175.251])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0521480012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:26:57 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pTb8ArSY;
	spf=pass (imf02.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.251 as permitted sender) smtp.mailfrom=ye.liu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808418;
	b=MR4druB593g6X/iaRQ3JEPkTaSCFWt/00lT52V396UvZi0bPXVrtDsFCkvdGUsRq8xXIDM
	rw9tQZ/5f2Z02+Q+4b+nQhxP3U0aDFQLcnPZR8IF/th8uI5Mv+KvkZAAgLoVnThD4HpfVP
	awNMj5ASLVVP1z3f1w+QAaSNHD+0AUM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808418;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=83LvPoq1Q57m7MgXTGDR1t1utz5FAQl9v83iik84qKg=;
	b=XuS+UxoE9dKQJTVP6HNLINURWTYMLoa7MUiSDSwGNA17H2xE2BQFmavuhoauBmYPV6jWCO
	h9I8GW+FY2gzstsRqcHLYcFVq3DjkabjwFj81XnfFXwD1sLQL+dsMFtvOFOSvWmfpLXorz
	PX/R7fTN/zqcmTvPfCXki5lxGxHAon4=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pTb8ArSY;
	spf=pass (imf02.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.251 as permitted sender) smtp.mailfrom=ye.liu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=DTScz13Lk/0lQoGaQfG42wzuFsJNwP1tMN/Ec4rnjpw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808416; v=1; x=1797413216;
 b=pTb8ArSY3jJqG+5ndCbU40TdYZTEJfeMVijS59C4gNC5RhMqKpYGkdaNBj/e68PD7Eq4pJys
 NI9J1FFyL/G5AadaKxIZaKtgrJELwVbtg0g9Q3Rq2vhezoAYcigq3bfUyJ19EQgU2tugbfXXJ1B
 a8x32RD8VlGJ08ZXCyav2538=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id cbb19de693eb61c0;
	Wed, 09 Dec 2026 09:26:56 +0000
X-Mizu-Trace-ID: cbb19de693eb61c0
X-Migadu-Flow: FLOW_OUT
From: Ye Liu <ye.liu@linux.dev>
Date: Wed, 09 Dec 2026 17:26:45 +0800
Subject: [PATCH v2 5/8] mm/vmalloc: move pool length update under pool_lock
 in decay_va_pool_node()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-vmalloc_cleanup_1-v2-5-268ff3a99df7@linux.dev>
References: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
In-Reply-To: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Ye Liu <ye.liu@linux.dev>, 
 Ye Liu <liuye@kylinos.cn>
X-Mailer: b4 0.14.3
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0521480012
X-Rspam-User:
X-Stat-Signature: x8irb6bjbxsxj15yss4ty9snbpzxsw73
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796808417-633061
X-HE-Meta: U2FsdGVkX1+xsR85QvNmHcrDobkVqyrrpLCwZsoOGt1u3GiwFx8pj2V9Y+ztBAT6wvCga/1RwzQIfPRdk0fchXd2DWvhKID9s3dUzSMDIW6d6scrOGAErzAjGLJ8XLMiNF02E5DmWJ+FamfZYJm+Rl6VXphww1jftKuImXB3uEpy5ThLjYfVLw8zc/CQhYY4wXbDujg51f7Jv004L0MjGW7znZRExgYMOREQLbMBwYbTgvyHk5/in/OAhPl3QYaUrMRLr4SLv9hZkge8fE/3+xPANjfDiaNKLp/Lf6Y3JNqlcUlBUgSVl1zfdYHDyjtC5ZsG5nF35YmQQU5TJowc1/IuEXUAtKy+IqxQbhfuC1RS2MdLPha9kFDmYPeQLc5wPhxtxgixp8WXrvYKafgh1xtJ8nqFU+2nSOu2NnPEtIpMHIXsZOIIkuxuYqN2De8ittIBJopjW+6Tn7HOSu78unmalRKWWaNhOpaeJ+fTnWzzkp5NYJjgdoBDsV12mwCiuwBS/axTGs4CLplxbcxGL3xaNAPGhke2IIVdBph3RbuNnap/RN8m/6ltNPlmf24vuspEY5dsJT2mPgUQLPuge+UwKDHKAdf3tG4O2xeElyKCByeU74iejLoNcuTKX4tZ+qb9UahvKrpiHk54Y8kzu4tqPv/P2OiVDSlWu4OlEzJ4Sn6u7W8GDuzQponahn4YF9w1gcmTePa9Ul1ORpmjbamravAxqWmFC4sFWofudmTrtekTJruE/VuhcpwBlXnAKTRTDHgeIK4OpwlwZ6NyYo/Dvx4/iYh3o5cW8FdN/vqy1iLzxG5U2S/wyIrM2I0XvmNmWvHyl0TfmDGeDAAfSwzS9mbOEbrfSoveDcMM5g+Rn1DmM0r5IUrZ3vcWpE557cRqgaANfjXb8tpgsOL5/AhZtzNrBAGAC9Y5ssScMWgCJOiZAyhKVCDPdA5h5Z9dOZOM1pW8F9XPhBStiui
 YlfD2h8+
 61HTex9AC73BSADwLLdkykQNE69En77KbL6V+zbLZ23zqAkOYSWBjDTs/xi9Yk2odtwJsX7WpNFHQ5/gYX2i6LkjJjKaX03FoZJhRW9FsEpedd7tt7dS2VtRDRfQwkw8DeBE+m4Go2aYidQckKp6t9bQkY8BTzmZkzkijhtJFSXcayYkIVUmn6SMxjdAMmoz6vWRxIPU/iaPXoTn+3nseVmITcZAhXv9TNp0BuTqlIqawQY/O3rpUdsT3S5oKRCkaddORz0zyQwEulnpll4LxWxij7mUyy+NFogPEaVKhviMJB5oUNeJ5Zghf+qmrnOiSSKQAGBku8bUj73Po9bwbaiEzUfRp5rVwcZDUZMe+kgI1L/uWLeE5TFZYOemMDNz5LdLTbTSfFc1BasY7eJPHy2Zg4lWqtKw3a3B7WYHCoUxp6WmY810vfiI8KcBduSxa/QuJf4+Tp396s9WpcNRa51E49+2I/ncWNfXGDExiccZcM4hAagLwYHz5yWgQGEIQHBXOpgQ96AY1pZ/lSfZX/LG9CfBsBDTc66WB7urFbUxs6dY76wVcm10Gkg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Liu <liuye@kylinos.cn>

vmap_pool->len is protected by pool_lock, as done in node_pool_add_va()
and node_pool_del_va().  decay_va_pool_node() reads and clears len
outside of the lock, which can leave it inconsistent with the pool list
under concurrent access.  Move both into the same critical section that
detaches the pool list.

Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Signed-off-by: Ye Liu <liuye@kylinos.cn>
---
 mm/vmalloc.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 6a9418909365..5c2efe4b7a15 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -2296,10 +2296,9 @@ decay_va_pool_node(struct vmap_node *vn, bool full_decay)
 		/* Detach the pool, so no-one can access it. */
 		spin_lock(&vn->pool_lock);
 		list_replace_init(&vn->pool[i].head, &tmp_list);
-		spin_unlock(&vn->pool_lock);
-
 		pool_len = n_decay = vn->pool[i].len;
 		WRITE_ONCE(vn->pool[i].len, 0);
+		spin_unlock(&vn->pool_lock);
 
 		/* Decay a pool by ~25% out of left objects. */
 		if (!full_decay)

-- 
2.25.1


