Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC706606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PoeSCK8f
Received: by kanga.kvack.org (Postfix)
	id 866C06B064D; Fri, 11 Dec 2026 02:06:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7EE3A6B064F; Fri, 11 Dec 2026 02:06:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5CE836B0650; Fri, 11 Dec 2026 02:06:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2E5036B064D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:40 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9FD0480791
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:39 +0000 (UTC)
X-FDA: 85530819318.24.9DE41D7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 5B5C640007
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:37 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PoeSCK8f;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972797;
	b=GSwNB0EjNb+/P9KQryOmsIkCDVYluYHTNASLPDY9h+0rowALsRtA3nvOzPFXk9hUc1h3gh
	iCqKVL2U6PkTM0i6ecGestXioRzRqjgb1xvWZoW/xUKCyVKMwj6vn8qKoLzd/OqKBvvpt1
	DT5odHOsi5+mzgNz1xk5jU+V0WoIrw4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972797;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=miya73/bNBlzlm8FkmJXdFB1fH7fe7Hy8IKPuwYFcBI=;
	b=ZmzHuDTEE0qEOGB7bFlxxtk8Acs7I3s+etozSb9P5wL0c6BkoMtJkl5+ghd3ZLGKh7J/P5
	CNLt1rME6NZ4QFqNNFHRL6DKQ2SfR/NQuTRG4ODKXSQm8ol2A3sfC0Y5uX8hcXvsHrX0ON
	H7R3h5blMiD6WvaPejtvYbvCwMNyuNs=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PoeSCK8f;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C7E5445E03;
	Fri, 11 Dec 2026 07:06:27 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972787;
	b=xGxztKnOZ8PZqt16yKyQvIxxcjUrGphl0g6rv0U1MStcEX5gwCt9ltYp1vsOAj6D/4gQ
	 bV/gHRiC4YT13k+pDs/jFmLKBFjfQ3TL4YIeipF+f9WGo3HzN9Own0yBxs+Lf4CANeOrg
	 qK2CbyBGx27HTjKR0SrBHmXNHyMLW0bW9t113/YK2TzAJQRAqmLrp17P15FaAvqXWVb4g
	 tZ3losotdBr6b/l1Ds8RM/Mp5EpSws4a3nsXQ46fQa/uDhwAvDIM84GmPAYgTZeSyJM+B
	 juxfQB4R43hFPBr7nAcCPAHjRm8Wtxe0BSKs4SRB8b+Gaq37EIRs0s7RTTDHiDPghpw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972787;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=miya73/bNBlzlm8FkmJXdFB1fH7fe7Hy8IKPuwYFcBI=;
	b=eQQ3z6O/B7uDq3d9QSxtqUoi7OoeRYZqbd4Z/wLW4hSKpo80UbHKmpupv0ha84b2euDN
	 /mHyfQX1ZikDWsqlvIm5yrlRFHZHy99rFRUsQXwndz8rzY2qpzpdG6Y3JOLCZkHP7++1z
	 p7aRVo5kynH5LPpVldFaW0t18hJgIUp+aGqcj3hOi8Cjc0+D6UOki2u+UvB3VWjAZ8cLg
	 gxoC1tdVw5cf4h5EYVj+V/dNYpiTlj0NuqIv5FyZxRkQhuz7RngtU/YisNdn7eQrJtuvi
	 fBHAhBE7ZeWHVLqseqFlPuo1rYuLlgMbBMBiOFpRxZednxiXXWumLzTw2aFT8IR6wbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B29421F00A21;
	Fri, 11 Dec 2026 07:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972787;
	bh=miya73/bNBlzlm8FkmJXdFB1fH7fe7Hy8IKPuwYFcBI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PoeSCK8fymp9B9oLwhBIL4GUG5JT9QDz/sf872C1X+EPi+IkkXmBxt4+E7CNMosxJ
	 o2i/1gEweHI5ztrJs2x184YwxvJYbnxokK0+fCyUsUS+i9VB7RAdxaqq1WwHErgvdJ
	 eLaP2/rKvDwBQLDCLh63f939r+dM00ZtLYzNsLI63wQEvPgqRr1DxLumSTPZa/dm21
	 QyFoFElKAOFsc3sA2hJO7EOmV+zkQca9UqEHE/Kba9yPD4mlMrvt4Kf/rJoQjFMycH
	 YstEFyCjCjPEYMNguHidAis2xjABq3zBO5m229AlfjDcKfofPy9sy8BRkyu8+0TDxc
	 CVceoatrV4pqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E56F6526C3;
	Fri, 11 Dec 2026 07:05:33 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:47 -0500
