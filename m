Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8352606A336
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyflfnML
Received: by kanga.kvack.org (Postfix)
	id 679EC6B05CD; Mon, 21 Dec 2026 21:52:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62A756B05CE; Mon, 21 Dec 2026 21:52:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 540D56B05CF; Mon, 21 Dec 2026 21:52:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1BBCC6B05CD
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:52:29 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5BF0EC01BB
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:52:28 +0000 (UTC)
X-FDA: 85570095576.08.D5B4262
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	by imf26.hostedemail.com (Postfix) with ESMTP id 8A62F140008
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:52:26 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UyflfnML;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797907946;
	b=1Rf5QnkFyt9bVLudVIr4aj+WGM4PCz1gdvNNCNljFemfIDTBmWzNt4N1cGLDKJQmkbQof6
	i9YNpu0cEBGB7qaF46+xnKKjuPgNTyBL+VlPysw68a1v4ardU24rekvUe+xwD4R6Hu82LE
	fcoplPyxlCt/8qMX/mukqcbMLpbI4+4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797907946;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f0ZQ5ONpY+2+38S46IQvGsuWO9C8+TPatCYweJiAKQ4=;
	b=mxl82CCXLEpZChq+0qvdXbBGTMjAfJ8vFbCE3nRppWv3FM66r2bmvwvm7vWjw3kxxEqtvF
	C3CvuXZ3umi8bqAziwxhNdoJkC7aUw80ibN53griuzHBVQuc/yoDwsAmHQE1IRPNHh7xam
	B/Y8kqsUgCDjNeS/rAqZyBx4b/u/3OE=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UyflfnML;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f2468a852dso168240b3a.3
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907945; x=1798512745; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f0ZQ5ONpY+2+38S46IQvGsuWO9C8+TPatCYweJiAKQ4=;
        b=UyflfnMLmcE2wdI8ulrsFjnNh9l/jlqIHZpsec7fqboJcuDUBdH5bCnSwOixpJ0FpB
         YWqw1gcs2SLZTCkoUeI0ZOx+H1SzBqrTN7HpTWoXnJvuAQck6bVqfeHP8byk58KOrhDu
         1ovGoUXQi9F7ps/udcpdE/ksf3OTx4xn2z9bSdJaJTNxEwVvH1o8ZOhA43983r2OBKt1
         cciEEvY4D0g0c2Cgd/J5bGBZsga6qq64mvdCwKq0dLdvxrojwz7EJU5XTlPDBRA/G+Fi
         GqOgk5LNsWIVXt39tf7Sbcd2BHRTz7Q4uS3jze5Ngw2BjLTSe8Gkiv7QSB85/1xarnxc
         yIgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907945; x=1798512745;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f0ZQ5ONpY+2+38S46IQvGsuWO9C8+TPatCYweJiAKQ4=;
        b=MzhUaHlr3qmQwb0kyUoOuPzL2F9Wb5xhw2jfKAnzja0E2TI8sFK76/IFquC0ZSjZEp
         awtNonq7WDDB0sXlz7TieKaSS2FQHQnGEmvPBPz3bnmZkEoV2uERf6xxD/ZFEPOrGohV
         tGr9kYFpe2sDdS6RtSsbH4HOvlY4W2IFuEI8jLb8wZA2w6fop+Lfg+aukgYM5YUihDNe
         +upgCj1b2yvrHEF0hCoX3+SUjGHkXKS1PukhkxPrG8IrUYXNR+08+BwjIMlt59foSWKL
         VeuWHPMMhyGlIg15A5D4a4rmQOmfqsYcVVO1GqdbyxOzYqk3Gz0VsDn5UcF4N42vPCgo
         Yt5A==
X-Gm-Message-State: AB4q+uGhCACLNFRSARbsf4CxncDKYh2lwBBlPuQxXWqLZOt8y7ItfNhp
	dunRqFPoh6dhdNJXzmixoBsRHNy7OzNouzaueJCgUyBRt6KsN7NfZ6QpuwbRVz9OBh4=
