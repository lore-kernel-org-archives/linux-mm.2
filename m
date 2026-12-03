Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 413F5606A33C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p/7GS6KS
Received: by kanga.kvack.org (Postfix)
	id EE1026B05C8; Thu,  3 Dec 2026 09:24:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB8B26B05C9; Thu,  3 Dec 2026 09:24:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF5936B05CA; Thu,  3 Dec 2026 09:24:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B492A6B05C8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:24:33 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 40CB7C06C4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:24:33 +0000 (UTC)
X-FDA: 85502892426.04.95E5BA4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	by imf03.hostedemail.com (Postfix) with ESMTP id DBE9220011
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:24:29 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b="p/7GS6KS";
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf03.hostedemail.com: domain of wsw9603@163.com designates 117.135.210.3 as permitted sender) smtp.mailfrom=wsw9603@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796307871;
	b=kPxULtMgwgSKPnfUhcHkRAAzVtAodJGbmKQy9Zd5I1445Stek2/l8JsdyyaFi79MnNx8cB
	sAVLXxW7dUUOYfb0e8eZAjlmrhgCQ8lDCMO2S8DjXy+swuVLIuUDe/0tACevJK3WTEs8Z9
	htBRuIH5V+mmOF7N6TtrQnq1kKcOhnY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796307871;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J1TWnrix736vD7aQOj3OobyhSg5al5LmMGGVstFTHHA=;
	b=H6Z33vIsGaVSt8SzEivjIowGxu2hBAOkPfJ5hcHbJZXayYBaHbzLN0WjHakYGxPaCXy8Rw
	A+XkZEquxJ5/b7g7dqgumpMjrul2xXenKn79ONsWEfIguQkbpEJynI65NwpJ7rXzMdpYrD
	JQqO3jPdzCTCs6zZ+3E6JPFGug0t1BM=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b="p/7GS6KS";
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf03.hostedemail.com: domain of wsw9603@163.com designates 117.135.210.3 as permitted sender) smtp.mailfrom=wsw9603@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=J1
	TWnrix736vD7aQOj3OobyhSg5al5LmMGGVstFTHHA=; b=p/7GS6KSCyC98cXpmD
	CeTqbW++/nOQfC+vFas6kNW1Bo1iWGmB2PhyKTgV4ct+xUZ26BQ59utO0AYjWLzs
	xdcEseyhkqpg8NzPCl5PCK5Z5yt1vdGikLqLjsGYrthVmnv13x5oTVNXLWSnD/Xd
	GPwSXiaKFULwC3YDcThyfbqG0=
