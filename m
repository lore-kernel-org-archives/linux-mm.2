Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0C36606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 14:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsH1oWZ/
Received: by kanga.kvack.org (Postfix)
	id D37696B05B0; Sun, 29 Nov 2026 09:38:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE8566B05B2; Sun, 29 Nov 2026 09:38:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BFE626B05B4; Sun, 29 Nov 2026 09:38:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9B72C6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:38:20 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 162FC80846
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:38:20 +0000 (UTC)
X-FDA: 85488411960.09.7B79DDA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 83D69140002
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:38:18 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="AsH1oWZ/";
	spf=pass (imf23.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795963098;
	b=E075GO4phcn6PHSakyNPZF5gDrb7UQMaRqU3KdOvok/IGxWpsm9ra2rf9Zbl/CIWCgyWPK
	5jCCq+7gWKyF8adGk47znB+vjPDxsoxLRFnQ+Dfkcmpnqvr8QohevefdSAyVUYlW2YAkD2
	jpk7hxdKLjKkHKjnh6exlJCewQ2pvdo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795963098;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Gin5/KfH+jOm6xY9XkE7jURmmwF2/kFm6zkovVy81jE=;
	b=3kwMgwmUQ0YUBodpIfTcdTIZmCk/5C9TIG0jtKYdlY1oJS9wE8g4XPMYSH4dob0idnmROL
	aIvI7kKPxpjIYqMO4vMB80sGowHrHKpLGa7nuLSPXyjl8uquc52Ikaz6/EbVK+uZBKjq61
	0nXIZENsrhG31hxveHW4BzQ8O2WQDkk=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="AsH1oWZ/";
	spf=pass (imf23.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B194340599;
	Sun, 29 Nov 2026 14:38:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 195351F000C1;
	Sun, 29 Nov 2026 14:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795963097;
	bh=Gin5/KfH+jOm6xY9XkE7jURmmwF2/kFm6zkovVy81jE=;
	h=From:To:Cc:Subject:Date;
	b=AsH1oWZ/6AILWJeubfcegHFw7nU992PSq7hFY0Pmrfp4IwCCZJJpmvtNsGtvANz0X
	 n8GQIzGpv9/ysywgI0CyEijm6Mj+OPgHEFjZZxhA/pxjjtifL1oj/EyMxb5FY1UKQG
	 FK65Q+mHpzPpXXGAzYq9vCjwxP/u4mQMFAH00dceClkQxRm1TtRQrSd7ZzGo7zOAyb
	 7swYRariMKV5+u1jnY8xsnOZc/wUoI2K9ORdtohwIlS3iNAdYETxJExsHX0q/6fP9l
	 m/I/QHUq9inm854tqy/f/Yhvr2gSpooZYQ/zO8giK7Kktc+dYFTjyqpK4uyrhZ2Y6E
	 HgI2xgk/3CUFQ==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: akpm@linux-foundation.org
Cc: hannes@cmpxchg.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	kasong@tencent.com,
	axelrasmussen@google.com,
	yuanchu@google.com,
	weixugc@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	mason@kernel.org,
	david@kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	ridong.chen@linux.dev,
	yuzhao@google.com,
	"Barry Song (Xiaomi)" <baohua@kernel.org>
Subject: [PATCH 0/3] mm/mglru: fix a few reclaim issues
Date: Sun, 29 Nov 2026 22:37:56 +0800
Message-Id: <20261129143759.96221-1-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 83D69140002
X-Stat-Signature: od6ahruozuo6ftz8rczb8c7wp6z1uz46
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795963098-99163
X-HE-Meta: U2FsdGVkX198KVx07TcK35Ll55QqBcr6HYc+stokJ1aPieAFi80MDiKVc5+3YvTenhaTsoFK1zk7l62+w/yp2p7PtwKNOz2Vr0nrKRG8O1DoNxasJKalZsaqi2sQ/3XRb5Vt2I14/e6hp6pv4KVg54SzUjnSu4AIBwUrpo9vtM4NMdYPKlgYRVq57TzZ2pVrzF5Ll+K0WHnbDLS6bozR3W1Z27rWXkWND+/U2jfgXe+LpBt8gWoOzKKvig5QvcovxdBKDz6wtXy0x5HoBfv5EBvia73yMyAy26jxmdzRjla1vK7Bt3JN7m9gvbiURDw5qTN1GgwtQ3HlatpDXb6VHgg54jcUnluD3b8cPdNX3lCO9WQI10yFGoROI7i0ICrSSkL2nKNpnhzLGnVrbUut6uRj+HpSftGJC0V/t0lI63HQu/N8UP+Lj+ye+6ogFHZ7BkyyowB8cPk2vi4AxuogeXCIbFmf6A5rL2UI1iSEAn9GLdagr2JbkEtrabQrrxU4jI07pvqUFsTQWEwNTtv73JiCfACTG97u3aG50WLOq9rvbJESyOsSHSvPK6vSmVoey47WbbIsGumdR/qIDBRYKn0NfAwzyGvO9W9iwJWBmv6Kk98ssauYDbMRn3FKoobwk7fBQ+po4kFNpR+KxkUGoEezLrPevk4Bl9U9SKa0Vh94s7erN4JeWWk/fS+c8cO98W+2LWPG1LslI5DnalP4ghfOaB7XZisjr3vDX18wSA0oU/mVqjhqJSlkarJlkOOsQc2pYhDvsLYLHxZiAJPZ7hWIJjeDkrRLCOVKxyKeyYECQdsaB9WZ4YB9odwHCuA1rYXLKC7kzTPWMV07Sgo2b7X0nklH64AY6te+Swqngo6Kkl7CMnOKUbYGdl7nQZOGqwpzCVc1kxRVkzfRHef7KkKwRI8m7+3ig5Kz4fDWEFlBaSYDHwdTeAmBu+4GlaRrmAW1obkhpo6HCydB41Q
 42thJYu1
 7umdXRmzJb+MONV+pbvsgRtNGXzh1ouGHpMbVFhkE0/rmY4sByKFpRGLw0W3ac0AdoBGP7G2majQv2VyiVAc0JWN18aEeJnPLxIw6IVFgKEHcDAG2F6sc7WIebX5x3QoTRosBv+9Hdu+TRDhx6M7B0S2yFY5svyUxgbrMlO/3ivBQCI7I2NC850KNk0HYoXW6pRcDrUlU0A/dJVsAiCQqkW3iKhvRJhAfnjE+4sN5/ZounYFp2tnUpjkYVzgSFHqyWwgbubk0bjEvXB+R1W7eHwq/Fx3a0Th55dFCpq0f2hxbRYisTTn5VLYg4e94DwTOwylYBdKt/xYzmpFBtsQ3fmZKY5eJZYEq9HJXM9g+LwoXlZl3QLC3vUP5rkM72+7WEDRmrF2YYlAWy8xi00G99oXx9JVDsdz3JAGKVmFT3HqmCBRZpP7TJAE2ng==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series contains three MGLRU fixes originally proposed by Chris
Mason and passed on to us by David Hildenbrand.

The issues addressed are:

1. Reparented folios becoming unreclaimable due to generation accounting
   falling outside the parent's [min_seq, max_seq] range.
2. A potential deadlock between reclaim and compaction when isolating
   folios.
3. Missing vmpressure notifications for global reclaim on cgroup v1.

Kairui and I have reviewed the fixes and made minor adjustments where
necessary.

The series is based on mm-new.

Chris Mason (3):
  mm/mglru: count all generations as evictable
  mm/mglru: test PG_lru before taking a folio reference
  mm/mglru: report root reclaim to memory.pressure_level

 mm/vmscan.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

-- 
2.39.3 (Apple Git-146)


