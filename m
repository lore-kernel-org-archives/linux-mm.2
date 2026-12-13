Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4B04606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 08:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MLpJOO9D
Received: by kanga.kvack.org (Postfix)
	id 062CF6B00EF; Sun, 13 Dec 2026 03:11:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 016426B05B1; Sun, 13 Dec 2026 03:11:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E43846B05B2; Sun, 13 Dec 2026 03:11:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6031F6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 03:11:53 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 52B65140D7F
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 08:11:51 +0000 (UTC)
X-FDA: 85538241222.25.309F896
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	by imf18.hostedemail.com (Postfix) with ESMTP id 8D8F01C000F
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 08:11:49 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MLpJOO9D;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of flashhhhha@gmail.com designates 74.125.229.4 as permitted sender) smtp.mailfrom=flashhhhha@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797149509;
	b=vlCsKc65TgkAd3d3ri6np8/We/REi+qqbhEH4Xp1UdxvDaZqDiTZAxTGr4Bni0i25HGIkp
	jbS8h4VdjUyCkIMeZA7jAQu9wa+Feqy9Qxd2jMeG7wmm+RQXO9SAoCAQNNDR7BhsGyukBs
	g1AKj6W/OJJoqyBV5Hp/foFrpWnePCw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797149509;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=nF9T/qJiSB09POkCb3y3hE1nUr7EyxmmvUySMOz+lOk=;
	b=oBY64iBebVpqxLadB/bHTYafF4jhfWZAzQ/MUeDm+bvZ5B8DN18Hh6twgHlM8uvM5jrJqT
	3tLf6QiXIzmVqGFfh+KHwliLBh04bAv7Ax0LxbvmTVB8UuFSH/BdtxkzCvlzK2ln2d1oij
	Ct6hZ87of/DmQIA2jNWRsZtubBlm7Q0=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MLpJOO9D;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of flashhhhha@gmail.com designates 74.125.229.4 as permitted sender) smtp.mailfrom=flashhhhha@gmail.com
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-387362aa672so708882eec.0
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797149508; x=1797754308; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nF9T/qJiSB09POkCb3y3hE1nUr7EyxmmvUySMOz+lOk=;
        b=MLpJOO9DeMZB7ob8QAk3kw8l8Fo+wt19Yjp/gqfz91tpML1tw4iB+xZdrXPtO7Uzf3
         E4qCp0w32jvZC6Tk1O/G2bgEWqhLdoIdSvFnVy/lLZ3S9bcFJLOPaTAC82ZU3wsBjnX4
         9vkqPi5js1aZlw95DXx3A4I215SJKD3J1RoIBEPqua2dYLSJKJv8EMxxhCf0Tn44Ppo3
         CRxhFiw/SRyCYRK+QphgLNZZIenPx9HUQhBXdW62tcTO1Qnod6gshT5BNXuOMlUx/bFF
         VmW0s9tDfwgJqFB2Y78Njtat0w6tYlxAz6P14WCTq2CBtn2mTTLGgFD4vrCJtVhOWdGV
         aA1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797149508; x=1797754308;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nF9T/qJiSB09POkCb3y3hE1nUr7EyxmmvUySMOz+lOk=;
        b=b1t67V3ipxsfcaL0dks2UzeveytKCiTb1w5MKL+UBa6E1Gy8S7paR18kLxzLZasKrY
         nvrCnPYd9DBr6pyTkN/HAx1LPdgdg04uPWAzq9SvEBcaCUGPnVmA9Pt87qntLcjkenwA
         qQ60ybDDMCNpflrplrONlSgbeYJetgvpfR3EBNzJrYew2+lcudcYBByh54BGbSZVBGPR
         zqZ2olStQl55b1qhnAapWoLakrUFlCY9jMoASOWUZoh5lEmM/tdPrdmpOOdSWS0Es4GR
         VQNWCOjZaBnljnG5eF/zVP4G/sGcfifd0wAOTYoWXai0y28rZL/BV5IzvvhoXELsBYWp
         6ahA==
X-Forwarded-Encrypted: i=1; AL+hErEEfmJM7gmDncSPxlTm/FZNRTjdhJJ96YhcqQU/ZvjViVLRHjR7h41dWN61Vf4zufvP7QozGWMbJg==@kvack.org
X-Gm-Message-State: AB4q+uH6W22GuvUy+HCEv9edvlayIBeNZ4gkKfC+8ElqiNzxYNvJ9Y29
	WHZ++7wS3Dvi76nYEeoGFgXi4/vurFUTmwS4evJ6dpGn00n+TrLaXq9D
