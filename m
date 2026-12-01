Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24454606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lE+gKt3O
Received: by kanga.kvack.org (Postfix)
	id F12F86B0655; Tue,  1 Dec 2026 14:03:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EC30F6B0657; Tue,  1 Dec 2026 14:03:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB2B26B0658; Tue,  1 Dec 2026 14:03:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B75326B0655
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:03:04 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 76A8E40FBD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:03:02 +0000 (UTC)
X-FDA: 85496336604.10.B31C936
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 7614418000E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:03:00 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lE+gKt3O;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796151780;
	b=6fVhtwLXnyN1O1SkAZJWXjdNJZ/yGTKedJxFEZydzawkF1G9S541y8r9NQ6nDYdwX8THK9
	GLbNbvp+ZUo1yzxi+d9/ZMKr1SR9QmDNVYLjp2pAeyX8MMnesjduFb7OhQd06/iGtkvh98
	jI0kAM3heSJ/nQ7zsIcxczbohEItOuE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796151780;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HHG5nm87k2eZl3uXgSIcUzyrjdQJoy2ZAGUJJ/x0Irc=;
	b=YQxXIT2PJSAVzupoD30tqsdxO4PFfmQvAi7vhmAMgF2Nw5EWtwtuOg4tLtwMRe9E0PttQA
	+mNjNJ87aSicyQLP+f4V8H1858UchqQOXthJ9AxxV9K93tYzlvcjwu0XmTCQbuupyQb3ya
	//4Rxz3Q79hKVlM5lZzM7qHuhZ4hoTs=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lE+gKt3O;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A12EC4555D;
	Tue,  1 Dec 2026 19:02:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B72FC1F00899;
	Tue,  1 Dec 2026 19:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151779;
	bh=HHG5nm87k2eZl3uXgSIcUzyrjdQJoy2ZAGUJJ/x0Irc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lE+gKt3OwI7+E1RrXnOyO1nRfj2L4EJ+XwO3BzstW9W82FZUOFyzZzMfvn2gol1nF
	 R4TI4r0rvU+QES8DTNeMCQumTfT2re15WL7c/JdEJQgUJ8s9x8ykNVjU3qbvZywEi2
	 eMONRTqKXInfZUfA7NrxM6wtclJrKDC4B3k9OroDQzjHnqf5wRI9IpyaWguoYNt+7/
	 JL/5m5Mq/IReMiCebML9V8wvfd0FX3/upFEsUUMdrhBsdeeHdaEkTXGZIaYvmpazgi
	 s9kefFIdhgyTdaiqxvywrzapo2FwL+Wt0oOvvsLcVGv8rIg6ql5kdD9JaXImAy12Ty
	 SAiDUNBnazGhQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:59:08 +0000
