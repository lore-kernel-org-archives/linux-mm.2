Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5DD9606A330
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vj4Uha21
Received: by kanga.kvack.org (Postfix)
	id 2BF016B0662; Wed,  9 Dec 2026 22:11:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 29C376B0663; Wed,  9 Dec 2026 22:11:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1875A6B0664; Wed,  9 Dec 2026 22:11:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DFE026B0662
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:11:16 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C71DCA0657
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:11:15 +0000 (UTC)
X-FDA: 85526597310.03.0DE22E6
Received: from mta1.migadu.com (out-108.mta1.migadu.com [95.215.58.108])
	by imf06.hostedemail.com (Postfix) with ESMTP id C3111180005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:11:13 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=vj4Uha21;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.108 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872274;
	b=vHasn7KKmiKhmAhOaFTE7mxzRKiL6kTIv3a5XL3s4kNNv605amWrLIiNZIMXgOFRWjIcVa
	kRnhWdY5TCsiSUv+gLjfcCk+UKfwr4IMPpXR35ijt/aHnqSsSTW2nyoK5BjdeJ+Z/7SFBR
	/ptC+sqBzl5Z5XqXvRC5kxgnjLf/RLI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872274;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Pl/OueIM6I/mW8yYt40YbUgOVqgC3j04o/jH3H/Z2aA=;
	b=X4xa7EzyZ5cAN5fm97TWe6rFMwGmPmYqLzM1Uzqr8I3eJxHh/VRjT5rQPBYOteLNCaYcEB
	mR4qG7VEzLxzDo7fQA0hT2jo7yZERwpGzRKztsEqsTeVXbh34YRHn6qHOA0zDJLKQZFjG0
	p6QVx5c5i9EsOTsnByft+ctIJZzmBBE=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=vj4Uha21;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.108 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=RzEdUmFGhE3sDhnw7HCve1+DHhp34HtvIefqmPfpeEc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796872272; v=1; x=1797477072;
 b=vj4Uha21+H+8qi6dc77z2KQnaZ42bF9qs50zlXuCmKACSWdoQ0in240VfeO+qXM5f8M6ft/y
 pItuXbfrmR77IrCAP6/SANr+a1XZK1lfs/VvuazcP9DnGop/Iu4o8lkSEYZO96zw4ONBnZhayHr
 3ruoa/1VbnUuCXnWBmGVY3Mo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 32be7f81a6c841fa;
	Thu, 10 Dec 2026 03:11:12 +0000
X-Mizu-Trace-ID: 32be7f81a6c841fa
X-Migadu-Flow: FLOW_OUT
From: "Hui Zhu" <hui.zhu@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Down <chris@chrisdown.name>,
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
	Steven Barrett <steven@liquorix.net>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Brian Geffon <bgeffon@google.com>,
	linux-mm@kvack.org
