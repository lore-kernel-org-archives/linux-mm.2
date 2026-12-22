Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC522606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bfusa+4h
Received: by kanga.kvack.org (Postfix)
	id D09D76B05CE; Mon, 21 Dec 2026 21:52:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C93A36B05CF; Mon, 21 Dec 2026 21:52:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B33E46B05D0; Mon, 21 Dec 2026 21:52:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1C1986B05CE
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:52:35 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6FB15A16F7
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:52:34 +0000 (UTC)
X-FDA: 85570095828.09.E53B3A2
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	by imf13.hostedemail.com (Postfix) with ESMTP id AB30A20013
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:52:32 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Bfusa+4h;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.175 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797907952;
	b=TUNY2ntDMlpNDVUdX8McFblTSyeL1AJ5ASuc32FEJpTL+KfrrlZrShivHPXjwJRFGo/DBd
	wUc4qSr+MO9JBNNzvlfF1BvaI4ZwS9MzRfyqNRB1OY0dTdOYFq94E4R6DOmRbseqLf0bXf
	gHYt/tWKO+BaPX00KNT8sfYuPDMV4+c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797907952;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/xeE98QbBDnqyQ6RQ9Rio0LX996qeCvKBNpT0u80lOM=;
	b=gFryQgtTdvJ3FSTWyRgkua2QDwVJ9YJ2QxCLQLzY7t0nZzEJ5sYz7KRdTmlfsHQMNP5jrG
	P3QQ/iejFde77JfP0ZUBCt96PLXnO1AgFl7X2CjUKTPmKzCOTUXjfFfu+UWz/1PPLt8InS
	F4N8xFh/o9C4omx+oRJPsEQuzspu+Is=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Bfusa+4h;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.175 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f262056765so185255b3a.0
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907951; x=1798512751; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/xeE98QbBDnqyQ6RQ9Rio0LX996qeCvKBNpT0u80lOM=;
        b=Bfusa+4hmp5CqCjX8fDqqkkGqecjtCXzqLh8dbebCGMhnxAJNqVwY84O8FCJZqTnb+
         CpThv86SRDNC8VvswKt0+tFA//kkopvqtKOq3us10Z+GSP2THMsmVF0D0LtLvSc3c39c
         KNEf1yokwZsmSc1rOppDEXhBKe8rKvdmJQgdXOGzt0lBHJu4G81IlDCRYlSPWmvDJ7wx
         MoTrOboOStKChAyllmtXB42OCxdKSjmt1bed1wHkCRhKuB1GozBbVPHOZ1sM0EysosZb
         OAPOqcj9BVSVgw0Xhwif3BeAqLOHM5Itp6/0/HZgL3c2C4gIWnTmP4JS/qnHwNNpf/C2
         rAHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907951; x=1798512751;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/xeE98QbBDnqyQ6RQ9Rio0LX996qeCvKBNpT0u80lOM=;
        b=upsYo6bChhQ5M6l8oFhrt5RysrMFl5465cCWsarPPOuY4pVrvChZEY1p6h+3BR66LH
         ZMdzvwEijynRH+2J9sINWjfNoWJdU4AKLLDhpBo43LxUocMoj8c/UeRFmliwBUaKicAz
         UpMwpP+FraEg8wc//w++GQxlpR8nuZXxI0xV/J5P+TMmG4QNbQEiezg99U3U9cY448rK
         lcjzb+u/+oWMVOFcsDQpks73TtFt3p2shxO8J0X5O6sFx20GYbaitun9OckMDOG0xk1c
         y7m9/htSHJobEHEQCvC6CvOTCoRgJpropQ1bdXf2IDO47Ryeh2Q7n9dD1P97q6CNvPTL
         rQFg==
X-Gm-Message-State: AB4q+uHaOL3AcjWHiRf8hR3rGlt1DVsHVXN/3l3N4OmU+DgBeWfSZc0F
	b+OtNSyQSv7x8C7WQjZ4rgg/8D8YhviMC6XcSbuGEYGzy1yNpCoChhm1tZFdejFJ
