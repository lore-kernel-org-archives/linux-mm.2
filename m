Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22E29606A684
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 03:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4GTHj6v
Received: by kanga.kvack.org (Postfix)
	id 0EC356B05C5; Sat, 19 Dec 2026 22:33:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0755B6B05C6; Sat, 19 Dec 2026 22:33:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E7F3A6B05C7; Sat, 19 Dec 2026 22:33:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B68E36B05C5
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 22:33:11 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 73CD3A8FB9
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 03:33:09 +0000 (UTC)
X-FDA: 85562940498.09.7FC0EDC
Received: from mail-dl2-f5.google.com (mail-dl2-f5.google.com [74.125.229.133])
	by imf06.hostedemail.com (Postfix) with ESMTP id BDAB1180006
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 03:33:07 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=E4GTHj6v;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of enjoyyourlife615@gmail.com designates 74.125.229.133 as permitted sender) smtp.mailfrom=enjoyyourlife615@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797737587;
	b=yO4IXgcYRvCgWItRdwmisVvNHA8QMgEDhzU4OPmHKI+Dp1JTppoxy+zqVRRZ2aMyo4jAtT
	QM1Wq5XR5NbhR8y67dIWjmD9ZXjq6y0yprQN1l8O+AWINR2mGWSUke6WMDVaeGXhSTbsWM
	Sq5ayXfq3ulJOSsdWPT7RRufggVTCbo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797737587;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=aFTkjoAZ4Vz0v26oKncjxFnmIXiXqRj9XvOhnTXBcCc=;
	b=h0eFhLAGw8dqxidyayCNtX8Ed51gMFq8ZpmL3SLDbSDZYKXhxDl6nXvaqYg7yLr+KhCIcb
	1qY2VN2iH63RzAqfKYvE4g9PROv7rMqR28+/ZdJeTB+wffHtJQxgk9iuxNyG0rHPCezEIS
	SlX0gWmW84UXugSQE1bi5sh22jW5mZk=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=E4GTHj6v;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of enjoyyourlife615@gmail.com designates 74.125.229.133 as permitted sender) smtp.mailfrom=enjoyyourlife615@gmail.com
Received: by mail-dl2-f5.google.com with SMTP id a92af1059eb24-1b26e33645fso68388c88.0
        for <linux-mm@kvack.org>; Sat, 19 Dec 2026 19:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797737586; x=1798342386; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aFTkjoAZ4Vz0v26oKncjxFnmIXiXqRj9XvOhnTXBcCc=;
        b=E4GTHj6vnN0Qqy5B+cZIACtKVIbW7Jw9AV5dPKXQeWQhXRchzlgHe2PEBPpQXPbeiN
         XxHNCOANC/xV0ycFrjr+QlNMNXGIr0nY5i4Oa126OSchJJQzoN7JLnGkLrcDE+oY2WPx
         hra27IMN3vyCW8UqwF1UD6OYq9wCLexkxjo6MAF3pDg7x4upHVxcSHZu5ijmqCWlySVi
         zkYGMMKSAXbnlBh7Cmr83ZvIIFq+OwEB3t8ComZ3esciWIg2cdjopCtGTcghJ1tGbEtD
         UYt4YibFUi+lbteAxKAwEKEbPLLcem3LmNIxV78XHjRkZ64kTGt8ZVdFXD7oszwIgxgh
         egWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797737586; x=1798342386;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aFTkjoAZ4Vz0v26oKncjxFnmIXiXqRj9XvOhnTXBcCc=;
        b=Q3CiC218iRsx3aasSpgh/PDpptCDkP0fzIEwZaLMaz5t636DWtLv+Q+GIu4Fsh3Iuc
         cn+bfqKl2P9dAn1qVfK2tgDCI7JELeYGL/UXffRBjCKmqhJdiU1pca91EiOBHqqpgd+S
         NXHqZfkbngCOcE43Cn/evzgPlQfbBMI1MNXjcgGfUsFYox+2bZqO5WC5oByVVE2960vD
         LnIPh+J2ldd2p7C7M5h6YAS7XAZxqWG9lg+SmH7V821pXehQZODUAR+hD30z5yWD4EcI
         IzjwjvHFXf6VGYhGj5mDSDUuMp/hs6Eeo4d7JhMb9roZ9NLktLVxmpCNwSuQYhYBr0Gw
         UneQ==
X-Forwarded-Encrypted: i=1; AL+hErFRM2sqP8seLmN5XAs1wjtqjVqzulJxQ/9wjSXcLbfrbnwRGOPOaVX3ysrUTqrbLGBId7O1OFB6jA==@kvack.org
X-Gm-Message-State: AB4q+uF5WSi0M2k2hszZilirFD+2K7uOM46JDQ4FQce/icR2Z9PjxVyG
	9yh7EFeLrI0AA9gtTRdv7MqBa5lnhBJOTo+Lx1IU4ZsKO/vTN9Lo290z
