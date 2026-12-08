Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78441606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 19:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fM3dvhZP
Received: by kanga.kvack.org (Postfix)
	id 3254A6B05B3; Tue,  8 Dec 2026 14:25:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2FE236B05B7; Tue,  8 Dec 2026 14:25:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 211AF6B05B8; Tue,  8 Dec 2026 14:25:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DE82C6B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:25:43 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 73DB716017B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:25:43 +0000 (UTC)
X-FDA: 85521795366.20.BA12E88
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 4CDF2140003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:25:41 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fM3dvhZP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796757941;
	b=7/CXPA3It+YbBt5Zysgt6p5f1dk5uhuBjUn5r53y23+6dnK3J2fixXd48h+GYBzi+dsP9z
	hcVdCSJG3QkPCwdAAuR7G6OJfc3X4PwGQycFH3RAuutnVEu2o7wP/KY9yucLN65NWIhR0R
	KjMwE0F8HJ/MLn7EHRxTDU7X8Lp+0r0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796757941;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vfavT7kaI9d/pmnaRGy+dnzfJ9Dd1NrVuDEkmDeISDg=;
	b=U6N1YX+3wHW6jjT4z9RSUtE5AqURsxFhVIOWEWSminzmK5Ou4f20AYfYZz7KSnybweyBQ5
	NvABMaUgmLOyzIXeidW7IhMiJY36fqEzX/BseMvVUsq9xipetwTDLMompGHqTpOYbyct5d
	mi47f12s6rwwAjLAQpc9NGs+dXQ9oI8=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fM3dvhZP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9387942B99;
	Tue,  8 Dec 2026 19:25:40 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796757940;
	b=UxYDBKa5IWjcBk/stpUwzAlFs2u1Z7SwHqyvOylclITdc4iqDYrI4973Ab7BA3HTqXdm
	 lhKkqG/K0v3LIF1zldnyverQEE8PbMBUcOdPCAt792XlfPgiIYZMmjlYVxTwpgNwoQUIk
	 yr0pcFgpTHlYW0AWxLt0RaH7OpJkryQz78+rdV07w8ICAZ5RkyXd/EUmisoiBaNmw9MCe
	 VwBsYoM59XfY2skPSEmCG4ZLF2RJkG6CqAwU1yPi2RKTD7Go5fNe8lgwFuXKi/3xqZ304
	 UU3KVlVdM6Loh3skjae3LB/Zkht564VBHpQLnfvG5M/HP3pNw1Fakd5c0mEqGI9wL2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796757940;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vfavT7kaI9d/pmnaRGy+dnzfJ9Dd1NrVuDEkmDeISDg=;
	b=YZOtM5F4Eqf/tdkqFtnhccgXNl+R9mtOQ0BTnyS61eYAkFuXqgs1wKajtz+1fXSQLBFT
	 wXwPzhRfsdPPyecQui0Ivg377tl/ZMahNparMB87QQNr4/Rvo3fQ2iZCyX0nsVoqpzbTw
	 +k6ll5hP7eND2ARpfA6Z9TmvFkztUWyOhGA8x2D+bnSiJ5kE1HmByQTqh72Y2SU6vxo+K
	 kVCFodhNU1m95SbKZfWs4smVsOABIN/FNkKAWKPBtVMk4h36HH6gbLRZzltCKRUN/116G
	 vwL3YbYCEFoeQg1qCBTW2OkfZ5PxUSHwixig8S825ZIkBLTk9qTsXYHJ6MQuHMBe0uA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 18B4A1F0092B;
	Tue,  8 Dec 2026 19:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757940;
	bh=vfavT7kaI9d/pmnaRGy+dnzfJ9Dd1NrVuDEkmDeISDg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fM3dvhZPxwytQRthr0ZtS3S1V11T0BuL1SBrqTbQJxW0Ih3EShL36vqIpMsXeUrmN
	 HCmRVKp2FhXIfqTOLLavYDbCgUzATPeYuh8gocIIGvYwmMXt5hnGvy2IDz5FnBx58k
	 49JR/QJILMnkZr4IMVUkXPJhZ1pKUTrxfq/XrTRtfPCoTOujZ+tv1MFKrp6hztFRn2
	 WYCZxVZrvFa0t/5fyyrKPPsPBjkZRH4r2d41TH2UkGdUiwrmapnk0jtwOSizcPZZnM
	 UkCDL1qKi0Dd6gdSJVHaZRezOlYnv8c156vXv5Tn0Mhfy3FrnahKC1FnVY73Rq8OId
	 A/Bb768Oltvsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C280451511;
	Tue,  8 Dec 2026 19:25:36 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 03:25:24 +0800