X-Gm-Gg: AZFdTZdOfIXe/2mospVh848A5L0vKjOoY6yzB3w/gJ/aBtPYaRQNL3qL++B5537iyJl
	jRP+RpvpaMgBnK+1IoOeTkbFKugBdAz0mf4O05yrenTeWRhZ7LTvnpyr8sUemAvcjhkavTeMz16
	3b8U2Hv8KtXUb0E0JbtYzclrjxqv1+W0GbpgdpBhQVSbGAbYKCSGrPl+cjUgJf10Apm1HcwUXG5
	ns/MKmGhfTjp5ImmwNk/W5eV4K2mi+lTWyUhEBQLJWq/zDP8Y285HksORjam/oG/kWemVfT2gCT
	hdyOxWYrw9c4vto9BGBHGth2Dk5FikJH0bpZ9onj+95FQEMrXWrLH2QYuR9fdXvPG6sxmuw8iqM
	y+6tnLWsTCb638+Dda/Df7uDC7jCSi9qtlfdLXfqOgvbLBoyODo4CitZMztrvTZwemVCO49xmKX
	agUIB5Ig/xMsqyjJk1U05Lo9YkH3COIW9bthW3+e88Q6guHPedHP7WhJXRM4pQCf2DYFoHLaJXX
	XS7IVnbU0SUPJtB/g8e3UgotX5an7/ysFXx8C+wtmgYfkq1vdXYcMUEn/MXcwhievGkeXKel6Ko
	E4/FhEG6ABLcUXK9bnjN1uBCm44xNplkI8F5NM+PVK5ZsjFNRgsEAvT9Hz5SxHvUMelrwUlGQ9O
	wWNf60eII
X-Received: by 2002:a05:6a00:6f46:b0:8f2:453f:2852 with SMTP id d2e1a72fcca58-8f274e08079mr481505b3a.43.1797907945283;
        Mon, 21 Dec 2026 18:52:25 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.52.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:52:25 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 13/15] lib/plist.c: remove requeue function
Date: Tue, 22 Dec 2026 10:50:53 +0800
Message-ID: <20261222102026.16f384397572-14-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: uec8ahfmme8k139apqd1bao1cqqgt6pp
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8A62F140008
X-HE-Tag: 1797907946-534935
X-HE-Meta: U2FsdGVkX19K3Kcupbz1u1wqScpxfR7nQV50e7CFlIG/xtJaKUqpvwzFWffRoAHEa+Kjp5KVq52X/ap1iM4+zAhfdtvBXApF+E4ylTRsVqtZUV1Fqfyee/r8alNn1AQQzNqiUUg59MpEnQPRy56VzAUDnUfv+KGNyyLY8OH30JO2mYOPZVKjJmg78ccX8M5DZ3PvnNZRBMTS43EF34pBdpBCpUibP8tDbGNVbAoJ6TqyYNWCnNT+AEFkQIqziMpGNb8nI0KzJDn1kAhd0F6qXu0EDSJQ3OYnzn4nQEmzLXSVRhh0ULs4yNf5ThJOG72Ro7AahA7rNxsZAW7tq/C3JEBSWjFOAEWOnENkiV/uvDSkzCTr9ODhjUIyX5hQD+xjsWBD3SL6B8wEhSO4+vVQjV95jy1JWxuxDxoktYtCckOhrSnqo4y2pwCzcfOkGnWAxd7LWmFhaFExlOpoLclwDWQoTQa5HAFRG1h2YFRmxNmtxrBeswunDjGVYTUGdrspIewr94AJSitv3Zi5Z5U1KE5jVqgyDt0/zKZJthTIxAPvksSiYAREdo59Y0p/9QPlOXNBD64wFO8oLgc2ZmuD62JKGmkohxZq8WIJy4Byc3nNjwk2ok6EvXWipVRvO1scRuiotoSxX1sl49/ErlYzEicqyjVmugXBlAk/vyVEjoPVuRWTT72xsGdcXSeVPtmCLtmYkUr+zNbe6EyRGW13VFcdpn7hWwvbS3LhafuoFR4oFpvs6Bk3Ala9Pukoob7DwJsA1W4EPSD6sqyVChdbKqsdh5gixmOgfaOhmvmDVMLqfXeud8yrho3TYnrqPuQbcfmmI2ww5S2oOYUjozfMrR2JSN2v7FJHCS/MRReSmk+pt4Gamzm/CKsZc3TF72L1G2+8aHkQa0ZhAMSH1sw6g6/GCf71K9FbAm7645uXhyJzJmBJ4X0sYuZC+FiyaldIFN4vjBfy6FrrxbKjSDM
 OZ/eMhzW
 WxId4b6F3O48guLDAbjwTQ7Rgs0I7/CvLl+My26HlRaF4jRLGJGjnJEEXT7wY/fa73QIHzSdzsSXEzQgvfKhbPPt7AOdH1fWmwtSPSNlM9Jv5aGTRF+dRERV9iXM5DKnhZjTcScI6seWBDi6zxUhXzwdk/IuDY1F5SRGRHCZ820Ws6pnC+lciFJPCRwRVgprDXlPuyT/oYKG+/8UYQ41zR4V2mUgnV6ATIzS8gahbj26JZZPqS4+bnSD5tHWQjqkFe6bCGgsFdBueJkwaiVvJCweIXIe4bsJvd2gQrsS0o5OWU015R95lSCQ1f7er9Q/qa7GPz1tYVVkmfheVXfNmuLTm+UednlY8UTM7hiSgj83E6bcBmMuXsuXD+ul06Nr2x4It/K621Hlql2X+9cn6kWujjgNFjUKYUrysbRzBIVwla8h9om0tqFfxQtL0eWKcWTqGPaDe0IfCMO3Xz0UXicJyuVYSheS4vlIN/kD6ZZkIwPK/uVOB/2e8d27XMGhN6P689EdNp8PxQwd3Vf/idekPhNJS33HFP8HMFMqcWglLM/LyEFC6V5M958MHDvrcpxh04G5mI1gVI83e3+AhgbOHaXwahYwhqWgF+uKwdYf5i3TVfsvPNUBnXBS4Yo36avYP0gFLwBtnh3CCpg01coGndxIPTlp7jL6R4u5Ms51qz4gOuA4u54pPcHM7+J/c1OvG8sykUA1Ef4tdGfmcFTmsMBDOgrEu9zEoEYSEy3/MGxgzFCxrSXM0biFqkGOVvzBu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

