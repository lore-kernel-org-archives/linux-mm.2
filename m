Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49D1C606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 06:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojOA9WYm
Received: by kanga.kvack.org (Postfix)
	id 014F96B05B0; Sun, 20 Dec 2026 01:03:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F2E1B6B05B1; Sun, 20 Dec 2026 01:03:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E47D56B05B2; Sun, 20 Dec 2026 01:03:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AE7D26B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 01:03:01 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C5AA5A8EF2
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 06:02:58 +0000 (UTC)
X-FDA: 85563318036.20.2E513D5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 426C94000A
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 06:02:57 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ojOA9WYm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797746577;
	b=N3yled3ZPM2TBstPzCw9rhxwBIjvKN7fIGtBCRT7TlG1UIsuH603z82z/vjbMzRz3MhnEg
	Caaqj4JvuoCkMMDLmXTDHQDS9VILOg3yYRE5Tu847oYVWmEB9o9bDfM9r6vic74hlxmqWC
	8+Hsl7NRQvUl08RsJoQgkq8jzhgwYXA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797746577;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=HyQ9Oo0MaBCwT9FBn7z6A9mhJB4vFR+9LZRnoe3gbkU=;
	b=hw66O8J70Qdn3OT87zr/8yqn65Od+EIkLCyQ/jSul8Y7I3oHvJ/aKZkb3IvDKZt0NtKbz8
	/hYDTExoniq7WpMv7opa8pLI7WjJF88Hh827rE0VaCx0aOLNLuR0An26cIcThraDrzVFt7
	rWIEfDbSIP8iBqm78GwA3fy9muL8yV0=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ojOA9WYm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B9B586057A;
	Sun, 20 Dec 2026 06:02:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC1561F000D9;
	Sun, 20 Dec 2026 06:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797746575;
	bh=HyQ9Oo0MaBCwT9FBn7z6A9mhJB4vFR+9LZRnoe3gbkU=;
	h=From:To:Cc:Subject:Date;
	b=ojOA9WYmSsqmDYQUXH1rFdQ6ZxUaMacuC32nn80OIiD5PGmOWtlZsoWX8ahRHG2xW
	 VWszOc0Ka6/xfQnExU2J465Fy0i3HLJG/M/65brFlrnhORZtGXLmuV2g+LLf/pV651
	 bT6OOPbKO1x5K8FiA6qqg1v7ee9iP0btcXzYqajFvxe6QyKvEm1BlNmrls52MaxmSH
	 0fKDgKoAQLkQIyWGKjlFRQPjp0YGsSQNSvfiQWIxDCJskbr+yuRHEiMvc2/52wasbw
	 trxxfdcFG+5iPLk66ugunDJhG2J1TEeUkkPqRllPi9Z3SKjuvDP8mFnwN6sEAYG329
	 hpZTyzOFlE0+g==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: akpm@linux-foundation.org,
	linux-mm@kvack.org
Cc: kasong@tencent.com,
	hannes@cmpxchg.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	axelrasmussen@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	mhocko@kernel.org,
	wangzicheng@honor.com,
	ridong.chen@linux.dev,
	hanchuanhua802@gmail.com,
	"Barry Song (Xiaomi)" <baohua@kernel.org>
