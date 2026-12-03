Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A361E606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DOFkMFAX
Received: by kanga.kvack.org (Postfix)
	id A19946B05BB; Wed,  2 Dec 2026 20:22:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A35C6B05BC; Wed,  2 Dec 2026 20:22:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8DF9B6B05BD; Wed,  2 Dec 2026 20:22:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6A6126B05BB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:22:46 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EAE801A0514
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:22:45 +0000 (UTC)
X-FDA: 85500922290.25.0B7532A
Received: from mta1.migadu.com (out-226.mta1.migadu.com [95.215.58.226])
	by imf30.hostedemail.com (Postfix) with ESMTP id 1294A80007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:22:43 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DOFkMFAX;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf30.hostedemail.com: domain of ye.liu@linux.dev designates 95.215.58.226 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796260964;
	b=4/GExWjmZ73g23rv3WRH9+Adr1pNcU+YJjJBJR/EOGQTPr1lmBbgafzF9KeWhPWZoamE5u
	B6NU7a8I/XXq4FR88YQUsCHtqBaARgGIGTEQMITqIHjJsNHiJJDcLzvdTedpxpMhwzRvoM
	5auOdXS+QRgcBDXbj8VDw9bKgj63CsM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796260964;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ChIDlX+qUYj0Q4MMQ/UwF6hfjkUmyrkRZgTkVF8DMcc=;
	b=iFhsyS9qeQ8DUEqtofPl1cgpaRlVOfkVrmUq7aJzXaPhJtCOv8hiDQ6aJks6piVs9fdMYJ
	dRikIDYbaihRdhEKjJ1SwksoIYmDiRw6YqEOFcC6i0Ysip/XoiFH1/xD/oF8E6A9gKykdz
	xPPpuRpAw4RtimSVUFApMYj6IMEiFTU=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DOFkMFAX;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf30.hostedemail.com: domain of ye.liu@linux.dev designates 95.215.58.226 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=wUt3D8yMMMJ5f5QWGTK1Z5eqR7z9Cfemctnl5tJnkt8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796260962; v=1; x=1796865762;
 b=DOFkMFAXyhxzxbQIXOR8k+L7GUELQXwvvmewBrFg9FURXHqlVma0nz+nnc9lUenU6JLR7dFl
 MwTskdrFcAnTV5g2yrwBlckefNONLhfOfoe4yxozWJFWw6bHLwNVAbq2Fr6ECTlijdV2ZCvaGWo
 ne7A19tEWsiLJZ1mzI8rFTw0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 028f8bea4731e8ec;
	Thu, 03 Dec 2026 01:22:42 +0000
X-Mizu-Trace-ID: 028f8bea4731e8ec
X-Migadu-Flow: FLOW_OUT
From: Ye Liu <ye.liu@linux.dev>
Date: Thu, 03 Dec 2026 09:22:16 +0800
Subject: [PATCH 5/8] mm/vmalloc: move pool length update under pool_lock in
 decay_va_pool_node()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-vmalloc_cleanup_1-v1-5-6ebde19040f4@linux.dev>
References: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
In-Reply-To: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Ye Liu <ye.liu@linux.dev>, 
 Ye Liu <liuye@kylinos.cn>
X-Mailer: b4 0.14.3
X-Stat-Signature: 1ezfx6ako5pawcg5aytght7ndqdrop88
X-Rspamd-Queue-Id: 1294A80007
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796260963-153998
X-HE-Meta: U2FsdGVkX18XERbv4bI/9GDFx+zy0AtpsHJBT01m0u1m1DKp8zg/nwjbjYvRq51r2FpDboE/vYh4FBFBHC5J7gGQGth5Fen0Ap2kkfE/wPxRTOqB9A6tojlSXgRCpN7HaANNMCGIIlSarEiw99GoCsklOZdFuO4ysiIeMlcHEIL3CQzVm1JgfjmA5ZNZDZ2SFG0U/g0/aVFSGtaQU4GtmRqva23cvoadJObT3YEFcmdGLiodjnhBCECsKUhRzcAj/3/kvWBH5O+qpADZyStHz80pkHbEWozglQDK3cm+9owIc+CF9XemRSAMg2lhlBUzEEuMqKLNLrogAFoM59gPK98uA14/ud7+pGOhqA5mfJV9vCDIBH5lCcOcmjktnqQcWGHY1VJ1tgmmhw1JWss6RTz6a0TAaZPHT42m7rm2kVtar8MuaY6JB/QDdwaiHu52YGYQTbD0fHqs8QrnaKr1K6vdvgnNnXHfKoO+2pMsj5oc5vtBUvZr5wsCWFSW7CKLLJmbtXDaQXd49TJCU3Ls7yi3XGe1lw6keBALQXt8LHizjOsbw1k3Z+Y3ngZRNYQnmXC7LhBkXGw+kGxc6PvvaC3qGdKVh/tV6AY46f/4RFeY5jI/FotKsj1MwhRd8nB1AxY2USziZRCceh/WSFZYNQ1UqUWU9gIYrDDFu3VBgwxd8LNzqVlKyQQAeW7Pawe0g7Yz1HxD4DuRJ3YXeCN2fkw2fQpmQFN8PApCG6ut0EzfujcD+d8j2ffhePb/OcVmTum5RO69RaCbfRRPhtsl3VDsCh/6hgrxvz4qBaqA/iQ/ESWsTdfA/qTcto2Eycx04bwZxOVnztNQaxgrHgs2Fy25FssR18dBMf4l8axzoyTQW8vGXJuEbmqjz0zw9kZTtum/7JLvfWF9TZeOp2CwCNO9HdIQkLonJcPH3gs10xBWzVSfyzRfYTPl3A+9WsFIl7wppGfUvBbVBslS3rd
 ofKhCnS+
 U5HGudW+bY05Oiz7QhiObgvkFak82v7Rg3X0RTk2wcoRkNlQ7JqUsx9eiuRCghC+IuGBvcjqtghs4q8aTaDGzneadvAsUSo95Kj+eXsM/1utmGw0kuyLIjhaKodUVzvGMpA2R4E2hPfWJmbNPDp63BFq7w3LKQOgfMIL5Xnc5rpHlJkuqiX8dOJxJ1t3QChkd/C6ODirXSv1Wnn296oLf32NqRGGtP7nULD1paj3o1Kbea9A7ygGhrXs7AfiLkRKKwRMgAuLJht7SpzyA83zbCteK34Hci1k1eyXvsDFWDSzo52c1tI0uoJQIWQpAZbSQWMjsI1D6tORBKXt7Idit+Y4sPV8UT1gVt4FNrrkzZaDLSidFPwvm1m+jk+tLomjtWh5gOju++dew1A97FuN7fPPa7RlKAiJCtb7f3i9sHWfuRLgTkuK5upqwxR9va2xQkhDCH/V/k0Mbk86jzdhXqsPR3oDVDY4l1d/CV6jqoN+s+FJYdq2gEMGUobkCm2loBDQZvuICko7W6BC+9Ksbf6M3uEE1slyFmhov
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

Signed-off-by: Ye Liu <liuye@kylinos.cn>
---
 mm/vmalloc.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index d076ef22b84a..e24d04d2f4a0 100644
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