Now the last user of plist requeue is gone, this function can be
removed.

Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
Acked-by: Chris Li <chrisl@kernel.org>
---
 include/linux/plist.h |  2 --
 lib/plist.c           | 71 -------------------------------------------
 2 files changed, 73 deletions(-)

diff --git a/include/linux/plist.h b/include/linux/plist.h
index 16cf4355b5c1..73d359c1a053 100644
--- a/include/linux/plist.h
+++ b/include/linux/plist.h
@@ -132,8 +132,6 @@ static inline void plist_node_init(struct plist_node *node, int prio)
 extern void plist_add(struct plist_node *node, struct plist_head *head);
 extern void plist_del(struct plist_node *node, struct plist_head *head);
 
-extern void plist_requeue(struct plist_node *node, struct plist_head *head);
-
 /**
  * plist_for_each - iterate over the plist
  * @pos:	the type * to use as a loop counter
diff --git a/lib/plist.c b/lib/plist.c
index b0273533c04d..b05ae7ffea87 100644
--- a/lib/plist.c
+++ b/lib/plist.c
@@ -142,65 +142,6 @@ void plist_del(struct plist_node *node, struct plist_head *head)
 	plist_check_head(head);
 }
 
-/**
- * plist_requeue - Requeue @node at end of same-prio entries.
- *
- * This is essentially an optimized plist_del() followed by
- * plist_add().  It moves an entry already in the plist to
- * after any other same-priority entries.
- *
- * @node:	&struct plist_node pointer - entry to be moved
- * @head:	&struct plist_head pointer - list head
- */
-void plist_requeue(struct plist_node *node, struct plist_head *head)
-{
-	struct plist_node *iter;
-	struct list_head *node_next = &head->node_list;
-
-	plist_check_head(head);
-	BUG_ON(plist_head_empty(head));
-	BUG_ON(plist_node_empty(node));
-
-	if (node == plist_last(head))
-		return;
-
-	iter = plist_next(node);
-
-	if (node->prio != iter->prio)
-		return;
-
-	plist_del(node, head);
-
-	/*
-	 * After plist_del(), iter is the replacement of the node.  If the node
-	 * was on prio_list, take shortcut to find node_next instead of looping.
-	 *
-	 * prio_list is a headless ring, so from the LAST bucket ->next wraps
-	 * round to the first one; in that case node_next is the list head.
-	 */
-	if (!list_empty(&iter->prio_list)) {
-		struct plist_node *first = plist_first(head);
-
-		if (iter->prio_list.next == &first->prio_list)
-			goto queue;
-		iter = list_entry(iter->prio_list.next, struct plist_node,
-				  prio_list);
-		node_next = &iter->node_list;
-		goto queue;
-	}
-
-	plist_for_each_continue(iter, head) {
-		if (node->prio != iter->prio) {
-			node_next = &iter->node_list;
-			break;
-		}
-	}
-queue:
-	list_add_tail(&node->node_list, node_next);
-
-	plist_check_head(head);
-}
-
 #ifdef CONFIG_DEBUG_PLIST
 #include <linux/sched.h>
 #include <linux/sched/clock.h>
@@ -238,14 +179,6 @@ static void __init plist_test_check(int nr_expect)
 	BUG_ON(prio_pos->prio_list.next != &first->prio_list);
 }
 
-static void __init plist_test_requeue(struct plist_node *node)
-{
-	plist_requeue(node, &test_head);
-
-	if (node != plist_last(&test_head))
-		BUG_ON(node->prio == plist_next(node)->prio);
-}
-
 static int  __init plist_test(void)
 {
 	int nr_expect = 0, i, loop;
@@ -269,10 +202,6 @@ static int  __init plist_test(void)
 			nr_expect--;
 		}
 		plist_test_check(nr_expect);
-		if (!plist_node_empty(test_node + i)) {
-			plist_test_requeue(test_node + i);
-			plist_test_check(nr_expect);
-		}
 	}
 
 	for (i = 0; i < ARRAY_SIZE(test_node); i++) {


