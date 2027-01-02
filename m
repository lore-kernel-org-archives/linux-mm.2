Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F81D606A685
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 12:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MREWnTMv
Received: by kanga.kvack.org (Postfix)
	id 8ACFB6B00EF; Sat,  2 Jan 2027 07:05:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 85DAE6B05B1; Sat,  2 Jan 2027 07:05:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 725176B05B2; Sat,  2 Jan 2027 07:05:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 083016B00EF
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:05:47 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 80FDA160436
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 12:05:46 +0000 (UTC)
X-FDA: 85611406692.24.9D2FE61
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 754121A0011
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 12:05:44 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MREWnTMv;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf19.hostedemail.com: domain of devnull+still_.mailum.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+still_.mailum.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798891544;
	b=FfnteMuyV34HkqYl0FuRCm5uK+KIfX1uM9CcyU7yYWHF69zKqaXy0Z3l1x4TM85poj1O85
	M+7ccVsLhYeZ8lN5FvSeOCp71e7jPg9XHNIk6gWmir5w8gemZpDwGc4mdpyTniPYuyiHx4
	22FbRupAwoBmYvpNquw80w6o7nOOkB4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798891544;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=d9nzF9Ug74tzjBMLkvKmdRQny4w2pRQXPZivUk0rPKs=;
	b=hvqEO/X1/7M0SIMdj3g/D1kdK1ZX8/usoJaNDaaRkWc356pVzvesHkMCNN2GLvnsIHsgC0
	HJJXbr3Vq/8zGZKmLlKejPbvTmjl5lvSzmiKMdovoTCZqOGU3M3RaFb9EJyuLlVKcYTgil
	9U0e/Z9Xn/XubvAcaZyCuUOCLCgam2I=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MREWnTMv;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf19.hostedemail.com: domain of devnull+still_.mailum.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+still_.mailum.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F32566017D;
	Sat,  2 Jan 2027 12:05:43 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798891543;
	b=eISqQfdrPrc64uX3+T/5OUnvM00oeA3FURPSLpFowEdhQYd0JAV5BBkAXpn5cqwEgttR
	 6RbCYt/GfF3jhbobEZn/GAghH77qM33OzsT0AiYtwXiGV/csYnfriXpyVllxc7bIKGVMQ
	 nT5UqJIMwOLi2o+nVPQH8W2dCwKxkMvNsYG4TUmfmszDKnzhfURv/UzATwfQ5PdlAb2Lm
	 am7bRjItbQo4nYGIc8LsojnURszCxmhmZjTKuvKPTfXPL2t7b+ASoqOsMfsc0nKYvDoWy
	 KjLY8WtnXQn+t93pqDTmKQ2s8OJxD8dqZr9bm7puMajhgmtTVTQawy/DXTX7fKD3xHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798891543;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=d9nzF9Ug74tzjBMLkvKmdRQny4w2pRQXPZivUk0rPKs=;
	b=pnQ5QF/sM6SnlBIyvb2iZ3MdGiFKYHbctAAMYtORu1LozeTzLFYNwT7qiwazEVvA//cF
	 +gxX5GnfMz4FX6WP2XkjkvammuDdE2ItzqN3u9+XOVjmnoUMsBe9svEiZuGRlj5AncJJh
	 bmeDzOHf3/d7qdNoMItG003DI2gVGrTaGEhE+l/c/GD6rhrneWuWw9Kxx1XtXIV7vfsob
	 unU+8wFJvPXwp5Ww/GPkGtPu4d6XQgGX3uc99b/5gWcRvPNjf+cQXeiIzSGk88v/OcKp2
	 sBG/t7DUKH2gTVKP/u7IzDnDR0LL8UDJgPNzFdlv3CnyonLV+5zEvFEPG9VrYMhfM6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2EBF91F000C4;
	Sat,  2 Jan 2027 12:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798891543;
	bh=d9nzF9Ug74tzjBMLkvKmdRQny4w2pRQXPZivUk0rPKs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=MREWnTMvuw0OjEM+NeDuVUUsltPv9EMCbJnsudGeAmV3VjTfKXJ2VyfN445/Y60db
	 7AMy21CWeYoHPx5E/ktVB1VWeu/Ajuee//vedEDOP3bge0fe8w3ZCUxbE9Ezpeqe8e
	 m7CbkJAw8DDV/XuqI5t7xIBlFDFi/6ZUIy0ZDWB5A+PtgB5bD4nBzEnEAP9wvKBdcA
	 mV0Ric3hvSnkVzsVkXgqYgMnyM3RlPNxADDV6AjxPboWK5GHiqQvRXudJwnciVRHEm
	 lDfkNnjhNDnBtFIIMYhYCUQBMU+8GyfAI1hdvTA9BMVOlRhRB7Vxsv0Q0MyxkPqWaI
	 4zgTmMMcHYC+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 81A3D5957B;
	Sat,  2 Jan 2027 12:05:42 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Subject: [PATCH v2 0/2] EDITME: cover title for cat5-gup-longterm-L1