X-Gm-Gg: AZFdTZdCsLiqn4RsALef59iGqnHPz1kjAny8YR83Rx9bt7UMyIqLvvPHVoLsB5v8qGm
	dDBS4zm0pJ+DJO4KangUZo6REaiwT/MVCNFkXEUIHS+/5HYs3JkVdqSxy0URbja/VIxHOFd1/X2
	OJlGi7ekJtv33dBscqmp10z3NIK9097+KA/ienKVparDm8WlO7PhHRFxfFf0WO2MMAwSD6GNUmP
	JgDnziOILa13uug0tomeFqYqA9mpPkPSlkaYfrMXDtr0qFqaylzo3nyHCyas2/+PlxjHFkxmJnm
	fSg1ZHpQP2yyZOjIOiSabi2yqCqZ5V551FtEmIB2QQmD7QuxHtbcoyB6D3hVQCDzVfwK42GO9YF
	C8UjojuOFL+m1UaCyoz+tzZuEEeIMi1IIOqhZ8J3P98Xhhcj06Xz9qsdrvfChKFtHU1K75Xo2ms
	oaQ1zJoAUxhEbV9BDWEwMOZL+SJTXg0JnJqupshpIjAsnxOFAA4YdrNuZuWBPahZlPEe3cAGAjr
	WXiIQWm2hz8xt5/ArxO+DuUobSX95bw7UiRePfABjpiQJVjQsGJKDPv/64F3j9QMe9EZLEt+wQc
	B7UOQr/QY6OVoe+rKVc1UJ0msJMWvUyNVoO7OJ2wCCKDhu6Tp1adNyEpeWl1nfvba8wrjiz9L81
	9sF7LGelKpoVksUgeKLpIK+eA/eZBzaf9jw==
X-Received: by 2002:a05:701a:cbda:20b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1c14ecb3a41mr3564184c88.3.1797737586345;
        Sat, 19 Dec 2026 19:33:06 -0800 (PST)
