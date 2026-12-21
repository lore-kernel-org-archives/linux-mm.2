Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A311606A601
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 18:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K2PQwpSB
Received: by kanga.kvack.org (Postfix)
	id 927EE6B05B1; Mon, 21 Dec 2026 13:19:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B1486B05B2; Mon, 21 Dec 2026 13:19:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 77AF06B05B3; Mon, 21 Dec 2026 13:19:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F0E216B05B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 13:19:44 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5C2271A1602
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:19:44 +0000 (UTC)
X-FDA: 85568803488.09.2C8D503
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 967A1100012
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:19:42 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K2PQwpSB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797877182;
	b=v7hK/DjdMBqCN/BH8ptPPF912O79hVVbeSRBWomZkI+NzhbByAK5tEt7nE3jeLqtwqHh34
	QJiV/NruVYOjM1WR6tfpdmF+3omuzkDO1v3lG6DPaP6jrZuV1u7ZNtzGJA6pPOFvrvxTO/
	gCJxXvOhaXvljwK9ae6xBg5+3KnpmSY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797877182;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cCQHB3V/rbxgeum8jcXZXC7xvn9pjkfvgG10+V559UI=;
	b=b4DgOUzBmymd4168EHOXBqNrkR2GZdXitG0U+9B2O+R5lXorBU0HtZVvzqbtroBsgEsJA/
	5ENy8ytr1fhW6piWvUD+w6pLeHy3cZEmGfdcJn6iwcZeBXGnMySILRoxa81qYLrFh0/zEC
	vfqh8F6IkMxgE/Ahmg0YNOBfr48GHzk=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K2PQwpSB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0A1DF61D1C;
	Mon, 21 Dec 2026 18:19:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E61561F000D9;
	Mon, 21 Dec 2026 18:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877181;
	bh=cCQHB3V/rbxgeum8jcXZXC7xvn9pjkfvgG10+V559UI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=K2PQwpSBywpjJla5HRRMx2Q5vCW0j7Z7Iryjguy8r7HSXgy5FDj4CI6ccTUM7M1zn
	 FpEy9v45oZzR4rArX5qreG1RiN3TIm0EBvCQIGEJxnWdbx/5C2g9fvS39+YqIoAtci
	 87CVCgElcrboI1AWgh4d3S4cqMESrcNp+UsGNIgSrorubM3aedDOe9V8Hl8rxyzU+W
	 53mqn7FVgliPF1nGQ7dEvMIFpTP09TkEv6Qi5zpzxmBV/hKDEFMxNQeWjI0hpZl9ua
	 9c732e1HRgA5aZ5PfY0xZqwbAI38qAIV9tm1FOW1DYfrvoDLKqBqO17G2ygelbDW6r
	 OPW/5xcgvm4aw==
Message-ID: <a156a318-1dac-4ae7-9505-4ad434238ff1@kernel.org>
Date: Mon, 21 Dec 2026 19:19:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] mm: remove the raw PG_referenced setters
To: Zicheng Wang <wangzicheng@honor.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Baoquan He
 <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Matthew Wilcox <willy@infradead.org>,
 Jan Kara <jack@suse.cz>, Hugh Dickins <hughd@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Ji Zhang <zhangji1@honor.com>,
 Tao Wang <tao.wangtao@honor.com>, Kunli Lin <linkunli@honor.com>,
 linux-mm@kvack.org
