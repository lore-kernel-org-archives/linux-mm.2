Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D91B4606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 22:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q2DtU746
Received: by kanga.kvack.org (Postfix)
	id B244F6B05B6; Wed, 16 Dec 2026 17:48:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AAD496B05B7; Wed, 16 Dec 2026 17:48:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 975556B05B8; Wed, 16 Dec 2026 17:48:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2842A6B05B6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:48:37 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A712C1A0145
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:48:36 +0000 (UTC)
X-FDA: 85551337032.27.33B7CA2
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by imf23.hostedemail.com (Postfix) with ESMTP id D31BD140006
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:48:34 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Q2DtU746;
	spf=pass (imf23.hostedemail.com: domain of 3QRUjawgKCFgIJ4L4DI36EE6B4.2ECB8DKN-CCAL02A.EH6@flex--stevensd.bounces.google.com designates 74.125.82.198 as permitted sender) smtp.mailfrom=3QRUjawgKCFgIJ4L4DI36EE6B4.2ECB8DKN-CCAL02A.EH6@flex--stevensd.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797461315;
	b=OwZBAsIN2KqIYdJgTy1hMnmwhpAq09NJ3QBR1vo4jup2DlzJNrhW+Gn41AFi+SnyPVoZ1z
	CnDwN9beTm669LO9OV4dKQEAZ1ylZ0qWQT6389eqLyoiCwyXBBlYX7ZoupCxwriBnJBajK
	Zzw2Ngjegq8cib7oRv2VNYtRaO+sD3Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797461314;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=8cJvQUUdKbw+8xxDVxTbCOQyidfmFcnFEMTCWbdl6Gc=;
	b=fhZEuE07WrF1GL2GfG6ZA8vAmixhNj9ObxcEsRnmRk/tgaDBVDV/eBWejEFRVrwbO0RD56
	wpdry6rxzgMSSoSuv0hEy/bvA2QdlvXNW+3MRimFknFz992KvsAUS75+ozRqI+ztB7y4nA
	KU7BSyNe0UMaFyMFhCEIgtrAMkTRY48=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Q2DtU746;
	spf=pass (imf23.hostedemail.com: domain of 3QRUjawgKCFgIJ4L4DI36EE6B4.2ECB8DKN-CCAL02A.EH6@flex--stevensd.bounces.google.com designates 74.125.82.198 as permitted sender) smtp.mailfrom=3QRUjawgKCFgIJ4L4DI36EE6B4.2ECB8DKN-CCAL02A.EH6@flex--stevensd.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so75265eec.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:48:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797461313; x=1798066113; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8cJvQUUdKbw+8xxDVxTbCOQyidfmFcnFEMTCWbdl6Gc=;
        b=Q2DtU7461UjiZNJcdhqs5iF3kZGBWb+vIiS1kUUdP1DG5B0/tet8A/x+rz1PtvSX3i
         bft7qeMJFRb6eL/6Xg55Y/8MaRlaPfUvcSMs8bd6LaUhV65RnaS6YcGMJ4UUhb2fr1xA
         h8WSbSmQQP9c9r9O1MmtdcxruA30Y4nnMg7vLsxwaeYQ1K5QrrHjMyP0w56VTGbLt2Xb
         gVcZBassZ6wsjnxZ+KXY9amqZp9RAVXF3iudPe2y8Zf+92dZxNVSFfkP/TcVB9UAkxtz
         eYS2rZbNQm/G80PdG09/vPDHyFH0eJ65sKJ6+CxNQMtCTUHkCP7+UO/KBvo9Gek0Ahef
         eL9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461313; x=1798066113;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8cJvQUUdKbw+8xxDVxTbCOQyidfmFcnFEMTCWbdl6Gc=;
        b=KdeGR9uF9i2bAuY1HOV+wOoMYHbrvnB25+sKOe6MJpKN0TWWu0xkekKglbsNwN9VSR
         6PUbvceh3Vlwf8TmbpZLAghGZDRYgENaldZNZNWaw44BL1mxF06RSbD8pJjhOfipARHi
         qoM/4dmuCsO58Qd8oxcyo0pt78UjfagJ7WNndsA/9+u2U80GqqiDWBYP5FAe0033xh4b
         AJdpuojSq5OpaH6VeF5GFR8zi4jEeLUqC97p79gVqMKpak/wKsqglp3ktJNxSqFP1Lrk
         9ezR1YQVYTKD+gVWcATPwyxNbi+s06vFnLN5G6BJxv7OZRmjbBpKTc52JcesDVR83oJe
         RMHQ==
