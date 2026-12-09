Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60D3A606A339
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J95Mhp/V
Received: by kanga.kvack.org (Postfix)
	id DF1CA6B05BA; Tue,  8 Dec 2026 21:26:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC91D6B05BB; Tue,  8 Dec 2026 21:26:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D06666B05BC; Tue,  8 Dec 2026 21:26:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B0AAD6B05BA
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:26:08 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 33207120299
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:26:08 +0000 (UTC)
X-FDA: 85522854816.29.6047D31
Received: from mta0.migadu.com (out-244.mta0.migadu.com [91.218.175.244])
	by imf17.hostedemail.com (Postfix) with ESMTP id 2D9CB4000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:26:05 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="J95Mhp/V";
	spf=pass (imf17.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.244 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796783166;
	b=Fj+onhIGtQhDsU//3nK7DQCwRKk4hGQK8/CzYSS8V6IK29uPBGJnGRRK+rocGmZVu8PrQG
	Idg/nLevvEO8SjzPAeWVaDKQZWEsqEBHEuXkKTk4uHb9slGizxtjhA9dKi+HKif6ABZM4m
	ivNgBR/IwpIWdaqk8haNeUf+N+dvTsg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796783166;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CYwb+r/NCMiqjGNQK4gli0n1jH3nRw9dLQ/gByWBXoM=;
	b=Ksr9QZD89n80x9UycPykS/69jOn4ph+QDAbjbA5Y/WFaAYOuSKBFRy70mtk/tYe4n99fXV
	CErOOkYhO/jlLuQVMD+v9Jr2VmSWGXhgb2f7g615eoAyzUZ4fzfiZ7ySyJ+fKJceCXIr/C
	UkJJc3lUtRmjn5lMhcWxNebAtvPnDUQ=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="J95Mhp/V";
	spf=pass (imf17.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.244 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=QZCHLQ5vz3ac4iwizm98RflhI9UR9+iDwuIDK7PQgvg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796783165; v=1; x=1797387965;
 b=J95Mhp/VOKPFAdZLfP0HEH0ZSfB1n2hP7vZAkF5LDr0K9yCntGZexMg9h8L6dLwPmZseExg8
 KRjVfP3yCuNaTQdjh22T8QjFI+AU6cZvn+qNT5TwEGZw3KAj6nIq83WgefRqcluN8n4jWCz4xfd
 YWpzC/FSsgrsIJ/00XItav+k=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id cdc3d0b1955d12ff;
	Wed, 09 Dec 2026 02:26:04 +0000
X-Mizu-Trace-ID: cdc3d0b1955d12ff
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/2] mm: zswap: Rename
 mem_cgroup_zswap_writeback_enabled()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261208222554.1468689-1-yosry@kernel.org>
Date: Wed, 9 Dec 2026 10:19:49 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Harry Yoo <harry@kernel.org>,
 Nhat Pham <nphamcs@gmail.com>,
 Chris Li <chrisl@kernel.org>,
 Kairui Song <kasong@tencent.com>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <A4214A13-0A66-480A-BC29-D1A6B59D3598@linux.dev>
References: <20261208222554.1468689-1-yosry@kernel.org>
To: Yosry Ahmed <yosry@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: tuou3186bej83u9cdihi4xkhux1isq4x
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2D9CB4000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1796783165-319182
X-HE-Meta: U2FsdGVkX1+BJfj0uO+CQKnpmv+NPA42vmIt3lkVHsGkC3xLJsYt+lIannPPoF+I/s32jbJn/F0M3kviwqjMJOgfCTdPdsBVdMKfyB2hohEkE8OEoBzKPUrjA98I+eFMPYrzeSpsJZNBj1SDT/6lIOdsSLMW37YjXiG8Dqt9WV3b2zNK4oEVPyOS+73Q0u4/eafSkJEzrilvnQFAIiWkZY+J3mBcCBICJddS1JHKH/lQFc9JlPSyWPf4o5tvE/iqrCHB3xoLAxToStpgBdh00pqQkKLXmoCr2+PCvk/wFVlRZJ8nHNAV7XMf6dtRv/BrNA4uqUgD24GJuuaL0pvahET7mTiEQYVr535I4kUGAA0XSZbKwsx0RpYcsWNUh13bSUteEx4uoDx8b63wTR5eGXGHHG6nJ7DrKUXA8gVotvFbp0jn6gSIQyPr4th00CzFixPzC1OXGVj1E6blDUKj41T4l9ZGhqXwCEVKT6oQ3d4906OKftivVqJ6BxIJfJZNSGgTAh+xCo0wL26LQQkWU4IaBAdqMNMabDI+Hgrf0AyMXmkOobiwOrH68D1drPN2JqtC2/Qw+f6M6DS1L6jk4DWNSP4HOMbCXTd/vpopXE2+Ta0th7ydwkNRna0RA9VKeSCAGsqAsbrDr6l1iP4DpxwThEAAA34ceEaMwSSjbjf568YCYhfpUz09AC7+JZjx+BWqtI917uBZKv9NFSgfbdkNP1OYCUqcrVOLEWC6TRiA/unOFUd4Ua8RQLH+74s0D3bQhT3HEzX6pYiGTc2rFumWl18hy/MdhPuix8CckgoiglFR4V/D2hMohDqHIpECIV18QjsViwemDFMwSNsn1JKTG3zJh7b1QpGDff2MSqkbI8etXPg6iQOg6d1G2bXLwpgIAb4apGgkg8oxdYqXWPRdRPlF/c0jrsuZtze5Z7eQAT37ymw1FF9Pqveua0bFJ8yTCVyerN3YtS7vIZh
 gATb6InW
 QBxttf5tgWEeuoHOGnSd1UFj7KZJZ/aEyjBUqJLp/9gOyMtxhAjQdhrIawOmKea3lxw0rItYFCUWshBQmp2M6v1MDHaMn0oQTv6A6LMvyCn9FcAfPw6ATC8d5gSP8wAeJD0MD2onYf27ZHzLtOocPUDfqc+X6/LVLbDWMnCIv0wTyK0oP7MpKXqtD96wXy9GsRPqGjj0fsY98YcBBAq8jO9jnmAEF6p8tchYPEcXwEOs/EqTWn9iprghB2fTQOyR+ght1hNQUDAJPAc0qUGsvozFhTl27s5HLiofSh2cZH4DsmCqadYxwp+FrZ5DFrZQqA/a4Sz9Ckk9XdtfZvhNRsLJwajuItwa/fG8nYcJJFBt0Ty6JNXrSnbtQmbYPJj032xCLpETHaDUbRDZhGnHqlMaMbjVEh2tgPnxqcdFlbqLocCvdUyG+tjxkaAfwhsIIDtB0rEvq85wGcP26B2SrrYTlpxtA/sxzeJChwA9vNLcVQHALqdyS+T9eTYYCf8HYGvi7TsQpdwHuYFwnLPagEQB9piQ91uD67RE4AJ6J7gkhpng=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 9, 2026, at 06:25, Yosry Ahmed <yosry@kernel.org> wrote:
> 
> In preparation for adding a folio_*() variant, shorten the already long
> name by replacing the mem_cgroup_*() prefix with memcg_*().
> 
> No functional change intended.
> 
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


