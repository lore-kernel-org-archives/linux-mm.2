Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89BC7606A320
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jfygglid
Received: by kanga.kvack.org (Postfix)
	id 72F2C6B05B3; Tue,  8 Dec 2026 21:02:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6DF266B05B4; Tue,  8 Dec 2026 21:02:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 61C846B05B5; Tue,  8 Dec 2026 21:02:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 466806B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:02:37 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CDB5C40295
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:02:36 +0000 (UTC)
X-FDA: 85522795512.02.4482F64
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by imf07.hostedemail.com (Postfix) with ESMTP id 160F140013
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:02:34 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Jfygglid;
	spf=pass (imf07.hostedemail.com: domain of 3ubYYawYKCOgcebOXLQYYQVO.MYWVSXeh-WWUfKMU.YbQ@flex--surenb.bounces.google.com designates 74.125.82.200 as permitted sender) smtp.mailfrom=3ubYYawYKCOgcebOXLQYYQVO.MYWVSXeh-WWUfKMU.YbQ@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796781755;
	b=aIHCZLcXsCB22sKW7xbLBXmkczDB+Dm9JIW26aeZ43HjpkVNB4H5i/4Z6LKybxL432/Ix2
	QkAfhUBxCx0n5XrGzO7Ya5c2bOVIk2vt7ejy9WvsXW3Hri7CiUuWCQKkAn6msoVlgRpTCa
	hFDKhv/xuFkc8OWsk0WjTYFvANUkGTM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796781755;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G5rvgZnQe+ATlP8c834KgEJxr/cY7+tknu7tvc9saMk=;
	b=WJeG36WvGQf9b3Kg4bVbQCiL1dCb/A0cmHZFsJTaaO+SRrS0Li8XleMIQ9NX5F/8GzQM7n
	RS9SsdisTr/QPPjX7sSWFHPjKQSzJmTPGouNYVtAvQ/2XWGgs/pcBln9z/zXN8tDO0wrgA
	mnssttu7o65VOFk/5yVObuF+Bt1t6P8=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Jfygglid;
	spf=pass (imf07.hostedemail.com: domain of 3ubYYawYKCOgcebOXLQYYQVO.MYWVSXeh-WWUfKMU.YbQ@flex--surenb.bounces.google.com designates 74.125.82.200 as permitted sender) smtp.mailfrom=3ubYYawYKCOgcebOXLQYYQVO.MYWVSXeh-WWUfKMU.YbQ@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so841197eec.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 18:02:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796781754; x=1797386554; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5rvgZnQe+ATlP8c834KgEJxr/cY7+tknu7tvc9saMk=;
        b=JfygglidV+q2C6PvOom8C+83npi8bolXoVRVk2DVSmEH9RWIipjwrGO0nPhMRCHZ90
         +ufJWBsPI394a1ZCk6hApRlu3xZZxuLY+Uhk0pNDIpJ4idORilC10kHGy7NufQB1kQ8q
         Rc6qFtCji7jBhlTT38b4mQLXSVdwfyh4gXGHez2f39kGFfPY2RFkzaouoN4JD0PjADmi
         bb1HTkAy7evpnic0xYREqcPmBfEZjAA4Glddxqz4gNhMSN93b2IjQMSuwWFqFhG8Ktt5
         uPnsJKp3pZW8S8zZ+HxloKBE3n2MqQ9KO+X7mb/gh7ceoANOL9RmAPhCGY8+YdIN31mI
         4bvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781754; x=1797386554;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G5rvgZnQe+ATlP8c834KgEJxr/cY7+tknu7tvc9saMk=;
        b=vUk+D/MYfpyoYjN3b1zKiXot565uaqS5k/mARCg7i1zTBjmSPqVTuo380FK3BKmXB8
         H42rI/XrljSLiTIe1gw2ue3JNJgHsN262NIhqNXXBdPtRb/vWvZ96AiywgBKGi8U5Cpx
         zKO/rVuVy/nUpH059UdPV0l8QFawSVTdkfJLS6T1ZQXYMFNK0HhqrdVLqQC0/bzzo6XQ
         BTsdo4OBKG49JU1LWDMm+cKJWeCLeZ4bzh846NPyfAY1uO+z6D2yXTX0B6tSUgsrTQps
         nm9+BS3SHnKkEKeLCuHJl4Uf27VlaDavTrjwGTh6pZGuKT4Jz0yLVWi6TuwrMg7L2Z77
         YkWw==
