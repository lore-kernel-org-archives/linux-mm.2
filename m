Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7ADD3606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvvA5eWy
Received: by kanga.kvack.org (Postfix)
	id 9F9DB6B05EE; Mon,  7 Dec 2026 10:38:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D11A6B05EF; Mon,  7 Dec 2026 10:38:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 90D966B05F0; Mon,  7 Dec 2026 10:38:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 76B0F6B05EE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:38:46 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1A10180A25
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:38:46 +0000 (UTC)
X-FDA: 85517594652.23.6BACB2E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 9A5CB4000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:38:44 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nvvA5eWy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796657924;
	b=4RuYvKgOnAQA2pcT4JJ9XjbrZBVjv9QmKuc0yv6zATQj47sopitq+v8hzAk3YU0+Hk3puO
	IvCGu1pnNjkagY3TiS3Rv7IZG6oFj72/CFqtWKPY7HqeNecLMOkoGWXSkA+jmOhyW2QtuF
	ZLZB4X9OtjExzyK8h3LVu3M7S2xtiTQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796657924;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=kOasqakrTOWE2NObVAClg6+PjYcY3KA4uGIZcNQaiGo=;
	b=7DJDVQQnAF0bTlWBbhzLQ8vP8pZB8+jeX4CeuR+ypntxnAA5z7NDrD5jbHP0bDk9OlqMlc
	/dPEj1riJIQBEsmZKTQGPNE3Gi0K/jlpb1Ct/FkLOnekS2qisXyRHFp+wDcNmD51nijytx
	jt2I4lnCMLPNIHxNcQIlt6eStAluj3k=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nvvA5eWy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1EC3862293;
	Mon,  7 Dec 2026 15:38:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A024F1F00A1A;
	Mon,  7 Dec 2026 15:38:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657923;
	bh=kOasqakrTOWE2NObVAClg6+PjYcY3KA4uGIZcNQaiGo=;
	h=From:To:Cc:Subject:Date;
	b=nvvA5eWyebHSF5Clb0BpNnaYgKQvsYhLyZr970Iw0hmkwshcAQ/Z3JEkwAoJydgHx
	 ooIqwZFWDzd5FeYh9hEilrDWqa/fHFwASgRfjyr9l6ogRbniABHcO+HPuj8SkHA/b1
	 nZ87TRwcTaaXCgwV+EIBGkg0q4FGoW+o663yzT6Ics/J/ig0+TG+rZ5yVAmR9rJwF9
	 1EDdK24x3twJp7nQBU7evY6sJ3nZxT1928KMDvViCqCiq8V5VwPMgs5rTxlt4/55Zf
	 FkTPFIXjGDgTTUH9WrV/5H2NpjjOylr70lwZLWsXLAZdg7bT4PTLK2jBnLMhRCo6Qu
	 9o92TK3XkzAsg==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH mm-new v2 0/2] mm/damon: fix infinite folio walk loops from PHYS_PFN() info loss
