Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 323C0606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXYlhkKJ
Received: by kanga.kvack.org (Postfix)
	id B75926B05BA; Thu,  3 Dec 2026 10:08:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD8036B05C4; Thu,  3 Dec 2026 10:08:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9297D6B05BC; Thu,  3 Dec 2026 10:08:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 672746B05C4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:08:33 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 97C2B120780
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:08:32 +0000 (UTC)
X-FDA: 85503003264.30.F02657A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id ED042A0023
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:08:30 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kXYlhkKJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796310511;
	b=Z7WgE22YK3e1AXfrhH1H2oXMHokn2IGkZ5t+KMCG9eWIzH9nkXuUegLKV3kzmJ8RNsgaf4
	H2gXn6wIJPD6P1Z8t7FTiMK2qCfNXuF0zHTWFOOEG5iR/tHUVrl6C/t92K8TfMeCuE4asx
	dfWChrfSanjU5WqckkX9C/UL14sO9kU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796310511;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nvbq9Dn6OdwOnmRfdVZylALWCJQRLc/r0GiVR6g22+U=;
	b=HdPrzd2la6U3pw1npLVEbOtidqO7K8EFbFF80NwblFBFhySMCYrGYw9oPbjPnXqGn75o/A
	YBP2Jp9HN2rnFQdMj7WXnBaRz9TjLPlwGH74OPFnTLlLXI12BRgyskMQgRHCZdqvjc9GDE
	GmN6/j21RjZ+SHbCsddUUkTCv8gY5PM=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kXYlhkKJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 88E5A62A00;
	Thu,  3 Dec 2026 15:08:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2336F1F00899;
	Thu,  3 Dec 2026 15:08:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310510;
	bh=nvbq9Dn6OdwOnmRfdVZylALWCJQRLc/r0GiVR6g22+U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kXYlhkKJ5UmEiYSAV9qmPc22PmIdJVa0yjDTz5hnAn1e79D1uzgw3QimY8WMXYwuf
	 TcfRDRaoRie+wxV4n5L/8d9WQiE/PmrGYTRGrMH1mjq1h+PjTIPFf3ZFo5hwLj3Ie7
	 vkjcRglCS7bUo05lGPD/GYK3G3waPtIv37zz4XRxJBD1LLv3zLjgcz1qrK/6uOTNnd
	 n66/yQht5CXCCGLn1hd3s68nd/mLdt9IjUrW4rGTBhcUebFLTNb1ib6/VWm7lgx93P
	 CulmorMgWVZCqrjXRJYH/2kwP49qKtrn9qzLZxq5EzZVlnxygRCjefNgcLThBaoKOq
	 Ks+KHJkw9PhbQ==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v2 3/3] mm/damon/api: clarify node_eligible_mem_bp is access pattern-eligible