X-Gm-Gg: AZFdTZdUtfzSdCtRtSQ/0kmUPxrZ1k3nBmGxShwOC8S2kvrm5rSiUJVsZB8xE6D1tLd
	kVnyT/6bP7HL6uxlsE9mkCXsZnyctqIlGtdVQqzM3o+9uhkG2J7kkCqTqxUJAyw+ljL/WLsf2qr
	sF65kBz2x1FAVrC1ZTl+p+tlKPB/3vGjJG9xJMpo6f+uVPZ3+gXsloEWUeYts7Jz+cn8oGDUfxb
	ssM++8qGPGa3oh8SMPaHyCZt6Dkbz6OU7KJSWlcZ6VZaXIYP6H2kaOR2CBMIpqR33Sry5MFuwJW
	/rRg83Y7o7T6RoRt35Yye4qehpKES6J4R7doVsJDe/ifM6nGK+p4Bwl2VXH9dte485DuHw27hQh
	0KWwcK8F1Y55XLyAs6QVds/Etc74Az8N+6sUFpqcjVTgk5Yb8HnMUoT/MgK+E/4P2sC+QEh5aav
	lUiY5V1HZAmF4CwH635j3QXkxHkAPHAPSGtBV/oRl+U7+WFJHcpn6BRzW6niEEFRY7uAOxscllk
	O8fT79nSOVcgtVdZ+DXA4BIgikNK1sjZgbiTSDfbhvjQ5UXygLRzHN6LYKmcrCINRPYuhnbGWhS
	GdrR785C6GCq7itZGEtXSjKUBv4ysMBy8pJTFyTG
X-Received: by 2002:a05:7300:5b89:b0:387:490c:a366 with SMTP id 5a478bee46e88-389fc9b2ffbmr3497716eec.41.1797149507836;
        Sun, 13 Dec 2026 00:11:47 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm15404393eec.22.2026.12.13.00.11.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:11:47 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next] inet: frags: charge reassembly queues to the netns memory cgroup
Date: Sun, 13 Dec 2026 16:11:38 +0800
Message-ID: <20261213081138.2237272-1-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 3pcrh1u8ehf16bcx54otbsmk3g5khuwd
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8D8F01C000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797149509-695190
X-HE-Meta: U2FsdGVkX18aq7aN2Kc6CqiAovHfd++sq55VKOfuo11mWnxqrmtIYJ1iS5rZpKODDyANculdTTMZSIDYrVwA21LToyIxkOxCLEqd663vnBvv0UAR2/3hxND1kEO93n9PYfttb/TpXYWxrh1QqpuJaeUCTwLbZwN2kHzAXma9HWtovINUmCq5I/2mV4GvNEbYjM/upxqLX8iXbGj/fQKJpgRHi5DzFwLG2nVuG3xVOzA8Cq7yjL5BX7LP0cBEju5DmwMvlx8/+3yTuqdZU3QuC06LnUy6O6XJV05a6FjCQ9DNu3x2Jc7fj/QslehidyT1jFisEgaMjXao+WDRj71p1c5wj4xk2TRHKRgicdnmACjn8kg5vlJv9GIZ9RN7Eje4r0SStocRnfcL4oVFvJlA5u4YMmmcox/fCNz6neig+wM46ycNDMxVHJu6e/hGAzRY7/pjOF+yYgQNIw2tfXqEM3h5oY/ZK2D+pxYEeFjtmNP1mv5qfQoFSnq/587ocZ1YqyBGFKBPgTyhc/4Hut0+zu5zAjQYi+TvsP/IT/QGERPoqVv4DnQrv8BownKcsDPx6ZYIyA7HLp31tNmgygGkGeM78hcxCNAHMIsYxOkS+ZfZ7H0t0RK/w/VGLo8M/4REHKYjsnRbCGiYtw0lKFBhQ//qFHBTQnIw7JFshftGtM2x5iCrvfnrNWF6vM+sq/gVvxMRn8hSbgvQh/KptsGV6t8twKuJUO5LcF1XHbM2fXwq1tjKCzTIDPnoo8A3sC1S2b9ED2MXHjj1p0hZsBC8K//SrplqHN1/agtMJM907o+eHlqjXIv6QRw5Rn6CIyjg6g27qiQSe/BwIDwrDthjjtcjP77uAdCkyuecqntInfzr8tOi+dKrLpN6qlre76OUkXy+Q8XHreJvm1mdg4IcykSxlt36u2faejfPXxHh2ogkLbaBQTQnj7QS6rH7EZF8Hv/og8kPDRW69y7Yc0J
 C6B14zUy
 syoxbOA0c2SeWKeOmYm8ag3zrzdSVSqDZgjmtVKW77pA5n+FR4wBSvjMlDWkoS28UPkDESfb2/aoGnPlB6NRuQEtYsnVZpQhpk9C6BwNCPxcrvU7KDlKHhhIP95DSBOWp7lSSDA30H+9sYbZUyrZuhhTBNsVuCyAbJxfKh3vYkxciIyrkr1nM9vyUogjQct0P+4qTQlCyuzf5+xtD9lJ1HR40q0fthwXzLtwU7iJzU/DIqqYRxLz8kM0TSB4nJTkNEcwdNXBuxC9G4nA34n1w4EjKfO/kZbWNSMxiFDr3+qdrek5D5e646zr89gEt/amkk5S5mz+QiCJ2iJngBPLznRUBg3MLtpn+JW27GaK85Thc9TvgS2NpJbtJpOK+Vq/lNAzrPWygBenHO7XYfTwjgCUmsGLFGzF8I323L506fc/6xvE+MNrZf5sdQegE956hC2PiCIUj0qYUVXRhxVNn1wHGPCKKr2hhulTRxvPLKi0F/zavpVkuKHXAUoDjHEQ2OvSvbPzoaIjSTsvSuiltlpMP+8UCwPIW/UXvVYjDl1JJfOtuy3HCs70nkVRAJRFCnoiAoIS8vGTbb5iPReA6SGV3Fb+LmtlFffIM++7wBSE+DKRypdnfncxyNoJF2NsainSXuna7mLJNuVevgIOEX4PpmQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fragments are orphaned when they are queued for reassembly, and the