X-Gm-Gg: AZFdTZf3ZWrLU5W/tNQji3CJoSEuJWxasvJQ0EQJ3hpgWQ/YvV3yiznfwtI3YsDSn5T
	UZWJyMX+iEHFOBfpbYoHrL53IXO1PA9zAK0/2hOLBRUyhFWEreWEKyxjg4bAwQl/zuWeLZB1AqT
	3b9wzi6bOxwn0ORf255yU74xStkhJx7K88J5Ekvg1AG1UjZ8ixixAIDCm69sTetCLxSCwBIh+iq
	OPcpNOiM5wPwBK98ZaDxfYgYMija+WUrBNlnyUX28mKo6Aw+5UICGi/8Wj/dYOshQLWY8GvdFtL
	SiipnJ8QhS9jEG1pnEpW/yqkHYGcE93t30ZDv8IKvlL5Uy2eriWlZ76uqGjEAqt9p8mKRRGvWUh
	sIQLJpRUd474xUpfwuoqiDdYDdq1AgrPtZKQD4q3M1WfB+dRqn2c1cAXx7jQsGSekyCzjN4cCSu
	ZrGPgOa3oO1zHdg5JrDaZbch2v/vfP5mKaClaVT5MzIvn1hyyE3NOCFBpqg/01e8+duof3wn740
	V8aB9K2VKGUIxKNs3g3Q5l6DXktlKB9iFqK0O9oRkXgo+iv37LR2/G0ApR+CaUwh7wiWIrJOGfU
	kfxi1lIXiYMFW//e4BGTyFTHxu4RnDoQYozUub4azDXfi7/t0TOdB9wWLMNtOPMrja2fDCN24GN
	cU32Sz1Vi
X-Received: by 2002:a17:90b:4c48:b0:3bb:2cd2:8ca8 with SMTP id 98e67ed59e1d1-3bbbb436914mr548438a91.28.1797907951400;
        Mon, 21 Dec 2026 18:52:31 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.52.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:52:31 -0800 (PST)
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
Subject: [PATCH v6 14/15] mm/swap: extract the discard of one pending cluster
Date: Tue, 22 Dec 2026 10:50:54 +0800
Message-ID: <20261222102026.16f384397572-15-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: AB30A20013
X-Stat-Signature: 5x41ekqzdi54i5wmh6azztkd4eoz9urr
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797907952-843881
X-HE-Meta: U2FsdGVkX18DQE62m3kKPyQOnDWOqNRlcaQuNIRiyw2jfxzB4LsXtYpSk8al+x6H3oXVKlnjJcycWbwJujXlPllx0w/lznXggFT/tD54EMvlK0RRaot/wJVPBsFy7dyrpyPDojfuMpcPvAC42ETefV90z4iGUDpD1I13Gd+iwylDoB8XBA6zHCdog0C0cPFmYjo0Kt77xSNCk0kpyqKb6gQcwY/GhCCykfkothWZJeph+f5N/geagW01Cuk4qeImFjorvhXsKYovDd+0cqAnAUb+8pS8Qq6ef83ReB9dVMyNH3qpiv5U2fpJ3We2typju2SRJqcEdmRG0BFi8JaZtfqawnHnsVHbsWnphGSdfPegF6F48FgGP/j4oZYEea7QFXzuV+RJbHE7tK9g5fR4mazS1uewimpZiNxNvjFyYrriNwSq/Msmv/aNgmJg9Y5BNg1gR+ZAJg8mI6UEsoEjfOprJGHRwDIjheiKLrYdAT6qQhZcqwWDkFAPJMy8SQV/rsy6EJbpu1qoU0cGdx3CYBFqbyiH3U/b+1v6aFbI7C3itjlDYerEWbt64/5RZatZFkPCevHPS0m6PVH4Gwrk+AxpKY1QyhIqKPLNb2ETUDZ5errivOg6Bb0fpSewIcgOYFauE2WHVgsOp78O5VSNLFt8WHFrQnFmEPgnvCVjV1GRF2OidMQzNz3p1RzBaFsFBXZSdUWTLeR28HVSDp6JI+n6FC4wUPhrRu3g7LK/ZQWYxfW83PRB1Jso8fcSGeaUobFFB4cnCkY2y/7JiAD+OQj7v2n8fGEs0S0I8PVKv2GHN923DJH4f6heRolTD8/yoqE4B82ndw2sXv5O46f8VXsCqM/DdlZMq8jv6NABLH7ZmLV85WRYixP8idzAz7fHyCZ7xcjH9Kgq+a9gzQ+mOj/8aRIp7XrIgGKuzlRxWIcIhSTRjQLtYInVtwe48PcakdvL79lwsFhCfc8fKgZ
 7G/AzC/U
 Tm64JXqMD/daqq2wfwuVP6T1s3cHEGHgAIp7JlMqPTOyZXDbRs0PMrJMF/Y6CQDv9vWgAE6vcjJOXz6JJ7eGyY6qNMGbumEo1NNYtruOZ7+HBVS1tmUM1YbHjTzXgH4mU6fhvHEpHl9nyyEQb/mmeQHxNjAPP9LjRZpNiKpfeSmPf6uPYb28p/YHoLJmDgKzGMoMZzusFvxne5XsZ/MFPLe6jxQxai18SX+nyjk1XREWiDQyOSHtybQJziLbEJQxA05ClCHh0By4w5BAbeH9E94bzMIjF3zoPs/mLISNKZpcm+s3OFqEuVxBdIlbd39VCKYM81oHnPsGgh2ktSbqUbJbgvMINJDe7xtJrKB+Ai1qlSYbUP9MQZ0S1u16hQnojOQ/pi/iw1IAPmQCR37KkMwhD2jQD2LdLGnqjj3BhG09XNYnr2zP5PSo0EzZWaAxCxDRcx0lpJoUZzE3MhqQd0Nh0CN+BTAl2pQlcfKarM6DJv16g82C6EsQmJjTJnzlZl/q/NaIoplTJd4FS2BC3wbuvsOoAlOeALSSmH/J8oJe2WeOCWjUAbgmTJmxPBku1R2UzZKyaxClWQtOHfjzmN7ykb1AST6qjvQi4EfeXLsazeWviYVYeCgoE5+JR/N5nW+7BSGxDdqfAliOb9LVpUs96sVQsEH4/Kv3daqNTl63UTG4e62TBGOJed8Dvpvj6h+WGlre86Kg3Cy452tZWSI13OMmeOi8VNAtte04h5FdqAI8U32k2iycclWNDCgLZ8rWU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