Subject: [PATCH v7 61/65] dax/kmem: add a private memory mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-61-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
In-Reply-To: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
To: Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Harry Yoo <harry@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 David Rientjes <rientjes@google.com>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
 Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dave Chinner <david@fromorbit.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=5737;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=CicyvNRt/qz+FtBpIJZklNUuqcOFu9YvSFmL5RBedAs=;
 b=d64n9E465ML3euy1nE4BGrqG7DwP5r0bm+KnGSJmuyPQd1F+8ldiPpY75nVklg3p/9sUr02Ov
 yd5kLvo7yPLB3iwSrUA7IIrm4j10ToWw6PhS72n01HCcxsT5NsrwcQp
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: cw88u3pdwgfpa1x8xf4u3mp7dppd9win
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5B5C640007
X-HE-Tag: 1796972797-342675
X-HE-Meta: U2FsdGVkX186SIiUEQggary7XLYKK6YBFBMf+ok/rcWJQnMut3aqAv5bcXon2X9PhGkCbtUpl2U6xGkCgzQuw3Vk0iVcxbay95lpPlXZc9eZo3lDQiYjESAXXQEHPAQc3lQ1Gqg8885P5+rsfuF8Pgaz1V56gwJEdVzOQuVHSUHTP3Pv6Fm3nNNeWKH4AwKAE68c+BOAkBywrdRR2EwHoe4IYNuAlxW7Au4LPD9BqOvAFSMZKaSR1bWKOmZFScsybZTDY6k9LPeqerzzuawXtVzUgY/wwfV0ncb8EbOcxotZGZ2HZaZ3js8FgTcNn5XQw+3jx/mIhLPi8bVb8o7/FF9UamIBxsCUmqBlQLWe/9F8CrGSamAmFw+N0zGUvLAYj6YAI8eURISl3+hQXx7oTkG4miAuHm3FpYgZMh4iDOM+/DvAP2DoAfz8Eu19NSTGBJ0VSUI3m0QtSYHD4YDzy6TpJznOR4WPFhBRr/ukw194xoVlK/I1cDSasfverQDqLuS0LKI5NgseFFp4jViCEtSaoLTuzvyy+mYWH/7CKbAK8p/X0XTL40AVdGle4J0fAr7f7+vZ9DZYqiwUALnnbLczeLxi70ZkeAPwvFWWDL/EcJSxze2PHUI0Y17VFp3D0wDyksWtj98Hr3D0tKLK58BqdyVd9q+wmSLll4VTPgh+9ZILZzIMq0pvCtCwQoel1erSpZn8B45Lmq6vQwKAdmRD3P5CFbqXsdoNmYAp6bT7hjfziSnheVith7Z0zLCtmFRqMA1cvdIaZmU9e9kkN/VxDy0PmlfyUweeMuoYX1/bYjzwPQ6nJzmIAOfdHry532spNVjYVpT6YGtwh4GdzfSevZ/EBMghOKU4R9GuR0dY/fAUgg1m2zhZSF2l9ZXO1rIq8hflBfhqe5barzzWel+NS7pX500te173V/cq6EH99fjQ2JvDMzSWYqTJOE8wpCugjTL/N0ya9Marpys
 s/4WmFUy
 tENKKt2LpH6C/RFNpSXe2iNUvFfxtluKlieODogSJcmeKlgjGOY/bl5rka9kjXRp3Vy09WTU9RgPWprXyorXX0WUm7H89lZf8nyuI10nL7QmNyjaJePdvn+g8MhVIl7nXLLMJXITr6DUeY5pRsMgfzoO/RUOBtd+Ht9PFpPw9A3cpubkLpnz9Crr1EpxiEcrs7R9iFvfQBH2XP5Hb/QEvh65YOiAq1CTjvROb2P44ahGDsvzE6dvdMiQw/RtMJ5+rmFwsEW78L9Rv7x5HqSB/uJPYIruYP9J1iltiU41s0bB4sLTG4IBHXtM2wZz1jLJ2rl/K5xabk0cHdg8xPjy4FYFhRruB/GotOmv+tC5iEa4gpKoNzypjIH2891SC5DtIXQmiACaIDLsQaDQJdbkx6kF3XvBzkOJwNUNzoxItKwhWqDnXsPgs0v+O/okU2xsJUWRSTWfJbui5XoJz7gHet4NnM1AQ9hGo8/C5Z+QVPQJnqeRdrD9yhi21eNO++WX2LKT+b2B8fEE4PBlodGB00dLXvwuKzFKP76ZdzKh5hu8zCJnY3TFkHYjv5EgToVjjW9amgZPy8sQpYIiWkffb6d0UqGwMXuryY4xwkwX8T2t2znTjOsxhk0Tubc4Pro1phX1pRouAh1rQ0cnVf8aUs0PEOAmmjzUq+aS26LqGqqkWdNR/+X3ntCcRfGnp4tXRAQpYSbMQX0N6n256TCILXMhgTu6EChSOAsXHYhS6js8o7JJ3uaJGVmwpL4hLT/UFEAAZqNxqXYnpjx8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Add a `private` boolean sysfs attribute, defaulting to false (but see
below) and changeable only while memory is unplugged.