X-Forwarded-Encrypted: i=1; AL+hErEPz/LqsbnTRiE+5VcYfdjRG9OEH0+Cesqrrz7wBIpbUY/b66DoLyjydF2tIuAQ62o+sWJQnnX6/Q==@kvack.org
X-Gm-Message-State: AB4q+uGfbl7UiRA4RzUeo5YvXR0ChAlGr/PeoeV1llHKoPdzzv2mkCsg
	o5OL2YvGhNrpqWGhRuZEg/5rbK1NNFf9XoviiARzjqZl4gibXNPWTah6ZmQYB8k46ivC3FyZ0GT
	C1t7CbA==
X-Received: from dybse15.prod.google.com ([2002:a05:7301:490f:b0:386:9d73:d06d])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:a04:b0:36c:a44c:1763
 with SMTP id 5a478bee46e88-389bc39c0a3mr1176956eec.32.1796781753477; Tue, 08
 Dec 2026 18:02:33 -0800 (PST)
Date: Tue,  8 Dec 2026 18:02:18 -0800
In-Reply-To: <20261209020219.509452-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209020219.509452-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209020219.509452-3-surenb@google.com>
Subject: [PATCH v2 2/3] alloc_tag: do not leak module tag areas when removing
 them fails
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, 
	hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, 
	surenb@google.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Queue-Id: 160F140013
X-Rspamd-Server: rspam03
X-Stat-Signature: bkrqpjm68fksuuknbrbnshjei48nae1n
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796781754-242242
X-HE-Meta: U2FsdGVkX1+IKleSQHrrU9J+MRmj9RJtU7g0Tc5q8YQfG27cPxiOK3IhwOxoJhLqigdTePu2YFuqw/GlWcGFQx161KNDiQHihj1WtwJCy/DIxdp0JT/zXsJAy/Db2uL0tcxmtxahvryFZ28zSJiJNaWC2yNGDZHMPcBgxAonp/TuFZ1XPKxR8jv+gjjiIfb41Hc9pblQ4vvAH4ucqrvjVfYHaVemmFmnmkOxq/iSQLN2Y5RwPVMgkb6FOqCP9bTZ/TXxmJrNpJM8AByXNcs1Hu60V960KO4qSCwy0RMODKSRfwTZoXnFHYucqTajKycHOX3CVie/RrckBPwgRvJwFHBOVdApoV4CLmAotWjJgfp69QZJyTCYLHnB0A7siXoKtDcfCqtdP2SE4lR5zyqnk+ORjSRQsXtKAlLUKvcqM9YuvPTHY70QhUbA7a72cF+MvWz0jDCRnZXi78fk8RmfgpI6ridZiPV+RQ/N5ccOep2+iZC1G0X+SWw8BelGhXJyuyH+HXxogBasHzJRr0bEKrIFEBQuX/uDYsMTXObELNtws8XVoPkvXkBiYjvmRDCxgNWk969vqI5+6ms78LeEInTqTb7G/IQJlxQ7GtKTukkYkVHdhF8ljzdv+FvlcxIuxTmR7FD6os7xH+EbH07yNDmazYd5QqLiZqcK625jYVJ3oIgaMtkILVbhLx/a9tsC9ACIrN8fGmmzOfx/sNRvHajoBdkyEh2Qc/g7l0Ld/VIqBBJTjb4DfSUVg5QZouDLWJZ5dMk7xW9zqBKakOmgOqhElJnQNfDCielCRrHEfinUYTPvrMIa7//XTUPkbnVQgwmNM01oM0YkP9Xj/3hlpXGrK4PxcaLyJU/wPVvIBLuwlOe6dEEY4KeeifqiXSANSGYizndGnlY4W6L3OKC37xO0yyzEjJesFbGQwh2qGPuwNx/gxjs2+G777A8ofG6FmQ+TPxP/52I47SD15/D
 iBEYEP96
 yKqk2HVehzTmq/UKchF6oDCuCJvBhKT/6DH6UTbak9JHYYMYEXH1ppB1R/ggJ+xInekY/W489sRS7CVpmxakALnQwzEgc9fRXOJiuSnYSo5UeHm/CJ1ABvQo2owZrPV70PfYrldEAJTpaAcuKkA8tqC3dHPdwtZEwq8jPElcFUJx2LJGKcGsuykQuooQPyTuZz7wxs/5MFLn4uROJLVXVaawzGqzk/US4qIEk5QghGXH95S+QS/LaQaDLCmM3RXrddxxdbmiYgW9CKTwy11Uqj9SKZUx0+hskeA6lBfUTEc7cf9H4lcB2YwWvK+EXcRr3Ob98lWcSUmuapIjbmY9SSC3C9D6sVzXvJ60g65cafgSC3Uz2xjsYaY67aPEu05VNChxTVFOnIy+oRridDi7pCllIoCMMXIhnqXoRXzx3jX9H4ihRih6v6/rtwapezyvQoHhIYEFtzP753Ttc1kAG7yR99RZhfVG4zoStWV/4bl5y69sy4D8j2HbKJguOwcRNpPEj/pK4BhqYK0MExNsPGmukmTUA+GCEfOF6JUXH96E1uKxNbaX5My6rlKBcnSdkU+WVtVfSNlC0PwJnQWCF9JkVeh/1gz5CQ1bCw6XcwvjizsHc5BAltXE1V7u+313lAbxxcNjyHAPu078Yod2rxiozGg+01OfqFt7oimNLpSlPeK98xSlCA9lefCm+tx8VmOgDMeJ9dOUokPynqJU8m7m2DDCuMd3L1JuBDkdejcyp6nKIebDy6f8Yt72/SQcSqZmB7KggRwQws5vWhv1Bq1mh4XvnPo4FQ9kT0o3/VLsGk566I3eLrri5KqO+mJKmBaKtCdKRlE3H4icevht1SfBIrEGJ8TBu+9FxWO1yrUZQSs7zNIhEuX6q90GXSYmy4KlZfXT5EJBnFthQ/XLvxxKAAytImWcOlzHSB2imaqwpFJ0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