X-Forwarded-Encrypted: i=1; AL+hErHesnDGiITc8QdY4ZUUEsL1XOkL1injzJpkQYzuO7qKxrGHg1zoIOZB/2hMDFp//bwlpI3FSJz72A==@kvack.org
X-Gm-Message-State: AB4q+uGdK1LUwaiWXJH7ZSv2BE388U/wlyZD4dZw0me6FTPN6N4OfW2O
	vSUOF2SH1HqEyc8VR/l0BX/JpXOnXbJHJRT77rU83PomW+f2GVXz5v4FSmMILkEnvgwy0YZRt3D
	0SWWbttq8nJp66g==
X-Received: from dybpn4.prod.google.com ([2002:a05:7301:4384:b0:369:fbca:f649])
 (user=stevensd job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:f691:b0:38a:474c:f835 with SMTP id 5a478bee46e88-38a577f772cmr4570271eec.31.1797461313150;
 Wed, 16 Dec 2026 14:48:33 -0800 (PST)
Date: Wed, 16 Dec 2026 14:46:54 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAN4UI2sC/03MQQ7CIBCF4as0sxYDE9uCK+9hukCYUqKWBgxqG
 u4uNjFx+c/kfSskip4SHJsVImWffJhr4K4BM+nZEfO2NiDHTiDv2ehf7JqeerHMXFCqsUetbAt 1sESq3w07D7Unnx4hvjc7i+/1x8h/JgvGGQqOshXSdgd1ciG4G+1NuMNQSvkACh+SIqUAAAA=
X-Change-Id: 20261207-fix-kswapd-cb289f72a9d5
X-Developer-Key: i=stevensd@google.com; a=ed25519; pk=a6x5WAonWPYzUFEOtRWCtq5iW7ebZCyVY1OVYcdJ9K8=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797461310; l=2374;
 i=stevensd@google.com; s=20261208; h=from:subject:message-id;
 bh=2VmLYgcNy5WS3raXidCKV0+M9YxlYsC8a7lKuihMs/U=; b=PlLIBru9Hqi/z1o4tO4I6h+9j3Ird0ot4s4CvoNmWUk+kk8VTof0u2OiCPuKhpuxZBtp2DWEn
 SYhgwADEPM1D4rBewaXk1yFuXx+kqs3Bo9qimBMARk97DrA20sKEZFY
X-Mailer: b4 0.15.2
Message-ID: <20261216-fix-kswapd-v2-0-0e72f8810727@google.com>
Subject: [PATCH v2 0/4] mm: be less aggressive disabling kswapd
From: David Stevens <stevensd@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Michal Hocko <mhocko@kernel.org>, Harry Yoo <harry@kernel.org>, Gregory Price <gourry@gourry.net>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, David Stevens <stevensd@google.com>
Content-Type: text/plain; charset="utf-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D31BD140006
X-Rspam-User:
X-Stat-Signature: m318rhinbiuf6ctz671taskthxtws6k1
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797461314-333572
X-HE-Meta: U2FsdGVkX1+Io1oMhWNYetN+BxI+Fw3QebVr7+db1rgoBTHvWOdG3khi1El9Fmt5u//6Mg60uJ2nVEZnGwa80VqyB4jdI6ekOxxzw5jAgm1s5aWhQQ3XWabwiFzLBB6Vbg2/R+1MFsaMnofKEMItv7KFpyVRFG2eu97fGoryzwpDgzHCD38yoaA0FeAAXyJzpN2FAjrVHjKIkdP+ip5awpDk3QvYyyAbtnU7JgCxAeNxQCwRtzk68D0oxVwl58yhdQHPZnmPo8iLqbg2NSgHtaefjcMFgTimkKWORVwmy/Iz1RkLzTkstkJSZCPCouyBCFW92KsIM/DzLsybDPqjD6MrEYFMt9jAASOyNWvBbqJoyPI02yfRy1dIeUCn6ibXuf+iBsN6ffVVP3mahmaU9Ztd6PB7mqsLozpve1QVCnohOsRinHzKxS/5JYvXyxsRTs24kUmYF38LSBacfrYEiK7R78I6sP9jKnX5JjKJHNsy1dE+//4qrDzNZC2FosJeraH9XEC2xfp7giT31sUJYXwmnwqZ0AcLRGcmGYwWEL7s6qYVW4DOjEguUGY9bF3McZ6MXUyO+gelog9ETycWyqvaDNP9jNRFqWAYYUuA9qV4XsorJ0vdPNPZ7FNxK4DG7e+e5Z9tfzj6O4fdpoCoeKMAUckCQzGhA/RVrU2DIPNTj84Ax3/9yIRlNv60XDNrpFWRs0rEqnNFSkLHJWr/wVFCNiJuDVASC3qoD9U1V58NqgF67ZgNekbGWlzMi2brF6G+pxgm11MvYZ50kOfbfuqEb2hAoBHTAt7q9yf7k45BRb/LQe3TcwTeKKUA7t7knMY5avkH7sL+7GE5FQL2tMcd9TJ46ioYuChTm86/jZmtxEafBwCDGwEyOuC6hqjEvGZ1IU/3xEDem0Y3k4UljmzIzM3lNCy1jBMOmmYRNOUbERC+7JG/q9TgdYyVOwCRION1dCYGL5tOzdHh9AX
 /06ho8LR
 wSkHG9CzzQ7GAyHPZLhZN9JlZIYCJDQ83meal7x7y+2Lh+t+5ZrcPXEayjEf59Z7untq0GfxYSVJ8T0OP5R1VQj4GXdk8Prvod6D0Wr47aaUlhYnRg3KRSpfZ4VNu4nA096W9wTnndXrfBkK6EvV+N7Aco2PchUXzr0HbaasdAN4peoj51p9S2MGfb5rdC4kG1QuRMb+2dxYEYOS83e7SAF/wGIMjM+9sD15MANkzlggP6iaY8gMEIvTQK5Hv8xDr8LfgJCUd2KPltZ42slHJ0oLefJCsy2D4LhriqIcvIS6qfZDYOene56geC21JYLVEAXrpeVsHPq/fv6oTIbViHM4LXZCEL2etNI9lCPtz1GF0obYR+iAe14LNpFtIPhubUWz6X2E98r+GqJX0Cg0P4dIgkVL/+4ZAd2izPZn+2KrSnsDCBJXy0cd2sUoJySbn+jGm3RqOkiaB7jwcDhAgvSMKVYDmPuntad4jhodshQGi8BuEK3jrGKu/kdOmg5ymWBJdkYRW34Ig+FXrPtpwG2XUemb5CPmzg+UijDhZNPOSzSmRVTVGV+nkLccIlZoVf/LuuaMj6IHYkSuRqk608LpwdTqjFZMsLkh1I7zNtHyPkKwS7d9pR6/5Vy8v52YWM/PQOPUIfubHGvd7zZ+Ia3mmkfr0vNwLxbXJuIa7+JzJ9HYSG2uYlTuuat3P1Vq3lUNOrXfZPr1FNCEU5Z2cejeHwr7/qRjRtGET52JilTCA9p+vV1EHn1E1aPT21OzIwKx9YZHiEwudFr4CVZRNtVnN6zWwvefb/f9I4H50GLRYvew=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On v7.0 and later kernels with commit dc9fe9b7056a [1], we observe
kswapd being permanently disabled by a heavy memory pressure workload.

After the changes from [1], reclaim only resets the kswapd failure count
once the node is balanced. Under sustained workloads where the working
set exceeds available memory, kswapd can accumulate failures until it
dies. This is particularly likely with MGLRU, since shrink_node()
only scans the oldest generation in the memcg LRU. That generation may
be nearly empty, in which case shrink_node() may not be able to find any
reclaimable pages. Once kswapd is disabled, system performance suffers
unnecessarily from falling back to only direct reclaim.

This is exacerbated by the fact that freeing pages does not clear the
hopeless state on single node systems. On such systems, kswapd will
effectively be disabled forever, since direct reclaim will not by itself
free enough memory to bring the system from below the min watermark to
above the high watermark. Kswapd will only be re-enabled if we get lucky
and direct reclaim is running at exactly the same time as something else
frees enough memory for pgdat_balanced() to return true.

This series is based on mm-unstable as of 2026-12-08, on commit
6e0881316159 percpu: skip sidelined slot in pcpu_balance_populated()

[1] https://lore.kernel.org/all/20260120024402.387576-1-jiayuan.chen@linux.dev/T/#u

Signed-off-by: David Stevens <stevensd@google.com>
---
Changes in v2:
- Skip resetting hopeless for proactive and memcg_low_reclaim reclaim
- Split kswapd_try_clear_hopeless() refactor into separate patch
- Fixed commit message title
- Link to v1: https://lore.kernel.org/r/20261208-fix-kswapd-v1-0-21028518d649@google.com

---
David Stevens (4):
      mm/vmscan: add early return to kswapd_try_clear_hopeless
      mm/vmscan: make kswapd_try_clear_hopeless static
      mm/vmscan: reset kswapd hopeless in root reclaim
      mm/page_alloc: always clear kswapd hopeless when above wmark

 include/linux/mmzone.h |  2 --
 mm/page_alloc.c        | 11 ++++-------
 mm/vmscan.c            | 26 +++++++++++++++++---------
 3 files changed, 21 insertions(+), 18 deletions(-)
---
base-commit: 6e088131615932d9434d443b97ec29084b5e96c5
change-id: 20261207-fix-kswapd-cb289f72a9d5

Best regards,
--  
David Stevens <stevensd@google.com>