References: <20261221021644.2890982-1-wangzicheng@honor.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261221021644.2890982-1-wangzicheng@honor.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 967A1100012
X-Stat-Signature: 66f1hqq8pacs7u4xee41aqipg7fwhod7
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797877182-195968
X-HE-Meta: U2FsdGVkX18QS2aBYQMNiNptYzqIJ/4pf2PAtKsxpQ6aJ7NdMlUe6U+nZ/4Nd4UFR6bsVLjPU0KOM/2C5ZuR8Y3n98qfp2gySMLMwnaI17T0jvPRRMib6FnLhQwWl9/6edm4Qr/+pTpW55d3uo70e97gf9fxDU1BFxzalpfIXro23aEAHtWQQAjnt6u9gzr34VxwWUAdfmExLHC4hHtllpkfaHduFa9hjYBNz1wnc2jXQtqwt4u4r5F1097AwShZvzGaTSoK98WfAMw8FGg6m+OzwX7So205WAmXA9lytkxfQeSPiytQ7+/i9bVVnDnHdHfQhvF66THrPqMjVvkhR6EjdeU8fOF0I6Lff6CLvbTDAoWwpiZy9uzWUkOPQLMLL0Id8WlZv8H4vRqHtNpx2pyJkexUoosFH23rBesfW3Y6/9LAvGQwPDND2gq2SjWYjnJ8ZRzv/Vfmkv0iPWmgyytzEe6VU/VdAMeWJDa+2LMLBtQG1qstOA2pXOWtv/1O6UUkDDC1UgHQuGklG2RIKJTcg+UZpnMxglDxdjtR0Ot64Oy2ndP0FJb1DJbxbcEffd6J0LyUbsVq8zDO8RNKA008D94+1oIX8X7t2EYaJt52+JT0R/bQCvNMHhQTwaFNkyRcyG+FeraB4TvTzcJJwuFSh4TZRruVn5Vhf5Q/koXDyEbZ5aeYoi2Om2IDDVdb/IDrTgKDPGlVSIM5YH60psiUehp3QginrWkTl2YimQLZapaBKG7GAk7ZvKQ1NKY7YhbHLtkmAXpaWcIIvYNpa5alXOHXBzWhhAuQzdRl9iNs9kWdMnJbfsbSQQJwhkAHS0cWrZlSktXK0inA1JAFQUhQYtvizA0XwyooO52DTe2zPyukQc+h3VNldgSyXfeBAp0r3XZrcYUX+Vhvda6EKSSTfldZKlJ+c7DPVGs5DOBBdfV7Vx04cR/FTztRRqf7MAfsQ0R5hvLcCrnrIoQ
 pAyokwo7
 b+9hpj7oH8CTAqhGdF4FRzWONCkbeiljkcr3jj33rU4bGIttTfMkLFS7aulGYYmS/9H4SS0/VZZizWviUZOwBG2Rms9oMtwdksOC/JzTm6n97QDIIvaig3tBNpiCacDNnkiowToKfb8bsEGkIIg/gJ06ZU9jwpPj4HcgZ/4kC2jqSemaKw2aSSuAf45kSnZVsr6NVK6Ro+yTi6UqYJeuPDF3DZGnD2ZbFs/Wo3SLXV8+rhCqjOpxhR0fmqkhIHZlB2SiIG4yw+/Kp3eopWyu8wnck1tFiE4DBuc9OhoQyWMpW2cnL23XsJWw9PE3rPsM0lXU3BfEZtx/65+sFIfLfQgwUkKsPQFC5DkysQzg0/sxBRY1ehbQCTmaZG8Nuz8sN+4ZIEyO2ESOYJJ66spmloEaZvMQAXPqrAAX5nisVrxXn+Gzq6U0xjh+N3qMb+s6pAuzKGmxvCIp55jy986DDTme+6zQvrFGXohaasMG2RoDXhLF5pOuWLYlfwGUNwbPR5MCi9rGxTcZ2vcTVF8O3xFdlPAN0S21A3eCgv5Tmva5S2bM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 03:16, Zicheng Wang wrote:
> Under MGLRU, PG_referenced and PG_workingset are the low two bits of
> the per-folio LRU refs count, so both bits clear does not mean the
> folio was not accessed: refs 4 is 0b100.  Treating them as independent
> flags has already bitten twice [1][2].
> 
> folio_set_referenced() and __folio_set_referenced() are the last two
> helpers that write that bit without going through the refs count.  This
> series removes both: patch 1 converts the shmem.c caller, patch 2
> converts the other two and splits FOLIO_FLAG(referenced) into
> FOLIO_TEST_FLAG + FOLIO_CLEAR_FLAG, so the other three stay
> macro-generated in page-flags.h and mm_inline.h keeps its size.
> 

Please resend after the holiday season [1].

[1] https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

-- 
Cheers,

David

