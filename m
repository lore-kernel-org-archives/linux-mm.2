Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5682606A326
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 15:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RSLu/HSz
Received: by kanga.kvack.org (Postfix)
	id 857516B05BE; Wed, 16 Dec 2026 10:17:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 807D86B05BF; Wed, 16 Dec 2026 10:17:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6AA1D6B05C0; Wed, 16 Dec 2026 10:17:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4A3316B05BE
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:17:31 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CE0B3A0AC3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:17:30 +0000 (UTC)
X-FDA: 85550200260.08.007B0E3
Received: from mta0.migadu.com (out-214.mta0.migadu.com [91.218.175.214])
	by imf25.hostedemail.com (Postfix) with ESMTP id 59312A0023
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:17:28 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="RSLu/HSz";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf25.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.214 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797434249;
	b=Csxck2+trY0ZmFSk2Hjd1Eb/fhLrJn8Ad44f7f6Re0MGhX0azP19toG/ia3QhcYYBndIve
	QMeadFxVlP7Uf9grxzJDzXxNA2ysAv6SPRSaqSlmZo/SLm+LGwESYMD3+MNnw/m0/P5l1d
	GhpXPKA+3lOvHUOzUZKJJ8FxnvBCGkA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797434249;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KuuQCa2xdpJ+5kCW3bNWTYFJJwboRToUtKdkdNSq4XU=;
	b=fLCPa5O7UOl+Pfqb8nxGZqgM1geGvCA3zr2u7XWYaD6jsNrnAULz19oFLuoWtYElvfVLiA
	yjRtSSh5zUz3XMNPdMJUnzaq1Qar9eBUqhLTaEXmlAb2W0GZcZqqso1k98qocJr+J2FmAh
	T8eHmBca1UucEWEjgFIED/9nYYm33Hw=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="RSLu/HSz";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf25.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.214 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=eC069WzIYnQ6x1Y9IdHLnENP3R/7smRA9gELSpg2hSI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797434246; v=1; x=1798039046;
 b=RSLu/HSzZpqYIRgyh/VvADW+BW/ERan2tgrehaQ7kItG68biUdQpNAdHZTs3EUtauMqI69Yb
 5OUYToqp06g4D1//8jjJMkChis26EthxSWI5OhF3AFJIJiHypvdV8WKoKEzgCJQsHlxRn2G8Edj
 duIsQ+LfWsW8/6Ldr/AUVK1k=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f96e16f31eb99941;
	Wed, 16 Dec 2026 15:17:26 +0000
X-Mizu-Trace-ID: f96e16f31eb99941
X-Migadu-Flow: FLOW_OUT
Date: Wed, 16 Dec 2026 07:17:25 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Kairui Song <kasong@tencent.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com
Subject: Re: [PATCH v2 1/2] mm/swap: make swap table allocation more reliable
 for defrag_mode
Message-ID: <ayKrbJhFCHuKVS8i@linux.dev>
References: <20261216133440.3663947-1-joshua.hahnjy@gmail.com>
 <20261216133440.3663947-2-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216133440.3663947-2-joshua.hahnjy@gmail.com>
