Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF26C606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqaRukha
Received: by kanga.kvack.org (Postfix)
	id 88F346B0651; Fri, 11 Dec 2026 02:06:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8177D6B0653; Fri, 11 Dec 2026 02:06:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 692436B0654; Fri, 11 Dec 2026 02:06:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0C87C6B0651
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:42 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5176D160923
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:42 +0000 (UTC)
X-FDA: 85530819444.22.B130FDE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 0DE2240005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:39 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XqaRukha;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972800;
	b=K/mZyKTXg3ofGOye6YO2P5pelmfDcN3xcbbx3UPnX9d0ezpI0cXktz/Lo1sdr73KpMqs3Y
	RCdJDq0GV+imMq2Xc6pR1yZXUSNGz836Vrp6OcjNPz5ZlxEpZDTJMDBij8x3jPq+GM9w22
	JBp8tXyby97XlOq20wBSj+yQnzBF/54=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972800;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cFN2TafXQJBDuuVCQ8s5xYewSR1ObLeN4JVGyxg4Umc=;
	b=YczrI1Ok7/5I5UjU5dUcFaSQQj2irsVZ5KrkcFmA/0sVZ6nXb3fL/zPiCPVH12JdPro6PO
	vldiTtseAOdYYOhfw+92cXaBQ1S+U5oky4Bv3rWLAV3xHHeH+LcXdvMKlHyz0QbhkW1gfZ
	YNXPQBKNcZCN8D+Nnebh9JSWn82Kj9M=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XqaRukha;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AE3A345F92;
	Fri, 11 Dec 2026 07:06:32 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972792;
	b=iro7qmz6kqC9sZCvu3ci2N5yt3rmkmsc6wFr20pWJizefgIfdqLPyUrnUdSf3+cQcLe6
	 RytiBHP0xYJ6xDfB7ygzjz9TIlFIoZRoRvxhjtWaW4A45MzXne29rWr8SuTm0W3bu7ryn
	 h8BMSBzsxL5qOPpBZjsjxl6/V8EjIBn//zUTW5EQ2lcE88YOXZF4QPhOaGfThKBaSg3s1
	 HXEFgvERlQcBTWGZc3E++U4gCzMhuKhkVQmyfnRuvDH+8WvgUT2mXpitrd0iOzHOWJSww
	 u33YWDY9HmoFEpVEi5XdTJH7etREs6YMLSnbg1fjVkWHQ1+13Hv2DriLbO7lqBeoWAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972792;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cFN2TafXQJBDuuVCQ8s5xYewSR1ObLeN4JVGyxg4Umc=;
	b=1MzOYOUaGTVbIeetEBCzr/udGfZLu8KcT9x/JEX2xyPKqLf2ddHeL6QElfikfbjtSyf7
	 tvfB1HudRtUXL9BY8sxIZSQTJbrRx2UCHaDR9FNagi7ryPFVDFCdTfH034rGE1vMhxlad
	 JWl7ekqiqTH81Tw6u80PhffR+oXMWX6uzOi1yySYF/5lO9u9tactJyp+7wIh7qYE8mNzV
	 10DRRKYpLA3LfK3DEnvDUjPTnMpQW3RotJlYN0cw4Ntw+w8/OY9W2ICPRgt14bwJOEsku
	 i8L5siB3Fn1tAZjqJ3st2pCzY7lCFVA1zLBDSi4rqnoC3R1yRyPOKaWL67xT6i8D2fA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6BD4C1F00ACE;
	Fri, 11 Dec 2026 07:06:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972792;
	bh=cFN2TafXQJBDuuVCQ8s5xYewSR1ObLeN4JVGyxg4Umc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XqaRukhavRjj8pzyZhQjwjJg7CiemcnfPys89RSy3mtgDy6zvfzmg1dDjHJqC51Ft
	 0ikkpfIJTgkXndOuyISs2dFz2BwWGUqxGtBqNNEqiZ3Hk6lkJ+l7RbR9VTOh0zlatT
	 oAm/5zZtrdoaWjBY1vUu+4Fg0As45eXyo28LLoQL0i6ouw9p8Mk/mQDii/8sRYrwPt
	 gbTTY3kPcYGnVi+dCiTDmGTJUDrpzo6HJVVZeJxF8sXBH5Hf3rTXFx7ObqOV3dHpy4
	 0kh0TxaMFNezc/3Qyszcw94YPqDerkvL4ER5xzlBJENLC08oKtFvd+VNlgQQcBID1r
	 ZorXVuGjQnrQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 24C92526C7;
	Fri, 11 Dec 2026 07:05:34 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:48 -0500