Received: from wang-MACHR-WX9.. (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wB3Ps5mexFrJSl9Lw--.28678S3;
	Thu, 03 Dec 2026 22:23:47 +0800 (CST)
From: Wang Wensheng <wsw9603@163.com>
To: vbabka@kernel.org,
	hannes@cmpxchg.org,
	surenb@google.com,
	mhocko@suse.com,
	brendan.jackman@linux.dev,
	ziy@nvidia.com,
	akpm@linux-foundation.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	shikemeng@huaweicloud.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	david@kernel.org,
	linux-mm@kvack.org
Cc: wsw9603@163.com
Subject: [PATCH 1/2] mm/swap: Don't warn if swap_cluster_alloc_table() failed
Date: Thu,  3 Dec 2026 22:23:05 +0800
Message-ID: <20261203142306.468748-2-wsw9603@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203142306.468748-1-wsw9603@163.com>
References: <20261203142306.468748-1-wsw9603@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wB3Ps5mexFrJSl9Lw--.28678S3
X-Coremail-Antispam: 1Uf129KBjvdXoWruw48GF45Jr13Xw4DWFyDJrb_yoWfAFX_Za
	yvyw10kws8Jay8ur1xCry8ArZ3Kws3Zr1rZFy3Xa43ta45GF17ArnrurZxAwnayw15Zryr
	A3s7tr1aywnrCjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xRN89N7UUUUU==
X-CM-SenderInfo: pzvzmliqt6il2tof0z/xtbC3RMaImsRe3OjiAAA3v
X-Rspam-User:
X-Rspamd-Queue-Id: DBE9220011
X-Rspamd-Server: rspam12
X-Stat-Signature: tpeacxcki3xd4h87ydjmenobpd8qnz75
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796307869-312222
X-HE-Meta: U2FsdGVkX1+vvGgkeO0nsS0OGk043TTqaQkKe0iZNPw0DY2tpIqhl66YgoYl5jGxDjeDXiT24nmrOKz6RkkpBMGp6Xs0yCF97Oh91hFIxW37rklb7VEJN8MLNPyLEKXiTueQaDZ9EoOhTmD3+t15DIhW7ESBL8UYoaXf44VN/ES2wmOYMvQNVtGhPlALNiynaUUUPvI1L+IHsYd7oQ1zyN7nOZcEvaufSpsjnSmnG7Q5MWgOOuRUupbrkZ2CACe3s2ybYuPqL7xNaewJ1lgSguz6reDjZdT3sqvRCqj26tOj2lXAOGcwXbMgWL41O8usmjXpGcaW14kr9HYUV2VEf7njL5D+cSoKXtjlGA24t9j3th47KtzL++wxmcbECgnNz8Kp9X5pxQDpQPLZ1/u2jcPtExiqAJF3EO12ZztfYVFKSMjC2MawSzSZ/unZiYP5/sIA3tR7vG0dHfySOHpLqAJR14rNC2xeIXVD6BNjRsEv0Ib9LLGAapoW5Io/MENhAWg5CJ/toa3BuqtQkF7DZXHvfU3ZZPhaQCqskYgElbbCgbOyOYapX1/VUvDb3LVJNWQImePxrU9nq7hJPckG7TxhkYH5sibJ4wyre8fM4KtgnQMXBnMsFNLPqeVplmFbZpwHAiU+aejuVUGthyI/ocR8Q6LqmFHvhSPh/1b+KC9AqBNgFLyfLwmuIm3MjyTsUYVOSwB/em8dLlpnQJaHPp06bQ9zQhci15jIW1ipn19FAq8m1/Km5GEpCrvM75YGcp+dGzdkcOT/z3hRa7jQxrnJqFBbG+uZxkVrQ5diGtt5gPJtVtuQjDldwkWZ6P4ZRSq91QTAN8CcuGSN01jwwf91HeitPsxz8K73Av58uqlKi+gh088DZG5sg5WrKPudDJws5wnLhqF/1pQ1DzO2YhXHUWk9KrXxyDY/0txcqvmlvVZFz9gUtUTb9vqRlKeVytfcz4S7KhZ9w2rRuaH
 yE3C234F
 3dxa8S3Ksn6zfaZ0DV1Tr6NWu2fOlUIOhM79LqWAjgr/Hsih8DuSHz5EIIkf2WwGUUaLsHdCeRsW67k0w0zj4+4P83m62528ss6ZCa77TXpUvpLHF6yRTF7/lMIDB4LOucV/i3L3IUzVD8egrUHKoG6Tnfna/Q87O4GuPJi01mcserzrhpWYbMjVQBYPeqJg12yyvUjlTK9IAJCJnp5KxdPHfCEPW1+ysXgt1Ej96A8BSG+NRCFRyhZazGBoyFUXgfCv4Iey9MxAcWYZOgfu1IsuyXeLsOmmmdbceD1iKSuyFTFqNxbOCtvK/JEBUmuoCngSmkPr0LobUaS9/Zk/MsHhwtrW868/5hGvUwj+lU3Ngnzw+4ruRfkSFM6eNrw3kLDnwikDwNjK/JzUYMslgje0ekubxQnyo8BWvXGS6svsxGJNG2jr0M2xup9gjFleUxMA3fQ1DSGwnmUV1zJ/t7eu7+E3ZMYd1VL77HeBeEGscpu0XJHgsY/Tj1OY5APasHUQrnIYOOP8k2YYeSUBMH3ZpAGzUpUxBhRrHaJmU420Wckh8cTlPuZFuwGjf19kWi/RF+soNwBYBk8hfYPDOWgP12cFPPk1Ekf0edlXSd/fy0No=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

swap_cluster_alloc_table() is mostly used in the memory reclaim path
and should not warn when memory allocation fails. The actual user may
reclaim pagecache or slab to free up memory. Even if the user ultimately
cannot obtain memory, it is more useful to issue the warning at the last
possible point.

Signed-off-by: Wang Wensheng <wsw9603@163.com>
---
 mm/swapfile.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 226230dda0aa..b8fc4e25f1f3 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -602,7 +602,7 @@ swap_cluster_populate(struct swap_info_struct *si,
 	local_unlock(&percpu_swap_cluster.lock);
 
 	ret = swap_cluster_alloc_table(si, ci, __GFP_HIGH | __GFP_NOMEMALLOC |
-					     GFP_KERNEL, false);
+					     __GFP_NOWARN | GFP_KERNEL, false);
 
 	/*
 	 * Back to atomic context. We might have migrated to a new CPU with a
-- 
2.43.0


