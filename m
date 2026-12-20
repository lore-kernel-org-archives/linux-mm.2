Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F37C3606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 06:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJSmh29D
Received: by kanga.kvack.org (Postfix)
	id 322E56B05B5; Sun, 20 Dec 2026 01:03:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2FA4F6B05B6; Sun, 20 Dec 2026 01:03:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E9CD6B05B7; Sun, 20 Dec 2026 01:03:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E5B836B05B5
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 01:03:12 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5F75E12061D
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 06:03:12 +0000 (UTC)
X-FDA: 85563318624.17.36B43E2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id C0FC680004
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 06:03:10 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HJSmh29D;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797746590;
	b=FuVdDd6E4bIkaVjeVji1m12R5BYNHKl9vEJInZT0/GrBhdC6nsQ74/JAALi8A+bsmPfaTT
	p9DNJ/1zzdhKvWWJZNuLw7FJ1be7MLRO1kbhkgO/lsmPwyO/CA/3D5zel3H7sGuhPN8Fv7
	idmncgNCfagwocHft89gpB9WMJz25N4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797746590;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p7ohiMQ+zLnLqSp8lQ7ewvoktUGa6f9tb6X0OtSwPGU=;
	b=eJXzYPEwHJ/H36qfWEM6kD33EySgzYYYSjzPatcklTxMxv5MbC/9P0Npjj4bKcXLyFSGvT
	j5pZZWTZ/6TswV0506itymReZffBepl72/oHLZhztP0rrdNmGaUe6wXAC+8XXf3VJAKBXc
	6dohHJ2m7QDtQkw4ucsko+1i/we0/VU=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HJSmh29D;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0B04944265;
	Sun, 20 Dec 2026 06:03:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8080B1F000D9;
	Sun, 20 Dec 2026 06:03:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797746589;
	bh=p7ohiMQ+zLnLqSp8lQ7ewvoktUGa6f9tb6X0OtSwPGU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HJSmh29DKFDZELjt5IJP2napyVsF7Ty2xEHMIAOsDEUPkvIJ3LmUO6M1a2p3UEw4B
	 YzIPuSWTNxYdfuD4rdkffFfV6YNwDfjg8/hVboUIYJexXk7j5SlybFBXGt0ARqMTdc
	 rKTLDKarxGapPX5YPVp+sUYv84xpaic4jUmobuhyrFAHHquYU10FQbijm6ChPUmJ4Y
	 6GoxBC8leLk4WlW6M48emDpHRMosh99XziJ4a0l7ZQYa2I1MvhpBWrNuZ6bQ6N5J5u
	 fjW1RkZ9KFVnFmDzuxr2X7gYzg4FnqzByvRKfiSBTed9itIbNAyFQhcIMhary1q7Yy
	 v7DW+z2jAAmqg==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: akpm@linux-foundation.org,
	linux-mm@kvack.org
Cc: kasong@tencent.com,
	hannes@cmpxchg.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	axelrasmussen@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	mhocko@kernel.org,
	wangzicheng@honor.com,
	ridong.chen@linux.dev,
	hanchuanhua802@gmail.com,
	"Barry Song (Xiaomi)" <baohua@kernel.org>
