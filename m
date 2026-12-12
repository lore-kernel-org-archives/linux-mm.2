Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0EBB9606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 07:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xVP3wpD+
Received: by kanga.kvack.org (Postfix)
	id 2CFCC6B05B9; Sat, 12 Dec 2026 02:22:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A73A6B05BA; Sat, 12 Dec 2026 02:22:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1BD9F6B05BB; Sat, 12 Dec 2026 02:22:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EE3DE6B05B9
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 02:21:59 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 880D4140C02
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 07:21:59 +0000 (UTC)
X-FDA: 85534486758.30.103C45D
Received: from mta0.migadu.com (out-202.mta0.migadu.com [91.218.175.202])
	by imf29.hostedemail.com (Postfix) with ESMTP id E303C12000A
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 07:21:55 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xVP3wpD+;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf29.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.202 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797060117;
	b=BNEm43VkleppOyIfZA8mmne9JX//fVMP4EJ+010ECS6qNevXFqSUN32vfb5/QjBGLg0LzW
	IcQLRi4b7Bv3kFBnhQTNraKYhfkUmwMaCImA0D+U4j1MBPtHDO1yXL6yfYGmRVLMyXA/EV
	wqpOfZqArXdffrfZoRuG6gpmX/aJv3U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797060117;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1np0xRBBaSszaLHXVPRE1SyzOPTGSPc9DV9z0/COqBM=;
	b=CjcxMMN38YSj1m77TqUv9iIkROEgpxmJPlbqdr3RA+K5vgYECfbxbilVrYYSP6fnClBYXi
	yew7QvN8NC3htl+FMy5b09TUFDftKiIx9IyQN7pnRQq2GM5AqDcuppjnzGf8d6E5nALVg7
	mEHxehemw68npn/vQQy2HBVGO7kuum8=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xVP3wpD+;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf29.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.202 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=1np0xRBBaSszaLHXVPRE1SyzOPTGSPc9DV9z0/COqBM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797060110; v=1; x=1797664910;
 b=xVP3wpD+r362ha/ZDaHjmtQWiw48J+/2Ydj0QQk7QZQz+UzHauP8Fz4t7sD3t6LMbae6dGaH
 UM06kkCLIVhHb6Nt5SAawUJUwWsc4px/gB8+c2n2qT72UC9dq1jqw9/MUJaQu/7r/k53Cl4sN2z
 fro/w3w5dStbzMoYm2Qys86A=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id adf6b558e55db7ad;
	Sat, 12 Dec 2026 07:21:49 +0000
X-Mizu-Trace-ID: adf6b558e55db7ad
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: hca@linux.ibm.com
Cc: akpm@linux-foundation.org,
	muchun.song@linux.dev,
	osalvador@suse.de,
	david@kernel.org,
	gor@linux.ibm.com,
	agordeev@linux.ibm.com,
	borntraeger@linux.ibm.com,
	svens@linux.ibm.com,
	gerald.schaefer@linux.ibm.com,
	luizcap@redhat.com,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	arnd@arndb.de,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/7] mm/kasan: honor page-table allocation orders
