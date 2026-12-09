Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2072606A682
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L7sVCOXT
Received: by kanga.kvack.org (Postfix)
	id 96AB36B05B8; Wed,  9 Dec 2026 11:55:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 942B86B05B9; Wed,  9 Dec 2026 11:55:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 859C36B05BA; Wed,  9 Dec 2026 11:55:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6759E6B05B8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:55:56 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E14231C353B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:55:55 +0000 (UTC)
X-FDA: 85525046670.09.20E08D1
Received: from mta0.migadu.com (out-193.mta0.migadu.com [91.218.175.193])
	by imf30.hostedemail.com (Postfix) with ESMTP id 0817A80005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:55:53 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=L7sVCOXT;
	spf=pass (imf30.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.193 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796835354;
	b=NdNq8gltIcjNI/qL25fXi/0tWv3rS72euiySx0XlbZPt6BEf0oJbuwcgyPCTsFkc3DzSFG
	r7b3tBWCFSJe5bCZKffGK2byl5i8tEbGMeFNcDBFO60d4nwV2bSe+wEp+C4qXSUpVZmeKX
	iWTC5JS+/0mnA94E3ZCjex2JLf6YnvQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796835354;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vbIqB/IR8nOHLv8OcWtAPTnA5k0wyA3bebsCbF6++Rs=;
	b=Bh+QZPX8ICD153Me0hmAbEE/FSwBGKd/vXBP/KadosCBrOYLUsddnMZtm6sE99Cp8ooanC
	v3HvjWB7okHWTq5EcmV23Vh/XA5111mgsjkhSBj6DwO93va92+754vsi7cNVFYDvqBBJ57
	StIulqrpqygDGhTbxMep+RrANwbQH1o=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=L7sVCOXT;
	spf=pass (imf30.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.193 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=pMQp2dI36XOAwVKrhAK0S6A/lYjL4vu2ThNB7mcKMU4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796835352; v=1; x=1797440152;
 b=L7sVCOXT7F4gq3yoSKXil3VBH7cSVFfCYtl7ePqq9UDyTUU4SsOovoVdf1ErszWo6vzbB8Ip
 dnZF8S1I7dgUEP8JhS6zSB9kROrH9qKKI2Py6+X6xX954SystquGBUrhTzn9j42JL6aSukbLlZF
 s+aji3WOs00vidUHCfRNzt1A=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ea7c20f3eea3865c;
	Wed, 09 Dec 2026 16:55:52 +0000
X-Mizu-Trace-ID: ea7c20f3eea3865c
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
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 5/8] cgroup: factor out cgroup_kn_break_active() and cgroup_kn_unbreak_active()
Date: Wed,  9 Dec 2026 08:55:22 -0800
Message-ID: <20261209165525.3433580-6-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209165525.3433580-1-shakeel.butt@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: jmugma3j3smzqniqh1yjdr75o3qzgxh7
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0817A80005
X-Rspamd-Server: rspam01
X-HE-Tag: 1796835353-210467
X-HE-Meta: U2FsdGVkX1+JlibSwINHfyFmdlN4gEo/mYNFcyC0+ckcPQdnrCAvMxtZrOviFxMFIC3/rluCrP7h7PlgN28jHyLY23kqGtBmLy+gaTTnX6mxDsDgl2dqLliw/W6YeuTWVSvd+KQuo/CmXNNxAp0qSxV+WiTaZb25vu1nIsLYpmRJefIdnzuFY8N6K9oiUAFrjpVppnT2UhpfIldCjJRgAMRX3aPdoH+C8w9pyqLK8dZqwjF3caTEWq2VV+7//AAhJMkjJchmnhEDJG3ARCT7nSghPPzWw228xIwMvMZMu0tVZuSYGVn/OArudsatpwCVg7BRymAaIyz5/2t+k3tQ9FZ4uiRXHitOKXeOvGW6UeIHQCUQt08dluFzts0PEAmBYe1ZRhduA6T2gpmKxaDFeOKiNlb9cW1JHu3+3FcmMGb3jUzSfvc/oQYH6SRoYFW1WIBrwpPvn/hRmkVtGCOkvtPt3LiFQb+zBJTXUp6Jmbf1xXY2QIeGR6BrC9VioYcxybfOZaoBjYyIg5P6yg5GZP2e75nQ+XSfQjavzrKaYoq+HqdohaFNF71u+tdd+d6+zTHs7F0kjojfIv1WwQX4ehPLRZAoknWjl+9WNApbJZ24uKb0z/+Rja7FZnfsFwNFnK3Y+0ygEZWIgeJRgvwcVkgO73GsOe+F+uyuG6LyS4+d4p7UIrLP339yON2aN9SDLG/dAtz7Rc5axqpmauvuqovdpnl9spsxeTQS+9y7AETRw9LLaM+CYQ1Y4PvxdMa5Z4ZFIDxrq2/WjmFX1iNgl0JbY6rwIlIJFforx7g77FqkMkLo+foX6lq5FQrzIM1RgCVzQV8Xw63w5ctNt3boiaDJyGuf2yZkJ+ihNYlYiBvTnD5ZqhbsMOQxYm5Gxd12kODOWeXclCl3NWwhVh/CHm38DJNRjKLgaeVt/ePsW47rF5AxxbEOaP182Wc7hq6qyJ7A2Yu6+H5vLlVQ64q
 yNNnsL1s
 xRFPy9UGn7QPHAsGzDRAvnbVCjowjHLPyBmUtSxIsw0yVQjzW36006tOBLqLPQ43NxM17ylN3F/D9luf0acHwAgYHxZyrA73IJpvaH2JxqQkjrMkHfbwLdoyEvx3LJl05Hxy79yFEz4/T1Ej/J+cYR1+SraLLIJDvDz6RtFBWwwxnpqjsto+PVNn4ErQjRNiigrxBCkrygnCMx/JwAJwjFTLQG0l+MHAscH3xUvqsNVGlEoQY5YKqIvuP/IzAUA1ENemqqw0xEuFcGM52+WyG+97cYihiBftB8YNhJ6R+Xo4rqa7Treou5xJ6B3V8nIvLvT52bxVJh3P1edMqN67WUKB72LwUF0NcIwJ3Lr4KJNQg+Wb+Eo1vUkfmBeFhsxpnWS2+nkQbCCrviHGe7F8ANOAX4OIoZvn4lp92C6emrI9Hq8YYM688+Fu/pUQMnINNmjACUbK79Myr3FIpKAulek77xCyy4fzYYxKBsF8aLlANRI8=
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

Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 kernel/cgroup/cgroup.c | 52 ++++++++++++++++++++++++++++++------------
 1 file changed, 37 insertions(+), 15 deletions(-)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 83a4f694ee7d..a8a8bd41924d 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -1670,6 +1670,37 @@ static u32 cgroup_calc_subtree_ss_mask(u32 subtree_control, u32 this_ss_mask)
 	return cur_ss_mask;
 }
 
+/*
+ * Pin the cgroup of @kn and drop @kn's active reference, so that removing the
+ * cgroup doesn't wait for the caller.  The cgroup stays accessible but can go
+ * offline at any time: the caller checks cgroup_is_dead() under a lock that
+ * removal also takes.  Undo with cgroup_kn_unbreak_active(), or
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
@@ -1690,9 +1721,7 @@ void cgroup_kn_unlock(struct kernfs_node *kn)
 		cgrp = kn_priv(kn);
 
 	cgroup_unlock();
-
-	kernfs_unbreak_active_protection(kn);
-	cgroup_put(cgrp);
+	cgroup_kn_unbreak_active(kn, cgrp);
 }
 
 /**
@@ -1718,26 +1747,19 @@ struct cgroup *cgroup_kn_lock_live(struct kernfs_node *kn, bool drain_offline)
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