Subject: [RFC PATCH 5/6] mm/mglru: remove redundant NULL folio check in walk_update_folio()
Date: Sun, 20 Dec 2026 14:02:44 +0800
Message-Id: <20261220060245.11903-6-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261220060245.11903-1-baohua@kernel.org>
References: <20261220060245.11903-1-baohua@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: C0FC680004
X-Stat-Signature: bpq3s5dfia9t7jtbe3h59njq3jd9de8z
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797746590-76650
X-HE-Meta: U2FsdGVkX1+0qf1/qeNP3gLw65Zm5t3jKH8FB4iwedq/4Iz9qFYXXM7KT3CVNegvusKpsVAWV9zHFfWu7ctdCZx1VsZO/gTGJPchEvaepRyAFlMrlvxnTm53miTBGuI8wDkT4M2nmKJ9cbM3Sr5jQ7BbAwcXwb6EYqQjn1NNS8xFhw8jdb0utNVg8KtB6h8sEsRmf7VmSusv2xwa2h+pJwESAc9vHmYlRTM02RIoBL2+lkNdZ957AW3L0eCFy+u9laa/XebLiZ2sBkFbHsiXczJ8+Pv4uMHtiCjCJSRjATJUE8ucE7qeh5Sim6YU78pf+j07LjFPk85gN/3h6cXorvCWwVUftSkUU8POF+p7JI3vTQVA2u/oy0A2cFXZ1ZegxH2bTG0fxRDwu2Pocr7arVQLg8osmJAGD4FUGuIvxYUId7unt99q6w0KgkZz52K040gDBgbe25ZBH2qyJm0hA0JywR2BfKqCaDsVb+xObp8CJ9eMF9TMc51JWVn0plZm49lt0kRCXfjWR+0sHYu/ZMlzgmNnMm9zc98iaVEgrjdEAEFi835UzqmATJXH6nZWy7sn74ziCJN1yTC2BMCODdP1CS3ikpju6TJ63W7UFD3bX4LgSqlcQyRFZroTqk5bVKiEJokQ9lODgZopO9VBsXRxEZWUQxgiCVyPkVDiEFGQUlNjRzcEEv4cA15vB3sQt0TwynzC4OXZ7ZusBxwbIlcCSEJ2ujg2ES9DZVeZadVSQhppWSsGAq9p+RFoExt/3SPqKzckH65PHwbC2Rk1lMrufyxIL8RzVYTS5ACdifL7pJhMVP4UDgmkoz9wNNbFpZBJoc1oBafHGihPh7PSY2sPHfnG09rlno3Xlz+BAHWYAWg/kB9RYW9q64Sl/pjURW2zaadfEcWkVxOJbaMHg9ug38ghCAtjxPebFPBrG7FwqEuFkKzZyxQiirK40SGZJMAcQDrYcrnsIUHe0CE
 8xPdlaaZ
 /pEWy/ZdIVr9BZsHEhh0XRbkua+Vyy5MtjbjvKBxx2pl2mzAkQ3nA+uPf2Mq9aq2w5XbnDtsGgKvoNqylx8J1ELvZV/Nu9qqTDOeEnlV2Uxz+xWH/0GlUZ5nWc5F2f8+nbQNsMGKbZIBaxABebcRkRhpwDwMlDU7IPP+RYaCO6BzeaF4Mux16zoxfBWJ0jvGQDx92v8fycxDBAY2cFHLyyzCKOVR9wDd//Cmvr7lQ0IUvxDCIoxS1sN5V6b8+T4Amlt5E9/eOg26pjl+bKLsenyVy5phsQvq46bCs99eopmHoCIhYlToZKf4JLHQTpRfhLhtGq5vIksW6KNe7Y2grkniv+w1gz9FJobBsdFuSUE3eF0rpgoAJ+r41fSvzrQYUeplbn/bNsYVG12F/75XndWujl/Cbpg9YWF89MjPPkEVjA8N02tx1P36wa/aaBgT/dH/ZosHB1HEaNaYdmAAmQc1xHMe228nA833gC+rZxZPVDpx5OmtdM8B5hrhzOYawLxAL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With the removal of last-folio tracking from the page table walkers
and rmap look-around, all callers of walk_update_folio() now pass a
non-NULL folio.

Remove the redundant NULL check.

Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
 mm/vmscan.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index d20d4e4e31f8..9c422f7594de 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3822,9 +3822,6 @@ static void walk_update_folio(struct lru_gen_mm_walk *walk, struct vm_area_struc
 	int new_gen, old_gen, old_refs, new_refs, type;
 	unsigned int flags = LRU_REF_MAPPED;
 
-	if (!folio)
-		return;
-
 	if (dirty && !folio_test_dirty(folio) &&
 	    !(folio_test_anon(folio) && folio_test_swapbacked(folio) &&
 	      !folio_test_swapcache(folio)))
-- 
2.39.3 (Apple Git-146)


