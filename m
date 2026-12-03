Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46044606A68F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFxKVDiP
Received: by kanga.kvack.org (Postfix)
	id 58E336B05B3; Thu,  3 Dec 2026 12:15:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 565C16B05B8; Thu,  3 Dec 2026 12:15:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 47B966B05BA; Thu,  3 Dec 2026 12:15:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E19EC6B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:15:29 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 845EF1606E0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:15:29 +0000 (UTC)
X-FDA: 85503323178.11.6347B51
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id C97661C0013
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:15:27 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FFxKVDiP;
	spf=pass (imf21.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796318127;
	b=Uia7TvK2KaEIQKsotVprZfZrDTSkOSTNKfMbPGt8Lgfq+dwbFnxWxAKHLMFVoumEIXOInp
	yjRopJBsslJfGYInvUHc3KKkx5XXdrgevkkcNFx8VoOgUTbU1N2L0Ppxbzqk95LgoDmgmx
	+R72XD+JSe7b2znyVkiz/6mmAYgq864=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796318127;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=msmUYxZEznEL+Yq8Q+myEilGwi/TjSbfe+kyS8ThB24=;
	b=eRWNKtLhpAhmGbDGuGsPU6lDBxaSXCinT0o8S4wP18o9nQXKnB72F6RKtS0azMaQoofs+4
	rmZ/s0wsm9bnEqZEmjejWPKsTBs+UBqKLo5bpeP22T37t0mfm8QaCNiMmOCDdadycotPA/
	+U66wfm/bxVyNL18h7t3LGA7TZj4ajo=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FFxKVDiP;
	spf=pass (imf21.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EE91E43695;
	Thu,  3 Dec 2026 17:15:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B8741F00896;
	Thu,  3 Dec 2026 17:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796318126;
	bh=msmUYxZEznEL+Yq8Q+myEilGwi/TjSbfe+kyS8ThB24=;
	h=From:Subject:Date:To:Cc;
	b=FFxKVDiPHhDUmLhkyMPbmToBLPVtxHZ+8lpaLbRovYPQwe8ccXAgdSp1Hr9ZIFqS1
	 ROU2m013u4voJC69JHNiyk6pSgXKNTcXPTNo5tXN2r7LqTbBayUwCnvsTnFFdeTBj8
	 JZcqnrmyrjmIY1MaGM2ysjTFrmeJXQbUrq2nKIqBHaTkW6uZoPo7xadkfrIFI4IZKz
	 x3LlV0a8FF7mdk02bNxQ7U29B1qqCz3knGpqcrWlpErubTsfrEb2H7diORx+wfWEo2
	 F2Z0dt6xs0bQ+2doePhGkNdJyBUEtbXI5GfdKzxRUrVOaKVKVigYs4/9nfeQvo8+JK
	 EFJwg/a45gw7g==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Subject: [PATCH v2 0/4] userfaultfd: fixes for sashiko reports
Date: Thu, 03 Dec 2026 19:15:20 +0200
Message-Id: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Oyw6CMBBFf4V0bZXyNK78D8OihSmMaGtmgGgI/
 26LezeTnLmP3FUwEAKLS7IKggUZvQuQHRLRDtr1ILELLLI0q1Q40uIbWM7WdpI1Dzh6aY2q81a
 VZQ1GhOCLYHeF3K35Mc/mDu0Um6LDaAZpSLt2iC9P2KM7PTVPQFEfkCdPn33VomLP3wGLkqnUl
 S31uS7yvNDXEcjB4+ipF822bV+sUeRC5wAAAA==
X-Change-ID: 20261202-fixes-uffd-sashiko-fb173c1557eb
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.1-dev
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: qgzgaz6os4ejfs7g1xbrcnapyj9o1896
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: C97661C0013
X-Rspam-User:
X-HE-Tag: 1796318127-433313
X-HE-Meta: U2FsdGVkX18oRqfGPRq8lLGbgFQ9VCAfRbMPBLKHmIfMeMK7leDi4dnse+lo6phl3Qf6qIf2PNFQQE+5DGJsSYNy23uSCDHGDv4wrwgU2vpGphNDp1MXq7WBBh8L0w69PvAlUAga8VbNp4OAcGgXleXfkCgMbPAVN4I0LOY2RyjT5br8mz8ozbBW9g84Xpj4d3/H8ne6vHqj7rvKw0VEF+OWd1wBFgrzEcMG3FV/FEFKiD9WYE16n75b/YrIl80qMPPOVB+ogemrHS5qs3TOkfeNj+llc42l8BcKmKKdFpkZDE12msly6UZafFVMcpg1T/vOd63wnKOX5vW/jyTwtQ1QJcxx+lJkXHQheiyE4bqhb9eQTw4Nm9NIiffDtXLJfj6kkr0gzJFycUMd5PihSDloX0fmdxGJ8e8byei1zI2sPop4V1vFVnuhyZYOZqCNu7wbeTWWmJFwmzcn4ZAh3ITT9Z3s2lAoSjqJ1NOhKErhuyWNdwxCozR5DhD9pSp2ey3W4Axm8p1dgdh206WkVJPItzkEC5XgBCe4kzs41TDQF8za8dLnQbF0OdOEFNU/DRXusWjBZKMLK7fgqurF40wSBMxhaPe91d8mHKgPYGzo38fwOsF7ld3U6+LvrD5SrYXXf9f9Uh+1k9vB2YT2//HAnnhtKMjqdFVdAAnVIuCYqOnPcb4QiOQaA7dM0Ux9I2epm4jbQRZ3YKRNmS9ytixivQmmGLHQm78U1vMDW0jPSaYDsoQYOMnRC9FLoPRkU5VzGPlK8HakYM4NLNKZWjAti0PU4yAl4R3c1j8aE0zbMheDVY8HmZa9GSiK+ecuMFFEGDffI2gwipxzaG6ojC6SaJHw+T19mE6rj4zmQ29cDoVdsGVyJtlQ4EJXbMzZEgLFkTsKT1MwrBWq3QmTP9PwXwIuMEvDfoNnQVjW+0P+zMFQYiKMqgEMlXLE5kk+9RVeCjMDCv2vQSsKL3H
 hxsSVBj1
 QYU7vUIx4HoN1QsYAgU/V/R4+YyWoUs5Sp/LMROWT9ChfFrH/29fDTU/t/+vRKAOYMYt6/6CERsA+Lma6aYkJZIQm6VKkb+ItL3e4QlA7hs4LXHL9l4nEHRo0UoM5G40OMuT4lNPLfNF87KpvWhB9tN5AK1efDTu63d7cOyLRrWy/FrjDh50JMlWPNMy/PtZM54BlP/6sXzkLEAD99uSBiYte7v9gkQCMM4UYSSQOVs6bawHVN7bGKL71WYnIb5EuTxbxm5nhdWfvWrma0WjOwGgZj4JjZJLybsJiXs79fJPEt6axZSmTkYupjZ3N+fGl1KNdTKwBf/Duu8/epRLmg2jrJO2QaBt00mjAYrPZ22EvDAgpQwgRDBJTL42ugW1o67Q7cIBycAm7rmWwrhKXSsRMQG+PDMMwjppuSXE8TBGkiUZY7pNwGlJfJCdiVZpQFDKkpN/9oHI65ey+TLT8yExNSyvLjSUpFvdKN3ClJkE8n7C08+N+j3VRlpYp8oct4tjebh20QbrFR0zS/coGcOczyu0iP307fW/mF6K/LE73seQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These are fixes for userfaultfd bugs reported by sashiko, plus a THP
variant of one of them found while looking at the reports.

The first patch closes a race between closing a userfaultfd and uffd
operations of another userfaultfd of the same mm that can leave a
writable PTE with the uffd marker bit set.

The next two make UFFDIO_MOVE mark moved zero pages and THPs soft-dirty,
like it does for other PTEs and for the huge zero page.

The last one makes uffd-unit-tests free the test context when its setup
fails.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
Changes in v2:
- address sashiko findings in selftest
- Link to v1: https://patch.msgid.link/20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org

---
Mike Rapoport (Microsoft) (4):
      userfaultfd: write-lock the VMA before clearing its uffd state
      userfaultfd: mark zero pages moved by UFFDIO_MOVE soft-dirty
      userfaultfd: mark THPs moved by UFFDIO_MOVE soft-dirty
      selftests/mm: free the test context when uffd_test_ctx_init() fails

 mm/huge_memory.c                         |  1 +
 mm/userfaultfd.c                         |  5 +++++
 tools/testing/selftests/mm/uffd-common.c | 27 +++++++++++++++++++++++----
 3 files changed, 29 insertions(+), 4 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261202-fixes-uffd-sashiko-fb173c1557eb

--
Sincerely yours,
Mike.


