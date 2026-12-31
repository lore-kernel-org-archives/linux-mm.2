Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A719F606A68D
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 01:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=g7+HEKJG
Received: by kanga.kvack.org (Postfix)
	id B918B6B05B2; Wed, 30 Dec 2026 20:38:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B42266B05B3; Wed, 30 Dec 2026 20:38:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A7FAC6B05B4; Wed, 30 Dec 2026 20:38:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3CEA56B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:38:24 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B00DEA85E6
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:38:23 +0000 (UTC)
X-FDA: 85602568086.14.42F0EBA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 4150940007
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:38:22 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=g7+HEKJG;
	spf=pass (imf12.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798681102;
	b=KWcLQnm6HhArxPOMSxUViXEyv6VF78C9ivDVI9Bow2zbYNBpZtIWfKvqQihe7yDtoVaWin
	+/QSjo58YgplIBGwuUdP46CfU4Z+/dPCSlYgWIOXDW4arYg3ZHDOotqbKEfCorLhkVuBzl
	JrUl9b1f1e4GfCYBn8ryELTqfPBHPZ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798681102;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=PtHnH9ZbFSI2kmevGMlHc+n2RxIW9f5r/LjQdncaFfk=;
	b=MY12pc84qYuMyuJTPTpCz9OtVpx+nzgoKutFGYgSh/KGCga8eCKU9dfo6uph2odFS4MrTH
	up9JpYTWlVw7AEJSQ0LezlhHuRNbw4p6HewTO+wJLODkKoZJEAlkM5Y4FcyjPp4B05HJjl
	GxII8n4nxq4cpp+56I7Q2GVFtEec7Lg=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=g7+HEKJG;
	spf=pass (imf12.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 31842439BB;
	Thu, 31 Dec 2026 01:38:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 019E81F000DB;
	Thu, 31 Dec 2026 01:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798681101;
	bh=PtHnH9ZbFSI2kmevGMlHc+n2RxIW9f5r/LjQdncaFfk=;
	h=Date:To:Cc:From:Subject;
	b=g7+HEKJGBskMhUeu+++gDIAHIQs6HCoIS6S12g/wf1+v1XDZairJcGkm2JimajMj3
	 zkZR3xFjfVDk4vGElU3c1fhcGxnNWR96PxND6oN3nDQnAch5d0+bjExIu6W5edtupJ
	 8kba/mqH983NdiqS3kCYw0FrjsLwtQwTy7i+EY7M=
Date: Wed, 30 Dec 2026 17:38:20 -0800
To: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Robert Kolchmeyer <rkolchmeyer@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Muchun Song <muchun.song@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman@kernel.org>, stable@vger.kernel.org
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
Subject: [PATCH 0/4] memcg: reduce cached charges on 64K-page kernels
X-Rspam-User:
X-Rspamd-Queue-Id: 4150940007
X-Rspamd-Server: rspam03
X-Stat-Signature: 1awfayoneui8rrnxinhrw6ume1okc5a6
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798681102-865418
X-HE-Meta: U2FsdGVkX1+ZyHgCaWLmGH/XnL07ieMjuunSNTcDHFnWAKa6Qy2Lfq3nXXi/a+sX05qKSpe8M0Ucgu2s+/kOvAYbC6Kt51dRKemBWyUHaY0u7jYVqhEvjaILqafNGPxzOSkc9UQkAiCON/C43HR6kxFSbWCB4v7ezmc+C0PuSTRyInCkVJyMAt2ifKDs0J0C2be4nQU+XxVma4Dq0OUKLCfXZiOkrIvkGS1m58GxnZeRCZ9yM/+FBpWteBJVet0973W4uake3gSsaivbDTgoTIQ+7Vg9P1t4Dipix7pjpf7nEt5EmBVp7Ea+d4aIQR9FhsOFf5J1jn/i8dawKjMl1JJUUlZ8oKioklCh7mNfKskpDPzZfPDsMDFxS2DfWjiLAAdJcgQYyviAO8yLYTI+YxkvA43xuZZrYbAdZbnLSHsQAsieajGZfCzUSWYoCNXOR4QCJmn5lBJE6AVLpHxmHDg7fwN3Mvm8z9GD5qvSFRSOoiUsNFvqUMSbKnm65uXzgUgtqhViWRgRoNX68qadEwshCC42KdVoV3YDDuCiIJhzVD7tAihEg+UaRdON0nIAmA7AScJdx6KYcC7/BWIZXdXB/xpa/viOkVJdJZJpoVlDQLqwiy9F0QOFh7Q7lNCO9DagS/5/EPMNnzTcKSWf10b5T2urxmULPLTWW5qxVVv6++UU4riB7rJ+grVRaHCPBp8oaOnEo2pRd1+gpk1KxsaoEOYSPxZmqKuz2giL/Bsm01Osv6JvY25N26YSAJPY09Cfy3Vj1IP4cVE0UNWq96CFNdvTXpZLTDDC2p45B4adZGVHs1i0shBmQh8nYTGAuH80d35bwSa/jxsjryeuGuLkn6PwH/OKJLineSCxt14IvyV86eUBEDooxSRebW1HV7QDe5NiZ5pOwWWz5F+qGZ36Xh+afMmR0fuA8JXtjDMlzmqE5jqE8VhbazdW5BCYt8CMexVecyy7YJjh6F4
 GzT/Dv+A
 MTTz13F2mMo77MnQ4AXVqmr7rb5qNxFUx24RNFaBlH/bmGZ38o0QNBWyBVpHsQ3Pf1+7vQWDwl/i75lN8hxskPsk2bijkt39ghrjxmiSHO3T0rXnv5DgWL1+AqM6Ozb57qgKG/B2AuYXlvKQP6f4ZuGPqGPj7Qa3Fj71FNxZl89SH6tMCelPQTHpK5pYPfjeU+0KU0mDVHQZ3GgFL9AAw2pj29mCsMwcNR6Tk2qJjireiaCBJTowoJyzQRTwzepFz2CYiP8gEMQBHski+4FlfGk7Y3nvrWnBorDqpPzxNB1luAGPGlanDh89TwIO8cxtFYsA91ZgstgcU/WVjvFQtc+u+zac/xC8QtTRG+9AXUM0BNXQu4/UOKl1exIRN23GbZhs3Y+y0dqpvIK2GXHSrcCp+3WKRKjQ//TqCX63xpHHV48fjh/uneeOAP5Q4hxtVeznOwnDAF1j8zGNEJhgg/nEtiqEF9gyBMoY5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Robert Kolchmeyer reported premature memcg OOM kills on a 72-CPU arm64
machine with 64K pages: per-CPU stocks could reserve up to four MiB
per CPU [1].  Michal Hocko proposed reducing the stock size, giving
the memcg drain workqueue a rescuer, and retrying a scan after mutex
contention [2].

Size the stock in bytes while keeping MEMCG_CHARGE_BATCH at 64 pages
for statistics, proactive BPF reclaim and memory.high.  Preserve the
workqueue and drain changes, then scale the maximum memory.high sleep
with the smaller charge size.

The smaller stock still changes memory.high handling frequency.
Small overages can receive too little throttling because the minimum
sleep threshold remains unchanged.  A successful stock scan does not
wait for remote drain workers to finish, and a scan can keep losing
the mutex under sustained contention.

Link: https://lore.kernel.org/20261228175443.1531068-1-rkolchmeyer@google.com [1]
Link: https://lore.kernel.org/20261230095927.237372-1-mhocko@kernel.org [2]

Michal Hocko (3):
  memcg: make the per-CPU charge stock page size aware
  memcg: make memcg_wq WQ_MEM_RECLAIM
  memcg: do not skip draining completely on contention

Andrew Morton (1):
  mm/memcontrol: scale the memory.high delay cap with the charge size

 mm/memcontrol.c | 49 ++++++++++++++++++++++++++++++-------------------
 mm/memcontrol-v1.c | 3 +--
 mm/memcontrol-v1.h | 2 +-
 3 files changed, 32 insertions(+), 22 deletions(-)