Date: Sat, 02 Jan 2027 07:04:35 -0500
Message-Id: <20270102-cat5-gup-longterm-l1-v2-0-6ad494545f7c@mailum.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANPnOGsC/4WNQQ6CMBBFr0Jm7Zh2kiq48h6GRVtHmIRS0gLRE
 O5u5QIu30v++xtkTsIZbtUGiVfJEscCdKrA93bsGOVZGEjRVWlF6O1ssFsmHOLYzZwCDho11d4
 Y4xvnCMp0SvyS95F9tIV7yXNMn+Nl1T/7J7iWJjZWW2LXXNjW92BlWMLZxwDtvu9fcrUhdbkAA
 AA=
X-Change-ID: 20270102-cat5-gup-longterm-l1-128c555c9bb2
To: David Hildenbrand <david@kernel.org>, 
 John Hubbard <jhubbard@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 Joseph Morse <still_@mailum.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798891541; l=730;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=y4gK/x1ljWD3GravdxgVWpTiIAHCcAUpmN0A+f22qPA=;
 b=WwBI26Vt6sG9hm5xKqlCHPZPwXieaBKPWVo8ZwqqWsNT3YNvIWKnStM4T1DV3vZE7rrVfao3+
 /sQC+h6ZY6NDVxwkK1D+EdCPis96AS6Ox4BD+lcKd6kYZ7NvC9/1iNg
X-Developer-Key: i=still_@mailum.com; a=ed25519;
 pk=d7bcGc+qnTDxWd1aJoR3V3NFdLQI+2CPCFcfY0+641o=
X-Endpoint-Received: by B4 Relay for still_@mailum.com/default with
 auth_id=2077