Subject: [PATCH 16/17] MAINTAINERS: remove inactive mm misc reviewer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-16-a20c7610600e@kernel.org>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
 David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Youngjun Park <youngjun.park@lge.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, 
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=719; i=ljs@kernel.org;
 h=from:subject:message-id; bh=yY812ERoPOH57CqYhFFt+ap7Bja6cR93sGuQTjb0AkU=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf4tdfP+sei/kmIE09nzE5Ld1r8Q//dMeb3j9jyWr
 R+mPTDY0FHKwiDGxSArpsjy/Iv4/iCRsHmdF/zdYOawMoEMYeDiFICJaKxkZLh6+dC3Vyc/rz4X
 vfe8aUve496FJVuiJyvNKfcy+8HQXaXDyLD8T67LdbvY87u4g/e9+ub4x+31jg13lfozPnJkGRR
 +4WIAAA==
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Stat-Signature: nuc1r1b5kxaekzshb7croe4jpj3b66kg
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 7614418000E
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796151780-25121
X-HE-Meta: U2FsdGVkX18HGdnbD1Jo5YshO3cHsEDuDYZP6dzjAHuVZCCjmZY0BakLWZAuPY1GA7tYyCY2gZIEkQsMF/7u4zTKCGBfRpyhr10UESCIhZWJOAWa8Uo7yV1hducTI656kXPFJ+OzME7BQSLcdQ7/x3OVtYDi84UiQljyIZGcp2jsvAovXA9mU8KpwT4jhHWuoJPHeepEiNrlr0fys1xzBun0Rt4PqGmWxTk5gaiS8R2qPA+G8gogxii7kyDdnHRSXMYVRgaNjm4YbmSqUcBCeb2zZcicULOjvtaeuI/Pv09O77SyOzEm2sgcJMrUIAvJO+1TLTH779FN7OSC0NsskksiciZT4CYbQ4u5qPtftxAOkk7e8BBDcNt+aCzD8xRzHD4r/Z33faHBfHoJkyxhnunQuX/Yt/vNQzwJE38JjTIbndekvV94qOzPLDFE5sVqLmXOArct9VG3lECB3TuiSCMO5bp4EewIv22pkiEFYDgnhmJvOxcfbK8/E6fG6pQtQi8p2gtgEMxExkZ7IduJKOC0TMun7EGOgiWcGKIct9F4LyvK076usnmdB2H5So5g9LH98Dot1YdaEM37UUivl0LXV/gX/fOEGsb9u2H1QR/sDyox/PwccnUt/sjTCzIsIclNQX5yFB3vAizdbdLDF1I2gzQMZzfqoXC7ZXGsEv6MPCRnvn+iMmXTVo3cfI6i2ZnXpTDebRx98LuVBhTHND6Png9htZbuA0TVfoy09+Io819pRJl5zenuA8PVrG+jAzy9x3x0XelYcc09+Uy0F7nyjkYrGG/Zc2hY9O6G8twJznB5Tk1COoYzIzRW2s7nPCzutiJ/3bIItUU2XqO7ApWZ/KOIWJNcE9goVRgiPsuxx6BzCdF4rVPE6YCfZ9t89fLQajJjSsM8jS0BUJqMxpd0VkFR929+L8gWxrUwHjcKWad9jUI/IR/07QwYuH9c6zhBdRUoOmvUKdPJp3O
 X62nV6Yh
 phGgFeQj5mgGcPGycXyA2ZLvBrDylftB9iObw0R3WE5GEvJmwFprFkfjORRXf3LmKABfnqinket6oVRC5ZAdUDHQ6WSYDDa1v7GzlMsuY15ojo8jgF5GYbVeJTtfdx7zHoEzQ/qOZw8n8QmNcyizPYIWtkymTs1AuigFmj/f54iPAgf1FNvU3euES5oDh5F5SccaWFnehKD+K0zxm39onHLEQOUZuydKdLtR2o8t6Fff/AoMElnACTEatfoLhO1zkIVgQiG1Z0Kd4evfkZ28wzLVzgszfadJDQYd88U6tBaRlyXlWY+rnNYu/B6y5tpCyG0voWFt6DEN43KSg5vtpsWJX5yMR4t4Qkri3Z8MpCjxFQXoRBYdyDyoQ6Ixp3N37N0ysFxyNyZo+A2iwQHmAb+4QcZDojDLRhWJnT7dHyhfE2x15KJpjTOqDDQRcmbyc8MwBQJdUNlqENlZEq4alCp6CuRjjHHYyPZ6tmhkG2RF/zW0iYp8nZwGwr6sZd1yOJo5GTaII3brRmrkcNooZkTLxefcTsjEcagGG8UqlwpAT+Mwo75ll7CLQEfo6f1XCycscJwtHg8j4hmoMiMa0O+lQRBhNDP8BZyKcsq4wVLxrlSAP/5KvyBFuysbKf7n9Uh51Mo2nf9Hla+8KNb/zoyUkCFtqg/Y4Qgee/qSALXADQLOuWIjaQhkHwo59Ftf6ezkLs88UYMve9liaSAbZjyXS5/yBBAKR47la
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 946 series touched the mm misc entry, drawing 3,292
replies.

Liam R. Howlett - 8 replies.

Remove them as a reviewer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index f0f7b723edc3..2888332038b5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17653,7 +17653,6 @@ F:	mm/migrate_device.c
 MEMORY MANAGEMENT - MISC
 M:	Andrew Morton <akpm@linux-foundation.org>
 M:	David Hildenbrand <david@kernel.org>
-R:	Liam R. Howlett <liam@infradead.org>
 R:	Vlastimil Babka <vbabka@kernel.org>
 R:	Mike Rapoport <rppt@kernel.org>
 R:	Michal Hocko <mhocko@suse.com>

-- 
2.56.1