When true, dax/kmem onlines the node as private memory with
NODE_MEMORY_FEAT_MEMPOLICY, NODE_MEMORY_FEAT_RECLAIM and
NODE_MEMORY_FEAT_COMPACTION.  This can be changed to configurable
in the future if a use case arises, but for now the only user is
mempolicy memory so there's no need to complicate this.

The attribute is hidden without CONFIG_NUMA or CONFIG_MEMORY_HOTREMOVE,
since selecting private mode requires unplugging the memory first, and
the default behavior of dax/kmem probe creates the memory blocks (an
unfortunately backward compatibility wart).

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 Documentation/ABI/testing/sysfs-bus-dax | 21 ++++++++++++
 drivers/dax/kmem.c                      | 61 +++++++++++++++++++++++++++++++--
 2 files changed, 80 insertions(+), 2 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-dax b/Documentation/ABI/testing/sysfs-bus-dax
index 60703fffa99e..2be90fac442a 100644
--- a/Documentation/ABI/testing/sysfs-bus-dax
+++ b/Documentation/ABI/testing/sysfs-bus-dax
@@ -175,3 +175,24 @@ Description:
 		A device can only be onlined from the "unplugged" state, so a
 		device must be returned to "unplugged" before it can be onlined
 		into a different state.
+
+What:		/sys/bus/dax/devices/daxX.Y/private
+Date:		October, 2026
+Contact:	nvdimm@lists.linux.dev
+Description:
+		(RW) Select private memory when a device is bound to kmem.
+		Accepts boolean values. It defaults to 0, or to 1 when the
+		device's node already holds private memory, since all System
+		RAM on a node must be of one kind. The value can only change
+		while state is "unplugged", before memory blocks exist.
+		The attribute is hidden without CONFIG_NUMA or
+		CONFIG_MEMORY_HOTREMOVE.
+
+		With private=1, the next online enables userspace NUMA
+		placement, together with the reclaim and compaction it
+		requires. The memory is excluded from ordinary allocations
+		and from other memory management services.
+
+		Userspace can bind anonymous and shmem-backed mappings to it
+		with a single-node mbind() policy using
+		(MPOL_BIND | MPOL_F_PRIVATE_NODES).
diff --git a/drivers/dax/kmem.c b/drivers/dax/kmem.c
index 5ec653bc88f0..237d5bbc2aed 100644
--- a/drivers/dax/kmem.c
+++ b/drivers/dax/kmem.c
@@ -46,6 +46,7 @@ struct dax_kmem_data {
 	const char *res_name;
 	int mgid;
 	int state;
+	bool private;
 	struct mutex lock; /* protects hotplug state transitions */
 	struct resource *res[];
 };