memory of the queues is not charged to any memory cgroup. It is only
bounded by the per netns ipfrag_high_thresh sysctl, or its IPv6 and
conntrack counterparts, which have no upper limit and are writable by
the owner of the user namespace of the netns.

An unprivileged user can thus own a network namespace whose queues hold
much more memory than its memory cgroup allows: in a test with
memory.max=64M, incomplete IPv4 datagrams held 123 MiB of unreclaimable
memory, while memory.current stayed below 1 MiB.

Charge the memory accounted in fqdir->mem to the memory cgroup that
struct net is charged to, i.e. the one of the task which created the
netns. It is looked up from struct net rather than from the current
task, because fqdir_init() also runs for all the existing netns when
nf_defrag_ipv6 or 6lowpan registers its pernet operations. A reference
on its obj_cgroup is kept in the fqdir, as BPF maps do for their
elements.

Fragments can be queued in atomic context, so the charges use
GFP_NOWAIT. A new queue is charged before it is allocated, and is not
created when the charge fails. A fragment is charged right before it is
linked, after the duplicate and overlap checks; when that charge fails,
inet_frag_queue_insert() returns IPFRAG_NOMEM, which its callers handle
like the other insertion errors. The memory added by
inet_frag_reasm_prepare() is force charged, as the reassembly releases
it right away. The limit is not strict: GFP_NOWAIT charges can be
served from the per-cpu stock, including bytes force charged elsewhere
in the cgroup.

When a daemon creates the netns on behalf of a container, the queues
are charged to the daemon's cgroup, as struct net already is. Nothing
changes for init_net, for a netns created in the root cgroup, or when
kmem accounting is disabled.

Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
Not a regression and no crash, hence net-next and no Fixes tag.

This is the first user of obj_cgroup_charge() and mem_cgroup_from_virt()
outside of mm/, and the objcg is obtained through set_active_memcg().
I can add a helper to memcontrol.c instead if that is preferred.

Tested on net-next d5cf954cebe4 in a QEMU x86_64 guest with cgroup v2:
- The IPv4 test above: the queues now stop when memory.current reaches
  memory.max, and the charge goes away with the netns.
- Duplicate fragments at memory.max: 20 duplicates sent to a queued IPv4
  datagram keep the queue alive with no ReasmFails increase.
