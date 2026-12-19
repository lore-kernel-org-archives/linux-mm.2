Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB6DE606A32D
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 04:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ahl8xXJL
Received: by kanga.kvack.org (Postfix)
	id EAA6F6B05B5; Fri, 18 Dec 2026 23:21:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E825A6B05B6; Fri, 18 Dec 2026 23:21:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D97AC6B05B7; Fri, 18 Dec 2026 23:21:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 861806B05B5
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 23:21:58 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9C2A7120B0A
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 04:21:57 +0000 (UTC)
X-FDA: 85559434674.16.8ADDAF7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id C1194A0017
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 04:21:54 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ahl8xXJL;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of devnull+arijit.desai.crusoe.ai@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+arijit.desai.crusoe.ai@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797654115;
	b=AnamZkowZZIf1C623cGOMjOeCEYahTv/+ZhVDmCrhOMG0t9w18XO4uZNCc56PMoFl32mAm
	fjPhuCRLh7iJhYVtZ17tCsa37ZWhC9LPzw240Qe3+vXDPTFbh2aFaY+8ADi3gA3zneYZ8g
	QBpf81v7HRASUeT9nGJMK937gVFmwPg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797654114;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Umrc37E+PkXWuL5AOF766NDbETByncPXh6taGG0o/G0=;
	b=NQV46q3nL3amzobpSCBdVV6T1BbVJyeMu9gjzUBXRChYtZGF0b3kzKOisRHwa/moTmCa+5
	l5QS+3AdhyDmVWum5bqC0400FgFdMnNe07SwoNqW35o2GQTK1uEUYvR/6irGDeDx5t0Ova
	5EUZ3QUGC2fm8uhRrfeYKb6d7G9af5k=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ahl8xXJL;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of devnull+arijit.desai.crusoe.ai@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+arijit.desai.crusoe.ai@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1913C455F1;
	Sat, 19 Dec 2026 04:21:54 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797654114;
	b=WCMIKoEXehusZ+vlAxdhdZ6zF6JTnGnTWc10e/uLcY4nJAHkNvp7pMatrQRyxnD4QDws
	 uCGAftLUlvgru1/r2yS/CasfuPfbc2uj+DEoGdWxI4R31VsBYaiW1t+wOybpKIdixl4qE
	 P+2Z1hwrErqZ8cKhrI/UAu+PeWgcwNQsvNcW6a5TvsAn4tqgU49pWpSb75dDnFRc0qLzm
	 5MgNb+zCgNFbChL/I9NpZAUcuLF8qXPT+7auMrTklz0Z32tA4Ibvsq8hdBMhfF7MmcVxk
	 nja7Vzm5GegiNMsSWFRiygLGqEfD+5oPU8kM+IAKP+775Ff5c9h2+1w01lnrbeUUceA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797654114;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Umrc37E+PkXWuL5AOF766NDbETByncPXh6taGG0o/G0=;
	b=nlmotHPp6N4w+c+00jGvx5c+DDQCfTbrfccgRWh1z3ayydrURscuGfiVJ1kG83WgHU6E
	 t56f/xqNFt0y6mWfT/PZcIY5Q1gFhSgOgkKryHIfbiaFQ/Xv7yr+UW9LsJ4E4qpGfHNC5
	 k5C396PW1Ndd9Z79hU7KVDmRQjKLQs6RrFIf/adQJ1zM3DhaTese8rzgp5zR2SxnVKIWF
	 5i+gps2IvU8w3ncymBVTSshlj6Qb80+4gDZkzs2tRWom0l8hcn2DZQjKEp6SxaE45ALsi
	 +j90lvS8tJsb+RPgTfKYXg80XAgD1pxBvsAmNoApOoueoJIhlyuNcc5vze3EvKx7HLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 717C51F000DC;
	Sat, 19 Dec 2026 04:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654113;
	bh=Umrc37E+PkXWuL5AOF766NDbETByncPXh6taGG0o/G0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ahl8xXJLyquHIB+Ba5mPNy4X/QHijZ0NylHosZB+8qrEs+H119sQGSf/WzgCBpH/K
	 v7eDKoJyAh7JYMOQlzfZhmtyU+ekDbiX6f9TbIv1rZ7nRWzCWJitZ5NImF92P/lXbn
	 JcSRXFQMBdlcrowtBDyTUWQhSYSStfkzCut8kn7WfJWG9hJ2KQsrCqWMk9r36FF4sS
	 CptbpR/duZ858UcGEzSV1VfZLGLgabeHcdzDohQ5L0Fhu+CzyzBa0X0SVBTpyBdzoU
	 Dsi/Zev19Pff/x1TT+DcI1SL4lowskaHofCz0qexTkHGuPGNK6aEFa193MiSWt3nYT
	 J+Pn3ias8D0bg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EEFD4556BA;
	Sat, 19 Dec 2026 04:21:52 +0000 (UTC)