Date: Mon,  7 Dec 2026 07:38:26 -0800
Message-ID: <20261207153830.92070-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9A5CB4000C
X-Stat-Signature: unses1akdmypz9b1s6qfbqjrjxjbkuzg
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796657924-300833
X-HE-Meta: U2FsdGVkX1/Wrn0uvUUtz4lTBFTDMfaFCwniyosTDlKGXVGjJwIry9UtdUUWL9UktftQP2shKc/5+Xjh5OxcWO9ct5wbt8uAngErruCda/6H9QGtDaG7NRZAG9CFk44flMBKpb5KTu2KW81qSmJC1j01P7QBk5qME01T+lVGI80nxvJ5GH4g3Dawd2xezCCRvwm1mD+1bELNtY0JRvE9GHVEFjr0M0VClEdJSXLNI9iourHhcjXxF7447v8/uhUldFtriLnw75pNgmEmVPCsLAzEPWrLT4sgOx9aRtoxZtIB4e1ezVQUH8MTD8jpqK5dozCEc0pfPAOhNLqkQRt8ikl+s+NZzGnCPyHZREsuYZV2B6MLuoWV52XLlmgRm98+LZrtI4JAGt4u6YFoXo6P8ESp+vg/gLCQFVGksXUnL5cyHsd8t9wfwb5b5kXSics1Jyjgnj8NIRsZkcujQkzV2YTSxD58gTm4Gw32yjbtJn/L+W632/oKiegcWYrBi0+rYYsFbEJrhG31o0K6SUVkG8M22S3pfLT5C/0J51g5tnYWSUTlDGODbHugoElGc/Qvf4U/AkWjrcRTAqgUf4Br3POcqMhAaVaDobo6o58EtLnAnL0Gxe7U8eGi5lWaVV/hvQwuyJ6sFlllk7PqxtlJgTzHr5xPjvJ2Ar+N8WXRJQUNk4OTMKM7gIfwHRHKUV/GXi0UN3KchMwzj2emr+4y0hpH9li03EZKYeZh/RXOkWBzHzqmg3RnLN+3g2v/k5Bruny6TzDv9qzRAQW8bJaNO9es6+HMn5NfloGXwyM7oGX0IFdu+E3fijrxz5tH1ywXH+5atgghkll0TkmiENDoueTOxJbVbDQPc7ASrsKrej5unywRlRUwjBO1WfZfmmPjdqchP5MRbpbUespbu5Jx2JwJ4xuxrOG8qc9mdQrCA2ufmyUfDgkDTSaF7efeaFTMSrBSvR4y4f/P50cpX5m
 kKH6lYv0
 giP7WSaUj98j4Uh/Rg4Na97Et6W/NZCHKCmY5H/HseP9zHAcmcHCSlCCQIGaMcbueazZf7vtWU5tTiubSTO1QjiPjeo+m78QWcpW/CpnVGWvbuRkslmqKmVwYfFszWYL1gp3G5EtIswDoXwpKWHA1QSWkUvliY9SUbMV8MVP4L26aWKDshhSkq3AGlA2SeDt3p7f741lPkli7r0ZFlxHgnaVVcg4T2m9iBd61aHHgsFw4pJik6L/JLqGHPeC8KYEh/cW4j1ckot1WvIZs4/IvYG3WMXLpsazX5AW6KT6eUu9fVXc8pdZe0UBXG1uBtBfP7sxBVeROsCOcPiDnIjnAJz/RdI04bm7pt56P5LPIlvi1EaIrw6ZHsvOOTAC53Belm9RTM9ljB1LduqRM0AP/VPGv5yJTfnW1DxMlPJaGVcFAJmXRUQY4DH2RsgOQJx76Pso19GNexfOU5papbTTbp64170d6bleWmYtSrWGKdRIXgKnQ8kPqaXBegjArMtKynDp1EEKQ2xt66cWyMTGkOBgT5YDlUg5y8pD6UNJ9rd1xVO2IsHweI/RE7q0blvgzmC6Dlvgg1dinajc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DAMON physical address space operation set and the core layer could
have infinite loops under certain theoretical setups.  It requires the
system to have different types for physical addresses and pfns.  For
example, Physical Address Extension enabled 32-bit systems. Users should
also use DAMON with regions that have very high addresses that cannot be
covered by pfns.

The issue should be only rare as sane users ain't set such DAMON
regions.  But the consequences, infinite loops, are bad.  Fix the
problem by limiting DAMON code to use only pfns-covered addresses.

Fix the issue in the core layer and the physical address space operation
set, via patches 1 and 2, respectively.

---

Reviewer note.  This series is for hotfixes.  But given the timeline, it
may be better to be a part of mm-stable PR.  Hence this series is based
on mm-new.

Changes from RFC
- RFC: https://lore.kernel.org/20261206214519.85869-1-sj@kernel.org
- Increase the limit to any pfns-covered address, instead of max_pfn.
- Fix the issue in the core layer eligible_mem handling.
- Fix wrong Fixes:.
- Wordsmith commit messages.
- Rebase to the latest mm-new.

SJ Park (2):
  mm/damon/core: use pfns covered physical addresses for eligible_mem_bp
  mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()

 mm/damon/core.c              | 15 +++++++++++++--
 mm/damon/paddr.c             |  8 +++++++-
 mm/damon/tests/paddr-kunit.h |  3 ++-
 3 files changed, 22 insertions(+), 4 deletions(-)


base-commit: 7591a647c7f31081a71c7092c2529b0dd36cd016
-- 
2.47.3