Date: Sat, 12 Dec 2026 15:21:42 +0800
Message-ID: <20261212072142.54579-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261210115613.2684136-4-hca@linux.ibm.com>
References: <20261210115613.2684136-4-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: idzowyitsofiqp68w9fhfquffu7qtrf9
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E303C12000A
X-HE-Tag: 1797060115-185437
X-HE-Meta: U2FsdGVkX1/G6g/ip9PxCaRwfRryAPt42e728yNqd1+i4pqxlds4T71kB6p3ehIf0xGHQXALEoZneE/ixZqH5pYwF6JiUCwvJMSqopyg3alh7vU9hM3+GEP4eH5gEvhFDEOuAvFXKiPZUm44ZMze/YjAdMn9reV2Ngx02w5Pf5NRGrTc5bDACAXbgfZzn+VjJxVTQ29oiXk8zVQMhMMw7hzeTlpNsk7udA7Gboln9Rwu/zu41qDOXjEkLAAB/tlRyC39/gJ39+ZfSMOL2LhnSuiuKTpJUPLlqGdbEWLOBRXv/zU8lAEeij9pCYMCMLxn/KuAivgUzv2czk56yGDzAAnfd3eDgwV/pMGlCvGgWs9YZX2jNaf/3Y7GQv3UeLN2m8Bkcbj+d6lL6kMgjLepjWxS5aZNMuUAKyjwOiiNOUZgAU9fRKZErPA7mY6QPQVU/yG9EDyyIbH/1MMY8F6+sAP0gLD+a5tQ3q2r2MQNdO7dCP/N3HDbr8fvsfDI5xG5053IJ74y6GJMx/we+TpD7ZhPVwkoiX5sJ+EMIQ4w3ptT9S1JQfubOhwQd5I3XbNZDxe4jkgGaPkuVO3nTBUbsqGXR5GAj6bcdRym91B5eE4y5GK9Soyu8q53w3gOq7RpXLOuHgWjtxjSVIhjlpMVjzgDG/DvGQqQpenL8+Vjp78Il1XULPEhxqLu/tPQoGtVK5xRhhoNiwkiVJUmPI7VmJDWOlwClzd+dx1ERwfNI+53ZMmVD+UoF6gbdPisBF1UkLE4kF7ai2GrcAGmF1qxZECCk5048uGvRMC1CR0uiuqh1s4ZIXRC/rjPlXx3cn4kC40xcw1QFBuWAggRrSEKcp46yMjhTSFCTJrY+i1eoBPUeYOoxQL9hBXd6yLcbn7kzdBBM+JlHwkAn5RtEdIsObQnDg23JXhNhgGQAqZrpCjZ4ILGnGwWZWK9tZpZvIz4nshO1GIEY6xHILTwvbM
 s+7yBydS
 WEi3wNv2NMMfQ9fdhpkiucRwttKjnVyWLmoWNbHSytO/4yvN3LxOzNbG+cS6F4vIMw6rnQyffQ85UgJ8+hQc86em0l6xp5p7ATvM4sjVYlPo/xCq/Brp9IF9ieqsx3+u63w8W3qZqdTkGW6FwNAEPKm1vGYit2zrdeuCWk6TVQBLfCBqbre4QOqQFDmHhEwiRUEFO8tVCJJi3CgTUPOeYZyXqiVgy2G3fRuTKBGoV9DOydfEI+tzpXLwycuXB+em02msJwcKhcJ6UdcFVni1ZvdZ9/ghEsTjkyEFJkdVjuUq62RUpe5Swwpw4NsB+52llK9Q4NXiEGajnseDVMU/8ayGR85edUcp1Eqkwr0tgbxtBXcC7rtdfOxO44Y9aiai60UwoX6kdTmo8gKz9oETB4akUEGF/JqyKXUF4Sa2qk+ioK9gRdV4pDb0CsGcMkk7xVJdLA/SKEG/jBeaLwkNHfA/8lbcasjZIS69x7IysRv+7U2uSHnMuB/2juw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, Dec 10, 2026 at 12:56:09PM +0100, Heiko Carstens wrote:
>From: Muchun Song <songmuchun@bytedance.com>
>
>The pre-slab KASAN shadow population path allocates one base page for
>every intermediate page table. This does not follow the generic
>page-table contract for architectures whose tables occupy a
>higher-order allocation.
>
>Allocate PMD, PUD and P4D tables using their respective orders and
>initialize new P4D tables like the lower levels. Architectures with
>order-zero tables retain the existing behavior.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>Tested-by: Heiko Carstens <hca@linux.ibm.com>
>Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
>---

Handy that early_alloc() already aligns to size :D

Reviewed-by: Lance Yang <lance.yang@linux.dev>

