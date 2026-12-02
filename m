Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F79E606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 06:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HgP7plX/
Received: by kanga.kvack.org (Postfix)
	id AE2766B05F1; Wed,  2 Dec 2026 01:17:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A93266B05F6; Wed,  2 Dec 2026 01:17:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A8A66B0613; Wed,  2 Dec 2026 01:17:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 77BF26B05F1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:17:39 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6DE441201DF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:17:38 +0000 (UTC)
X-FDA: 85498036596.09.E09E4AC
Received: from mta0.migadu.com (out-51.mta0.migadu.com [91.218.175.51])
	by imf20.hostedemail.com (Postfix) with ESMTP id C56F21C0004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:17:34 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="HgP7plX/";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.51 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796192256;
	b=jyiJIdve3cSS+zuzJhEsZb3/M7PJmRZ+GnYMGY33DZIgfL15mO0tGmzneNPR62qMrEnsKh
	QzoD8XLLavv+Z4bFUu73MXIWT8tYNIiG22Wdrp3PyrB5i+AJI1tu5KHtWuKD5FTdEPsPno
	WphWeiseVgJEK39mwaqNJH4vNzbsRdQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796192256;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=BjWWMRO2AIwuGC3+PLwqw5fPtsN/QnnWd3i1qMmaCRY=;
	b=vlONqUONr9YSunFgtzcJn1ZrAlIfkSSn9HHUAm4EW268zRHNzELL2fdh27yh4+olenVzQZ
	14PPKLib5XdjjWn6OgxxE1g5w9xls9UkB41RyZqvoeeCMaUp1QodH/q/4hvCvuNRn8JRuh
	Xm977cN2JnZFydKT55O5kzaz0XmhIVM=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="HgP7plX/";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.51 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=LInhz7PysK0hvHPM47J/ceSBIbf4CFFuO5z3KiHBggU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796192250; v=1; x=1796797050;
 b=HgP7plX/dPpa7RP+c4P2FQDD4Dys16llonkMi68L2xLxMuIvy2VzYCYhVO2sShy4NHhU5j5Z
 5egwgB8zP7IzCtPPNNcxGTo/eHGp36pSGQc6zTgdxbmvO7dSI294vL1OuSpJw8j3jBHYbX/q2BX
 /vKeXb87dzt3nR1MfHnqWa+k=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 7efb91dc2444884f;
	Wed, 02 Dec 2026 06:17:30 +0000
X-Mizu-Trace-ID: 7efb91dc2444884f
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	kasong@tencent.com,
	baohua@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	hannes@cmpxchg.org,
	mhocko@kernel.org
Subject: [PATCH 0/4] mm/mglru: cleanup series and a small correctness
Date: Wed,  2 Dec 2026 14:17:14 +0800
Message-ID: <20261202061720.284064-1-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.52.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ii3zh7bk9zzjmuzjc7psmcr8bg4jppcp
X-Rspamd-Queue-Id: C56F21C0004
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796192254-906908
X-HE-Meta: U2FsdGVkX1/jzqX6kFUrJr8gMkuDba6EoKcai2eHvXEuiG8bjyWK2cX+GOZ/Z29Qairupk6W7ScNs5Flws0xTSxhiEpYCG4j3gE/V9Z48j/H7qwF/gYhfBaAUvWC4KLNPwVrZll8XtAZG8Xw4Qi0fxOcrUE5HAj2W2+XSmFrApZBjjnVxinhhS0cVyPZbt2KaSFmxspRQaNmEJT3EMs4A7Jx1d1VBVT0/GRBKBgudTC358eUBvs9bvnUNeFuhBJsrHP9dVBT3RZRIVzH3EqpFwN2GXQ1wtBgJavwDVxBP/hlG0rc/qLvnSkwg+5fAFgl4GJLJrWG8YI/6yzD7VNBv2LjFywtNsLRxrgRrj67WLG/IUdFooiKhL8KSViit+SktIYfhRQXchsVyTVUCwgM/602DaEHU3piaa1BKaeSc57ifGlnOTZsNpk3LXS6PvQAgNalCYUitXIMNeMH1tiivM7SHseGxPzRjRCEvOE/knFKDJ7x/iO45on5fVCBTZJclfNlcpiaMI/r7s5TttSCmCxOkxymhS+rgdgjDdG39P0Ch38pqu+vZwvaa/zZVwpkLcnERw5O2OXmmmBonNs8wHVxNQ+8UcgabjHtq3sqAL42Fz0eIDERWlcKLEhOqf6D49+vV3sqIuaID9NlnY+/YD2em77mdYz0pqEEQgBSmZUp2FcSx4lPajKIIYrR8WiFzNba2C3CHGAqx+R1Sw+tgfFjC09lKsDRPRaZZ8TiOoeYbMXMsYoqb7JQV2n4ZfUUZdWvPVQ58Zew4Nv44668wch0IJrFdMJUvQwLAOVRyVqqs+mFH9kzU5dU5Ni20gnhopp5UGg3bofC/kIw7qh67SAD8EhAHLWgzpgfjI5+xW8/0GtJoC7rrDKjsm0CW0DA0budBYaB2zOxhqKBAbgZAMp8yo1niqtKHZpGrIVAlltv0x8n0fip/l79AJau3BTAunBhozkdcxn5qb3odfH
 ZPsuWLUB
 xeQs468+0WtGPk1+lCOJ0XTY6RjDkzAXbrLA9oUMQ5bxhcPZSjVh9DVH/bcEbTI/mrB8dHpPxy3cWAcLsqu+pfHC7qMA7N8BlRh4MXD4pbl5GJJoVtjOZczgPCYrv67LAJYgQvXhBiMzJFKF8Gzj6JVd0/z2RI9ldQFatDgpV//WOlJnlkvcVpMRWseRhA9LB3qBzUCOUPYL6d4ZpvEaqc20esezhXcFcg+rlbgfkrYObtlK2NZe/4tJ93hkSKgKRK0rJtIYa2cRrFMrUy5kgxYe0176AcdvGIwHLjxRY42jiJOjeeP3bty57yRcjyn9cwRBGMMs3Taiox3LitMGyOQCrnkBsFdTc6dS4Q+m1orsjfM7OsPB9VJ3ZM1floh0gtGGC5YahsQHw6lYa5M1M3FQy4DXJUm5ox1UA//Rr+dA+o7wMGeZHWlkw0uP0evQOwbp5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Four small cleanups in the MGLRU reclaim path. Three of them are pure
refactoring with no behaviour change; the fourth corrects a vmstat
counter that was being fed the wrong thing.

Baoquan He (4):
  mm/mglru: use a common helper to check evictable type
  mm/mglru: rename positive_ctrl_err() to should_reclaim()
  mm/mglru: split reset_ctrl_pos() into _update and _reset
  mm/mglru: stop counting isolation races as PGSCAN_SKIP in
    scan_folios()

 mm/vmscan.c | 118 +++++++++++++++++++++++++++++++---------------------
 1 file changed, 70 insertions(+), 48 deletions(-)

-- 
2.52.0


