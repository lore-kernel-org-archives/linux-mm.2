Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4AE76606A332
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 02:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sQ1AS2iQ
Received: by kanga.kvack.org (Postfix)
	id C5B926B05BB; Sat, 19 Dec 2026 21:03:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C0B436B05BC; Sat, 19 Dec 2026 21:03:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD35E6B05BD; Sat, 19 Dec 2026 21:03:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 773C86B05BB
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 21:03:19 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B7E1180FA1
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 02:03:18 +0000 (UTC)
X-FDA: 85562714076.21.57E306E
Received: from mta1.migadu.com (out-208.mta1.migadu.com [95.215.58.208])
	by imf25.hostedemail.com (Postfix) with ESMTP id B2FCEA0005
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 02:03:16 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=sQ1AS2iQ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf25.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.208 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797732197;
	b=Hci5xySnABpBbaWGyuKKTpFjKXbYWn/f7WJVh00j1SAv6qC8FT7UVhtigt5LF6X8eeigyI
	4N9O2oSt0I1PYWTLPkS84aUa9LUyBdnrqvMPvHfGx+AoGVfM7R3dhepmY1lq5eYZRzCCE3
	si914L5AKZVPSj6rwZVF22SFcoJzg9U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797732197;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xOCJy+iaiGj8GWaRzzBpQroDqD1Tlx/SHFIGWKz4eY0=;
	b=KzFB/f4dagyMLFDeHInghvyoFamZuzoG6GGXyCwyfclVhzCwqwSl6+tsq8BPMWJZ0M0cM3
	s4TufcO+10+84gAvwvtkibQY0Oj4MANUXhOw5NavvfK0oF8iRPx7CzNOJccB1i1Vop9qOe
	SsXhqldsGIT+hRXnxbmKgiEtxI78miE=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=sQ1AS2iQ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf25.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.208 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=tW/bwviAg+0vM2A73m1mgVFhOhwA5gkMMZ2j2srKRHE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797732195; v=1; x=1798336995;
 b=sQ1AS2iQs3+sdxvy5QvKiHiEi5O3UCRx0z78jh29OCurzMrSTa/mWWxUUsWJM6x778q6jOS4
 7jechvD4U6Dcv3OWItYJvTw39h2a4NFCB4WLsLCEQMMjG9QTwSQ1V2jNJ5cB0P0Rlj8W28MHgow
 qS6pY/U4kDAhqDet0jgrRXbc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 57063697ca021f5c;
	Sun, 20 Dec 2026 02:03:15 +0000
X-Mizu-Trace-ID: 57063697ca021f5c
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Suren Baghdasaryan <surenb@google.com>,
	"T . J . Mercier" <tjmercier@google.com>,
	Usama Arif <usama.arif@linux.dev>,
	Meta kernel team <kernel-team@meta.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Chris Down <chris@chrisdown.name>
Subject: [PATCH v5 5/8] cgroup: factor out cgroup_kn_break_active() and cgroup_kn_unbreak_active()
Date: Sat, 19 Dec 2026 18:02:37 -0800
Message-ID: <20261220020240.1706607-6-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261220020240.1706607-1-shakeel.butt@linux.dev>
References: <20261220020240.1706607-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: wthg3f8uffj9kde4pfctfwyckjd8c3de
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B2FCEA0005
X-Rspamd-Server: rspam07
X-HE-Tag: 1797732196-479189
X-HE-Meta: U2FsdGVkX1/Zo9A2W9OYS+2mDrHbSnmfCNQJF6pwV38rPwANQUVuKyoz8mFug4urOOP8As17GZgKzM5EVYNehnVM92CQyHOudbnusKUMCjrO818EB9Mw+SNc0FmA4s8c4ckyFyELJ3WscTSipXj+eqjCfimss7qaHcd974/gYDGiSYuXIfmXtxM7rZ3VP8mp16cWW9Si2jGV7vaeV6r+4jIDHP07NUTa8X+Hz38Q26+oMfJcfgjD677vRhT1OSP3H9Dzz8J67NbPtodVvxz5J2YZwikedRSsp4uGev02KoO2T+JndDV2NfK8pClTIxJjjFB99Qw0c8ZPVyC2Vvu77i/9eGlrtJmAdMuKhO420XP5h8MDG2nF1eC7QkZ3WMZQtO1iVR7PQf0tfVehPdFTE76spkwGYt9xIEB/MLO65rArH+hoRSrr6YYNQyTGcyDP3ZxUi+xHJP0cGpCTNvMIpQetjBvHzNwE6cj8vX/2m4+iIkewfop8ViO8e2UG216KF3DFmNg7qsA+JCnC1ySZIN6cGLboWzw8nVp3YNcK9HHyKpBV4yropLAFKLghmeyVpuyJnlrwML2oF3VHhUHueI5gLj0BGoVg5sTPTP0woafSY0vbOYy8Y+1Q3fXLXwB7CZYNBLyRKOj2gpmYpSG8TgDrxU4ur5WpPnGlRv8si8L8VBcjxwwuyLyFz6Z3cn/28Oa23Q5x4nGgiwqoH93Zx6MCcYrfUrarLfwNcbHloGzMj5f0R//onOzz4s90+sE38DXuPbqrk1suPDoEn9Ez1Fvi7OoeVqZWpSqKQWJhoypASAVrhXVQ1KBIv3FuRp0xoM0enMAl3qRJQA76rNWNyhBczwbkDlkH3VxjjsiVzYabuIW/bXUHZbAMtk8/goEgN9BFb/f9zIIzBvzIfAgEX+U8sYtxUf87T3euSS9JbDftW/c1CO6t7+V4mdNlb1z/OTrW5DihipP3pw4/kVJ
 MLyTLbfr
 EeBH1O1q0PP+q1mKNBYnaqQN6cGC4PnQBo3Lmw3fQpF1q8IS8JrZyd8Ir78Z3JU3OOzh/tDn4FTppcRYp/fdk890HIXlXgBagZPGzacPyP5+G6CFu+LjLlQtj3XrhMzsCtHBXJlydgXb6DUnmzcyrerZP3UOKrJV1Q/LVk3P3NUxuGuemOG81VDQ9tJ1w3D10KW2/JqcqORbef08foJXYRyVZxYSTdBWWjFbZiK7RAs4EME8YUJh2YkLsB2pi1XOy5RXR77yZGNYc/KkHsfo+7l3eZyOHjGEAjd+LxW16a3FI2QzyLaRrf6TmX62DWqkIVZuSB/OVy8SRfrCwV7Eg7g7pxd+W5CzcSCMmyrNsrx2XIwCn5jD9cuACjMVlUavtHlxL2Yy0WxnTGWbEbEJhq4SSJGgIOqE2Q6Qg6oLxMFCyvHjMtmGhJmGDBJmxjKEHc05pjzN91ypGA8FK5Z3w61gzRKTKOm7l3dSME/aoLYla4r0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the part of cgroup_kn_lock_live() that runs before cgroup_mutex into