X-Stat-Signature: 9bbgxbfpra15t9fdqa1hkrusjcrmfg53
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 59312A0023
X-Rspamd-Server: rspam07
X-HE-Tag: 1797434248-792337
X-HE-Meta: U2FsdGVkX1/yVURP8l2ZvVbbTFFdbGk8nNe4McgHWoDbYLZdx/O3jfgNulhEwC7SpTcAy/Zy4COBRzicrYT/Oy1gPOcgP+YhJdNGxOTB/Fd3AmxJbDxa+2+DhOkNDja8tNlyedonXsSjZTh/6fpwd8H8Dq8Ve0qZ46zDpDnXUDr1K/rFJcrJMbf2VSoTTNUfZonxhY3tSq00pN+ZI/sWuGKo1rT8wGRoqIUYFDnX7hEeeulqOXC2+nASQgsarqnkLUEd/MAvYJy7wIsxnU9M0jXvNwgT/XqyxtZt9xxKe42rmOLQUMKEJ/IL9y1ye/pF7/E854WXmq8Cd7+MgOMHKD83Ljxn/zlsB4hGhTmH+31Vsk029v4Lla4p3/ciKez6Zeqx7M/YgoipkVrSnJhdl0RBvM29QugGPfopQGn4BoHuQ2CzETPhljkgnvdapCXSsRa4AVhAXj8jkVkbc6eAHRilL86vRpidpKByH7B8ROVTQRvdg7KXRDjKOhNTZd3EdpfUBqmJaxSUWfsVTxZ+ZZQAjv53883/XPLdB7Ft93ShsqzIP5zlx2ASc6PHLt4LWLjqBjkHI38/+toQrvNOTPi//5DAk0I7qliRPqeE9DtZdKlWouVz00/O1KOtW1OxpmBvCNJ436oVU/RpUWik1oVEBq9ai26HfvacRuNAjDty6VXwXUOLSSi9GP/xWeUXKDQ8Nb1GaE/1p7w2o+1xcVSBQnxkwKnhAfLF6oxNCEkCWopVptZ2P1vj9xSVtgBs/8CQwCl6q/bUj4xt4QDPgsIYcby/QkjqIHYNV04AosSGG0eyBQ3Ip56LzVJUmbGS4+SFwNO03eKYczO9YaEbVu6p/+tL3WKQVY397XjvdRSPKTT+8wBkpusWZY9BVPanl++VKXCorcqFW5kH4Mffn8d92bZfdETjtBcenvpnYrXS+zZ36mCMcbKN9rJ3B7IEapgpB0Fs3M8vQmKz29F
 at7TzNOT
 VaspaNxpIVhL6YjZhBx+cnF6eEERmPCnMTxBmqCRLBR4s2WBVxiUNXL5tei5yKbFCAcnnXpZR4Tc782w2S517BJtYdy0eqJcIj3ot13m8qZtsAOL/bTdG+AhMa7SEYSiYkxu3WtSJWz9y5tUpbQ5DjxHQalLq1xCW80qH++Wt8W21xtldi244O4dFhAZEmJOkQlkp6SQi+ONibDSJeSNP4vKjfCxPYxh7L7Eh9D4aBln2xaGERoZscZqRAgSfD++sNAsiu5W/e2nzv0mAKmWl7ztxUbacvANohLw5wT+v8hN0sLqM9ty0G1WyTDICK1LCc6u7TsUHxVRzKzJL7RYsw91lZ2pOMq78sA4d18AvgXrvXTknb1VuBd9GjE5Bh4gW+ItFM/k+XEmCWjwbcnoZtlb60dwDvQkg1jXAZZIMwt+a4+rBOb3tC9fvRCOscZzsMmP3/GdEFrfk62g8LpjCdj45/CSCEX8vq33BYMfwDFK1/R4VroTih9DR7EDsbgWX0ECLT8Lv39aRj/BCdlVpgG1C6wbgJQ31F0SxYWgbI5vEXkAHHuxr5ulo0cH7xkyRadF0ewpOAG4uiBd/kVV9/UiKsU/CCFNq5gnkMmUHTTejLwIJ1nNTgoWimyFfdnaMY0fT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 05:34:38AM -0800, Joshua Hahn wrote:
> Since commit 4c0ed883e051 ("mm/page_alloc: fix defrag_mode for
> non-reclaimable allocations"), allocations under vm.defrag_mode=1
> that can't reclaim can only fall back to other migratetypes if they pass
> __GFP_KSWAPD_RECLAIM. Because swap_cluster_populate() doesn't pass the
> flag in its atomic attempt, it just fails whenever there are no free
> unmovable pages and no free pageblock to claim, even when there is
> plenty of free memory that can serve the allocation request.
> 
> Use GFP_ATOMIC instead of __GFP_HIGH for the atomic attempt, so that it
> wakes kswapd and can fall back to other migratetypes under defrag_mode.
> Keep __GFP_NOMEMALLOC though, so its watermark doesn't change.
> 
> In a VM with vm.defrag_mode=1, atomic attempt failure rate across 6M
> attempts was 99.7% without this patch, and was 0.005% across 20k
> attempts with this patch.
> 
> Fixes: 07adc4cf1ecd ("mm, swap: implement dynamic allocation of swap table")
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

