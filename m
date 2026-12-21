Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA8B3606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 14:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HPXi4jeC
Received: by kanga.kvack.org (Postfix)
	id 7285B6B05B0; Mon, 21 Dec 2026 09:00:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7002B6B05B1; Mon, 21 Dec 2026 09:00:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 63D836B05B2; Mon, 21 Dec 2026 09:00:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3C99D6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:00:48 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B4F9E41555
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:00:47 +0000 (UTC)
X-FDA: 85568150934.05.0D23CBC
Received: from mta1.migadu.com (out-54.mta1.migadu.com [95.215.58.54])
	by imf23.hostedemail.com (Postfix) with ESMTP id 78931140019
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:00:45 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=HPXi4jeC;
	spf=pass (imf23.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.54 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797861646;
	b=1wL0mKt5D6SlBj6VB1WW/LxrMOqdIojjYprtdwaujWT+6L8rRDe2NNgk39UQZemfQLoZ+b
	QIgECd++TYr/GQkdW9izy7Jt0oOAh5Sk6jWdSoUjJiVaUm6El9Nh/qEQAiHKs1/lD2xdA+
	edFQsD2kj4oMTsAvpN9AGgyRADyWCIY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797861646;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+qDLpaH0FbLKUF9e97Ixl+Zwk8DBHqnqfqBzLHmwoBQ=;
	b=Zq70OZXxEOCOtdXcKzRkqcWivV635c4DqXyrK6etMk9AGCvJ7xtKmc6Ycbxymxra2k0KNl
	mNX0/1hdfj3cfVdHEye7nTtSUr8BynvhKMMSgVEjlU2QCqQyJtg6RYGH1gJcsjWIqB2xcC
	y8seOckMsO1h1SfSgB/I2ppo2yFSttQ=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=HPXi4jeC;
	spf=pass (imf23.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.54 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=+qDLpaH0FbLKUF9e97Ixl+Zwk8DBHqnqfqBzLHmwoBQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797861643; v=1; x=1798466443;
 b=HPXi4jeCvVjFha8ubuIYpmBZ5ezDcxg1l8HcDWtYpQBXcTFxqkWmz9nYeXlL9ryOXAnuDheh
 jZu+7heayqYblkdajWiWcYlmpM2LmhHFa4YAXIG2kD0tM9ukUTlkPCdTgzxJGKVJO5p5QkzCleE
 7x5d0IDCOZifn1cNDQNaWebg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 5ee0190c104cbc56;
	Mon, 21 Dec 2026 14:00:31 +0000
X-Mizu-Trace-ID: 5ee0190c104cbc56
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vishal Moola <vishal.moola@gmail.com>,
	fujunjie <fujunjie1@qq.com>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/3] mm/filemap: read ahead for mmap readers that move backwards
Date: Mon, 21 Dec 2026 09:00:20 -0500
Message-ID: <20261221140020.40770-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261109-bug-mm-mmap-readahead-descending-v2-0-abac52890a9c@linux.dev>
References: <20261109-bug-mm-mmap-readahead-descending-v2-0-abac52890a9c@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 78931140019
X-Rspam-User:
X-Stat-Signature: ho78h1i89957xts14ptf9px89gd1hs8f
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797861645-433162
X-HE-Meta: U2FsdGVkX1+55LPhf8OVFlfB/OSozBBlwkul8K3kEhPGYFQTxfwO8fHL603l3TMWbr5WlXdyCTMuEi3jdNNFVySR9wjwmTYBXLE54BEnvi1sNbkw7pQIo3QmRjM8cdHQm46cNPYx0oHxdX+8S8reIAYUItvzD1GoP3hIHMMxEN27lRPYLy0xxpZuVdQWAy38WNn6enlHkleyfcAh5kBbQHD3zdq2w8ctMS7b0dV2Hd5CjRJoVC3lQQDyCfb0pdF9xNUXlcQVIZaAxHjxiJN61D2wcygz02YKoAOifsCHR6lLb5xxGe62McG2uhvFuGQU5Z20lOHuBkLBa3+1FK2zu4XVp2wfMu286NurNeRLTId/jqwXN8HMzelTca7+OD7vOD1TZwNGdx/BRIZaykAZgYxS1pnwPfwYrQ/QI7ZalRAwe1wRu8zg+7thKQ8UvhrCIlmIbvo4rlCNQkraiZq9xAqV6FPNa7oVnt41o8kCPuwewVB38ISCGdwE7tHOC1C1Auv3OguLc8C4x4wDgXJE980xDbzbXpFujBLGWMy2ju4wFOnJxKTyVuR8YATBCmrNe0YCBpy8LRdcmZRRg9IlYc0nfrwqkJsqDkArQ73ZubP2UeE8PDU/saQ7s+P9AGmPES4GrxHzMFiCWgABJVIc2eVTdUFqZ2bzLNClZwZJ5C8b5GbrP0Uq+8eSHGU7B572h3tHVslXgnji8YZjFTBDMBXIB84GLEEw5nHR7NbjfLEGXSzOL+Ij8ph90nBld7cDOD5ocUZw0G6fEw7AN8Tb93BjHRqJRx7qUvkMJsmOiHI7JUF/9GMAWMdCBsRovRyeoTOjsRmsZTWo19HgM5NPLMMSeFF0OaJCPsULC+J8wXras2lsJuLEcZhVSPyDOzB8FcS9R55V/3aGVUz4AvwrMl18kwRJxVjGk6v5QX9QvBwpodgBAjUvlkPUjuENbDHnVOv7ln/Iz8B3NIPni1h
 uOtj8ozZ
 i1ykROB5Zdx90JoRDRfpQWowza6MPcbgyiUVLOJX3aoa/L86mfcd7Ne0VQHBisgdtSzhFQtlaoI3rVS+QXdUayMth2SiR6wVLy3XrHmkvEnJz7S9r9wx7roRy+oEwdtj0Aeyo8ygM3HLx0ypKCn91eCQRmwJ8Vkcdq3HzCXdKU04mUUXDV1yOfmh5KUUvyBGVKGdrBvGENrQj0k1NDSBj0fb+zpNDAGprLS73JX0s14BaYaRh+OP6EGnkHvDBIfvJ8k7eMlw7pofPn2mlS+JJ/7C4TYgE5O8n0ikYn5SeqRMrDCIgb39BqZby7eZ2Vid0nOI8v3Bje/pRW1HdTfO6Hviutx0++xtNX25hHmdfxWtzLQqt09gINIK+VMYN3NjR/VbYBlXM2a0tzr58uy3R33eUf034BsTM34tYsVQKVnleV2NCAPWhyXIxAlkTIR/9rwISJgLRhmzHm/nMFzYQV2WE2rR00+p02tmp1NPXx21HWU9Pok/6oGiOWiXBaWwRmNnJtU+Sli81wws=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 09 Nov 2026 05:34:10 -0500, Qiliang Yuan wrote:
> A reader that walks a file mapping towards lower offsets gets almost no
> readahead from mmap faults when the mapping asks for it.
[...]
> MADV_HUGEPAGE
> became much slower in 7.2: since commit 0b9c0aeba938 ("mm/filemap:
> count only the faulting address as a mmap hit"), the PTEs mapped around
> a fault no longer count as hits and PMD mappings never did, so a
> backward reader's mmap_miss passes MMAP_LOTSAMISS after about a hundred
> folios and readahead stops. Each page after that is read on its own.
[...]

Hi Willy, Jan, Andrew,

Gentle ping on this series. Patch 2 fixes a regression from 7.2: a
backward MADV_HUGEPAGE reader of a 2 GiB file takes 42.23 s on
v7.4-rc2 and 0.58 s with the series. It still applies cleanly on top
of v7.4.

Any comments would be appreciated.

Thanks,
Qiliang

