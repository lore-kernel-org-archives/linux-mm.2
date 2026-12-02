Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FA1A606A327
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:55:44 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 999E06B065B; Wed,  2 Dec 2026 04:55:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 922A86B065C; Wed,  2 Dec 2026 04:55:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 85F9A6B065D; Wed,  2 Dec 2026 04:55:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 68A7F6B065C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:55:07 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id BE454C0257
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:55:06 +0000 (UTC)
X-FDA: 85498584612.13.BFF6F08
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf20.hostedemail.com (Postfix) with ESMTP id D8AF91C000A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:55:04 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine);
	spf=pass (imf20.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205305;
	b=7XtWdaWsPB9GQ4q+sCrHKHyTFM+Mp5RKPgREooDgWuhdZOckaywJsjL5nabQ/kcLmImKah
	+TrlP8B/yYJgRW54tiX84J/SzmOIRQFULl/leFgdh8rpII53IbIaJmZdI0j4vR29nwa/0C
	UEJXtoRzxnaRY0vGwwQD4cWezq6w1xM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205305;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=X1fY/WMsAMdJB4sclcl34yK/gZH5heCPExJFmYowsuA=;
	b=AVnSP6jf/eJ+DriIsHVTEs6RRPwxwLIOL88+/w3OcqMi4HtTxPEEC185W8BHj3+K64HAsc
	x+FYY/xsXxGUOCwAVJTZMUPQ8xdQVbbZjv3/ovTxSX9P5NcFlKX9DcROLuWdxYsZHQyNJ6
	bE6L7knfl+tGk9TMx6SlWLNUwwgp0xg=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine);
	spf=pass (imf20.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso11773975e9.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:55:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205303; x=1796810103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X1fY/WMsAMdJB4sclcl34yK/gZH5heCPExJFmYowsuA=;
        b=RpAW6N4I2pb7MsBANIuE84uZmOlm+zk0jJeHSmMbMl0cDgs/gHHtdUpbO2c3sHhnjf
         E4c/U8s7/z5L7n/WnrO/NY7KXfB7YAl7p61X8sd4E9764wLr44RcXdIeX3keSJr4uTRb
         ijS3J3iqmSTe08InkVCaNLTemxrpqwh+IkKVAT+f7HSn1ACeRgm+3t/u5vqyKSk1a7w9
         1OhUlMrLxW8tNuPM5R4BwpN2GGIhqK8iYZ0DqnobcE9T7TVnSrz3Jev1pFO/BWidz1DV
         TasUqU54n8lGsVmNrhf+UTZ4EpHk1dR1swd04daTPoHG0fQhs4RTfmnqGw3llCIbuew5
         ZHBg==
X-Forwarded-Encrypted: i=1; AL+hErERy+8Xhwqp3WS8v4Lkxf9EHpgDAV9PMD8MVrvk7iuhzsG7pri6fPjCVOBEktiylC6z1WDiCrpmZw==@kvack.org
X-Gm-Message-State: APuU4Z9rXOpV0Z/rqP0jsoAnUyJ/BgkQnmBcO3bY4Fa6mwgJFcEcMleh
	TaFg/ib7PQKdWi3SXzJVbPtCiftARAkYDRTz+fCS47XR8NUu7cjCZZVU
X-Gm-Gg: AZFdTZcPPEgJslk8WD5tqiAjbFXwTBW4C/QRk8d994NxNdg3YiUNVLonLT1yfQrh1vk
	W9wJ6F88ahtJerSCez0bH4R4oPOeZpNITCdlkHw1o5e6m6+MM73l4RX3miSDyJFVsNf9px9MKld
	POvihotoAF43lsxhNMx3nhcn3E6EkJKycWPGprInoMQNyMxv7U//S3zKUGYiZXkU23xFjnmITrW
	++xf+ciWe85WnPw3qu72oJHd2crzK+0VL+homSl6bTauHlrPlSzSD1ET4p/4fnp6fnMYwD/976n
	Pt1oklChZ9Pnn7Zgv8EAe2k2PUYhIegoMVNghLw2BCWlsIq1NmzNqwUByHIjs4ZkFYB6I2ZB5SJ
	yl5hsQa1+A1GVNJ6g/SiMb8+kTi76YnWjTYD7xAj+pVUYUybOh0YpyJKXfrG+GRtpH2W7uQow+o
	x9BPnemEcMC2IFgaDZzIArIDBu5e+Smrh41cmCHZxmZpAoRQkL/34ZjJds9K53EJy8Bk5caJsGE
	+Od9nWgjdy+wRFai0SMsWsUkdQg46lPF3zt794hKXY5vFVETeTRxVpi04kcfkE/ptgwlk/y2tmt
	NV0LOp/bReMLRoZ8MItpHZx35JSWph8rWX72DSIXFW6KvaLPT7wi7auvZ/wH
X-Received: by 2002:a05:600c:8b76:b0:4bb:b796:66f8 with SMTP id 5b1f17b1804b1-4bbb7966874mr291580505e9.21.1796205303470;
        Wed, 02 Dec 2026 01:55:03 -0800 (PST)
Received: from tiehlicka (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1148433885e9.12.2026.12.02.01.55.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:55:03 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: David Hildenbrand <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	mhocko@suse.com,
	Andrew Morton <akpm@linux-foundation.org>,
	<linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 10/10] memcg: wake v1 OOM lock contenders on unlock
Date: Wed,  2 Dec 2026 10:54:03 +0100
Message-ID: <20261202095450.296675-11-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202095450.296675-1-mhocko@kernel.org>
References: <20261202095450.296675-1-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 64wi1ybsx8e8ad7ppxfwxjssfh49ghiu
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: D8AF91C000A
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Rspam: Yes
X-HE-Tag: 1796205304-113650
X-HE-Meta: U2FsdGVkX18C/dQaaUfnOVl63A6+Baf30fRfI40jactt7iYUaM3HxKYThoOOsGhAZbDiXY5REvYAb7p6UNYCGJ+W8NRGJ1ZmohFCCcnx/gzk7li9TMQLstLAXHpiB9n8QmbFbOU7WKVyOIl427snscXD7f6R64Ln4PujKBkgMItvv5L1eR5T0ganmxjcjmLoKRFLB/2O32hHOfkehNZ661UuntMfld72C3WuU32o4hLoXNpETF5I6sZDuhmu9wKO8SHCH5JtGRIer4/02c5KZ5VNRyMBSYe77JF1ziQUg7kIu25jHpEZDe6i2LFqN/PoITLKvpcdcv332jzGz+K9KQ+BHwM66BeAhwQL5J9GPsr5EsEh7eVMIp/LkPd10X7x+NtzOKzdl2lHPZfz9+ABH8YfXbvyEfC2vyCzvwsED+eQ6ZfCKrDtnuxgpPddeOqif4irf/mW+XC73V41NydeK6a+ay79KFDXTnDxS4o4cMOf233SqmTYuNhAat4De+mKENpUg3CjMg05ImeAci/8JHjH7kT3FoCRW/gMENtrr8GMsx1Dfb4lBz5BsAgP5kajTQ8QpGXXYH/Mf+Nm8f0yI2Ol8hrYoZUnLQJzvLwOjIZhDPKQ4YjWu+E7XKPwzd5Vd9ChJ33l6poSpz5A4TyIRCKu/NJtjI47v5UhiLwJYzTRuKKz7nl+6gmNpDkn/qcd9DH+sfuH2NNdzeuOFIhmQ8E2/zbxycQV02qLZIYTAf/E5hqrE/FMEdc2PlTXcn69wlQieUSWLGTjHUhONC4mLt5rC+4cEaMa/YMgzc2wPxqyp3Tj6y3i2SgVWK2i0NU6hvWxwYi8qDhPm1eruD5SzsdDrrEDDtEriB5WvriVg98ccXEojY++kEdfrk/gsz1vNuP/ySkXrkhq8YA3j6mOOl2yIVH15+z3SHHBbP8serXypAOeH0SVLLz6uRSj75vwi1Swi8PoQ39ueJot6KS
 0wJdilSA
 5BM+dVbJ6RhmRxDwF4bHf9yn8sC0mNRIjkqwtEyeLLmhvIZBA3a65icbWQW48saoNuFbaXw7ZYuDWRZdWJd66hxwaZBgDWArnqScmu2yfZGPeeY7ehMvJoqnnc3S/Napg8TvLU6kCDaRKihcQY35DsJI6HoCYQ/mpPFVy5JDbvthkUzhtTIwZVzvGX+ZbmGGnQfc0zfTAiDd2vyn7cT2/mu+KNlMsCYZJaWhcOyN2h0cGC074zHgk/EMm6FGf/GNOdHEJykJvdbSuoY9j+dQouWDvvk+QRAGkw/ZMlo+PPvyHUMmuRMiwwz8b41XDYDW4butCdjFjrDYJmmDjn2q0mR5qUtpJy2wa/9pxai6ftS70skcXX66WEbpnntMWIh1CJNdfkyqZKOnfDHF22O5r3ZzIgv5c6gBrTMPZsbQNM2RThGTWy3WPwHYRiCG4Z0ovOeF20k1ciNO2DRJpts9XPR+IheMEnX3KCZi4d2cnq+9KCMsmEWVq+zNpZkNTO6M17YZ+0MNyWXehYDy+6NRfbvO+GYVU/atusZkl55NPtClPc8QEnRncawE24A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

With the OOM killer disabled in a cgroup v1 memcg, a lost wakeup can
leave a task that contends for the memcg OOM lock asleep indefinitely in
mem_cgroup_oom_synchronize(), with no OOM notification sent for it.

Only the task that wins mem_cgroup_oom_trylock() notifies userspace. A
task that loses the trylock sleeps without a notification of its own, so
the holder has to wake it when the lock is dropped. Commit 18b1d18bc2bd
("memcg, oom: remove explicit wakeup in mem_cgroup_oom_synchronize()")
removed that wakeup, because userspace triggers one. But userspace
answers the holder's notification, and its wakeup only reaches the tasks
that are on memcg_oom_waitq at that time:

    holder A                      contender B
    ========                      ===========
    mem_cgroup_oom_trylock()
    mem_cgroup_oom_notify()
    schedule()
                                  try_charge_memcg() fails
    woken by memcg1_oom_recover()
                                  prepare_to_wait()
                                  mem_cgroup_oom_trylock() fails
                                  schedule()
    mem_cgroup_oom_unlock()

The lock covers a subtree, so the holder can also be at an ancestor of
the contender's memcg: another waiter, or the OOM killer in the charge
path, where memcg1_oom_finish() drops the lock without a wakeup as well.
The contender can then sleep on while its memcg is still at the limit,
again without a notification of its own.

The fix used here is to wake the contenders from the unlock itself, so
that every path that drops the memcg OOM lock wakes them.

Userspace can get one more OOM notification after the holder has left,
if the memcg is still at its limit. An OOM kill in the charge path that
held the lock now also walks memcg_oom_waitq, which holds the waiters of
all memcgs, and is empty on cgroup v2.

Fixes: 18b1d18bc2bd ("memcg, oom: remove explicit wakeup in mem_cgroup_oom_synchronize()")
Signed-off-by: Chris Mason <mason@kernel.org>
Acked-by: Michal Hocko <mhocko@suse.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memcontrol-v1.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
index f2391eea4e0d..bb850d1f0092 100644
--- a/mm/memcontrol-v1.c
+++ b/mm/memcontrol-v1.c
@@ -81,6 +81,7 @@ static struct lockdep_map memcg_oom_lock_dep_map = {
 #endif
 
 DEFINE_SPINLOCK(memcg_oom_lock);
+static DECLARE_WAIT_QUEUE_HEAD(memcg_oom_waitq);
 
 static u64 mem_cgroup_move_charge_read(struct cgroup_subsys_state *css,
 				struct cftype *cft)
@@ -958,6 +959,12 @@ static void mem_cgroup_oom_unlock(struct mem_cgroup *memcg)
 	for_each_mem_cgroup_tree(iter, memcg)
 		iter->oom_lock = false;
 	spin_unlock(&memcg_oom_lock);
+
+	/*
+	 * A task that lost the trylock sleeps without a notification of its
+	 * own, so nothing but the unlock is sure to wake it.
+	 */
+	__wake_up(&memcg_oom_waitq, TASK_NORMAL, 0, memcg);
 }
 
 static void mem_cgroup_mark_under_oom(struct mem_cgroup *memcg)
@@ -985,8 +992,6 @@ static void mem_cgroup_unmark_under_oom(struct mem_cgroup *memcg)
 	spin_unlock(&memcg_oom_lock);
 }
 
-static DECLARE_WAIT_QUEUE_HEAD(memcg_oom_waitq);
-
 struct oom_wait_info {
 	struct mem_cgroup *memcg;
 	wait_queue_entry_t	wait;
-- 
2.56.1