Factor the body of the discard loop into
swap_device_discard_one_cluster(). It returns true when it has
removed a pending cluster and returned it to the free list. Keep
the discard flag set during I/O. Both existing callers continue
to drain the list in this step.

Based on the single-cluster helper in Kairui Song and Lian Wang's
v5 patch. Keep the change in foreground policy separate for review.

Link: https://lore.kernel.org/all/ed722bf572f44133ee44f5b2c3d90f53b99f38e2.1795439990.git.lianux.mm@gmail.com/
Signed-off-by: Kairui Song <kasong@tencent.com>
Co-developed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 mm/swapfile.c | 63 +++++++++++++++++++++++++++------------------------
 1 file changed, 34 insertions(+), 29 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index f809799f0866..9ab45e3050e7 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -869,44 +869,49 @@ static struct swap_cluster_info *isolate_lock_cluster(
 }
 
 /*
- * Doing discard actually. After a cluster discard is finished, the cluster
- * will be added to free cluster list. Discard cluster is a bit special as
- * they don't participate in allocation or reclaim, so clusters marked as
- * CLUSTER_FLAG_DISCARD must remain off-list or on discard list.
+ * Discard one cluster. After the discard is finished, the cluster will be
+ * added to the free cluster list. Discard clusters are special because they
+ * don't participate in allocation or reclaim, so CLUSTER_FLAG_DISCARD must
+ * remain set while a cluster is either queued or being discarded.
  */
-static bool swap_do_scheduled_discard(struct swap_info_struct *si)
+static bool swap_device_discard_one_cluster(struct swap_info_struct *si)
 {
 	struct swap_cluster_info *ci;
-	bool ret = false;
 	unsigned int idx;
 
 	spin_lock(&si->lock);
-	while (!list_empty(&si->discard_clusters)) {
-		ci = list_first_entry(&si->discard_clusters, struct swap_cluster_info, list);
-		/*
-		 * Delete the cluster from list to prepare for discard, but keep
-		 * the CLUSTER_FLAG_DISCARD flag, there could be percpu_cluster
-		 * pointing to it, or ran into by relocate_cluster.
-		 */
-		list_del(&ci->list);
-		idx = cluster_index(si, ci);
+	if (list_empty(&si->discard_clusters)) {
 		spin_unlock(&si->lock);
-		discard_swap_cluster(si, idx * SWAPFILE_CLUSTER,
-				SWAPFILE_CLUSTER);
-
-		spin_lock(&ci->lock);
-		/*
-		 * Discard is done, clear its flags as it's off-list, then
-		 * return the cluster to allocation list.
-		 */
-		ci->flags = CLUSTER_FLAG_NONE;
-		__free_cluster(si, ci);
-		spin_unlock(&ci->lock);
-		ret = true;
-		spin_lock(&si->lock);
+		return false;
 	}
+
+	ci = list_first_entry(&si->discard_clusters,
+			      struct swap_cluster_info, list);
+	/*
+	 * Delete the cluster from the list, but keep CLUSTER_FLAG_DISCARD
+	 * set while the discard is in flight. A percpu cluster may still
+	 * point to it, or relocate_cluster() may encounter it.
+	 */
+	list_del(&ci->list);
+	idx = cluster_index(si, ci);
 	spin_unlock(&si->lock);
-	return ret;
+
+	discard_swap_cluster(si, idx * SWAPFILE_CLUSTER, SWAPFILE_CLUSTER);
+
+	spin_lock(&ci->lock);
+	ci->flags = CLUSTER_FLAG_NONE;
+	__free_cluster(si, ci);
+	spin_unlock(&ci->lock);
+	return true;
+}
+
+static bool swap_do_scheduled_discard(struct swap_info_struct *si)
+{
+	bool done = false;
+
+	while (swap_device_discard_one_cluster(si))
+		done = true;
+	return done;
 }
 
 static void swap_discard_work(struct work_struct *work)