Date: Thu,  3 Dec 2026 07:08:19 -0800
Message-ID: <20261203150821.730276-4-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203150821.730276-1-sj@kernel.org>
References: <20261203150821.730276-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: ED042A0023
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 5qtmgmtcwqxsfuu5becjqjg8g4zjfngx
X-Rspam-User:
X-HE-Tag: 1796310510-780209
X-HE-Meta: U2FsdGVkX1+mU945Vbj57am/V6aaDyh1VKnKmS/KNgcuVte+Zs7bYWbP+V+IqKTU0fUY+Xr522cJBoQP+fwNo9miTiJquXXkze333qPpU0Bc/q9D8C9KQfC3iawaKyhcFYz1qJFMRld0f7DHZ/iw4ZTbO/tDvU93RkwH+BUADNImcwtrnQFxVsXRf7oyryTGU+RE/aHX5rcUwHGjn9k3r6VZHUFbjBuL9PNwEZuxPGoRqSRU62qgjVI6grr5ijHH7flYVXLOnZdRS2jV27NWPMIWPQdJ234+qp4Km+hvTFpjjlKMtLNvFjYXS2cuPGoynGZHC/aHv6VEg0uhvzHxwD1sFBchF9mSCv5OT9EgylURstF154WrJiG6DeFWB7KcWf/eO8c2DHLv3/0n/nzc7AXW8zKz3gWrqhvjLSY+9m2kOklceZVVunaS19W00UerWkJzzWN2fgTKTPowP+B8je59NZ3iisjc5Ofzg79yBKkx9SuKCRyr9DHOyyTZwsfH5ADeqXCGcY797bxWu29b/I1LuOI7dCarMCZ/WyphwN+WqSgd2oiEoHbyySIvSEIbdYHNeH0LFiFMTxp3r42ppLb1crpci013mdVIgqSvN4ITUzjrIe2hR8C3LX+qVOxtXQZyujBmqZ4zcgsuomaHOVkNrfqbOswmysDEOtLGuDAplg757txWf40EQ6TWjEuaIsN8u+F6ih7KWLIG96NDOwliPTAZb062Uv+QrcDHqV4/usMu11o/I8oAWcIYBFXj+5xhN4kxkp1WkSRgd46e6cqjwjCODL20ByPN82KhqOmUfuY5uFLrU6pFnr2GY0+nO2dPbzNhLvwoo80l+TzQFel7/tVoUB0SFa7IgnyzmbqPRFXEemapKQ93j+/+NrsdRB/LSGH3CGJ7HDM5cBeW5dYzUDegGP9735JJWx8pCcZxGm3czORu6Lerg/NvOctOwbyiIXG4X5SyX2Pi25S
 cpbF4HGl
 8ZUp8cEvp85yjUZ1TyPnKg0NoWFNR5yu/wz6xN4h9U8DE41C5sd9iXnFJTR40Z7y7sWkyxcn1WhOUGImZY3E4Gae44OccSWb/zQEKTLC+aUhEFLrmGObR7zIiKpA+EKmh/mB+nxs8UGxOl1AEgqsHkDw7KBg6X08O9ZeenQhDQMzT8pTWbLMTaj36ZKkt76+nNDr+7Q2Ev0Xaw3zaBM+WFo2/vvOnzCxjxPyRkw+XcppXRJZrgVTi5KZmCqsJNia+VEWpBK/kB+TJtYiVPJlUVSj1vBtA/r4iZeojiIuyH9LWY/XqJSDQ06MjzCQm2FbRWuxVS/xdjdok5Q4yIlvUwQbGIU21F8txMsgNwe3NKE3QxqsvHhlVWhrmrswQ2+jbLCyEEpGKJgA6wvBD1stdYwcNY0fuEhKH7IflGbOjWwtuKsqg7NSHG/tH4iFGpnjCmcojDxSHBtNaRav8GxKCDSwUxAEPobQdrSAot92uVjl6yzdSb6y4HWViZxiSn6zwe3PTjXAsXaakUo1cgJlKKxAEeO3lb4eB/ZUd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The node_eligible_mem_bp is for memory that is eligible by the
damos_access_pattern.  It doesn’t count DAMOS core filters.  Its name
and the kernel-doc comment are not quite clear about that.  Update the
kernel-doc to make it clearer.

Signed-off-by: SJ Park <sj@kernel.org>
---
 include/linux/damon.h | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/include/linux/damon.h b/include/linux/damon.h
index 45c82f536da5..f60e696d69c5 100644
--- a/include/linux/damon.h
+++ b/include/linux/damon.h
@@ -149,8 +149,9 @@ enum damos_action {
  * @DAMOS_QUOTA_NODE_MEMCG_FREE_BP:	MemFree ratio of a node for a cgroup.
  * @DAMOS_QUOTA_ACTIVE_MEM_BP:		Active to total LRU memory ratio.
  * @DAMOS_QUOTA_INACTIVE_MEM_BP:	Inactive to total LRU memory ratio.
- * @DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:	Scheme-eligible memory ratio of a
- *					node in basis points (0-10000).
+ * @DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:	Scheme access pattern-eligible memory
+ *					ratio of a node in basis points
+ *					(0-10000).
  * @DAMOS_QUOTA_HUGEPAGE_MEM_BP:	Huge page to total used memory ratio.
  */
 enum damos_quota_goal_metric {
-- 
2.47.3