Subject: [PATCH v7 62/65] selftests/dax: test private kmem devices and
 services
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-62-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=20095;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=ArfNvFi0oY7KXUkyVc39hmK1xWQuHrZALmC7DqaPPiQ=;
 b=mqTcPGyNBdGeuL0wt3uoPH4GFCtMkX8IPy6ZS+Ho0rfZtnwH9SjcBkNXMtDPFYnBSVXnlC6XT
 5xZ5ixGjRQlD8pQCZYGS1r/77eEvvpvdrJju2RsCK5hLdwn9uHZy+//
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: dby3hesrwceqtyw8fdrbdg3if4of54ke
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0DE2240005
X-HE-Tag: 1796972799-131188
X-HE-Meta: U2FsdGVkX18FJE35GVnHCw+8vSgxcCRYo87P6jNehbcJvNQRNHuP40dZfZ4mV5toJ4js6NJjOpJXmCmC26CfLMzWPYSBxKZwpI+Yfx+WIN9Py9e9ubW3dRQCWw7c57iqJUNj+s8hCh/NjRFI8Tqfcp4JHz9s4e2/zRR1PK5T1HsEYPeQD3ma2zdGmucUGEj4i/lqTNNhxnpzuUbXiVXT+Ebsg51gG3RtZ3MaNPK7NBxKMMgdX+LJ+rPZCU1ljC7qQSCokq3Yu8vpxkc727eFpWxUPtlM7pGUrIneK0rVhz59ngfzxfUfOBOO+qtaOOs0yJLxIye7tZd15Nr9CIPfjMZz8GvwviMdgYIQiPxg0zvUi5mbytJ/LXB4DTfv/+Y8rwyi5aa8PMhq/I37CjuM5Kh683sbXU9xeHztTgsLRI8mwc3iL0q3rH3pS/Y6zh14TGzU6fc6S2UIA73/FFPrsFzAKVbFxOnBEXI4+oUvj2i1T9a7RZ811gezd920C98ynnDsrmlJ7jg8xx3uOb9o67E5cwS6A1sAWA09t3iRvOzHu+GS6JeOzY4nEmA0jCKNpFXbnDvFIcAzAS6bNaCXhfG6oyxK8KskOgPvNI7qjZeyByNsrY8d8O+RILPV9Rnv04EFqJmsf2WxlLCUM6RmgF/1H67EQSwIRyXj4w+tWPOG9K2DOkhKHyRjIqkQ4w3Kg1qdYUvF6MtxgpcK1JlLJ/aX4mxsnSHtWsZ0nUeTfcXAJ+Zg7qYASI/RtYqneGMKPa6EYP1pTD1HVCJxN5KfC31X/ENbKQEHKT8NOrVj+RFmtiU2qHRSsGWrnff+WIlsUBFghhfgHZDcqEX+YxmwymzxpbB4JQsneEgRQ1V04lx3wbzGDNthWavlCFiCf8WHkkGI2zBaQBF1jC0GxntcPmum4rFn3i04914HEuh7PDGkQopH/3xKzW/FVlJS9xGbi2cYxqY6x3Pe3fXGTV0
 ZOIj2WjB
 lTQkSkjCGn9nDioA1yQPLtRmn/slfXdBM1Pzs60h5eZXYNppeGhRQg893jPyk+sYwNCZQojPGKYl8CnLW2TnVdGl3Lzt2Bj8WA7y9V5TfbZxO+F37chb9+UCJXjFV6PKujwT74m43r+Q5MmbIUZkogGJpz4cEgfaiKRqyz033uUagZFSYyu4HI/FnuCNayiLt0rnpISJfhO3MFC1htn73hGgki0q20VF1d7TYBiEWa1izGSdjonCIxPXssoX7zmtC5C6UJvSSjVGERoY9QeoYcZcSzhnwKx/aDdN3w4YpqLsiNNlBGlRN9r7CuEXbp08+ju/fjBChMAPihgoMvtgRc9P1T64w9SOnGfXeXOr31Ecs6ofDkrykoD/OmhZnhLjt6OWY0m5fK7dMLCiuBzu0S6KnXMz1Xq4Ry9DeaFz2SqiTMOFWhZfJVEcYg9P1fTnA3FXZvMr6g+tXNs23xvROp4ULDG6uFd9RixCpn6rc1mN+VvvAlvGaCWC+TDMNK4bCcJ1wu3uTQfsdRSDgLRMF5dbdCJnwv1pJSsr2Obibx82r3sCnbQvos4XL6esK8a+bf2fwAQJT52qkw69PeKLSnuNnt3vzM8H8KW0BGVVpVHc5u/ZSD7YlHabjOLG8J+mTItSsF/vXQKRGwDKtnyF3DY5iojNxElgqPjNCJlPusPzOFodcdZ1VTMBCc3v40id1+G+4gEp2z5pTSstMLbLkQyEtTHrodlJWeS/9feuXuPocXdQqvQ7z6yJ+2JDLzs4kmmoWtKjjw4YaCpzlrC9wBIxoXdqcO1pFIgkU79CHTVUqQcBeJmy8g1acDCKZNF1rMmrrTGptu3vaR58=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Test dax/kmem private mode on a device-dax instance:
  - the private attribute across memory hotplug: private memory joins
    has_private_memory, the mode changes only while unplugged, and
    online common memory cannot become private. MemTotal grows when the
    device's memory is onlined common, not when it is onlined private.
  - services on the private node: kswapd and kcompactd run,
    nodeN/reclaim and nodeN/compact are accepted, and HugeTLB pool
    growth stays off the node. The per-node pool test first checks that
    the same device grows the pool in common mode, and skips otherwise.