@@ -89,9 +90,15 @@ static int dax_kmem_do_hotplug(struct dev_dax *dev_dax,
 			       int online_type)
 {
 	struct device *dev = &dev_dax->dev;
+	unsigned long features;
 	int i, rc, added = 0;
 	mhp_t mhp_flags;
 
+	features = data->private ? NODE_MEMORY_FEAT_MEMPOLICY |
+				   NODE_MEMORY_FEAT_RECLAIM |
+				   NODE_MEMORY_FEAT_COMPACTION :
+				   NODE_MEMORY_FEAT_ALL;
+
 	if (dax_kmem_state_is_online(data->state))
 		return -EINVAL;
 
@@ -126,7 +133,7 @@ static int dax_kmem_do_hotplug(struct dev_dax *dev_dax,
 		 */
 		rc = __add_memory_driver_managed(data->mgid, range.start,
 				range_len(&range), kmem_name, mhp_flags,
-				online_type, NODE_MEMORY_FEAT_ALL);
+				online_type, features);
 
 		if (rc) {
 			dev_warn(dev, "mapping%d: %#llx-%#llx memory add failed\n",
@@ -380,6 +387,33 @@ static ssize_t state_store(struct device *dev, struct device_attribute *attr,
 	return len;
 }
 
+static ssize_t private_show(struct device *dev,
+			    struct device_attribute *attr, char *buf)
+{
+	struct dax_kmem_data *data = dev_get_drvdata(dev);
+
+	guard(mutex)(&data->lock);
+	return sysfs_emit(buf, "%d\n", data->private);
+}
+
+static ssize_t private_store(struct device *dev, struct device_attribute *attr,
+			     const char *buf, size_t len)
+{
+	struct dax_kmem_data *data = dev_get_drvdata(dev);
+	bool private;
+	int rc;
+
+	rc = kstrtobool(buf, &private);
+	if (rc)
+		return rc;
+
+	guard(mutex)(&data->lock);
+	if (data->private != private && data->state != DAX_KMEM_UNPLUGGED)
+		return -EBUSY;
+	data->private = private;
+	return len;
+}
+
 static int dev_dax_kmem_probe(struct dev_dax *dev_dax)
 {
 	struct device *dev = &dev_dax->dev;
@@ -457,6 +491,12 @@ static int dev_dax_kmem_probe(struct dev_dax *dev_dax)
 	if (rc < 0)
 		goto err_resources;
 
+	/*
+	 * All System RAM on a node is of one kind, so a device whose node
+	 * already holds private memory starts out private.
+	 */
+	data->private = node_memory_is_private(numa_node);
+
 	rc = dax_kmem_do_hotplug(dev_dax, data, online_type);
 	if (rc < 0)
 		goto err_hotplug;
@@ -560,12 +600,29 @@ static void dev_dax_kmem_remove(struct dev_dax *dev_dax)
 #endif /* CONFIG_MEMORY_HOTREMOVE */
 
 static DEVICE_ATTR_RW(state);
+static DEVICE_ATTR_RW(private);
 
 static struct attribute *dev_dax_kmem_attrs[] = {
 	&dev_attr_state.attr,
+	&dev_attr_private.attr,
 	NULL,
 };
-ATTRIBUTE_GROUPS(dev_dax_kmem);
+
+static umode_t dev_dax_kmem_visible(struct kobject *kobj,
+				    struct attribute *attr, int n)
+{
+	/* Selecting private memory needs an unplug, which needs hot-remove. */
+	if (attr == &dev_attr_private.attr &&
+	    (!IS_ENABLED(CONFIG_NUMA) || !IS_ENABLED(CONFIG_MEMORY_HOTREMOVE)))
+		return 0;
+	return attr->mode;
+}
+
+static const struct attribute_group dev_dax_kmem_group = {
+	.attrs = dev_dax_kmem_attrs,
+	.is_visible = dev_dax_kmem_visible,
+};
+__ATTRIBUTE_GROUPS(dev_dax_kmem);
 
 static struct dax_device_driver device_dax_kmem_driver = {
 	.probe = dev_dax_kmem_probe,

-- 
2.56.1