From: Arijit Desai via B4 Relay <devnull+arijit.desai.crusoe.ai@kernel.org>
Date: Sat, 19 Dec 2026 04:21:41 +0000
Subject: [PATCH RFC 2/2] mm/mglru: count repeated pageout swap-ins in
 memory PSI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-psi6-2p-v1-2-4b87777e7d23@crusoe.ai>
References: <20261219-psi6-2p-v1-0-4b87777e7d23@crusoe.ai>
In-Reply-To: <20261219-psi6-2p-v1-0-4b87777e7d23@crusoe.ai>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Pedro Falcato <pfalcato@suse.de>
Cc: Aveline Noir <jm5905938@gmail.com>, Kairui Song <kasong@tencent.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, Yu Zhao <yuzhao@google.com>, 
 SeongJae Park <sj@kernel.org>, Yuanchu Xie <yuanchu@google.com>, 
 Axel Rasmussen <axelrasmussen@google.com>, Barry Song <baohua@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, damon@lists.linux.dev, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Arijit Desai <arijit.desai@crusoe.ai>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797654110; l=2644;
 i=arijit.desai@crusoe.ai; s=20261130; h=from:subject:message-id;
 bh=hMV8BfNmNB1t9dQStQ66C2CUcdPg3prXviskvpY5r5g=;
 b=1u7JYbKnaAk5pUYJAVyY+Fwxz2i30N4lqqeff3BdKDn0L9wwTlqBFCsiMwH/OMPKYb3GkXeNU
 OHdrwcZyFHVCminP9Vb7eTV6QcARwAi50T1hF4vCKAy5/H7Fw99K4Rp
X-Developer-Key: i=arijit.desai@crusoe.ai; a=ed25519;
 pk=fhZ7RksdC2CoJKc9JE6T3wo7VKQBq4PybPWqWa0K248=
X-Endpoint-Received: by B4 Relay for arijit.desai@crusoe.ai/20261130 with
 auth_id=1704
X-Original-From: Arijit Desai <arijit.desai@crusoe.ai>
Reply-To: arijit.desai@crusoe.ai
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: C1194A0017
X-Stat-Signature: 1f5sumgh73u581u7ocww5bojimjffb81
X-Rspam-User:
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797654114-639080
X-HE-Meta: U2FsdGVkX18Tni/qgHoasoPvWJuQ9lCfElq+fpkOJ5AB1n8ZlRifoglfmS+KkFRQt/VykWy+YFxUSmVCDyJhtvmaPGikc0+t0wpdgY2YCRVkssoD2lPgzp62YJoYoh0dJu1QJLCy3yvk6hAaGLqCZzrwoH5t7lwOCehTgsXv/lRrRTM2rL8+BHIBBldH+lHUmDpeovYWdlubIaaoMS9/TrtF4/qV93uy1BTPKJ18v0WFtMO7akD0qhdkpXQsNYFWDCmmwhN3lFq5jT4lPyg8KeGXLrYZWHc4Xz9A9SZsfv6RwqTX/c4SBcDu6NtB00qVYEIc+HOF2B+VNgcpW1w2rmO27a8q2jSrRbbo36xumRL3xnIUTv+SlJ5RYp5mM2oUNblgmw18yFj3omfk931+2bl9lwm9wRod6T5awEW1tvh8fziy/YfBVn59QJEL6ktcBhExfIhJxsXoTkhhDqiDcCzMD0KJPa+WNOAIcV4hRm1lVag5eLpXsXl9WF+ZvWNFV048NurAU4Qy989Ml66TrbpCdiAhgsK8KD2dZQup3BnVGvMxoS7hEU68/8yUPlUjkhonsrMuKpc48Km0R1aL+5Bl2UpVvakmaxiChoFOhGD3l71gntkFpfU8heTe8YDocOYX2+GSFT7IePG4BBVFLzMnt+TOnRovuvtRE1+PjuHZkVLvnBsBsvyJ18zUcGWm8aAVsMdZ5P2guXI5rW+p0CVd4o1j2cXLvC77aS8vlaCuMhJdfe8v2ElPEnFSKPJD9p/ypEIX7lg0rLhfS7kNEl3g+NkK+NHydmsGqxuZav84Hui8iYbJG5U1Y8NmafBjHH7RaJhP5+H6FwOWJ59TKzPinsKQ4le8xDBCnistEWJu5VHeitI117wFjxkWDcXZgiLkds9awiSOPG4bG6Nb/oBIYeBERRhbOAdOmOSaBKFlegyGjhjjluRPogCoHO+WTSJJtU65zVRQu2xtujo
 Mr4Ky9UE
 yamV1EiIpm3r7KHsPKj1WNqllCR/adqvUPibCK478ejA4fMzi/pAM7RaDHtlq/h90qZWd1qS5WQ3gqUtYK068tRxz1BKI/nH6CjiPmUc9dnEumByLDapH/yAQzKi2CwclOJEv7vROFZupoNcvMY3ZB7hIG75Pt+5KeUa9Klr2rMRQZCPfv5/kSsyM6ckGsAwbxzEnTobVdc80/FpAXhM21hU5q5Q/D1fh9JEiBW1BL2Jm9pod5TCfpTCasKcARCNtke1+5w6v5DIcnC1mdvp/Toc8FzEWL0g1h9T9S1el24ms3XZDA08wUMNOcx19Qh8+kCYtDHV737RvAfKus+TXFDZE6xUG5NggXGJDcsq6NPVhHrockFepCli+zVgwMd8Ezm/veHSu9WtxMG6G4j1eOKcNaoEXiagTQhJSKGPuX1Q2zgrDZGpDIXRpdGkQggFouGEGNd+7RLnwY7tadT9HKUYDy00xYgrYq+69WtRzXe0p7lqq+iYkRYtxmascfSX0f73+q+iG5o0KZRPQOyVJ0IKQb1ONu3Y2dDDjSwNUWhpmXUNj7wo+AF/wdnBrGcuCf9uC1SOAlU1WEFPmDl4qEGVq6HJs/phj6I1Z8m0lxNMMu7pb90ZUHdxGvo84Ic8Ss/+6N+cYmtxPJQ1CpymGyIj9e4SoWEH1cP5haflJ8PbUGANyJwpUL0k/SQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arijit Desai <arijit.desai@crusoe.ai>