The tests reconfigure a device, so they run only when DAX_KMEM_TEST_DEV
names one (daxX.Y), or is "auto" to pick a device already bound to kmem
whose memory is not online. Converting a device bound to another
driver, whose contents are lost, must be asked for by name.

The device's original configuration is restored on exit, and every
restore step is checked: if one fails, the record is kept so the exit
handler retries, and the failure is reported.

Memory auto-onlining is turned off for the whole run, before kmem is
loaded, and restored on exit. Otherwise a kmem probe can online the
device's memory into a kernel zone as common memory, where unmovable
allocations keep it from being unplugged to select private mode.

The tests skip without memory hot-remove, and assume exclusive use of
the machine and of the device.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 tools/testing/selftests/dax/Makefile               |   3 +
 tools/testing/selftests/dax/config                 |   2 +
 tools/testing/selftests/dax/kmem_private.sh        | 120 +++++++++
 .../testing/selftests/dax/kmem_private_services.sh | 133 ++++++++++
 tools/testing/selftests/dax/private_node_common.sh | 292 +++++++++++++++++++++
 5 files changed, 550 insertions(+)

diff --git a/tools/testing/selftests/dax/Makefile b/tools/testing/selftests/dax/Makefile
index 25a4f3d73a5b..55d2ba0de8d9 100644
--- a/tools/testing/selftests/dax/Makefile
+++ b/tools/testing/selftests/dax/Makefile
@@ -2,5 +2,8 @@
 all:
 
 TEST_PROGS := dax-kmem-hotplug.sh
+TEST_PROGS += kmem_private.sh
+TEST_PROGS += kmem_private_services.sh
+TEST_FILES := private_node_common.sh
 
 include ../lib.mk
diff --git a/tools/testing/selftests/dax/config b/tools/testing/selftests/dax/config
index 4c9aaeb6ceb4..42853ed9e99f 100644
--- a/tools/testing/selftests/dax/config
+++ b/tools/testing/selftests/dax/config
@@ -2,3 +2,5 @@ CONFIG_DEV_DAX=m
 CONFIG_DEV_DAX_KMEM=m
 CONFIG_MEMORY_HOTPLUG=y
 CONFIG_MEMORY_HOTREMOVE=y