Received: from mac (ec2-13-212-93-132.ap-southeast-1.compute.amazonaws.com. [13.212.93.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm11026171c88.9.2026.12.19.19.33.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 19:33:05 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Dmitry Rokosov <ddrokosov@salutedevices.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] samples/cgroup: report sock_throttled events in memcg_event_listener
Date: Sun, 20 Dec 2026 11:32:51 +0800
Message-ID: <20261220033251.37546-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: BDAB1180006
X-Stat-Signature: u1adki6pp81bdatnsemr8qfwy974rswq
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797737587-818001
X-HE-Meta: U2FsdGVkX18eERHLYYPWhPvA8PaXVoJl5ULwycbvLTK9jqiXgS6J3ER9EDRsZytFsODc7XMdiIdqUQdv59403kke2AKva9NaBGvNkopFSzdwcxV3rHRuCihvW/ZRE0tLa1It/M9WuxARlCK03tV3U9Owt1unACtgeaUQx2t3jvA4qOCMPuifDaxp9UoYRkfhbgcySX+2hzAvoIhomNpxHsByqxh2xxueUP/LouaVnjSP0hCuSyfo67AYU8JQehDyJ4Jaq5c12TTmubrleFvXyu+ZBEbas3hJWcTndDFJqohFLVu+8XRetTYjqDVFJGpox4N7qv46Z88CPefblUMlAxYRcZxoA+69GX62szC2Ctxhf8/F7n74EcnJ4RIes1xaTWZBYzyPRZo0MZf2cr2eO2c7kAqzIwW6fD9nOfOtqEOKBUJOEC66sISF+DK5rteVX9sx/Y9PQYwqDKtunxjrDWPg9cjrmWGmFOP1XMEP+eQ4W/2F24g32qUgFdVfd7rXHkIBTnRywvlCzeR/6a19PjgIyo8+1PsvbDo3pmAqSeutcKKEreY2JrjCdoftXISo/FZDjimX1O1WUJcHZk5ox0zfDPkN4xMtj7AOaGXS3B77vw1wBAhdxAwzV9ALZi0vCxla0cvXfCzuvsaSPVAKrseA0jGS8ETFIfmqrJmtatqmkEmXXUgRMPMhto4/c9VhbIICVQ+imWA0sgopaOacsE+KbjVrdJsl/dV39chrwRA8WcU18VXmw7jksuepdLcmHaUDRj9XQozYCliGNP4zePoA6/qaaDDLGcgXxbLrp+kWNXzp3wFJDogvL1+jWBYS/UA6TbubBO7IurvJFiVYtjSUgeC9szpmDzgWNX/mYq7AK23XvFxuj6sZalsIW+vDNT/f670zoqxpHk3MO3Am5wh89wAtd2QI/kTOk7Rq2+o9lG8KYvuazb6hQzLgnV1fNJHgfYx5kIj8F71agMv
 uXNj+vFH
 u7jkzcWCutK9wtSvTaGUS3ibQtXut+EuZp8Ks/6aD1tJj79hykNSjZGMlfudMm+AQHBEL/O+7h8QtTiKCS6VSkzF0S2CBU8moIHEWbwTg2QVmyln9xCkgNOveh14Ge6IoZVUPECzd5owwOZ6VxDcrThukBb1LX+594ftHnJdJo8PPTsk4E5THB6WBZpgdHjaym1FGqpFuD5rW8MrurloPsXeQNaxowaQCvcbcGRgmyKL2Z3Fd5K8AGSSzoTP19ianjnastUfbabzPuGIYrAW0lBlNcQxpoXvGMJGK8oOC3TXe3XLiYVGqPDgFcgzIa06P1L9ipXmUkgERmg696aZSVyQjpic/kMB56qXl3vk+7KMK5g0K+JRUvKFmGHBFzeMIuaPpOnr+dwJ12aay715ND26jMlCFHUfTpCkvr4F7Zk+f0XFlkJNb5c8WsZkoLtnyx6gcFFmKGtiLqvA4GOof0SxZLipgkf+/xJ4j9IpISpJaPe6bPc9UtiKC4abv0ML4cGvdxiimdXAhzCxiDP+KwWKhQe3uZHCVmxOXdueNv38RFB7BrMwLXyI6mD+z47bvixP8Ywl7+AJRkBvU/Ugwm9Hi5KvK5+Alrsl7TwB1e2Ldzt3V5RxxGTp2BIBYt3UG6kNhZVrKcH3QhjvJkDN5gXROyajvUCdKKD/xJTQupyyVq1LenO6yCNBDii4hkrlfu5J2DpneJI34FPBkTq55OpC0ttBv9I8FheP8XX70LWW2kbOwPPiy9jczqi01soojEdEWTdH28joe304B5ellFwN3DUKMAjoqlDEE5rmAjWg96IuUQ4jR07IWCX7UqY+46cxX2VEB1qCKZx0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The kernel added sock_throttled to memory.events to count socket
throttling under memcg memory pressure. The sample stops reading
after oom_group_kill, so when only sock_throttled changes it gets
a notification but reports no new events.

Include sock_throttled in the initial output and report its deltas.
Compare only the counters actually read so that an older kernel with
no sock_throttled line neither exposes an uninitialized value nor
prints a counter it does not support.

Tested on arm64 Linux with a live memory.events file and inotify
replay of six- and seven-counter files, including isolated changes
to sock_throttled and high and an extra unknown trailing counter.
On an arm64 QEMU guest with zram swap and loopback TCP traffic, the
listener reported the same final sock_throttled value as memory.events
after lowering memory.max to 32 MiB.

AI assistance: OpenAI Codex identified the missing counter, prepared
the change and changelog, and wrote and ran the tests.

Fixes: d929525c2e30 ("memcg: net: track network throttling due to memcg memory pressure")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 samples/cgroup/memcg_event_listener.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/samples/cgroup/memcg_event_listener.c b/samples/cgroup/memcg_event_listener.c
index a74ad2d1f..5176ef8bb 100644
--- a/samples/cgroup/memcg_event_listener.c
+++ b/samples/cgroup/memcg_event_listener.c
@@ -37,6 +37,8 @@ struct memcg_counters {
 	long oom;
 	long oom_kill;
 	long oom_group_kill;
+	long sock_throttled;
+	bool has_sock_throttled;
 };
 
 struct memcg_events {
@@ -55,6 +57,8 @@ static void print_memcg_counters(const struct memcg_counters *counters)
 	printf("\toom: %ld\n", counters->oom);
 	printf("\toom_kill: %ld\n", counters->oom_kill);
 	printf("\toom_group_kill: %ld\n", counters->oom_group_kill);
+	if (counters->has_sock_throttled)
+		printf("\tsock_throttled: %ld\n", counters->sock_throttled);
 }
 
 static int get_memcg_counter(char *line, const char *name, long *counter)
@@ -98,7 +102,7 @@ static int get_memcg_counter(char *line, const char *name, long *counter)
 static int read_memcg_events(struct memcg_events *events, bool show_diff)
 {
 	FILE *fp = fopen(events->path, "re");
-	size_t i;
+	size_t i, nr_read;
 	int ret = 0;
 	bool any_new_events = false;
 	char *line = NULL;
@@ -140,6 +144,11 @@ static int read_memcg_events(struct memcg_events *events, bool show_diff)
 			.new = &new_counters.oom_group_kill,
 			.old = &counters->oom_group_kill,
 		},
+		{
+			.name = "sock_throttled",
+			.new = &new_counters.sock_throttled,
+			.old = &counters->sock_throttled,
+		},
 	};
 
 	if (!fp) {
@@ -171,7 +180,10 @@ static int read_memcg_events(struct memcg_events *events, bool show_diff)
 		}
 	}
 
-	for (i = 0; i < ARRAY_SIZE(map); ++i) {
+	/* Older kernels may omit trailing counters. */
+	nr_read = i;
+	counters->has_sock_throttled = nr_read == ARRAY_SIZE(map);
+	for (i = 0; i < nr_read; ++i) {
 		long diff;
 
 		if (*map[i].new > *map[i].old) {

base-commit: c7b0cdea4a9603ab15e096a16bb15e75fab692b1
-- 
2.50.1 (Apple Git-155)