- Lazy module load: loading nf_defrag_ipv6 from a non-root cgroup leaves
  init_net queues uncharged and charges queues in a pre-existing netns
  to that netns's cgroup, not to the loader's.
- 8000 and 60000 byte datagrams over a 1500 MTU loopback, IPv4 and IPv6:
  no loss in a cgroup or in the root cgroup. Same for 8000 byte ones
  (4 x 20000 datagrams) in a cgroup kept at memory.max by page cache.
- Removing the cgroup while the netns holds charged fragments moves the
  charge to the parent. Conntrack IPv6 defrag queues are charged too.
- Round trip rate of fragmented datagrams (8000 and 60000 B, IPv4 and
  IPv6, median of 10 runs on a non-debug kernel): -5.5% to -3.2%
  relative to the root cgroup (unpatched: -1.6% to +3.1%); root cgroup
  rate is unchanged within noise.
- No report with lockdep, KASAN, DEBUG_VM and DEBUG_ATOMIC_SLEEP.
- Build tested with W=1 on x86_64 (CONFIG_MEMCG=n and allmodconfig) and
  i386.

The limit is not strict: memory force charged elsewhere in the cgroup
by GFP_ATOMIC allocations made in process context can end up used by
the fragment charges through the per-cpu stock. In one IPv6 test
(5000 x 40 fragments), the queues reached 100 MiB with memory.max=64M
this way, growing with the number of fragments sent. Refusing the
charges while the cgroup is at memory.max prevented it, but also
dropped 5-10% of the datagrams in the page cache case above, so this
patch does not do it.

 include/net/inet_frag.h  |   5 ++
 net/ipv4/inet_fragment.c | 121 +++++++++++++++++++++++++++++++++++++--
 2 files changed, 122 insertions(+), 4 deletions(-)