+CONFIG_NUMA=y
+CONFIG_COMPACTION=y
diff --git a/tools/testing/selftests/dax/kmem_private.sh b/tools/testing/selftests/dax/kmem_private.sh
new file mode 100755
index 000000000000..4917188a3e6a
--- /dev/null
+++ b/tools/testing/selftests/dax/kmem_private.sh
@@ -0,0 +1,120 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Exercise the kmem "private" attribute across memory hotplug: when it may
+# change, and whether onlined memory joins has_private_memory or
+# has_common_memory.
+#
+# Needs root and DAX_KMEM_TEST_DEV=<daxX.Y|auto>, see private_node_common.sh.
+
+# shellcheck disable=SC1091
+DIR="$(dirname "$(readlink -f "$0")")"
+. "$DIR"/../kselftest/ktap_helpers.sh
+. "$DIR"/private_node_common.sh
+
+memtotal_kb()
+{
+	awk '/^MemTotal:/ { print $2 }' /proc/meminfo
+}
+
+node_memtotal_kb()
+{
+	awk '/MemTotal:/ { print $4 }' "$NODE_BASE/node$1/meminfo"
+}
+
+trap pn_cleanup EXIT
+pn_setup
+
+if ! echo unplugged > "$D/state" 2>/dev/null ||
+   pn_node_in "$PN" has_memory; then
+	ktap_exit_fail_msg "private memory cannot be unplugged"
+fi
+
+ktap_set_plan 9
+
+name="private mode can be selected while unplugged"
+if echo 0 > "$D/private" 2>/dev/null && echo 1 > "$D/private" 2>/dev/null &&
+   [ "$(cat "$D/private")" = 1 ]; then
+	ktap_test_pass "$name"
+else
+	ktap_test_fail "$name"
+fi
+
+name="invalid private setting is rejected"
+if ! echo invalid > "$D/private" 2>/dev/null &&
+   [ "$(cat "$D/private")" = 1 ]; then
+	ktap_test_pass "$name"
+else
+	ktap_test_fail "$name"
+fi
+
+mt_unplugged=$(memtotal_kb)
+name="private online publishes private memory"
+if echo online_movable > "$D/state" 2>/dev/null &&
+   pn_node_is_private "$PN" && ! pn_node_in "$PN" has_common_memory; then
+	ktap_test_pass "$name"
+else
+	ktap_test_fail "$name"
+fi
+mt_private=$(memtotal_kb)
+pn_total=$(node_memtotal_kb "$PN")
+
+# Writing the current value again is accepted.
+name="private mode cannot change while memory blocks exist"
+if ! echo 0 > "$D/private" 2>/dev/null &&
+   [ "$(cat "$D/private")" = 1 ] && echo 1 > "$D/private" 2>/dev/null; then
+	ktap_test_pass "$name"
+else
+	ktap_test_fail "$name"
+fi
+
+name="unplug removes the private node from memory lists"
+if echo unplugged > "$D/state" 2>/dev/null &&
+   ! pn_node_in "$PN" has_memory &&
+   ! pn_node_in "$PN" has_private_memory; then
+	ktap_test_pass "$name"
+else
+	ktap_test_fail "$name"
+fi
+
+name="common mode preserves normal kmem behavior"
+if echo 0 > "$D/private" 2>/dev/null &&
+   echo online_movable > "$D/state" 2>/dev/null &&
+   pn_node_in "$PN" has_common_memory; then
+	ktap_test_pass "$name"
+else
+	ktap_test_fail "$name"
+fi
+
+# The node's meminfo counts private memory; MemTotal grows only with common.
+mt_common=$(memtotal_kb)
+name="only common memory counts toward MemTotal"
+if [ "${pn_total:-0}" -gt 0 ] &&
+   [ $((mt_private - mt_unplugged)) -lt $((pn_total / 2)) ] &&
+   [ $((mt_common - mt_unplugged)) -gt $((pn_total / 2)) ]; then
+	ktap_test_pass "$name"
+else
+	ktap_print_msg "MemTotal unplugged/private/common: $mt_unplugged/$mt_private/$mt_common kB"
+	ktap_print_msg "node $PN MemTotal $pn_total kB"
+	ktap_test_fail "$name"
+fi
+
+name="online common memory cannot be reclassified as private"
+if ! echo 1 > "$D/private" 2>/dev/null &&
+   [ "$(cat "$D/private")" = 0 ]; then
+	ktap_test_pass "$name"
+else
+	ktap_test_fail "$name"
+fi
+
+name="private mode can be restored through an unplug cycle"
+if echo unplugged > "$D/state" 2>/dev/null &&
+   echo 1 > "$D/private" 2>/dev/null &&
+   echo online_movable > "$D/state" 2>/dev/null &&
+   pn_node_is_private "$PN"; then
+	ktap_test_pass "$name"
+else
+	ktap_test_fail "$name"
+fi
+
+ktap_finished
diff --git a/tools/testing/selftests/dax/kmem_private_services.sh b/tools/testing/selftests/dax/kmem_private_services.sh
new file mode 100755
index 000000000000..409963a2a98d
--- /dev/null
+++ b/tools/testing/selftests/dax/kmem_private_services.sh
@@ -0,0 +1,133 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Check which MM services a private kmem node gets: no HugeTLB pool pages,
+# but kswapd, kcompactd and per-node compaction and reclaim.
+#
+# Needs root and DAX_KMEM_TEST_DEV=<daxX.Y|auto>, see private_node_common.sh.
+
+# shellcheck disable=SC1091
+DIR="$(dirname "$(readlink -f "$0")")"
+. "$DIR"/../kselftest/ktap_helpers.sh
+. "$DIR"/private_node_common.sh
+
+# Pool sizes to restore on exit, recorded before a pool is resized.
+pool_before=
+global_before=
+
+cleanup()
+{
+	[ -z "$pool_before" ] || echo "$pool_before" > "$pool" 2>/dev/null
+	[ -z "$global_before" ] || echo "$global_before" > "$global" 2>/dev/null
+	pn_cleanup
+}
+
+# Switch the device to private mode $1 and online it again.
+set_private()
+{
+	echo unplugged > "$D/state" 2>/dev/null &&
+		echo "$1" > "$D/private" 2>/dev/null &&
+		echo online_movable > "$D/state" 2>/dev/null
+}
+
+trap cleanup EXIT
+pn_setup
+
+ktap_set_plan 5
+
+# Use the default size: a gigantic page may not fit the device at all.
+hsize=$(awk '/^Hugepagesize:/ { print $2 }' /proc/meminfo)
+pool="$NODE_BASE/node$PN/hugepages/hugepages-${hsize}kB/nr_hugepages"
+global=/sys/kernel/mm/hugepages/hugepages-${hsize}kB/nr_hugepages
+name_node="per-node HugeTLB pool growth skips private memory"
+name_global="HugeTLB pool growth falls back to other nodes"
+if [ -z "$hsize" ] || [ ! -w "$pool" ] || [ ! -w "$global" ]; then
+	ktap_print_msg "HugeTLB pools unavailable"
+	ktap_test_skip "$name_node"
+	ktap_test_skip "$name_global"
+else
+	pool_before=$(cat "$pool")
+	global_before=$(cat "$global")
+
+	# Positive control: the same memory in common mode grows the pool.
+	control=
+	if set_private 0 && pn_node_in "$PN" has_common_memory &&
+	   echo $((pool_before + 8)) > "$pool" 2>/dev/null; then
+		control=$(cat "$pool")
+	fi
+	if ! echo "$pool_before" > "$pool" 2>/dev/null ||
+	   ! set_private 1 || ! pn_node_is_private "$PN"; then
+		ktap_exit_fail_msg "cannot restore private mode"
+	fi
+
+	if [ -z "$control" ] || [ "$control" -le "$pool_before" ]; then
+		ktap_print_msg "the device cannot grow the pool in common mode"
+		ktap_test_skip "$name_node"
+	else
+		echo $((pool_before + 8)) > "$pool" 2>/dev/null
+		after=$(cat "$pool")
+		echo "$pool_before" > "$pool" 2>/dev/null
+		if [ "$after" = "$pool_before" ]; then
+			ktap_test_pass "$name_node"
+		else
+			ktap_print_msg "private-node pool grew $pool_before->$after"
+			ktap_test_fail "$name_node"
+		fi
+	fi
+
+	echo $((global_before + 64)) > "$global" 2>/dev/null
+	gafter=$(cat "$global")
+	after=$(cat "$pool")
+	echo "$global_before" > "$global" 2>/dev/null
+	if [ "$gafter" -le "$global_before" ]; then
+		ktap_print_msg "HugeTLB pool could not grow on any node"
+		ktap_test_skip "$name_global"
+	elif [ "$after" = "$pool_before" ]; then
+		ktap_test_pass "$name_global"
+	else
+		ktap_print_msg "private-node pool grew $pool_before->$after"
+		ktap_test_fail "$name_global"
+	fi
+fi
+
+compact="$NODE_BASE/node$PN/compact"
+name="kswapd and kcompactd run for the private node"
+if ! pgrep -x "kswapd$PN" >/dev/null; then
+	ktap_print_msg "kswapd$PN is not running"
+	ktap_test_fail "$name"
+elif [ ! -e "$compact" ]; then
+	ktap_print_msg "kcompactd unavailable without compaction"
+	ktap_test_skip "$name"
+elif pgrep -x "kcompactd$PN" >/dev/null; then
+	ktap_test_pass "$name"
+else
+	ktap_print_msg "kcompactd$PN is not running"
+	ktap_test_fail "$name"
+fi
+
+name="private-node compaction is accepted"
+if [ ! -e "$compact" ]; then
+	ktap_print_msg "per-node compaction unavailable"
+	ktap_test_skip "$name"
+elif echo 1 > "$compact" 2>/dev/null; then
+	ktap_test_pass "$name"
+else
+	ktap_test_fail "$name"
+fi
+
+reclaim="$NODE_BASE/node$PN/reclaim"
+name="private-node reclaim is accepted"
+if [ ! -e "$reclaim" ]; then
+	ktap_print_msg "per-node reclaim unavailable"
+	ktap_test_skip "$name"
+elif err=$(export LC_ALL=C; echo 1M 2>&1 > "$reclaim"); then
+	ktap_test_pass "$name"
+elif [[ $err == *"Resource temporarily unavailable"* ]]; then
+	# An idle node may have nothing to reclaim.
+	ktap_test_pass "$name"
+else
+	ktap_print_msg "$err"
+	ktap_test_fail "$name"
+fi
+
+ktap_finished
diff --git a/tools/testing/selftests/dax/private_node_common.sh b/tools/testing/selftests/dax/private_node_common.sh
new file mode 100644
index 000000000000..b30ad9684872
--- /dev/null
+++ b/tools/testing/selftests/dax/private_node_common.sh
@@ -0,0 +1,292 @@
+# SPDX-License-Identifier: GPL-2.0
+# shellcheck shell=bash disable=SC2034
+# Helpers shared by the kmem_private*.sh selftests, sourced after
+# ../kselftest/ktap_helpers.sh.
+#
+# DAX_KMEM_TEST_DEV=<daxX.Y|auto> opts into reconfiguring a device-dax
+# instance as private kmem memory. "auto" only uses a device already bound
+# to kmem whose memory is not online. A named device is used whatever its
+# driver and state: a device bound to another driver, such as device_dax, is
+# handed to the page allocator and its contents are lost. Either is restored
+# on exit.
+#
+# The tests assume exclusive use of the machine and of the device: no other
+# test instance, and no other user of the device or of the system-wide
+# settings they change (memory auto-onlining, HugeTLB pools, cgroup
+# controllers).
+#
+# pn_setup() sets D to the sysfs directory of that device and PN to its node.
+# Scripts restore the system with pn_cleanup() on exit.
+
+DAX_BASE=/sys/bus/dax/devices
+NODE_BASE=/sys/devices/system/node
+MEM_BASE=/sys/devices/system/memory
+
+# Whether nodelist $1 (e.g. "0-2,4") contains node $2.
+pn_nodelist_has()
+{
+	local nid=$2 token low high
+
+	for token in ${1//,/ }; do
+		low=${token%-*}
+		high=${token#*-}
+		if [ "$nid" -ge "$low" ] 2>/dev/null &&
+		   [ "$nid" -le "$high" ] 2>/dev/null; then
+			return 0
+		fi
+	done
+	return 1
+}
+
+# Whether node $1 is in the node state list $2, e.g. has_memory.
+pn_node_in()
+{
+	[ -r "$NODE_BASE/$2" ] &&
+		pn_nodelist_has "$(cat "$NODE_BASE/$2")" "$1"
+}
+
+pn_node_is_private()
+{
+	pn_node_in "$1" has_private_memory
+}
+
+# Whether memory hot-remove is supported, which unplugging kmem memory needs.
+pn_hotremove_supported()
+{
+	local f
+
+	for f in "$MEM_BASE"/memory*/removable; do
+		[ "$(cat "$f" 2>/dev/null)" = 1 ]
+		return
+	done
+	return 1
+}
+
+# Turn memory auto-onlining off for the rest of the test, so that binding kmem
+# adds memory offline. pn_cleanup() restores the recorded policy.
+pn_auto_online_off()
+{
+	[ -z "${PN_AUTO_ONLINE:-}" ] || return 0
+	PN_AUTO_ONLINE=$(cat "$MEM_BASE/auto_online_blocks" 2>/dev/null) ||
+		return 1
+	if ! echo offline > "$MEM_BASE/auto_online_blocks" 2>/dev/null; then
+		PN_AUTO_ONLINE=
+		return 1
+	fi
+}
+
+pn_auto_online_restore()
+{
+	[ -n "${PN_AUTO_ONLINE:-}" ] || return 0
+	echo "$PN_AUTO_ONLINE" > "$MEM_BASE/auto_online_blocks" 2>/dev/null ||
+		return 1
+	PN_AUTO_ONLINE=
+}
+
+# Record the original configuration of device $1, bound to driver $2, for
+# pn_unbind_kmem_private().
+pn_record_kmem()
+{
+	# Binding the recorded device again keeps its original configuration.
+	[ "${PN_DEV:-}" != "$1" ] || return 0
+	PN_DEV=$1
+	PN_ORIG_DRIVER=$2
+	PN_ORIG_STATE=$(cat "$1/state" 2>/dev/null)
+	PN_ORIG_PRIVATE=$(cat "$1/private" 2>/dev/null)
+	PN_NEW_ID=
+}
+
+# Bind device $1 to kmem, adding an ID only if kmem does not match it yet.
+# The probe adds the device's memory offline, as pn_setup() turned
+# auto-onlining off: memory onlined as common may not unplug again to select
+# private mode.
+pn_kmem_bind()
+{
+	local name=$1
+
+	echo "$name" > /sys/bus/dax/drivers/kmem/bind 2>/dev/null && return 0
+	echo "$name" > /sys/bus/dax/drivers/kmem/new_id || return 1
+	PN_NEW_ID=1
+}
+
+# Move device $1 from driver $2 to kmem and online it as private memory on
+# node $3.
+pn_online_private()
+{
+	local dev=$1 driver=$2 nid=$3 name
+
+	name=$(basename "$dev")
+	if [ "$driver" = kmem ]; then
+		echo unplugged > "$dev/state" || return 1
+	elif [ -n "$driver" ]; then
+		echo "$name" > "/sys/bus/dax/drivers/$driver/unbind" || return 1
+	fi
+	# A private node holds the memory of this device only.
+	if pn_node_in "$nid" has_memory; then
+		return 1
+	fi
+	if [ "$driver" != kmem ]; then
+		pn_kmem_bind "$name" || return 1
+	fi
+	echo unplugged > "$dev/state" &&
+		echo 1 > "$dev/private" &&
+		echo online_movable > "$dev/state" &&
+		pn_node_is_private "$nid"
+}
+
+# Online device $1 as private kmem memory, or return 1 if it is unusable.
+pn_bind_kmem_private()
+{
+	local dev=$1 name driver nid state
+
+	name=$(basename "$dev")
+	nid=$(cat "$dev/target_node" 2>/dev/null) || return 1
+	driver=$(basename "$(readlink "$dev/driver" 2>/dev/null)" 2>/dev/null)
+	state=$(cat "$dev/state" 2>/dev/null)
+	# Converting any other device to kmem must be asked for by name.
+	if [ "$DAX_KMEM_TEST_DEV" = auto ] && [ "$driver" != kmem ]; then
+		return 1
+	fi
+	if [ "$driver" = kmem ] && [ "$state" != unplugged ] &&
+	   [ "$state" != offline ]; then
+		# Leave online kmem memory alone unless it is ours or was named.
+		if [ "$DAX_KMEM_TEST_DEV" = auto ] &&
+		   [ "${PN_DEV:-}" != "$dev" ]; then
+			return 1
+		fi
+		if [ "$(cat "$dev/private" 2>/dev/null)" = 1 ] &&
+		   pn_node_is_private "$nid"; then
+			pn_record_kmem "$dev" "$driver"
+			return 0
+		fi
+	elif pn_node_in "$nid" has_memory; then
+		return 1
+	fi
+
+	pn_record_kmem "$dev" "$driver"
+	if ! pn_online_private "$dev" "$driver" "$nid" 2>/dev/null; then
+		pn_unbind_kmem_private || ktap_print_msg "cannot restore $name"
+		return 1
+	fi
+}
+
+# Restore the device recorded by pn_bind_kmem_private(), if any. Every step
+# must succeed before the record is dropped; otherwise keep it, so that a
+# later call can retry, and fail.
+pn_unbind_kmem_private()
+{
+	local dev=${PN_DEV:-} name driver
+
+	[ -n "$dev" ] || return 0
+	name=$(basename "$dev")
+	driver=$(basename "$(readlink "$dev/driver" 2>/dev/null)" 2>/dev/null)
+	if [ "$driver" = kmem ]; then
+		echo unplugged > "$dev/state" 2>/dev/null || return 1
+		if [ -n "$PN_ORIG_PRIVATE" ] &&
+		   [ "$(cat "$dev/private" 2>/dev/null)" != "$PN_ORIG_PRIVATE" ]; then
+			echo "$PN_ORIG_PRIVATE" > "$dev/private" 2>/dev/null ||
+				return 1
+		fi
+	fi
+	if [ "$PN_ORIG_DRIVER" = kmem ]; then
+		case "$PN_ORIG_STATE" in
+		unplugged) ;;
+		offline)
+			# Probing with auto-onlining off adds the blocks offline.
+			if [ "$driver" = kmem ]; then
+				echo "$name" > /sys/bus/dax/drivers/kmem/unbind \
+					2>/dev/null || return 1
+			fi
+			echo "$name" > /sys/bus/dax/drivers/kmem/bind \
+				2>/dev/null || return 1
+			;;
+		*)
+			echo "$PN_ORIG_STATE" > "$dev/state" 2>/dev/null ||
+				return 1
+			;;
+		esac
+		PN_DEV=
+		return 0
+	fi
+	if [ "$driver" = kmem ]; then
+		echo "$name" > /sys/bus/dax/drivers/kmem/unbind 2>/dev/null ||
+			return 1
+	fi
+	if [ -n "$PN_NEW_ID" ]; then
+		echo "$name" > /sys/bus/dax/drivers/kmem/remove_id 2>/dev/null ||
+			return 1
+		PN_NEW_ID=
+	fi
+	if [ -n "$PN_ORIG_DRIVER" ] && [ ! -e "$dev/driver" ]; then
+		echo "$name" > "/sys/bus/dax/drivers/$PN_ORIG_DRIVER/bind" \
+			2>/dev/null || return 1
+	fi
+	PN_DEV=
+}
+
+# Restore the device and memory auto-onlining, for the EXIT trap.
+pn_cleanup()
+{
+	local rc=0
+
+	if ! pn_unbind_kmem_private; then
+		ktap_print_msg "cannot restore ${PN_DEV:-the device}"
+		rc=1
+	fi
+	pn_auto_online_restore || rc=1
+	return "$rc"
+}
+
+pn_skip()
+{
+	ktap_skip_all "$1"
+	exit "$KSFT_SKIP"
+}
+
+# An explicitly selected device must provision, auto may find none.
+pn_skip_or_fail()
+{
+	if [ "$DAX_KMEM_TEST_DEV" = auto ]; then
+		pn_skip "$1"
+	fi
+	ktap_exit_fail_msg "$1"
+}
+
+# Print the KTAP header, check the prerequisites and bind a private kmem
+# device, setting D and PN.
+pn_setup()
+{
+	local dev nid
+
+	ktap_print_header
+	[ "$(id -u)" = 0 ] || pn_skip "must be run as root"
+	[ -n "${DAX_KMEM_TEST_DEV:-}" ] ||
+		pn_skip "set DAX_KMEM_TEST_DEV=<daxX.Y|auto> to select a test device"
+	[ -e "$NODE_BASE/has_private_memory" ] ||
+		pn_skip "kernel lacks private memory nodes"
+	# kmem's private attribute needs memory hot-remove to change mode.
+	pn_hotremove_supported || pn_skip "kernel lacks memory hot-remove"
+	# Loading kmem probes matching devices: keep their memory offline.
+	pn_auto_online_off || pn_skip "cannot turn memory auto-onlining off"
+	modprobe -q kmem 2>/dev/null
+	[ -d /sys/bus/dax/drivers/kmem ] || pn_skip "dax kmem driver unavailable"
+
+	for dev in "$DAX_BASE"/dax*; do
+		if [ "$DAX_KMEM_TEST_DEV" != auto ] &&
+		   [ "$(basename "$dev")" != "$DAX_KMEM_TEST_DEV" ]; then
+			continue
+		fi
+		nid=$(cat "$dev/target_node" 2>/dev/null) || continue
+		[ "$nid" -ge 0 ] 2>/dev/null || continue
+		if ! pn_bind_kmem_private "$dev"; then
+			# Only one device can be recorded for restoring.
+			[ -z "${PN_DEV:-}" ] ||
+				ktap_exit_fail_msg "cannot restore $(basename "$dev")"
+			continue
+		fi
+		D=$dev
+		PN=$nid
+		return 0
+	done
+	pn_skip_or_fail "no private kmem device"
+}

-- 
2.56.1