Cc: Hui Zhu <zhuhui@kylinos.cn>
Subject: [PATCH 0/2] mm: vmscan: fix MGLRU reclaim scan accounting
Date: Thu, 10 Dec 2026 11:11:16 +0800
Message-ID: <cover.1796872040.git.zhuhui@kylinos.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: pf9kf8fqb6uo93siqjyixctwz1j9xmaj
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C3111180005
X-Rspamd-Server: rspam07
X-HE-Tag: 1796872273-642091
X-HE-Meta: U2FsdGVkX1/tIjrEUSb/DwCucWWpMErlcKmw+EdcMqhETLA2QzMiJHLjmJ6KGh7oa4d38igLjxZMMHLJuc1NHxYOx1tH058mmarajVIC4+MidVE14UBrUl8zS9uVk6XsYonzv+elKppeFGZYnwLB00MqCitg/u3kBXbn+sQ8OZH7bNTpJAoSUKqAQmpkL32quvurt9IMi3PCqBrTF7XNHTaQAHxZPw3jBypTnPuPxylTYo2nxSpuZ4FdshlgmfjLcss794IfBlWRorDNsBpj27mPyeJAstGBKoCcChJ26F8135hzvT8MveHII/ER2tyrOjtQlMC7WWvgtY7wEg3TEOoQjx9AjNYn7haWWeQ9UpVpN5d4SPz4pYk9aN/iPwRJV0/hu4CUg6iR7+FMFTcPRlKPDiUZt2+V/K0NHI4A35NZfBaaLvdCeI2oxT1agYCtok/4AzZ+f1DqHkqdODi/HgHs1xuUrK1/Udz3IySrqUaZ2l+vjLPyHPMcB1c3GwM4aFDwiZHHUor7oTPdm4ZKRUddbSnmXhM5PJdmP+ky5nt8JJihvkuYnRbqxFWycB63ZeuOzM0PMXPr74qFGY3evKBchH2kDt/uCg8KsT3T/4gVadHeiS0dbEqiaf4cvPBZbPMSkkl6Z5GdYUSgPBYeVQYpL7GGM6ul0oDvDKPgDY6p9H7pGDTuzGc8Y5ULVVbPVWCbJ1wfc39+8lSOrxYvEYND4KzOoTeZ4meI4jw+OfUllIGbrNbOZs2udyQ77++vbh2kPHwTKf8qHL3IyytvdWujAIbSkqNMTAzVTCJwlQPghuVOTmROHxdZQjvbFVwgzyUAwJAwvfpEDN+nB3qI80scsvCpG20gqYvx9/I2zxciqlifY4RQPTNhza+8AgNPkd6hDo5/jK4YUzwm843pjWArzpgJwYIezujRGyILbShUrEgRgjuOQfSEW4TnLnCXwOsgB8JO4CM9ZJnNIYE
 GYy21Y3a
 HmV9GbZ8W4XJOIG/vLEvFPEqn/qIZYybsWDPJ42CvnDb20CZx/ac+Mh5K2xzsKcW3yoUcDWdnvL4WSyMNbek3tcGcqGt0SrcBV0n6gFNCjVoKSvDiIPjWH9RSCfcpMeDYl71o3Bqj7egoa+LEQ4CtISHhjtAESYCBLhyiVLOoJbN8xlh30uZwnNSxL4zaN3eGR1DEXG6m/L9viehHjitJ2HOC00HODY2Na75ebVokDEOe569BDdXkqKJ2/AlObSVV8Y1eMa0XOCB4XlBbtD2UdeXwGNND3tLJfy2TzAuKDKXZiWKPwqR00S4g+mlNxAEaEGENsclyce6wswFyqrZokLRn6F3gnj+pQx6aAUI8vTnvijAKa/QazZL1eyRvMyBLR9+mkCVao1m/tI0aVDM1/8Dusg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hui Zhu <zhuhui@kylinos.cn>

Two independent fixes in mm/vmscan.c, with different Fixes tags; they
can be applied separately.

1/2 fixes an overflow in apply_proportional_protection(): scan *
protection is computed in unsigned long and wraps on 32-bit kernels, so
raising memory.low/min protection can increase the scan budget (with
scan = usage = 131072 pages, protection 32767 -> 32768 jumps the budget
from 98306 to 131072; correct value 98305).  Use mul_u64_u64_div_u64().

2/2 fixes scan_folios() overshooting its page budget: remaining counts
folios while isolated/scanned count pages, so a 4-page folio is fully
reclaimed with only one page of budget left, exceeding the debugfs
lru_gen nr_to_reclaim limit.  Count remaining in pages, skip folios that
do not fit, and return 0 when the budget is spent without isolating
anything.  Note batch sizing for large folios is now in pages, not
folios.

Verified: arm64 build and checkpatch --strict clean; 1/2 checked with an
arithmetic reproducer and a monotonicity sweep; 2/2 checked by logic
simulation, not yet run-tested on live reclaim paths.

Hui Zhu (2):
  mm: vmscan: fix overflow in proportional reclaim protection
  mm: vmscan: honor the page budget in scan_folios()

 mm/vmscan.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

-- 
2.53.0