cgroup_kn_break_active(). It pins the cgroup and drops the node's active
reference. cgroup_kn_unbreak_active() undoes it. Later patches use them in
writes that don't take cgroup_mutex. No functional change.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 kernel/cgroup/cgroup.c | 52 ++++++++++++++++++++++++++++++------------
 1 file changed, 37 insertions(+), 15 deletions(-)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 7c473507576f..22cc475cfa8f 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -1850,6 +1850,37 @@ static u32 cgroup_calc_subtree_ss_mask(u32 subtree_control, u32 this_ss_mask)
 	return cur_ss_mask;
 }
 
+/*
+ * Pin the cgroup of @kn and drop @kn's active reference, so that removing the
+ * cgroup doesn't wait for the caller. The cgroup stays accessible but can go
+ * offline at any time: the caller checks cgroup_is_dead() under a lock that
+ * removal also takes. Undo with cgroup_kn_unbreak_active(), or
+ * cgroup_kn_unlock() if cgroup_mutex is held.
+ */
+static struct cgroup *cgroup_kn_break_active(struct kernfs_node *kn)
+{
+	struct cgroup *cgrp;
+
+	if (kernfs_type(kn) == KERNFS_DIR)
+		cgrp = kn->priv;
+	else
+		cgrp = kn_priv(kn);
+
+	/* ensure @cgrp stays accessible and break the active_ref protection */
+	if (!cgroup_tryget(cgrp))
+		return ERR_PTR(-ENODEV);
+	kernfs_break_active_protection(kn);
+	return cgrp;
+}
+
+/* undo cgroup_kn_break_active() */
+static void cgroup_kn_unbreak_active(struct kernfs_node *kn,
+				     struct cgroup *cgrp)
+{
+	kernfs_unbreak_active_protection(kn);
+	cgroup_put(cgrp);
+}
+
 /**
  * cgroup_kn_unlock - unlocking helper for cgroup kernfs methods
  * @kn: the kernfs_node being serviced
@@ -1870,9 +1901,7 @@ void cgroup_kn_unlock(struct kernfs_node *kn)
 		cgrp = kn_priv(kn);
 
 	cgroup_unlock();
-
-	kernfs_unbreak_active_protection(kn);
-	cgroup_put(cgrp);
+	cgroup_kn_unbreak_active(kn, cgrp);
 }
 
 /**
@@ -1898,26 +1927,19 @@ struct cgroup *cgroup_kn_lock_live(struct kernfs_node *kn, bool drain_offline)
 	struct cgroup *cgrp;
 	int ret;
 
-	if (kernfs_type(kn) == KERNFS_DIR)
-		cgrp = kn->priv;
-	else
-		cgrp = kn_priv(kn);
-
 	/*
 	 * We're gonna grab cgroup_mutex which nests outside kernfs
 	 * active_ref.  cgroup liveliness check alone provides enough
-	 * protection against removal.  Ensure @cgrp stays accessible and
-	 * break the active_ref protection.
+	 * protection against removal.
 	 */
-	if (!cgroup_tryget(cgrp))
-		return ERR_PTR(-ENODEV);
-	kernfs_break_active_protection(kn);
+	cgrp = cgroup_kn_break_active(kn);
+	if (IS_ERR(cgrp))
+		return cgrp;
 
 	if (drain_offline) {
 		ret = cgroup_lock_and_drain_offline(cgrp);
 		if (unlikely(ret)) {
-			kernfs_unbreak_active_protection(kn);
-			cgroup_put(cgrp);
+			cgroup_kn_unbreak_active(kn, cgrp);
 			return ERR_PTR(ret);
 		}
 	} else {
-- 
2.53.1-Meta