X-Original-From: Joseph Morse <still_@mailum.com>
Reply-To: still_@mailum.com
X-Stat-Signature: jnfcrfpsph53689bxp5mixwwda6b7qix
X-Rspam-User:
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 754121A0011
X-Rspamd-Server: rspam01
X-HE-Tag: 1798891544-837695
X-HE-Meta: U2FsdGVkX1+/r3aZjmEuGtozuQ8EIQie/g6P9ZbmlbkdDJn38nkGUzcM898x68SW1eDsQTdRayW3u42olOQk+3vMSywLi4YvGTlEufn8ydwB78e1hpPWefZB1/yLNN6yLV4YUNw7P8pbJTVrtXLCHZ3mn/B29xdoihL+0xozegXoy6zN2QO1SfCPFpegnHd7Ph27UpcjJDKtzAQDLPp566ZvjvYkAue+tQEqtwjKUZGVKTcQryzEFBkHgVNint84PA2qhHB724kk/CKDBSy0ATJ1r35ZKWPvQeZounziB50uVElBU4CP2hhltcZxzB2M8PL7UrTx0kciwI8ZSpORvQxub9dO0xEkP17TH5dErsJ5KNjo58LU4TAfcSYV/57sys+JgSOvS3/uVQ2B+yGEifc5rpIzsEGxS95NWqiX5EhUgxKFTTMb1yqEPIOLdvnRfVdzHg/Mcs7tIPqmxLKtrWxtb/2Jh758Xu+LUokFz+8PE6PdNc1+IWEqGJXTSpxryCRPVvqy7cTgxrmhmWJAM/5i8aqmtiF9AOkffxkFtBPyjndKeSnZkr2dDEb9eNB1Lhc7IhgzPO3z0fjMjp8wTAibIya9gU+YykZLTLCdRW3sAcBf2mWFEfp+gtWkRzc2kZYQ/inscvxjzdEeOnFH2nG3hg0n/ttcEakELFH3E6Zle1iEorUpo3/VBKAVj786/mGihBKQQWm7G7LdNLooJpAHQ4VfB9CIOzcu4DgVse/JTmbpWGgjfMDyVrPCGItKdLrHJgrZXlvfBSBs7PZITrY5gu5hngOom6oeq4a2A22pdTpwNrS5KITQ9YcPg3K6PJXRsMXMGWZG3+F9pj0+kCI6tnKghpg3aYL26UDd7cjw1kgfw/Np8SQNmPRi1EULgQq2N9vcq14956bA+dwjHtz6wafGR6tiPnSGA9omAIZqVNL7quu4ZgNn4mGDXa41lD9G1OEN0S/ooE1t55v
 fZNFqKiD
 u480avSTHbE5oD0RsMq/mOjK2pZXhroDaeiQjFZBFAgRbcv0TAyehNHLcGNQkD20l5ScGoBYlZVOhTHvMmA/0HZFDx/Lpen07QcgtsmYaYIQa/U2N7quoGi3hQwGUy/Lsb2w1Z8FtBoVNdc1oK3cZRS3pvSjiTanIg+FZWNXdroI/SXJSUYYoK3qyMPZi+yjzS8Yz3NwWyBrPEUCPpJKrDzAe2PyhXLnaLIjAI8heEVI6fI4/en9EA0vuyKpk7unjGZQCU5YxpM2lO2O7ZjEhYMt1dKZzMQM1Uteg8V37KMgdMTemKLVF1/5T6ur7IYjEASIl68XOSWzlYdDQcCriJTUBg2BGHLMm738XxNWte8QLjD8pfJD4gkOm/5TzIU6ksqr2iBSWPlOOVPi68JhjsYUSHlZCGuhmqUtfwfrtK0n7P996Z79UHVQHhjbO/EWTXgL2E/K3lGrAuNK1Bdvyreapubp3mEbZgFhcCVTxqpEsatCOVOVwvvac1B6WLURJaqqaZyjO3JXEsh7uJebqQiGr6YMhgk9WV+RvQ/T/+kGVOt5Q9gJxospxgfWpO+aW3NP0Q6EAD37j+s42ql0tiMNURwlq4avO2Ap/6aDoDEdz8jnmAbYVSEnPrcw0OJt4sSGbL2FauSyGaDGfZue2WOP8NNs5SUUCwGfrGZXhbpV7aPHizycGHmE3dXyxGXPtZrekm/fv5tPeL14BewWZqOrjMOjkbOmFK9Bn3iVrXAOlkQPbW+w6pKGfVYEI4a4iXStIt19JOsehNKRWffNLRDNrWq3qCmkyDu/EUJAZ45qzuVkBnwqRqjSqbg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Joseph Morse <still_@mailum.com>
---
Changes in v2:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v1: https://lore.kernel.org/r/20270102-cat5-gup-longterm-l1-v1-1-9a1a2eb96ea8@mailum.com

---
Joseph Morse (2):
      selftests/mm: gup_longterm: unmap VMA on unknown fs in io_uring test
      selftests/mm: gup_longterm: skip unlink() when mkstemp() fails

 tools/testing/selftests/mm/gup_longterm.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270102-cat5-gup-longterm-l1-128c555c9bb2

Abra cadabra,
-- 
Joseph Morse <still_@mailum.com>