Subject: [RFC PATCH 0/6] mm/mglru: allow cross-memcg aging and look-around
Date: Sun, 20 Dec 2026 14:02:39 +0800
Message-Id: <20261220060245.11903-1-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: gs7kfeta9dm1frsici93cn3m5b8iunm5
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 426C94000A
X-HE-Tag: 1797746577-947978
X-HE-Meta: U2FsdGVkX18flEv7ezYuNL52/DMPIro+v1xPoe77JMQzAlXvRN/yAlOxJKwdE9p8vyX14NF/Aw+ocY/EcU5vV97/VKe7p0MJWdltAZIFNsaMGR/MBTe0oXbAfhboJiBmU4jOAU3fcO4XlPXhlO4OrFvkvwkej6ldS3AWHDPo0+fxB8QxGUG3eDIw7RaTlCC9O6Yi1Fy4C+wWpEAscY39P9xlpPwULTIEutCYQWTQgs3uo5LIVK5fhucA+yxqMN5VliWgPSJiswfEfgi7U/Bu3Ea36Qz4Z3NkjBWfRoEKIwLabnifgt+XXVglYDcLr/t2XAWv3vMqEHKrw/AqasEUFPvCDwg90jSPcWLsXueDXrXzgpjZsM37M2lT66DRFV23gyLjOa/jKcE3Qh6S9AwiSn27oQs//NLCOAsopPhB/OYSZfJrcvk/Ke4hwV2iMvNyvEiaw6iZgc2vPSrNqFsyIDaUKVouy+zGeiASobUQKN5pIwNkFcNnDYil0OsVI+vVy5GrqQiLG6fpCxF1297SdVkRD4EteB4k7XBxV8pdmwCLef8iGemtN9jIIcWj8rF/sVpmdM6O1eIkXGgA57OpVYdidgs+iYq8R/3kXMRCaY/A9M2Q8tK7Uh1YMF1j24K38R32vDUxbJ4UUnheCymLPI3bgynZ96kmYMHUwF7p+DynLub7D1k5BDu/0sR4UNliAyEHvfiCW9+Tp4TMZ20fG5fcXadm/P3RRxhupQwkljrPB6fRp9JDteRlWFEG0lL/zibNO4thHddxEg93fb2cgjN9ZdoQet2v/Zjn86tlSFtVMg19CJIIW1C7tncqZQLrrr1ZrKm3r4nv4KTTP/UlGeYD7J8JpFuBxa99y9xLvwip/FMWWuy+i4M4d10kl3ApyZX+VS1Siabmx0KFO8Eeg0wS+J3lmP+98Ehux99fLHg4VU28SFcSiBW2oCBqJAjuJKYAL/J4NbvRS9pdgh+
 pzugOOVo
 zgZKOAYkro/Zd5lh8cfAeytPHoFb8kOJCsrPujAKo905PWDfAALKrDtR2M8+yi3rAwN1DSodDiS2kaKtjbO9h19jXARpuAtDg1SMUHbFhdgCFKOGzFQS5BKC3BN+Nf9NZIljQJa9QcpwB0hoIy3zaxZuvqOwUq6m5YTWIw3lf1PuDaYL6sZNNdXBcgv2IP82PQ8JfyExCM2sD9qRpiLIpGFBnLeGnhnGRGYz5ScfjZIXixdMU5EaqmqkAT4IUVG0i/TEf+XdplazsxcxuROw2hh408umK6O/iocWVAHgqkOVum5ML5wxpv/A4Za3xsxAGk1FBry9biW4P7P2C7eOsBzqcWQjuGGgus+XbV08RhGIgqChumLVhuhZKoK3f6nf5Y8S1J+iztKl3TPYaaO++UZTAhlX2lBKLsFvhTfsF+deE9fbT5S5eEaIuVg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Shared file folios, such as those backing system libraries, can be
mapped by hundreds of processes belonging to different memcgs.

Currently, both aging and rmap look-around skip folios that do not
belong to the lruvec being scanned. As a result, even heavily accessed
shared folios may remain in older generations and eventually become
eviction candidates, requiring expensive rmap walks to discover their
accesses.

Observations on Android show that such folios often reach the rmap
path with mapcounts in the hundreds, incurring substantial rmap
overhead. In approximately 98%+ of these cases, folio_referenced()
finds that the folios have indeed been referenced.

This series enables cross-memcg access tracking in both aging and
rmap look-around, allowing shared folios to be promoted in their
owning lruvec regardless of which memcg is being scanned. This helps
avoid expensive rmap walks for heavily mapped folios by discovering
their accesses through more efficient page table scanning.

Barry Song (Xiaomi) (6):
  mm/mglru: simplify folio updates in walk_pte_range()
  mm/mglru: simplify folio updates in lru_gen_look_around()
  mm/mglru: simplify folio updates in walk_pmd_range_locked()
  mm/mglru: avoid per-folio RCU read-side locking
  mm/mglru: remove redundant NULL folio check in walk_update_folio()
  mm/mglru: track folio accesses across memcg boundaries

 mm/vmscan.c | 67 +++++++++++++----------------------------------------
 1 file changed, 16 insertions(+), 51 deletions(-)

-- 
2.39.3 (Apple Git-146)