Subject: [PATCH RFC 7/9] mm/filemap: skip retrieving shadow when
 __GFP_WRITE is set
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-b4-objcg-map-v1-7-a896dc7ca970@tencent.com>
References: <20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com>
In-Reply-To: <20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com>
To: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Matthew Wilcox <willy@infradead.org>, Chris Li <chrisl@kernel.org>, 
 Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
 Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, 
 Jan Kara <jack@suse.cz>, David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
 Michal Hocko <mhocko@suse.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796757933; l=1268;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=ezeots2WVNBLJZShwoPnWAAL8l5qWRcGNCVbM2dY7as=;
 b=gNsZQf9gBhGfiO85o1iCV9dgDMLelDEKVamc/IfdnvHtUTVHtSa8Spcgf9vBzzWhm0d+Vci1n
 WdhFVYqqc8iBQ6dP/vQobnkfHxbD826ntaOB2FxxIeTsoQfeF1mUf18
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: yoqxyuh6resihzkfq9yjectrpoz7exzo
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4CDF2140003
X-HE-Tag: 1796757941-709083
X-HE-Meta: U2FsdGVkX19a6Smta0QW2bFLvUEPxXRbnGTyXyGNFstOBzszQaBgQm3nLn/V/RayhSsLryz5LS4s24UxgLA8CqoTcBOyx7N7u7xiviUEk2qLLzGYB17zvA9xM2PGxoZRpjzEy4cr5h1Zmua+p+lj/X+TZOY24SOmjG2DhRWPlQ1L3HjvZoLvOmG9B5lcEvZ0oGmpijYZ5PN18D62jWRtY0G31v8B/zWmUFTerLtXnGoroFW+CqSYOUpUn8DW438mnGUnLsZWNsBzoD97i7axDVOf3hafvbDYwpUT34PKvNOd2/bXx4wJJ848ylAoyHYTKcegFjmBxzk4lt6Lw7rCvgdN4rPBYe4ozQcj6Db7bUtiurYpB9BPiMKrA3aLwjEcBwITNdfUH2ULC23e8+KcN7ZFZbm9+sckJqtKH/65BEXtRBbXUmK2gnKXh5ceV2x6h5YE+IK5JHtjxJMQN+OhhIoK3P0DzQ4b1xq7aBbuySgYXURk48epOGgt0xsYeipfzARBw+rQce9h9UEnKBGddYX65CVlBFWJj0eV6DuVKI9ZAzOVk2zxH90g8U1WJp1RH7EFP66gFJJeIfJfPrY9SOU9IPMJqMc5IdtM1KaT2O6jF9R79UginyyJFz7pqRu+0DvaxgjqcHX4nIcBaOPLZj8I2jFZPp8CXsWQie//JYqkyPbQWYKmkA3MczIbevSUM1PcmpnbrHxV31UUtsVM9w+MyPoTpA9bfpQP5gEtqkXlTzHYZ2cM1xl2SP0JUyRxu+rxUNh9OcaYiuCa3yXLeRYTIiPdpdd6l7TJ4XFT6nnSs2YF5Njw8DjaSof6wRqnJasH8DyIK/tLeN4zglGyFvfpA2JFP/Ldd7v4l3yzG25y7Z+pA51Nq6YpwCNCCmL7Q/PSxGYJu+ycl9mDrX/crEW27p3nt+QhEwIEjTaq9Z4YHaSpgfzUhfp0lcxTTzIE8hyDJJo+8KD53smgxek
 Oj2qVMnt
 O/hp48msgnUkKJCaLWbRnxQFBquNy6Y4y4x4OjZbwvERyVOW1bYo5mPeiltEf2dk4QTuaFFsie2uh1sOIRsqtOdZ95f2h7SIII4AIA3gSXMTpdC0W7/5F0u55gEAEN2AYKEXcpp4EYWhUSvOXPSzx3AALmnHVA7hYZ1R818dSqUS313GtPKY/tHHb7G3orBT1DnHoRc/Qw/D7EJyYjQPFsvmQqt5dls6dEVFU2fHSN0ANBfoBDfwjtr5MxK46Rc15g1GaQdchPa5ooaJfzBiw0wEQWa2tV4tqrdhkPdGKBjw3LBjlEzNCim391j+4wzjZ07T7/mPEWFebqPdL6D5b2yFIPnB6bnsmWOLRt8cXpm8nx3CHPSIB5gmySLPXsEP2RQ1HMzx+0qHC8fRV5eo3vx3oZJlmEBjIS8Qxt0jANK40QGPqR+Rv8DkfYM808ws5oA52QDfj6sX2c56NR2dXpwcwZ3lCxc/K9fYvjzJ6AxyUyOao+Y6amPP+q4Iy/7ZxGucvUMOXraR/4eqK1HUox2hAfAmH68Apne3nMBsVBkgpkQH/m+VY8mj8gx2XhtLrn82iQxSrfVExeDkRm2bncwwzkl+ycgmzFr+pby7GE9S0szEMPrMFRIWlky5z+YbldKASanrAu6hcZyW7EUyigeP2NzKvBhRvImi/fEN43yjL6AskppJUSRRv6JgXNgy76vdSJtDR7ErrtmmUafIjvwM2dWJ9qKKuvDCZu31XSctceLZmq/I08hPD/w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

filemap_add_folio() ignores the returned shadow whenever __GFP_WRITE is
set, yet still passes &shadow to __filemap_add_folio().

Pass NULL for @shadowp when __GFP_WRITE is set so __filemap_add_folio()
can skip capturing the shadow.

Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/filemap.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 7c2d4ea1e10f..1e12e8f8064a 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -973,7 +973,8 @@ int filemap_add_folio(struct address_space *mapping, struct folio *folio,
 		return ret;
 
 	__folio_set_locked(folio);
-	ret = __filemap_add_folio(mapping, folio, index, gfp, &shadow);
+	ret = __filemap_add_folio(mapping, folio, index, gfp,
+				  (gfp & __GFP_WRITE) ? NULL : &shadow);
 	if (unlikely(ret)) {
 		mem_cgroup_uncharge(folio);
 		__folio_clear_locked(folio);
@@ -987,7 +988,7 @@ int filemap_add_folio(struct address_space *mapping, struct folio *folio,
 		 * get overwritten with something else, is a waste of memory.
 		 */
 		WARN_ON_ONCE(folio_test_active(folio));
-		if (!(gfp & __GFP_WRITE) && shadow)
+		if (shadow)
 			workingset_refault(folio, shadow);
 		folio_add_lru(folio);
 		if (kernel_file)

-- 
2.56.1