A page that is paged out, faulted back in and paged out again before
any aging comes back with no refs each time, so none of its swap-ins
is counted in memory PSI.  The classic LRU avoids this: it activates
every recent refault, and an active folio keeps its workingset
classification at pageout.

Do the same under MGLRU, more narrowly:

 - In lru_gen_refault(), give a recently refaulted anon folio with no
   refs one ref, without activating it.  One ref is not workingset,
   so this swap-in is not counted.

 - In folio_pageout_cap_refs(), keep the workingset classification
   for an anon folio with any ref, so its next swap-in is counted.
   File folios keep the MGLRU-FG rule.

There is no generation test at pageout: a read fault keeps the swap
slot, so the folio is added to the oldest generation, and a young
test would miss read-only refaults.

Signed-off-by: Arijit Desai <arijit.desai@crusoe.ai>
---
 include/linux/mm_inline.h | 12 ++++++++++--
 mm/workingset.c           |  7 +++++++
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index ee0088345548..e47ff44a3b1b 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -358,8 +358,16 @@ static inline void folio_pageout_cap_refs(struct folio *folio)
 		return;
 
 	refs = folio_lru_refs(folio);
-	__folio_set_lru_refs(folio, lru_refs_is_workingset(refs) ?
-			     LRU_REFS_WORKINGSET : 0);
+	/*
+	 * Keep the workingset classification for an anon folio used since
+	 * its last pageout.  No generation test: a read fault keeps the
+	 * swap slot, so the folio is added to the oldest generation.
+	 */
+	if (lru_refs_is_workingset(refs) ||
+	    (!folio_is_file_lru(folio) && refs >= LRU_REFS_REFERENCED))
+		__folio_set_lru_refs(folio, LRU_REFS_WORKINGSET);
+	else
+		__folio_set_lru_refs(folio, 0);
 }
 
 #ifdef CONFIG_LRU_GEN
diff --git a/mm/workingset.c b/mm/workingset.c
index 79cfaefad772..0532f07aaa3a 100644
--- a/mm/workingset.c
+++ b/mm/workingset.c
@@ -335,6 +335,13 @@ static void lru_gen_refault(struct folio *folio, void *shadow)
 		}
 		/* Refault is also promotion, cap the refs like folio_inc_lru_refs */
 		__folio_set_lru_refs(folio, min(refs, LRU_REFS_PROTECTED));
+	} else if (!refs && !type) {
+		/*
+		 * A recent refault is one access, as in the classic LRU,
+		 * but without activation.  One ref is not workingset, so
+		 * this swap-in is not counted in PSI; the next one is.
+		 */
+		__folio_set_lru_refs(folio, LRU_REFS_REFERENCED);
 	}
 
 	if (lru_refs_is_workingset(refs))

-- 
2.47.3