diff --git a/include/net/inet_frag.h b/include/net/inet_frag.h
index ea5a5484c65e..1c24b04a4bcb 100644
--- a/include/net/inet_frag.h
+++ b/include/net/inet_frag.h
@@ -19,6 +19,10 @@ struct fqdir {
 	struct inet_frags	*f;
 	struct net		*net;
 	bool			dead;
+#ifdef CONFIG_MEMCG
+	/* memory cgroup charged for the queues, NULL if none */
+	struct obj_cgroup	*objcg;
+#endif
 
 	struct rhashtable       rhashtable ____cacheline_aligned_in_smp;
 
@@ -176,6 +180,7 @@ extern const u8 ip_frag_ecn_table[16];
 #define IPFRAG_OVERLAP	2
 #define IPFRAG_MIXED_SECPATH	3
 #define IPFRAG_TOOBIG	4
+#define IPFRAG_NOMEM	5
 
 /* Max sum of the truesize of fragments in a queue. This keeps the sums
  * done in inet_frag_reasm_prepare() and inet_frag_reasm_finish() well
diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
index f809ba8b5f7d..cd1a25abcd4f 100644
--- a/net/ipv4/inet_fragment.c
+++ b/net/ipv4/inet_fragment.c
@@ -9,7 +9,9 @@
 
 #include <linux/list.h>
 #include <linux/spinlock.h>
+#include <linux/memcontrol.h>
 #include <linux/module.h>
+#include <linux/sched/mm.h>
 #include <linux/timer.h>
 #include <linux/mm.h>
 #include <linux/random.h>
@@ -102,6 +104,84 @@ const u8 ip_frag_ecn_table[16] = {
 };
 EXPORT_SYMBOL(ip_frag_ecn_table);
 
+#ifdef CONFIG_MEMCG
+/* Queued fragments are orphaned, and might have been sent by someone else.
+ * Charge the memory of the queues of a netns to the memory cgroup which
+ * struct net is charged to, i.e. the one of the task which created the
+ * netns, so that raising the per netns limits does not let the netns use
+ * memory outside of this cgroup. Do not use the current task: fqdir_init()
+ * also runs when a module registers its pernet operations, for all the
+ * existing netns, in the context of the task loading the module.
+ */
+static void fqdir_memcg_init(struct fqdir *fqdir)
+{
+	struct obj_cgroup *objcg = NULL;
+	struct mem_cgroup *memcg, *old;
+
+	if (!memcg_kmem_online() || net_eq(fqdir->net, &init_net))
+		return;
+
+	rcu_read_lock();
+	memcg = mem_cgroup_from_virt(fqdir->net);
+	for (; memcg && !mem_cgroup_is_root(memcg);
+	     memcg = parent_mem_cgroup(memcg)) {
+		if (mem_cgroup_tryget_online(memcg)) {
+			old = set_active_memcg(memcg);
+			objcg = get_obj_cgroup_from_current();
+			set_active_memcg(old);
+			mem_cgroup_put(memcg);
+			break;
+		}
+	}
+	rcu_read_unlock();
+
+	/* Nothing to limit for the root cgroup, and no reference to put. */
+	if (objcg && obj_cgroup_is_root(objcg))
+		objcg = NULL;
+	fqdir->objcg = objcg;
+}
+
+static void fqdir_memcg_exit(struct fqdir *fqdir)
+{
+	obj_cgroup_put(fqdir->objcg);
+}
+
+/* Called in atomic context: a GFP_ATOMIC charge is forced and never fails.
+ * A GFP_NOWAIT charge does not reclaim, and fails if it needs pages above
+ * the cgroup limit. It can still be served by the per-cpu stock, so the
+ * limit is not strict: bytes force charged elsewhere can end up here.
+ */
+static bool frag_memcg_charge(struct fqdir *fqdir, unsigned int size,
+			      gfp_t gfp)
+{
+	return !fqdir->objcg || !obj_cgroup_charge(fqdir->objcg, gfp, size);
+}
+
+static void frag_memcg_uncharge(struct fqdir *fqdir, unsigned int size)
+{
+	if (fqdir->objcg)
+		obj_cgroup_uncharge(fqdir->objcg, size);
+}
+#else
+static void fqdir_memcg_init(struct fqdir *fqdir)
+{
+}
+
+static void fqdir_memcg_exit(struct fqdir *fqdir)
+{
+}
+
+static bool frag_memcg_charge(struct fqdir *fqdir, unsigned int size,
+			      gfp_t gfp)
+{
+	return true;
+}
+
+static void frag_memcg_uncharge(struct fqdir *fqdir, unsigned int size)
+{
+}
+#endif
+
 int inet_frags_init(struct inet_frags *f)
 {
 	f->frags_cachep = kmem_cache_create(f->frags_cache_name, f->qsize, 0, 0,
@@ -170,6 +250,7 @@ static void fqdir_free_fn(struct work_struct *work)
 		if (refcount_dec_and_test(&f->refcnt))
 			complete(&f->completion);
 
+		fqdir_memcg_exit(fqdir);
 		kfree(fqdir);
 	}
 }
@@ -200,6 +281,7 @@ int fqdir_init(struct fqdir **fqdirp, struct inet_frags *f, struct net *net)
 		kfree(fqdir);
 		return res;
 	}
+	fqdir_memcg_init(fqdir);
 	refcount_inc(&f->refcnt);
 	*fqdirp = fqdir;
 	return 0;
@@ -334,6 +416,7 @@ void inet_frag_queue_flush(struct inet_frag_queue *q,
 	reason = reason ?: SKB_DROP_REASON_FRAG_REASM_TIMEOUT;
 	sum = inet_frag_rbtree_purge(&q->rb_fragments, reason);
 	sub_frag_mem_limit(q->fqdir, sum);
+	frag_memcg_uncharge(q->fqdir, sum);
 	q->rb_fragments = RB_ROOT;
 	q->fragments_tail = NULL;
 	q->last_run_head = NULL;
@@ -363,6 +446,7 @@ void inet_frag_destroy(struct inet_frag_queue *q)
 	call_rcu(&q->rcu, inet_frag_destroy_rcu);
 
 	sub_frag_mem_limit(fqdir, sum);
+	frag_memcg_uncharge(fqdir, sum);
 }
 EXPORT_SYMBOL(inet_frag_destroy);
 