release_module_tags() removes the area of a module, and the padding in
front of it, from mod_area_mt with mas_store(&mas, NULL). Storing NULL can
merge the range with its neighbours and rebalance the tree, which needs
new maple tree node allocations (with GFP_NOWAIT) and therefore can fail.
If the allocation fails, the area stays in the tree and still points to
the module that is going away. The maple state is left in the error state,
so mas_prev_range() returns NULL and the padding is not removed either.
If the allocation fails when the padding is removed, the padding is
leaked.

Use mas_erase() to remove the entries. It retries the allocation with the
tree lock dropped and cannot fail. Dropping the lock is fine because all
the changes to mod_area_mt are serialized by codetag_lock. Marking the
area with unloaded_mod replaces the entry in place using mas_store()
which does not allocate and therefore can't fail.

Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contiguous memory")
Closes: https://sashiko.dev/#/bug/linux-55c2bd22-02fc-49f6-9ee7-e43117224340
Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 mm/alloc_tag.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
index b4e55bbf57f6..7c12053445fe 100644
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@ -1087,10 +1087,20 @@ static void release_module_tags(struct module *mod, bool used)
 		used = false;
 	}
 release_area:
-	mas_store(&mas, used ? &unloaded_mod : NULL);
+	/*
+	 * Replacing the entry in place does not need new maple tree nodes and
+	 * cannot fail. Removing it might, and mas_store() allocates them with
+	 * GFP_NOWAIT. A failure would leave the area reserved forever, with a
+	 * stale module pointer in it. Use mas_erase(), which does not fail.
+	 */
+	if (used)
+		mas_store(&mas, &unloaded_mod);
+	else
+		mas_erase(&mas);
+
 	val = mas_prev_range(&mas, 0);
 	if (val == &prepend_mod)
-		mas_store(&mas, NULL);
+		mas_erase(&mas);
 out:
 	mas_unlock(&mas);
 }
-- 
2.56.1.987.g2ec0ab4260-goog


