Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62C92606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mOpMjnfp
Received: by kanga.kvack.org (Postfix)
	id 7C0B16B05C8; Wed,  2 Dec 2026 08:55:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7711C6B061F; Wed,  2 Dec 2026 08:55:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 686CF6B0622; Wed,  2 Dec 2026 08:55:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4C81A6B061F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:55:47 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EDD391C2F10
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:55:41 +0000 (UTC)
X-FDA: 85499190882.08.2221471
Received: from mta1.migadu.com (out-23.mta1.migadu.com [95.215.58.23])
	by imf09.hostedemail.com (Postfix) with ESMTP id 4A6D914000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:55:38 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mOpMjnfp;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.23 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796219740;
	b=MEYz4lsnUwN+nMDVtd/qM0njKzOiSSrXgx5rlzORyVQk7oavuXYLfD+MTZmhvM5h/X5FqW
	aiCejIVXBgrsXx3CpRYyjNw7Y1MER/ssBv0TLwtTy2nuehsFAzX8ctYwLlwHda4z2klhXv
	JiDwANmr4GkQpSAr0/2JwaFoHYiByRc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796219740;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YIzZU/8x2yLvEcoLpI2oXMEBqNPOimmNgOtGST0thek=;
	b=hlkBsKd4m2DG/RDeNz6zhhyin/okalJJ+/Ik4NE4UorTePTGrdjeeRU0PX9V27PtbHG5Sp
	M3xv6F7McBTJa4+O95bem3ajcNjTpLzEqvBrBhEQDBsUjEXPinUwtm2qEpdldpvyMmyQbf
	hTuaLgnKDtFw8JDW3jn81K/d5r9HKfo=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mOpMjnfp;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.23 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=YIzZU/8x2yLvEcoLpI2oXMEBqNPOimmNgOtGST0thek=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796219736; v=1; x=1796824536;
 b=mOpMjnfp65TYkhcbk97iZYGTcMvN8kMPJl2N8hWLjPaPTpRIAQHYdkTnf4cdwVtlE8a67F0M
 CycGdTPG7Hwh94ZYrqv4OWcyaa0+cUo/U1I9qaa51MkpASKA2MExwln/ia2phZtlGwpZmeSTnZY
 dGwjJPJFnUJL4Yv36PJUxrK0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 0a77c4c063ca3abc;
	Wed, 02 Dec 2026 13:55:31 +0000
X-Mizu-Trace-ID: 0a77c4c063ca3abc
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: songmuchun@bytedance.com
Cc: akpm@linux-foundation.org,
	rppt@kernel.org,
	maddy@linux.ibm.com,
	muchun.song@linux.dev,
	david@kernel.org,
	mpe@ellerman.id.au,
	ritesh.list@gmail.com,
	aneesh.kumar@linux.ibm.com,
	pavrampu@linux.ibm.com,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 2/7] mm/sparse-vmemmap: align page-table helpers with core MM
Date: Wed,  2 Dec 2026 21:55:26 +0800
Message-ID: <20261202135526.88223-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261201115651.3400202-3-songmuchun@bytedance.com>
References: <20261201115651.3400202-3-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: k7bizjtts6zpsqsizidxfwjjn359ddtu
X-Rspamd-Queue-Id: 4A6D914000B
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796219738-772309
X-HE-Meta: U2FsdGVkX188tM6EBvFMogpbceasiwK+NbckFDEIx+L86XKiF+wWjkXOFBbcyLg/3fD6B6voWbcEf+79tX4ECN3JomMkpq8azy1JkPHjylRUVVSX/Ph92vp8WdP3kTl+CxRNuKa10uEGtY2dTf5Wc7at8hvWlxVwCBDv+6Bgkv/46Ss8cSrhTuVNqyezOfV3/8t9wEVLvoKHH+JFkFxH51/r2orku9QkZ9PMs6VSERIicAQgDvH2lJsLkLBF3V/A2S5Xwt70olfTrrKva3IRgHBA4oFUDfYkWEmhebb6nKH09H7N2+Rs902rni5u7QIS4AQIlogwKewpKvcKwXe8ryEl3y1vtjQ/4sNrYiqSYYFORpt54AYZhHcXTz+AnqzEu+7P2aB0HOk/xY0pLJ5NZ5OtfRtv/NTAdtH5MJM00Fh9ys7Hnl4e011oM8Tc/bhe3pN3uG69no/2O6d8iLsLc3nXWSh43pOiDkGqBtV9CSf1e27g9v3mxPJNjeav5tvJ687AVeeMEJfb7pTXv0CN1Ym+rM0kVA4JDyc94PE04WUybikp6uRQlmzYOVMTpLm1n2K33E4vF7QEf1aqpwF04ASMyoW/+GlWQCaYx05eQ4fx2KxpRpn0syBEBetuyOQUPYiP5f3L8dJebqWC90B7FOWeHaiQ4LvX4fUJ167mvIayv8uJCAl1j20fEO4g7/SJnQT73WMmDi/ZB3t0QRUG5DqQ5pfupg6D6udydb0lmJeFkHIUvWPEWuLicqET32KyLc+kingjeIm10KTkGPFOmQ6B4z/CuRGJUq7weJwOqZfRIuaZCP/HYnu7vngbDPRkaurIL17ZFHeVYrJSxOsG3N2ZU1/+8gV22cdaj0l479D5KKbQMUhnTkW/CWHTa/TeFU3jJoknGw+M0BszV5J1cTg/VGmj9fCT04qgfg9a8ACnCT1pnpOc9gB+qlwqDjl0V/UUxRkYceil33iyHyc
 I/6F65d6
 /fSMM8UsNagkOUYWSbxF5nva5hEmSPKH2YeydugDVhv0W8Xq/+XKt7asTlNh600XJoG4ngC53h5VipHf6HpkmkljMebMjZ6qa39rQ9gI8afBb9b8Y9hVCGiQbTkBCoA75CIWk7aKaVA22RCiY8lJkJaRIkDcgfgSiNSAL49RtUSoQSXeqhdqKshdyG0njyAbrfxa4x8CGDG/U6JSS9qWDAwXtnZocGLE0kYcAK9H6z9mkYpe7Zmdy8+2CDJ75helHMsfxsMekzOW9RWXIi8N9TRM+V/ZZyUO6XFT5ejo6gqlETUMAu7FhptHugLqWN7eAtI84bahjAHSHjbN+C7SP9+EV8LzL4fj8WabcFH9j997poCD3UuUi8Y7MiuXQE65G5oGshgJqfGRRnujLbz/5VVgO4t0MGH1RjoCxRHDSO0K1T3L0M1Krb4X9RTm9/Yh1m35KUQKKjruHDcN1NfgfPgkJOuFwcNpOGlLBBIvoxR62KGa5O3xBOL59CmgfndpkRfR/h7I1SAJbxmBshFeAZAKd3YLCLT8e90UWD83NuEM+ONQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, Dec 01, 2026 at 07:56:46PM +0800, Muchun Song wrote:
>Core MM page-table allocators take a parent entry and address and return
>the next-level entry. The sparse-vmemmap helpers instead return the entry
>they just populated, leaving the following helper to derive the next
>level.
>
>Make each intermediate helper take the entry it populates and return the
>next-level entry, matching the core MM convention. No functional change
>is intended.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---

LGTM. Feel free to add:

Reviewed-by: Lance Yang <lance.yang@linux.dev>