@@ -372,9 +456,14 @@ static struct inet_frag_queue *inet_frag_alloc(struct fqdir *fqdir,
 {
 	struct inet_frag_queue *q;
 
+	if (!frag_memcg_charge(fqdir, f->qsize, GFP_NOWAIT))
+		return NULL;
+
 	q = kmem_cache_zalloc(f->frags_cachep, GFP_ATOMIC);
-	if (!q)
+	if (!q) {
+		frag_memcg_uncharge(fqdir, f->qsize);
 		return NULL;
+	}
 
 	q->fqdir = fqdir;
 	f->constructor(q, arg);
@@ -443,6 +532,16 @@ struct inet_frag_queue *inet_frag_find(struct fqdir *fqdir, void *key,
 }
 EXPORT_SYMBOL(inet_frag_find);
 
+/* Charged right before the fragment is linked, so that a duplicate is
+ * still dropped alone. Uncharged when the fragment leaves the queue, with
+ * fqdir->mem that the caller increases after a successful insertion.
+ */
+static bool frag_memcg_charge_skb(struct inet_frag_queue *q,
+				  struct sk_buff *skb)
+{
+	return frag_memcg_charge(q->fqdir, skb->truesize, GFP_NOWAIT);
+}
+
 int inet_frag_queue_insert(struct inet_frag_queue *q, struct sk_buff *skb,
 			   int offset, int end)
 {
@@ -471,13 +570,17 @@ int inet_frag_queue_insert(struct inet_frag_queue *q, struct sk_buff *skb,
 	 * Duplicates, however, should be ignored (i.e. skb dropped, but the
 	 * queue/fragments kept for later reassembly).
 	 */
-	if (!last)
+	if (!last) {
+		if (!frag_memcg_charge_skb(q, skb))
+			return IPFRAG_NOMEM;
 		fragrun_create(q, skb);  /* First fragment. */
-	else if (FRAG_CB(last)->ip_defrag_offset + last->len < end) {
+	} else if (FRAG_CB(last)->ip_defrag_offset + last->len < end) {
 		/* This is the common case: skb goes to the end. */
 		/* Detect and discard overlaps. */
 		if (offset < FRAG_CB(last)->ip_defrag_offset + last->len)
 			return IPFRAG_OVERLAP;
+		if (!frag_memcg_charge_skb(q, skb))
+			return IPFRAG_NOMEM;
 		if (offset == FRAG_CB(last)->ip_defrag_offset + last->len)
 			fragrun_append_to_last(q, skb);
 		else
@@ -510,6 +613,8 @@ int inet_frag_queue_insert(struct inet_frag_queue *q, struct sk_buff *skb,
 		/* Here we have parent properly set, and rbn pointing to
 		 * one of its NULL left/right children. Insert skb.
 		 */
+		if (!frag_memcg_charge_skb(q, skb))
+			return IPFRAG_NOMEM;
 		fragcb_clear(skb);
 		rb_link_node(&skb->rbnode, parent, rbn);
 		rb_insert_color(&skb->rbnode, &q->rb_fragments);
@@ -620,8 +725,13 @@ void *inet_frag_reasm_prepare(struct inet_frag_queue *q, struct sk_buff *skb,
 		goto out_restore_sk;
 
 	delta += head->truesize;
-	if (delta)
+	if (delta) {
 		add_frag_mem_limit(q->fqdir, delta);
+		/* skb_unclone() does not shrink truesize. The reassembly
+		 * is about to release all this memory, force the charge.
+		 */
+		frag_memcg_charge(q->fqdir, delta, GFP_ATOMIC);
+	}
 
 	/* If the first fragment is fragmented itself, we split
 	 * it to two chunks: the first with data and paged part
@@ -644,6 +754,7 @@ void *inet_frag_reasm_prepare(struct inet_frag_queue *q, struct sk_buff *skb,
 		clone->csum = 0;
 		clone->ip_summed = head->ip_summed;
 		add_frag_mem_limit(q->fqdir, clone->truesize);
+		frag_memcg_charge(q->fqdir, clone->truesize, GFP_ATOMIC);
 		skb_shinfo(head)->frag_list = clone;
 		nextp = &clone->next;
 	} else {
@@ -731,6 +842,7 @@ void inet_frag_reasm_finish(struct inet_frag_queue *q, struct sk_buff *head,
 		}
 	}
 	sub_frag_mem_limit(q->fqdir, sum_truesize);
+	frag_memcg_uncharge(q->fqdir, sum_truesize);
 
 	*nextp = NULL;
 	skb_mark_not_on_list(head);
@@ -767,6 +879,7 @@ struct sk_buff *inet_frag_pull_head(struct inet_frag_queue *q)
 		q->fragments_tail = NULL;
 
 	sub_frag_mem_limit(q->fqdir, head->truesize);
+	frag_memcg_uncharge(q->fqdir, head->truesize);
 
 	return head;
 }

base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.43.0


